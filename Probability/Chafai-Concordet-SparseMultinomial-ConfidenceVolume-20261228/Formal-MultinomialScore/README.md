# Actual finite score, likelihood cutoff and Gamma tilt in Lean

Independent root replay: Lean 4.30.0-rc1, fresh build, exit 0, 37 declarations both proof module and standalone importer, 74 standard-only axiom reports. Source SHA256 19e4e947391d32321e20255bcd019301cb1340b2dcafd54ba40de7429f74f0ab. Use `bash build.sh` with LEAN_BIN and MULTINOMIAL_SCORE_DEPS. Public clean-checkout CI not yet verified.

Finite actual multinomial likelihood and score order under normalized exponential weights including finite maximum cutoff and ties; factorial inequalities, selected-label entropy cancellation, split score lower; one-dimensional Gamma integral, finite product normalization and tilt, size-biased multiplicity profile exact moment-generating function and t=1 unit normalization. These are mathematical components of the stochastic confidence-volume theorem, not a Lean proof of stochastic cutoff concentration, Dirichlet identification or asymptotic volume law.
