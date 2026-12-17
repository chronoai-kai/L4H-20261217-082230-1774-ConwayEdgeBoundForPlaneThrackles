import Std.Sat.CNF.Unit

open Std.Sat

namespace SongBranches

def branchZero (base : CNF Nat) : CNF Nat :=
  (base.add (.unit 1826 true)).add (.unit 2366 true)

def leaf (base : CNF Nat) (first second third : Bool) : CNF Nat :=
  ((base.add (.unit 1826 first)).add (.unit 2366 second)).add (.unit 2478 third)

/-- The published branch formulas exhaust every assignment to the three signs. -/
theorem unsat_of_seven_branches (base : CNF Nat)
    (b0 : (branchZero base).Unsat)
    (b1a : (leaf base true false true).Unsat)
    (b1b : (leaf base true false false).Unsat)
    (b2a : (leaf base false true true).Unsat)
    (b2b : (leaf base false true false).Unsat)
    (b3a : (leaf base false false true).Unsat)
    (b3b : (leaf base false false false).Unsat) : base.Unsat := by
  apply CNF.unsat_iff_not_sat.mpr
  intro a sat
  cases h1 : a 1826 <;> cases h2 : a 2366 <;> cases h3 : a 2478
  · exact CNF.unsat_iff_not_sat.mp b3b a (by simp [leaf, h1, h2, h3, sat])
  · exact CNF.unsat_iff_not_sat.mp b3a a (by simp [leaf, h1, h2, h3, sat])
  · exact CNF.unsat_iff_not_sat.mp b2b a (by simp [leaf, h1, h2, h3, sat])
  · exact CNF.unsat_iff_not_sat.mp b2a a (by simp [leaf, h1, h2, h3, sat])
  · exact CNF.unsat_iff_not_sat.mp b1b a (by simp [leaf, h1, h2, h3, sat])
  · exact CNF.unsat_iff_not_sat.mp b1a a (by simp [leaf, h1, h2, h3, sat])
  · exact CNF.unsat_iff_not_sat.mp b0 a (by simp [branchZero, h1, h2, sat])
  · exact CNF.unsat_iff_not_sat.mp b0 a (by simp [branchZero, h1, h2, sat])

end SongBranches

#print axioms SongBranches.unsat_of_seven_branches
