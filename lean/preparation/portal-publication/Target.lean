import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open MeasureTheory

/-- The first moment of a real probability law. -/
noncomputable def simicMomentMean (μ : Measure ℝ) : ℝ := ∫ x, x ∂μ

/-- The standing assumption that moments exist at every parameter of the interval `I`.
Logarithmic moments are required at the two limiting parameters. -/
structure SimicMomentAdmissible (μ : Measure ℝ) (I : Set ℝ) : Prop where
  probability : IsProbabilityMeasure μ
  positive : ∀ᵐ x ∂μ, 0 < x
  integrable_id : Integrable id μ
  integrable_rpow : ∀ s ∈ I, Integrable (fun x : ℝ => x ^ s) μ
  integrable_log : 0 ∈ I → Integrable Real.log μ
  integrable_mul_log : 1 ∈ I → Integrable (fun x : ℝ => x * Real.log x) μ

/-- The normalized moment gap, including its two logarithmic limits. -/
noncomputable def simicMomentLambda (μ : Measure ℝ) (s : ℝ) : ℝ :=
  if s = 0 then Real.log (simicMomentMean μ) - ∫ x, Real.log x ∂μ
  else if s = 1 then (∫ x, x * Real.log x ∂μ) - simicMomentMean μ * Real.log (simicMomentMean μ)
  else ((∫ x, x ^ s ∂μ) - simicMomentMean μ ^ s) / (s * (s - 1))

/-- The second minor of the midpoint moment kernel. -/
noncomputable def simicMomentXi (μ : Measure ℝ) (s t : ℝ) : ℝ :=
  simicMomentLambda μ s * simicMomentLambda μ t - simicMomentLambda μ ((s + t) / 2) ^ 2

/-- The iterated second minor on two parameter pairs. -/
noncomputable def simicMomentPhi (μ : Measure ℝ) (s t u v : ℝ) : ℝ :=
  simicMomentXi μ s t * simicMomentXi μ u v -
    (simicMomentXi μ ((s + u) / 2) ((t + v) / 2) -
      simicMomentXi μ ((s + v) / 2) ((t + u) / 2)) ^ 2

/-- The second minor restricted to pairs of a common displacement. -/
noncomputable def simicMomentSigma (μ : Measure ℝ) (a x : ℝ) : ℝ := simicMomentXi μ x (x + a)

/-- The second minor of the displaced midpoint kernel. -/
noncomputable def simicMomentTheta (μ : Measure ℝ) (a x y : ℝ) : ℝ :=
  simicMomentSigma μ a x * simicMomentSigma μ a y - simicMomentSigma μ a ((x + y) / 2) ^ 2

/-- Simić’s Conjectures 1 and 2 in arXiv:1509.08519v2, §2. -/
def wishpool_target_prop : Prop :=
  ∀ (I : Set ℝ), I.OrdConnected → ∀ (μ : Measure ℝ), SimicMomentAdmissible μ I →
    (∀ (r₁ s₁ u₁ v₁ r₂ s₂ u₂ v₂ : ℝ),
      r₁ ∈ I → s₁ ∈ I → u₁ ∈ I → v₁ ∈ I →
      r₂ ∈ I → s₂ ∈ I → u₂ ∈ I → v₂ ∈ I →
      simicMomentPhi μ r₁ s₁ u₁ v₁ * simicMomentPhi μ r₂ s₂ u₂ v₂ ≥
        ((simicMomentXi μ ((r₁ + r₂) / 2) ((s₁ + s₂) / 2) -
            simicMomentXi μ ((r₁ + s₂) / 2) ((s₁ + r₂) / 2)) *
          (simicMomentXi μ ((u₁ + u₂) / 2) ((v₁ + v₂) / 2) -
            simicMomentXi μ ((u₁ + v₂) / 2) ((v₁ + u₂) / 2)) -
          (simicMomentXi μ ((r₁ + u₂) / 2) ((s₁ + v₂) / 2) -
            simicMomentXi μ ((r₁ + v₂) / 2) ((s₁ + u₂) / 2)) *
          (simicMomentXi μ ((u₁ + r₂) / 2) ((v₁ + s₂) / 2) -
            simicMomentXi μ ((u₁ + s₂) / 2) ((v₁ + r₂) / 2))) ^ 2) ∧
    (∀ (a x y z v : ℝ),
      x ∈ I → x + a ∈ I → y ∈ I → y + a ∈ I →
      z ∈ I → z + a ∈ I → v ∈ I → v + a ∈ I →
      simicMomentTheta μ a x y * simicMomentTheta μ a z v ≥
        (simicMomentTheta μ a ((x + z) / 2) ((y + v) / 2) -
          simicMomentTheta μ a ((x + v) / 2) ((y + z) / 2)) ^ 2)
