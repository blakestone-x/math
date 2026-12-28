# Actual countable power-bias scale rigidity and law scaling in Lean

Author fresh separate-object build and independent importer: **PASS, 18 distinct checked theorem names (36 axiom reports), all exactly propext, Classical.choice, Quot.sound; zero warnings/errors/admissions**. Independent fresh replay passed on the same pinned dependencies, including a separately compiled module and standalone importer. Both logs are included. This is separate from the exact 44-theorem PowerBiasFinite module (finite positive-real mixture existence), which need not be imported.

## Exact checked theorem

Source mathematical question: Peköz–Röllin–Ross, arXiv:1607.03211v2, Questions 3.1 and 3.3. Audited proof note: Pekoz-Rollin-Ross-PolyaUrn-Questions31-33-Conjecture32-AllPowerBiasMixtures-Exact-Existence-ScaleUniqueness-QuantileTransport-EndpointNormalization-Correction-Review-20261229.md. This verification proves an alternative actual transport formulation, including countably many positive real exponents, rather than merely checking a scalar inequality.

The literal final `logDensity_scale_unique` takes countable index type, positive real coefficients a_i,b_i and exponents k_i, common summable weighted moments m_i. Its log laws are the **actual** Mathlib measures map q (Lebesgue restricted to (0,1)) and map r of that measure, where q,r are continuous inverse CDFs on (0,1), measurable globally. Their CDFs are **defined from the pushforward measures** as μ((−∞,y]) converted to real. Explicit hypotheses are positive differentiable densities at their quantiles with CDF derivative equal to density, log-density ODE g'(y)=w[1−Σ a_i exp(k_i y)]g(y), local summability/continuity of scores, integrability and equality of each weighted exponential moment under actual laws, and continuous extensions of the densities composed with quantiles to [0,1] with left endpoint zero. The right endpoint heights are **not assumed equal**: they are proved equal by full endpoint identity d=w(1−Σ m_i), allowing defective mass. The conclusion is ∃c>0, map(exp∘r) of the unit interval measure equals map(x↦c x) of map(exp∘q). This is equality of probability measures, not just a formal algebra statement.

The source-specific analytical hypotheses in this theorem are the explicit quantile and density facts established in Section 2 of the audited mathematical proof, including common active coefficient support and the ODE. Their automatic derivation from arbitrary original UL parameter sequences / power-bias fixed points remains prose, as does all infinite-support existence by weak limits. The theorem is the full scale uniqueness implication for these actual log-density and quantile hypotheses, not an unqualified kernel proof of every original source proposition. No claim of full inverse urn convergence or Conj 3.2 Lean verification. Finite support existence is separately verified in PowerBiasFinite.

## Proof mechanism

For A(t)=g_a(q(t)), B(t)=g_b(r(t)), the actual inverse CDF formula gives q'=1/A, r'=1/B, proved with Mathlib's inverse derivative theorem and density ODE chain rule. Hence A'=w(1−U), B'=w(1−V) with U,V the respective countable exponential scores. Score measurability and integrability follow by nonnegative series, finite summed moments and Tonelli; integrated score equals Σm_i. Integrate actual ODE on (0,1) using continuity up to endpoints, yielding exact endpoint identity.

Let D=r−q and bounded, increasing smooth test h=arctan D. For every active exponent, sign of b_i exp(k_i r)−a_i exp(k_i q) is sign of D−c_i where c_i=(log a_i−log b_i)/k_i. Its product with h−arctan c_i is nonnegative; identical moments subtract the constant. Each integral with h nonnegative. The sum commutes with integration via absolute norm domination by (m_i+m_i)π/2. The actual aggregate J=(V−U)h is integrable and has nonnegative integral. No assumption of integrability of unbounded D.

Define P=(B−A)h. Actual derivative is −wJ−(B−A)²/[AB(1+D²)], and P vanishes continuously at both endpoints because densities coincide there and h is bounded. Set F(t)=P(t)+w∫_0^t J. Mathlib fundamental theorem of calculus shows F' is minus the nonnegative square quotient on interior; antitone on [0,1], F(0)=0 and F(1)≥0. Thus F is identically 0, derivative vanishes, A=B on interior. Reciprocal derivatives imply D constant. Exponentiation and measure-map composition/congruence give the final scale-law equality. This bounded arctangent proof removes need to formalize clipping and improper integration of inverse derivatives, without changing the mathematical theorem.

## Reproduction

Store exact PASS file as PowerBiasUnique.lean, Check file as Check.lean, build file as build.sh. Then `LEAN_BIN=/path/to/pinned/lean POWERBIASUNIQUE_DEPS=/path/to/pinned/.lake/packages bash build.sh` uses a new mktemp object root, validates every dependency commit and builds the source to .olean and checks a standalone importer. Prebuilt Mathlib cache at the named pins required; no claim of public CI. Compiler Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, remaining 8 dependency commits embedded in wrapper. Author fresh object directory /tmp/power-bias-unique-build.yoBIZk; author combined log SHA256 251965f86bb0b698dc9867679342b7c61560702aa4a2fd723d8121b82dffcd5d. 18 axiom reports in module and same 18 in importer, all exact standard 3. No warnings/errors/admissions. Separate from 44 finite-existence package, no duplicated theorem count.

- PASS source 27574 bytes SHA256 36e460f6d2f41bca1f77a65c63ad38427069d8eb77b3713973ce7a38bcb1602f
- Check 1696 bytes SHA256 0a8a0e607f0052a49bfc6bb8c82f70099639770e89577879463baa511f296293
- build 1648 bytes SHA256 a43980d3cdb394fbc94607403d2642d1fe080816b2bc3abb9d15bff9ba9b9f85

No public edits, no external priority/acceptance claim.

## Independent replay receipt

Exact source SHA-256 `36e460f6d2f41bca1f77a65c63ad38427069d8eb77b3713973ce7a38bcb1602f`; Check SHA `0a8a0e607f0052a49bfc6bb8c82f70099639770e89577879463baa511f296293`. Fresh module and standalone importer each returned exit zero, 18 standard-only axioms reports each (36 total), no warnings/errors/admissions. [Module log](PowerBiasUnique.log), [importer log](Check.log). Exact statement is a conditional scale-uniqueness implication for actual log-density, quantile, moment and inverse-CDF hypotheses. Countable existence and automatic realization from arbitrary original fixed points are not fully formalized.
