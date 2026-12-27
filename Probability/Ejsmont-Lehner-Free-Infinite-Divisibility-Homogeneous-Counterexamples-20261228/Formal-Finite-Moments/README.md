# Lean finite first-block moment and negative-fourth-cumulant certificate

Author build and separate root replay succeeded with Lean 4.30.0-rc1 and pinned Mathlib dependencies; 38 distinct audited declarations use only standard axioms. The check covers finite first-block decomposition, finite integer recurrence, the cubic and quartic moments, and fourth cumulants −5888 and −7592800. All computations use ordinary kernel `decide`, not native_decide. The free-probability identification, odd-cumulant cancellation, FID criterion and degree extension remain independently audited prose, not formally verified in this component.

[Module](FreeCumulantCert.lean) · [checker](Check.lean) · [build](build.sh) · [replay receipt](replay.log). Instructions: run `bash build.sh` with compatible Lean and the pinned built packages, either in `.lake/packages` or via `FREE_CUMULANT_CERT_DEPS`.
