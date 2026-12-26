# Elementary barrier family for the critical singular p-parabolic cusp, every dimension and every 1<p<2

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `03afd1259017a0b40cdd58674462369c5ee206f360335ee015cd7d843d8f21d5`. No external review or settled priority.
Internally audited proof, 26 December 2026. Primary A. Björn, J. Björn, U. Gianazza, *The Petrovskiĭ criterion and barriers for degenerate and singular p-parabolic equations*, arXiv1509.02279v2, Theorem1.1(c) and following paragraph: for the critical cusp |x|<K(-t)^{1/p}, 1<p<2, the authors explicitly leave regularity undecided. They have the result for q>1/p and irregularity q<1/p, and Proposition 1.2 discusses a traditional barrier at q<1/p irregular points, not the critical case. Their exact barrier criterion Definition3.2 and Theorem3.3 (citing Björn–Björn–Gianazza–Parviainen arXiv1310.6845 Theorem3.3) is applicable for every p>1 and n≥1. Importantly, late direct prior B. Avelin and M. Parviainen, *Wiener's criterion and resolutivity for the p-parabolic equation*, arXiv2610.26466v1, Prop8.4, October 2026, ALREADY proves critical regularity for n≥2, 2n/(n+1)<p<2, via intrinsic Wiener capacity theory. They explicitly restrict criterion to supercritical p and n≥2. This result below is a simple constructive alternative in that known scope, and covers remaining 1<p≤2n/(n+1), n≥2, as well as n=1 without dimensional restriction. No first claim for their range. Conventional source/author/endpoint searches yielded no prior explicit all-p family of this form; specialist priority provisional. Distinct 2026 soda-can domain work studies the opposite spatial geometry outside a shrinking ball. No external review or accepted proof claim.

## Theorem
For every n≥1, 1<p<2, and K>0, the origin is a regular boundary point (in the exact upper/lower Perron sense of the cited paper) for the domain
 Θ={ (x,t): −1<t<0, |x|<K(-t)^(1/p)}.
More generally, any bounded open domain with origin on boundary that is locally contained in such a backward cusp is regular at the origin, by the known restriction/locality propositions. Combining prior Theorem1.1(c), power-law backward cusps |x|<K(-t)^q are regular iff q≥1/p for all 1<p<2, all dimensions. The new proof itself is the critical endpoint, not a new proof of earlier irregularity results.

## Explicit barrier family
Write τ=−t∈(0,1), h=p/(p−1)>2. Pick κ>0 sufficiently small such that
 κ h K^h/p ≤ (n/4)(κ h)^(p−1).
This is possible since p−1<1, or explicitly κ h≤[np/(4K^h)]^(1/(2−p)). Set c=(n/4)(κ h)^(p−1)>0. For integers M≥max(1,2κK^h), define
 w_M(x,t)=τ^(c/M)[M−κ |x|^h τ^(−h/p)].
On Θ, |x|^h τ^-h/p≤K^h, so
 (M/2)τ^(c/M)≤w_M≤Mτ^(c/M).
Thus positive and continuous and tends uniformly to zero as (x,t)→origin for every fixed M.

We verify directly a weak supersolution for the actual unnormalized evolutionary p-Laplacian (not normalized p-flow):
 w_t−div(|∇w|^(p−2)∇w)≥0.
Let z=|x|^h τ^-h/p. Its time derivative is (h/p) z/τ. Therefore
 (w_M)_t = τ^(c/M−1)[−(c/M)(M−κz)−κ(h/p)z]
 ≥ −τ^(c/M−1)[c+κ h K^h/p].
For the spatial gradient write D=κ τ^(c/M−h/p)>0, w_M=M τ^(c/M)−D|x|^h. Since (h−1)(p−1)=1,
 |∇w_M|^(p−2)∇w_M=−(Dh)^(p−1)x
as an exact continuous vector field, with value zero at x=0. In particular its divergence is the classical continuous −n(Dh)^(p−1), despite the apparent singularity of the formula at gradient zero. As h(p−1)/p=1,
 −Δ_p w_M=n(κ h)^(p−1) τ^(c(p−1)/M−1)
 ≥n(κ h)^(p−1) τ^(c/M−1),
because τ<1 and p−1<1. Our constants imply
 (w_M)_t−Δ_p w_M
 ≥ τ^(c/M−1)[n(κ h)^(p−1)−c−κ h K^h/p]
 ≥ (n/2)(κ h)^(p−1)τ^(c/M−1)>0.
All derivatives locally bounded on Θ and the flux explicit affine in x. Thus integration against compactly supported nonnegative tests gives the weak supersolution inequality; there is no omitted singular point or boundary distribution at x=0. The function is continuous and finite, and the standard comparison for continuous weak supersolutions, as stated for all p>1 in arXiv1310.6845, gives p-superparabolicity. No need to invoke supercritical Harnack estimates or arbitrary weak-solution boundedness.

For each integer j≥1, on the closure of Θ outside Euclidean distance 1/j from (0,0), τ is uniformly bounded below by δ_j>0, since |x|≤K τ^(1/p) and τ=0 in closure implies x=0. Hence
 inf w_M ≥(M/2)δ_j^(c/M)→∞ as M→∞
on this compact relative boundary set. Each w_M extends continuously to all boundary points, with value 0 at tip. This verifies conditions (a),(b),(c) of Definition3.2 and yields a barrier family, not merely a single traditional barrier. Theorem3.3 gives regularity. In fact this is a strong barrier family: for M≥max(c,2κK^h) the lower bound ≥Mτ/2, so common d(x,t)=−t is continuous on closure and zero only at tip, and w_M≥j d for M≥2j. This verifies (d),(e) too.

By locality and restriction (Propositions3.4–3.5) any domain locally contained in this cusp inherits regularity. For q>1/p, τ^q≤τ^(1/p) on τ∈(0,1), so the same barrier also gives the known regularity in wider parameter range. For q<1/p prior theorem supplies irregularity. This completes the original historical classification for every n,p in the singular range, with the 2026 supercritical partial resolution explicitly credited. No claim for p≥2 or non-power logarithmically wider cusps.
