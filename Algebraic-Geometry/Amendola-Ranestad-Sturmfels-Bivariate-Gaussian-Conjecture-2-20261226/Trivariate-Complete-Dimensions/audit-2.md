# Independent cold mathematical/source audit: complete trivariate Gaussian moment secants

26 December 2026. Exact source 12139 UTF-8 bytes SHA256 0baadc2479eb5150ee00852a55f23e3537c421a89fbf3a2b83a8796b7ea0b4e1, Amendola-Ranestad-Sturmfels-Trivariate-Gaussian-Moment-Secants-Complete-All-Degree-All-Components-Only-Known-Cubic-Defect-Review-20261226.md. Exact standalone certificate 2756 bytes SHA256 030ca3b971d07ba34165dff6502992621b123615908194044119b3e8c49be164. Both read in full. Distinct trivariate proof, not a second review of my bivariate source. Verdict: mathematical/source PASS, provisional prior gate. No first-priority or external acceptance claim.

## Independent proof reconstruction

For n=3 the number of Gaussian parameters is 3 means+6 covariance entries=9; with cone weight one obtains ten coordinate directions. The source ARS arXiv:1612.01129 Eq.(1) uses expected dimension min(N, k n(n+3)/2+k-1), N=binom(n+d,d)-1. The moment MGF and its polynomial derivatives give exactly the displayed ten Jacobian rows at weight one. In particular only diagonal covariance derivatives have the factor 1/2; mixed derivative coefficients are full alpha_i alpha_j. At Sigma=0 these are evaluation and all order≤2 jets of a polynomial at each component mean; the factorial basis conventions affect only nonzero row factors. Degree≤d polynomial homogenizes to a degree-d form in four variables; vanishing order≥3 at generic affine means is exactly the triple-fat-point ideal condition in P³, since the affine chart is dense open. Triple length binom(5,3)=10.

I directly opened Ballico–Brambilla–Caruso–Sala arXiv:1103.5317 Theorem 1 p.2: every general union of 5-,4-,3-,2-points in P³ has good postulation in degree d≥11 over characteristic zero, with arbitrary nonnegative multiplicities counts; setting only the triple count nonzero is valid. The source's Remark14 discusses the stronger d≥9 threshold for multiplicities≤4, but the audited proof deliberately does not depend on that. Good postulation gives exactly max(0,B_d-10k) ideal dimension, B_d=binom(d+3,3); rank is min(B_d,10k). One nonzero maximal minor at covariance zero is a nonzero polynomial globally, so generic Gaussian rank has this lower bound and dimension count gives upper. Positive-real-definite covariance and positive weights have nonempty Euclidean-open domains, Zariski dense in complex parameter spaces; no need to realize zero covariance as an actual Gaussian distribution. A cone image closure equals affine cone over the projective secants by taking arbitrary linear combinations, and normalized weights sum=1 yield the dimension minus one on the m_0≠0 chart. Characteristic-zero generic differential rank equals image dimension. For d=0,1 ambient dimensions 0,3 follow from freely variable means; for d=2 dimension9 and full ambient follow by mean/covariance reconstruction (a positive definite open chart suffices).

For fixed d≥4, maximal independent 10 floor(B_d/10) rows imply the same at every smaller k by restriction (the matrix is component blocks); maximal independent B_d columns at ceil(B_d/10) imply full rank for every larger k by adding rows. Thus the 12 d=4..10 table entries indeed cover all counts; floor/ceil coincide only d=7 and 9. For d=3 B_d=20. ARS Theorem13 and Example14 directly give trivariate two-component projective dimension 17, defect 2. Its exact cubic upper bound is prior, not inferred from a deficient witness. k=1 dimension9, k≥3 full ambient by finite witness. This cubic classification is already known as recorded, including newer Graham general cubic result. Combining gives only the known d3,k2 trivariate defect.

Normalized parameter-space dimension10k-1 and generic image dimension give the stated generic fiber dimension; zero-dimensional fibers finite in finite type. No uniqueness or rational identification is implied. Checked all small d and k monotonic boundary cases.

## Actual checker replay plus independent reconstruction

Executed exact 2756-byte JS source in V8: all 14 cases returned PASS, including products. Reviewed integer safety, prime trial division, 32-bit BigInt generator, SPD dominance (min diagonal25 vs sum off≤20), recurrence and modular inverse. Integer covariance derivatives are exact even on the diagonal because alpha(alpha-1) is even.

A separately written implementation did not use the source's moment recurrence. It formed the truncated MGF as product of nine separate exponentials, three linear mean terms, three pure quadratic diag/2 terms, and three mixed covariance terms. Each factor exp(b t^e) was multiplied via exact coefficient convolution b^r/r! mod1009 to total degree10, then coefficient multiplied by alpha! for actual moments. The independent unsigned generator used Math.imul modulo2^32, modular inverses were computed by trial rather than source exponentiation, and the independent finite-field rank eliminated in the same prescribed lex column order. It reproduced every pair (rank,pivot product) exactly:

    (3,2)=(18,468); (3,3)=(20,808)
    (4,3)=(30,772); (4,4)=(35,873)
    (5,5)=(50,370); (5,6)=(56,408)
    (6,8)=(80,39); (6,9)=(84,684)
    (7,12)=(120,568)
    (8,16)=(160,927); (8,17)=(165,748)
    (9,22)=(220,546)
    (10,28)=(280,496); (10,29)=(286,137).

These finite certifications establish lower ranks over C at integer SPD parameters and universal upper ranks by matrix size; products are not incorrectly asserted as determinants of a preselected leading square matrix. For the defective cubic upper bound see credited ARS.

## Prior and source scope

Direct searches of trivariate unrestricted Gaussian moment secant dimension, triple-fat-point method, and indexed specialty archives found ARS original, Blomenhofer/Blomenhofer–Casarotti high-dimensional/identifiability results, and Graham Dec2026 cubic and quartic works already credited. Graham Hexagon 2612.00437v1 primary abstract explicitly scopes general quartic result n≥944 and separate n≥8 diagonal: no all-degree trivariate assertion. Graham 2612.00466v1 already exactly resolves cubic Conj18; this note does not claim it. Homoscedastic Gaussian Moment Identifiability (Agostini–Améndola–Ranestad, 2020) is a different common covariance restriction. No exact all-degree trivariate precedence surfaced in the available search; this is not exhaustive. Classical interpolation input is entirely prior and relied upon as a theorem, not newly proved/audited in full. Distinct complete low-dimensional trivariate companion, no general higher-dimensional result and no first solver label. PASS for internal math/source exact artifact; publication remains parent responsibility under applicable safeguards.
