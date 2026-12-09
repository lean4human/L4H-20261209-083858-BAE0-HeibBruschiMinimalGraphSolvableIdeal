import Mathlib.Algebra.Lie.Abelian
import Mathlib.Algebra.Lie.Solvable

open Module

variable {K L : Type} [Field K] [LieRing L] [LieAlgebra K L]

/- The graph predicates follow TrureTuring's HeibBruschiCenterlessIdealGraphRefutation
   at 837f9c718ae0607cf45876459311ba4677717d22 (Apache-2.0). -/

/-- Definition 16 and Eq. (7). The zero output index is represented by `none`. -/
def HeibBruschi80.IsAdmissible {n : ℕ} (b : Basis (Fin n) K L) : Prop :=
  ∃ (α : Fin n → Fin n → K) (δ : Fin n → Fin n → Option (Fin n)),
    (∀ j k, α j k = -α k j) ∧ (∀ j k, δ j k = δ k j) ∧
    (∀ j k, δ j k = none ↔ α j k = 0) ∧
    ∀ j k, ⁅b j, b k⁆ = α j k • (δ j k).elim 0 b

/-- Algorithm 1. An edge from `j` to `l` with label `k`. -/
def HeibBruschi80.Edge {n : ℕ} (b : Basis (Fin n) K L) (j k l : Fin n) : Prop :=
  ∃ κ : K, κ ≠ 0 ∧ ⁅b j, b k⁆ = κ • b l

/-- Definition 75. Every edge whose source lies in `W` also ends in `W`. -/
def HeibBruschi80.IdealGraphProperty {n : ℕ} (b : Basis (Fin n) K L)
    (W : Set (Fin n)) : Prop :=
  ∀ j k l, HeibBruschi80.Edge b j k l → j ∈ W → l ∈ W

/-- Heib–Bruschi Conjecture 80, arXiv:2601.16161v1, §IV.D, p. 46. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [CharZero K],
    ∀ (L : Type) [LieRing L] [LieAlgebra K L] (n : ℕ) (b : Basis (Fin n) K L),
      HeibBruschi80.IsAdmissible b → LieAlgebra.center K L ≠ ⊥ →
        ∃ W : Set (Fin n), W.Nonempty ∧ W ≠ Set.univ ∧ HeibBruschi80.IdealGraphProperty b W ∧
          ∃ I : LieIdeal K L,
            (I : Submodule K L) = Submodule.span K (b '' W) ∧ LieAlgebra.IsSolvable I
