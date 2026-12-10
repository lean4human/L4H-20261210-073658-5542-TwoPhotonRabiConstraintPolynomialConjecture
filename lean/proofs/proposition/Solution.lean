-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Dynamics.TwoPhotonRabiConstraintPolynomials

private theorem constraintPoly_eq (N : ℕ) (ρ ε x : ℝ) (k : ℕ) :
    TwoPhotonRabi.constraintPoly N ρ ε x k =
      D5.S3.Quantum.Dynamics.TwoPhotonRabiConstraintPolynomials.constraintPoly N ρ ε x k := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => rw [TwoPhotonRabi.constraintPoly, D5.S3.Quantum.Dynamics.TwoPhotonRabiConstraintPolynomials.constraintPoly]
    | 1, _ => rw [TwoPhotonRabi.constraintPoly, D5.S3.Quantum.Dynamics.TwoPhotonRabiConstraintPolynomials.constraintPoly]
    | k + 2, ih =>
      rw [TwoPhotonRabi.constraintPoly, D5.S3.Quantum.Dynamics.TwoPhotonRabiConstraintPolynomials.constraintPoly,
        ih (k + 1) (by omega), ih k (by omega)]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, D5.S3.Quantum.Dynamics.TwoPhotonRabiConstraintPolynomials.claim, constraintPoly_eq] using
    D5.S3.Quantum.Dynamics.TwoPhotonRabiConstraintPolynomials.result
