import Mathlib

open scoped BigOperators Matrix.Norms.L2Operator

inductive WishpoolSchattenExponent
  | finite (p : ℝ)
  | infinity

private abbrev WishpoolSchattenMatrix (N : ℕ) := Matrix (Fin N) (Fin N) ℝ

private noncomputable def wishpoolSchattenReciprocal : WishpoolSchattenExponent → ℝ
  | .finite p => 1 / p
  | .infinity => 0

private def wishpoolSchattenLE : WishpoolSchattenExponent → WishpoolSchattenExponent → Prop
  | .finite p, .finite q => p ≤ q
  | _, .infinity => True
  | .infinity, .finite _ => False

private noncomputable def wishpoolSchattenSingularValue {N : ℕ}
    (A : WishpoolSchattenMatrix N) (j : ℕ) : ℝ :=
  ((Matrix.toEuclideanCLM (n := Fin N) (𝕜 := ℝ) A).toLinearMap.singularValues j : ℝ)

private noncomputable def wishpoolSchattenGauge {N : ℕ} :
    WishpoolSchattenExponent → WishpoolSchattenMatrix N → ℝ
  | .finite p => fun A => (∑ j ∈ Finset.range N, wishpoolSchattenSingularValue A j ^ p) ^ (1 / p)
  | .infinity => fun A => ‖A‖

private def wishpoolSchattenUnitBall (N : ℕ) (p : WishpoolSchattenExponent) :
    Set (WishpoolSchattenMatrix N) :=
  {A | wishpoolSchattenGauge p A ≤ 1}

private noncomputable def wishpoolApproximationNumber (N n : ℕ)
    (p q : WishpoolSchattenExponent) : ℝ :=
  ⨅ R : {R : WishpoolSchattenMatrix N →ₗ[ℝ] WishpoolSchattenMatrix N //
      Module.finrank ℝ (LinearMap.range R) < n},
    ⨆ A : wishpoolSchattenUnitBall N p,
      wishpoolSchattenGauge q (A.1 - R.1 A.1)

private noncomputable def wishpoolGelfandNumber (N n : ℕ)
    (p q : WishpoolSchattenExponent) : ℝ :=
  ⨅ F : {F : Submodule ℝ (WishpoolSchattenMatrix N) //
      Module.finrank ℝ (WishpoolSchattenMatrix N ⧸ F) < n},
    ⨆ A : {A : WishpoolSchattenMatrix N // A ∈ F.1 ∧ wishpoolSchattenGauge p A ≤ 1},
      wishpoolSchattenGauge q A.1

private noncomputable def wishpoolSchattenScale (N n : ℕ)
    (p q : WishpoolSchattenExponent) : ℝ :=
  let invP := wishpoolSchattenReciprocal p
  let invQ := wishpoolSchattenReciprocal q
  if invQ = 1 / 2 then
    -- In the admissible range this is the Schatten 2 identity (Lemma 2.1).
    1
  else
    (Real.sqrt (((N : ℝ) ^ 2 - (n : ℝ) + 1) / (N : ℝ) ^ 2)) ^
      ((invP - invQ) / (1 / 2 - invQ))

/-
The cutoff c is absolute. For q > 2 write k = N² - n + 1, t = 1 + 2/q,
and α = (1/p - 1/q)/(1/2 - 1/q). The range is c N^t ≤ k ≤ c N² + 1
and the scale is (√(k/N²))^α with 0 ≤ α ≤ 1. To pass to a smaller cutoff,
replace k below c N^t by ⌈c N^t⌉, which lies in the original range and is
at most a factor times k. The approximation number decreases with n.
To pass to a larger cutoff, use a_n ≤ 1 when k > c N² + 1, where
the scale is bounded below by √c. Thus any fixed cutoff in (0, 1) gives
the same asymptotic assertion, with a change of the comparison factor.
-/
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ c < 1 ∧
    ∀ p q : WishpoolSchattenExponent,
      wishpoolSchattenLE (.finite 2) p → wishpoolSchattenLE p q →
      ∃ C : ℝ, 0 < C ∧
        ∀ N n : ℕ, 1 ≤ N → 1 ≤ n → n ≤ N ^ 2 →
          (1 - c) * (N : ℝ) ^ 2 ≤ (n : ℝ) →
          (n : ℝ) ≤ (N : ℝ) ^ 2 -
              c * (N : ℝ) ^ (1 + 2 * wishpoolSchattenReciprocal q) + 1 →
          wishpoolGelfandNumber N n p q ≤ wishpoolApproximationNumber N n p q ∧
            wishpoolApproximationNumber N n p q ≤ C * wishpoolSchattenScale N n p q
