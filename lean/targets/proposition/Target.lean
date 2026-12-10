import Mathlib

open Polynomial

noncomputable def TwoPhotonRabi.constraintPoly (N : ℕ) (ρ ε x : ℝ) : ℕ → ℝ[X]
  | 0 => 1
  | 1 => X + C (2 * x * (4 * N + 2 * ρ + 2 * ε - 1) - 4 * (1 + ε))
  | k + 2 =>
      (X + C (2 * x * ((k : ℝ) + 2) *
          (4 * N + 2 * ρ - 2 * ((k : ℝ) + 2) + 2 * ε + 1) -
          4 * ((k : ℝ) + 2) * (((k : ℝ) + 2) + ε))) *
          TwoPhotonRabi.constraintPoly N ρ ε x (k + 1) -
        C (4 * ((k : ℝ) + 2) * ((k : ℝ) + 1) *
          (2 * ((N : ℝ) - ((k : ℝ) + 2) + 1) + ρ) *
          (2 * ((N : ℝ) - ((k : ℝ) + 2) + 1) + ρ - 1) * x) *
          TwoPhotonRabi.constraintPoly N ρ ε x k

def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (ρ : ℝ), (ρ = 0 ∨ ρ = 1) →
    (∀ ε : ℝ, TwoPhotonRabi.constraintPoly N ρ ε 1 N =
      ∏ n ∈ Finset.Icc 1 N,
        (X + C (2 * (n : ℝ) * (2 * n + 2 * ρ - 1)))) ∧
    (∀ ε : ℝ, 0 ≤ ε → ∀ x : ℝ, 1 < x →
      (∀ i ≤ N, 0 < (TwoPhotonRabi.constraintPoly N ρ ε x N).coeff i) ∧
        ∀ y : ℝ, 0 < y → (TwoPhotonRabi.constraintPoly N ρ ε x N).eval y ≠ 0)
