-- trureturing-ref: a275974ef9366855d03efb0bc9545cca8446d5a2
import Target
import D5.S3.Quantum.Dynamics.CayleyMultipleStateTransfer.Witness

open Matrix NormedSpace
open scoped BigOperators Matrix.Norms.Operator
open D5.S3.Quantum.Dynamics.CayleyMultipleStateTransfer

theorem wishpool_solution : wishpool_target_prop := by
  classical
  obtain ⟨V, groupV, fintypeV, decEqV, C, W, hnc, ho, hcard, ht⟩ :=
    Witness.result
  letI : Group V := groupV
  letI : Fintype V := fintypeV
  letI : DecidableEq V := decEqV
  let S : Finset V := Finset.univ.filter (fun h => h ∈ C)
  have hS : (S : Set V) = C := by
    ext h
    simp [S]
  rw [← hS] at ho ht
  have hrow (h : V) : jlwRowShift h = Product.rowShift h := by
    ext x y
    simp [jlwRowShift, Product.rowShift]
  have hA : jlwSkewAdj S = Product.skewAdj (S : Set V) := by
    simp only [jlwSkewAdj, Product.skewAdj_eq_sum_rowShift, hrow]
  refine ⟨V, groupV, fintypeV, decEqV, S, W, hnc, ?_, hcard, ?_⟩
  · intro h hh hi
    exact ho h hh hi
  · intro u hu v hv hne
    rw [hA]
    exact ht u hu v hv hne
