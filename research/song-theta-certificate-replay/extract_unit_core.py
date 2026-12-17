from collections import defaultdict
from hashlib import sha256
from pathlib import Path
from time import monotonic
import json
import sys

EXPECTED = "3b275092df74c1d655893cb9c73793217879aa57ee273f4f56420f00f7ed437e"


def parse_dimacs(path):
    contents = path.read_bytes()
    if sha256(contents).hexdigest() != EXPECTED:
        raise ValueError("branch 0 SHA-256 mismatch")
    clauses = []
    for line in contents.splitlines():
        if line.startswith(b"p "):
            number_of_clauses = int(line.split()[-1])
        elif line and not line.startswith(b"c "):
            values = tuple(map(int, line.split()))
            if values[-1] != 0 or 0 in values[:-1]:
                raise ValueError("expected one terminated clause per line")
            clauses.append(values[:-1])
    if len(clauses) != number_of_clauses:
        raise ValueError("DIMACS clause count mismatch")
    return clauses


def unit_core(clauses):
    occurrences = defaultdict(list)
    for index, clause in enumerate(clauses):
        for literal in clause:
            occurrences[literal].append(index)

    assigned = {}
    trail = []
    queue = [index for index, clause in enumerate(clauses) if len(clause) <= 1]

    def pending(index):
        unresolved = None
        for literal in clauses[index]:
            if literal in assigned:
                return False, None
            if -literal not in assigned:
                if unresolved is not None:
                    return False, None
                unresolved = literal
        return True, unresolved

    while queue:
        index = queue.pop()
        active, literal = pending(index)
        if not active:
            continue
        if literal is None:
            conflict = index
            break
        assigned[literal] = index
        trail.append((literal, index))
        for affected in occurrences[-literal]:
            if pending(affected)[0]:
                queue.append(affected)
    else:
        raise ValueError("unit propagation did not find a conflict")

    needed = {-literal for literal in clauses[conflict]}
    certificate = [conflict]
    for literal, reason in reversed(trail):
        if literal in needed:
            certificate.append(reason)
            needed.remove(literal)
            needed.update(-other for other in clauses[reason] if other != literal)
    if needed:
        raise ValueError("incomplete trace")
    return list(reversed(certificate)), len(trail)


def main(path):
    start = monotonic()
    try:
        clauses = parse_dimacs(path)
        hints, trail_size = unit_core(clauses)
        rows = [{"clause": index + 1, "literals": clauses[index]} for index in hints]
        print(f"{len(clauses)} input clauses, {trail_size} forced assignments")
        print(f"contradictory subset: {len(rows)} clauses")
        Path("branch-zero-core.json").write_text(json.dumps(rows, indent=2) + "\n")
        print("stopping reason: conflicting clause reached and its dependencies recovered")
    finally:
        print(f"elapsed {monotonic() - start:.3f} seconds")


if __name__ == "__main__":
    main(Path(sys.argv[1]))
