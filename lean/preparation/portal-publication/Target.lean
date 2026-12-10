import Mathlib

open Matrix NormedSpace
open scoped BigOperators Matrix.Norms.Operator

/-- Row-source permutation matrix for the arc x ↦ x * h. -/
def jlwRowShift {V : Type} [Group V] [DecidableEq V] (h : V) : Matrix V V ℝ :=
  fun x y => if x * h = y then 1 else 0

/-- The unweighted skew-adjacency matrix of the right-connection Cayley digraph. -/
noncomputable def jlwSkewAdj {V : Type} [Group V] [Fintype V] [DecidableEq V]
    (C : Finset V) : Matrix V V ℝ :=
  ∑ h ∈ C, (jlwRowShift h - jlwRowShift h⁻¹)

/-- Jiang–Liu–Wang, §7(ii): MST on more than four vertices. -/
def wishpool_target_prop : Prop :=
  ∃ (V : Type) (_ : Group V) (_ : Fintype V) (_ : DecidableEq V),
    ∃ (C W : Finset V),
      (∃ a b : V, a * b ≠ b * a) ∧
      (∀ h ∈ C, h⁻¹ ∉ C) ∧
      4 < W.card ∧
      ∀ u ∈ W, ∀ v ∈ W, u ≠ v →
        ∃ t : ℝ, 0 < t ∧
          (exp (t • jlwSkewAdj C) *ᵥ Pi.single u 1 = Pi.single v 1 ∨
           exp (t • jlwSkewAdj C) *ᵥ Pi.single u 1 = -Pi.single v 1)
