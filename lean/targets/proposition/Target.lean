import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.RingTheory.PowerSeries.Basic

open scoped BigOperators

/-- A nonzero polynomial in the series variable with coefficients in `ℚ[x]`
annihilates the series. This is algebraicity over `ℚ(x)`. -/
def matveeva41Algebraic (S : PowerSeries ℚ) : Prop :=
  ∃ P : Polynomial (Polynomial ℚ),
    P ≠ 0 ∧ P.eval₂ Polynomial.coeToPowerSeries.ringHom S = 0

/-- Take the coefficients with all exponents equal from the Taylor series
of a rational function in a positive finite number of variables. -/
def matveeva41RationalDiagonal (S : PowerSeries ℚ) : Prop :=
  ∃ m : ℕ, 0 < m ∧
    ∃ (P Q : MvPolynomial (Fin m) ℚ) (F : MvPowerSeries (Fin m) ℚ),
      MvPolynomial.constantCoeff Q ≠ 0 ∧
      Q.toMvPowerSeries * F = P.toMvPowerSeries ∧
      ∀ n : ℕ, PowerSeries.coeff n S =
        MvPowerSeries.coeff (Finsupp.equivFunOnFinite.symm (fun _ : Fin m => n)) F

/-- Almost integrality concerns positive indices. Convergence concerns
the whole series on a complex disk of positive radius. -/
def matveeva41GloballyBounded (s : ℕ → ℚ) : Prop :=
  (∃ C : ℤ, C ≠ 0 ∧ ∀ n : ℕ, 1 ≤ n →
    ∃ k : ℤ, (C : ℚ) ^ n * s n = (k : ℚ)) ∧
  (∃ R : ℝ, 0 < R ∧ ∀ z : ℂ, ‖z‖ < R →
    Summable (fun n : ℕ => (s n : ℂ) * z ^ n))

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (a b : Fin (d + 1) → ℚ),
    (∀ i : Fin (d + 1), a i ≠ 0) →
    ∀ (initial : Fin d → ℚ) (s : ℕ → ℚ),
      (∀ i : Fin d, s (i : ℕ) = initial i) →
      (∀ n : ℕ, d ≤ n →
        (∑ k : Fin (d + 1), (a k * (n : ℚ) + b k) * s (n - (k : ℕ))) = 0) →
      let S := PowerSeries.mk s
      (matveeva41Algebraic S ↔ matveeva41RationalDiagonal S) ∧
        (matveeva41RationalDiagonal S ↔ matveeva41GloballyBounded s)
