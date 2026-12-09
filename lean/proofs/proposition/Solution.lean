-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.MomentMinors.Result

open D5.S3.Analytic.MomentMinors

theorem wishpool_solution : wishpool_target_prop := by
  intro I hI μ hμ
  have admissible : Defs.Admissible μ I :=
    ⟨hμ.probability, hμ.positive, hμ.integrable_id, hμ.integrable_rpow,
      hμ.integrable_log, hμ.integrable_mul_log⟩
  have result : Defs.claim1 ∧ Defs.claim2 := Result.result
  constructor
  · simpa only [simicMomentPhi, Defs.phi, simicMomentXi, Defs.xi,
      simicMomentLambda, Defs.lam, simicMomentMean, Defs.mean] using
      result.1 I hI μ admissible
  · simpa only [simicMomentTheta, Defs.theta, simicMomentSigma, Defs.sigma,
      simicMomentXi, Defs.xi, simicMomentLambda, Defs.lam,
      simicMomentMean, Defs.mean] using result.2 I hI μ admissible
