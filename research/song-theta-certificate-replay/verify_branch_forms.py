from hashlib import sha256
from pathlib import Path
from time import monotonic
from zipfile import ZipFile

BASE_DIGEST = "149bbdf740a109ec8c0c9460529d0de0bc3a265963bb212740a8ff861d55b572"
EXPECTED_UNITS = {
    "b0": (1826, 2366),
    "b1a": (1826, -2366, 2478),
    "b1b": (1826, -2366, -2478),
    "b2a": (-1826, 2366, 2478),
    "b2b": (-1826, 2366, -2478),
    "b3a": (-1826, -2366, 2478),
    "b3b": (-1826, -2366, -2478),
}


def read_cnf(contents):
    header, clauses = contents.split(b"\n", 1)
    prefix, kind, variables, count = header.split()
    if (prefix, kind) != (b"p", b"cnf"):
        raise ValueError("expected a DIMACS CNF header")
    return int(variables), int(count), clauses


def main():
    start = monotonic()
    try:
        archive_path = Path(__file__).with_name("song-full.zip")
        with ZipFile(archive_path) as archive:
            name = "work/theta_2_8_8_rot1_sb"
            base = archive.read(name + ".cnf")
            if sha256(base).hexdigest() != BASE_DIGEST:
                raise ValueError("base formula SHA-256 mismatch")
            variables, count, original = read_cnf(base)
            if len(original.splitlines()) != count:
                raise ValueError("base formula clause count mismatch")
            for case, units in EXPECTED_UNITS.items():
                new_vars, new_count, clauses = read_cnf(archive.read(f"{name}_{case}.cnf"))
                expected_tail = [f"{literal} 0".encode() for literal in units]
                if (new_vars != variables or new_count != count + len(units)
                        or not clauses.startswith(original)
                        or clauses[len(original):].splitlines() != expected_tail):
                    raise ValueError(f"{case} is not the exact base with the stated units")
                print(case, count, new_count, units, flush=True)
        print("stopping reason: matched the common base and all seven unit suffixes")
    finally:
        print(f"elapsed {monotonic() - start:.3f} seconds")


if __name__ == "__main__":
    main()
