-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Quantum.Algebra.HeibBruschiHiddenCenterRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  have overRat : D5.S3.Quantum.Algebra.HeibBruschiHiddenCenterRefutation.conjecture80Over ℚ :=
    conjecture ℚ
  letI : LieRing ℚ := LieRing.ofAssociativeRing
  letI : LieAlgebra ℚ ℚ := LieAlgebra.ofAssociativeAlgebra
  let b := Module.Basis.singleton (Fin 1) ℚ
  have bracket_zero (x y : ℚ) : ⁅x, y⁆ = 0 := by
    change x * y - y * x = 0
    rw [mul_comm x y, sub_self]
  have hb : D5.S3.Quantum.Algebra.HeibBruschiCenterlessIdealGraphRefutation.IsAdmissible b := by
    refine ⟨fun _ _ => 0, fun _ _ => none, ?_, ?_, ?_, ?_⟩
    · simp
    · intros
      rfl
    · simp
    · intro j k
      simp [bracket_zero]
  have hcenter : LieAlgebra.center ℚ ℚ ≠ ⊥ := by
    intro hbot
    have hone : (1 : ℚ) ∈ LieAlgebra.center ℚ ℚ :=
      (LieModule.mem_maxTrivSubmodule ℚ ℚ ℚ 1).mpr (fun x => bracket_zero x 1)
    rw [hbot] at hone
    exact (one_ne_zero : (1 : ℚ) ≠ 0) (by simpa using hone)
  obtain ⟨W, ⟨i, hi⟩, hproper, _⟩ := overRat ℚ 1 b hb hcenter
  apply hproper
  exact Set.eq_univ_of_forall fun j => (Subsingleton.elim i j) ▸ hi
