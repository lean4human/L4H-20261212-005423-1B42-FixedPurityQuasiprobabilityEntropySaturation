import Mathlib

open scoped BigOperators Matrix ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 0 < d →
    ∀ (S : Fin (d * d) → Matrix (Fin d) (Fin d) ℂ),
      (∑ l, S l) = 1 →
      (∀ l k, Matrix.trace (((d : ℂ) • S l)ᴴ * S k) =
        (if l = k then 1 else 0)) →
      (∀ l, Matrix.trace (((d : ℂ) • S l)ᴴ) = 1) →
      ∀ (tau : ℝ), (d : ℝ)⁻¹ ≤ tau → tau ≤ 1 →
        (∃ rho : Matrix (Fin d) (Fin d) ℂ,
          let coordinate := fun l : Fin (d * d) => Matrix.trace (rho * (S l)ᴴ)
          rho.PosSemidef ∧ Matrix.trace rho = 1 ∧
            (Matrix.trace (rho * rho)).re = tau ∧
            (∀ l, (coordinate l).im = 0 ∧ 0 ≤ (coordinate l).re) ∧
            (∑ l, Real.negMulLog (coordinate l).re) = -Real.log tau + Real.log (d : ℝ))
        ↔
        (∃ E : Finset (Fin (d * d)),
          let rebuilt := ((d : ℂ) / (E.card : ℂ)) • (∑ l ∈ E, S l)
          d ≤ E.card ∧ E.card ≤ d * d ∧ tau = (d : ℝ) / (E.card : ℝ) ∧
            rebuiltᴴ = rebuilt ∧
              ∀ J : Finset (Fin d),
                0 ≤ (rebuilt.submatrix (fun i : J => i.val) (fun j : J => j.val)).det.re)
