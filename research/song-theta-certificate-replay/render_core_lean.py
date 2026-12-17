import json
from pathlib import Path
import textwrap

rows = json.loads(Path("branch-zero-core.json").read_text())

def lean_literals(row):
    return "[" + ", ".join(
        f"({abs(lit)}, {'true' if lit > 0 else 'false'})" for lit in row["literals"]
    ) + "]"

prefix = """import Std.Sat.CNF.Sat

open Std.Sat

namespace SongBranchZero

def rows : Array (List (Nat × Bool)) := #[
"""
modules = []
for i, row in enumerate(rows):
    modules.append(f"  -- DIMACS clause {row['clause']}\n")
    modules.append(textwrap.fill(lean_literals(row), initial_indent="  ", subsequent_indent="    ") +
                   (",\n" if i + 1 < len(rows) else "\n"))
body = """
]

def rowClause : List (Nat × Bool) → CNF.Clause Nat
  | [] => .empty
  | (atom, pol) :: tail => (rowClause tail).add atom pol

def rowEval (assign : Nat → Bool) : List (Nat × Bool) → Bool
  | [] => false
  | (atom, pol) :: tail => (assign atom == pol) || rowEval assign tail

theorem rowClause_eval (assign : Nat → Bool) (row : List (Nat × Bool)) :
    (rowClause row).eval assign = rowEval assign row := by
  induction row with
  | nil => simp [rowClause, rowEval]
  | cons x xs ih =>
    obtain ⟨atom, pol⟩ := x
    simp [rowClause, rowEval, ih]

def core : CNF Nat := ⟨rows.map rowClause⟩

theorem row_true {a : Nat → Bool} (h : CNF.Sat a core) (k : Nat) (hk : k < rows.size) :
    rowEval a rows[k] = true := by
  have h' : core.clauses.all (fun c => c.eval a) = true := h
  have hk' : k < core.clauses.size := by simpa [core] using hk
  have hc := Array.all_eq_true.mp h' k hk'
  simpa [core, rowClause_eval] using hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 10000000 in
theorem core_unsat : core.Unsat := by
  apply CNF.unsat_iff_not_sat.mpr
  intro a sat
"""
proof = []
forced = {}
for i, row in enumerate(rows):
    literals = row["literals"]
    assert not any(lit in forced for lit in literals)
    unassigned = [lit for lit in literals if -lit not in forced]
    hints = [f"step{forced[-lit]}" for lit in literals if -lit in forced]
    if i + 1 == len(rows):
        assert not unassigned
        proof.append(f"  have h := row_true sat {i} (by decide +kernel)\n")
    else:
        assert len(unassigned) == 1
        lit = unassigned[0]
        forced[lit] = i
        polarity = "true" if lit > 0 else "false"
        proof.append(f"  have step{i} : a {abs(lit)} = {polarity} := by\n")
        proof.append(f"    have h := row_true sat {i} (by decide +kernel)\n")
    indent = "  " if i + 1 == len(rows) else "    "
    proof.append(textwrap.fill(f"change rowEval a {lean_literals(row)} = true at h",
                               initial_indent=indent, subsequent_indent=indent + "  ") + "\n")
    simplify = "simp [" + ", ".join(["rowEval", *hints]) + "] at h"
    proof.append(textwrap.fill(simplify, initial_indent=indent, subsequent_indent=indent + "  ") + "\n")
    if i + 1 != len(rows):
        proof.append("    exact h\n")

suffix = """
end SongBranchZero

#print axioms SongBranchZero.core_unsat
"""
Path("SongBranchZero.lean").write_text(prefix + "".join(modules) + body + "".join(proof) + suffix)
