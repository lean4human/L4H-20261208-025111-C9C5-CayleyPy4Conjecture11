import Mathlib.Combinatorics.SimpleGraph.Cayley
import Mathlib.Combinatorics.SimpleGraph.Diam
import Mathlib.GroupTheory.Perm.List
import Mathlib.Tactic

/-- The cycle sending `i` to `i + 1`, then `i + 2`, then `i + 3`, then back to `i`. -/
def CayleyPy4Conjecture11.cycle (n i : ℕ) (h : i + 4 ≤ n) : Equiv.Perm (Fin n) :=
  ([⟨i, by omega⟩, ⟨i + 1, by omega⟩, ⟨i + 2, by omega⟩,
    ⟨i + 3, by omega⟩] : List (Fin n)).formPerm

/-- The consecutive four-cycles and their inverses, with starting indices from 0 to `n - 4`. -/
def CayleyPy4Conjecture11.generators (n : ℕ) : Set (Equiv.Perm (Fin n)) :=
  {g | ∃ (i : ℕ) (h : i + 4 ≤ n),
    g = CayleyPy4Conjecture11.cycle n i h ∨ g = (CayleyPy4Conjecture11.cycle n i h)⁻¹}

/-- The Cayley graph on the full symmetric group for these inverse-closed generators. -/
def CayleyPy4Conjecture11.graph (n : ℕ) : SimpleGraph (Equiv.Perm (Fin n)) :=
  SimpleGraph.mulCayley (CayleyPy4Conjecture11.generators n)

/-- The rational expression printed in Conjecture 11. -/
def CayleyPy4Conjecture11.formula (n : ℕ) : ℚ :=
  if n % 3 = 2 then (n : ℚ) * ((n : ℚ) - 1) / 6 + 2 / 3
  else (n : ℚ) * ((n : ℚ) - 1) / 6 - 1

/-- For every `n ≥ 6`, the diameter is finite and equals the printed expression. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 6 ≤ n →
    ∃ d : ℕ, (CayleyPy4Conjecture11.graph n).ediam = (d : ℕ∞) ∧
      (d : ℚ) = CayleyPy4Conjecture11.formula n
