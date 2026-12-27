# Large inward advection on an interval: arbitrary potentials, exact curvature layers, and a minimal-regularity obstruction

Independent candidate for review, 2026-12-27. Mathematical singular-perturbation result; no physical or experimental claims.

## 1. Primary source, exact questions, scope and priority

S. Cano-Casanova, J. López-Gómez, M. Molina-Meyer, "Limiting behavior of principal eigenvalues and eigenfunctions for a class of elliptic operators with degenerate large advection", arXiv:2508.16108v2 (https://arxiv.org/pdf/2508.16108), final Mathematics and Computers in Simulation 248 (October 2026), 84–107, DOI https://doi.org/10.1016/j.matcom.2026.03.025. The full open-access published text at https://www.sciencedirect.com/science/article/pii/S0378475426001163 was checked directly, especially section 1 equations (1.1), (1.2), (1.4), (1.9), (1.10), Fig. 5 and section 2 Lemma 2.2. The final text is important: unlike a brief preprint passage, it explicitly recognizes nonzero endpoint curvatures and possible boundary layers, and suggests interior curvature vanishing for the power drift (1.4). It still explicitly leaves the curvature asymptotics open and says that the arbitrary-continuous-potential limit (1.10), at the unique drift maximum, was not proved beyond the four monotonicity/unimodality alternatives Hc. We are answering that question and the layer asymptotic, not claiming an error in the final published endpoint observation.

Source problem on I=[-1,1]:
    -φ_s''-2s m'(x)φ_s'+c(x)φ_s=λ_s φ_s,
    φ_s'(±1)=0, φ_s>0, max φ_s=1.
Assumption Hm: m∈C¹, unique global maximum x0 in the interior, sign m'≥0 left and m'≤0 right, finitely many interior critical points. The source also writes max m=||m||∞; additive constants in m do not affect the equation. c is continuous real. Source Theorem 1.1 proves φ_s→1 and φ_s'→0 uniformly under Hm, credited. Source Theorem 1.2 imposes Hc on c for λ_s→c(x0). Previous Chen–Lou (2008) and Peng–Zhou (2018) prove the eigenvalue limit under stronger drift assumptions, including C² in the one-dimensional degenerate result, explicitly credited by the source. The identity below is an elementary direct consequence of the source's own Lemma 2.2. No priority claim for the smooth eigenvalue result, integrating factor, or standard Laplace boundary-layer method as such.

Current live default-branch searches in blakestone-x/math at indexed 00fe9ac70049aade8537f7e920ce6d204a050ff7 found zero matches for exact source ID 2508.16108 and Cano-Casanova; generic degenerate large advection hits unrelated KPP and mixing work. Current conventional title/author/ID, boundary curvature and indexed aiXiv/WRS/LeftToSolve/AIProofWatch searches found only source and related works, not matching results. Direct specialist catalog completeness not established; novelty provisional, no absolute first claim. In the final published source the first and second derivative questions are distinct, as emphasized below.

## 2. Full eigenvalue limit under an even weaker monotonicity assumption

The following elementary result removes Hc entirely and only requires m∈C¹ strictly increasing on [-1,x0] and strictly decreasing on [x0,1], not finitely many critical points.

Put f_s(x)=(c(x)-λ_s)φ_s(x). The positive principal eigenfunction exists (regular one-dimensional Sturm-Liouville with positive weight W_s=e^{2sm}), is C², and λ_s lies between min and max c. The latter follows by integrating the positive eigenfunction against W_s, or the maximum principle. Direct divergence identity is
    (W_s φ_s')'=W_s f_s.
Both Neumann conditions give
    λ_s= ∫_I c φ_s W_s / ∫_I φ_s W_s.                       (A)
On the left and right, respectively,
    φ_s'(x)= ∫_{-1}^x f_s(t)e^{-2s(m(x)-m(t))}dt,             (B-)
    φ_s'(x)=-∫_x^1 f_s(t)e^{-2s(m(x)-m(t))}dt.              (B+)
These are also source Lemma 2.2. They imply the source's Theorem 1.1 without its finite-critical-points proviso: fix δ>0, bound the part |x−t|<δ by 2||c||∞ δ, and the other part by 4||c||∞exp(−2s gδ), where gδ>0 is the minimum of m(x)−m(t) on the compact set of separated ordered points on either monotone branch. Strict monotonicity makes this minimum positive whenever the set is nonempty. Therefore sup|φ_s'|→0 and max normalization gives φ_s→1. Hm implies strict monotonicity, since otherwise a constant interval would contain infinitely many critical points.

Normalized W_s dx concentrates on x0 by the unique maximum and the elementary fixed-neighborhood exponential comparison. Equation (A), with φ_s→1 uniformly, then proves for EVERY continuous c
    λ_s→c(x0), φ_s''(x0)→0.                                   (C)
No derivative of c or second derivative of m is needed; the latter limit follows directly from the equation at m'(x0)=0. The weak weighted variational form ∫ W_s (u'v'+cuv) is also valid for C¹ drift, with ordinary Neumann boundary. The source's unweighted Schrödinger conjugation uses m'', but that does not preclude this direct divergence formulation.

For every zero q of m', including endpoints if they are zeros, the exact pointwise limit of φ_s'' is c(q)−c(x0). At endpoints this remains true without m'=0 by Neumann. At each noncritical interior x the pointwise limit is zero: on the appropriate monotone branch, the kernel in (B) multiplied by 2s|m'(x)| is an approximate identity at x, of total mass tending 1. Explicitly, split out an arbitrarily small fixed one-sided neighborhood where the drift derivative stays positive and close to its value at x; the remote part is exponentially small, then compare the local kernel to two exponentials with slopes arbitrarily close to |m'(x)|. The equation φ_s''=f_s−2sm'φ_s' then cancels f_s. The same argument is uniform on compact interior sets away from zeros of m'. Thus all pointwise curvature limits under Hm are classified. Pointwise convergence does not entail uniform convergence near the maximum, section 5.

## 3. Complete leading uniform curvature profile for concave inward drift

Suppose m∈C¹(I) is concave with unique maximum x0∈(-1,1). Its derivative is nonincreasing, positive strictly to the left, negative strictly to the right. Endpoint slopes b_-=m'(-1)>0, b_+=-m'(1)>0. This includes every power m=1−x^{2ν}, ν≥1, and allows infinitely flat maxima. For every continuous c,
    sup_{x∈I}|φ_s''(x)−A_-e^{-2s b_-(x+1)}−A_+e^{-2s b_+(1-x)}|→0,       (D)
where A_-=c(-1)−c(x0), A_+=c(1)−c(x0).

In particular φ_s''→0 locally uniformly in (-1,1), in every finite L^p(I), and uniformly on I iff c(-1)=c(x0)=c(1). The exact limiting sup norm is max(|A_-|,|A_+|). This is a uniform value approximation, not a relative error or a rescaled Lp boundary-layer norm claim: for slowly varying c or highly degenerate m there may be smaller but wider central corrections.

Proof: orient either branch by r measured inward from its endpoint, with r∈[0,L], r=L at x0. Define M(r)=m(x(r)), b=M'≥0, F_s(r)=f_s(x(r)), U_s(r)=φ_s(x(r)); U_s''=φ_s'', and
    U_s''=F_s(r)−2s b(r)∫_0^r F_s(t)e^{-2s∫_t^r b(v)dv}dt.          (E)
F_s→F=c(x(r))−c(x0) uniformly; F(L)=0. Since b is nonincreasing, the kernel mass
    D_s(r)=2s b(r)∫_0^r e^{-2s∫_t^r b}dt≤1
by comparing b(v)≥b(r). At b(r)=0 the mass is zero. For r near L, split at L−2η, when r≥L−η. The older contribution is bounded by C s exp(−2s(M(L−η)−M(L−2η)))→0; the recent contribution at most sup_{[L−2η,L]}|F_s|, which tends small uniformly as η↓0. Thus curvature is uniformly small near maximum.

On [0,L−η], b bounded away from zero. Change variable u=2s(M(r)−M(t)); kernel term becomes
    ∫_0^{2s(M(r)−M(0))} [b(r)/b(t)] F_s(t) e^{-u}du.
For bounded u, t near r uniformly, so ratio→1 and F_s(t)−F_s(r)→0 uniformly. Remainder u>K dominated by C e^{-K}; therefore uniformly in this region,
    U_s''(r)=F(r)e^{-2s(M(r)−M(0))}+o(1).
This expression differs uniformly from F(0)e^{-2s b(0)r} by o(1): if 2sr bounded, use continuity and M(r)−M(0)=b(0)r+o(r); if 2sr diverges, both exponentials uniformly small by slope lower bound. Combine the center and endpoint regions, and note the opposite endpoint layer vanishes on each branch. This proves (D), including the specific source power drifts and arbitrary continuous potentials. Endpoint amplitudes, already observed by the source, are not claimed new; the global uniform profile and exact norm classification are the new assertions.

## 4. All finite-order stagnation layers, including nonconcave monotonic drifts

For additional breadth, the uniform classification extends to every Hm drift whose one-sided branch derivative has finite-order behavior at each zero. Again use inward coordinate r and b=M' on [0,L]. Assume there are finitely many zeros and b>0 elsewhere. At each zero q in the interior suppose, for some p>0 and B_-,B_+>0,
    b(q+h)/( |h|^p )→B_sign(h) as h→0 on either side.
At q=0 or L the analogous one-sided law suffices. At q=0 with b(0)>0 use p=0, B_+=b(0). At an interior zero the same p on both sides is an assumption, not a consequence of Hm. The maximum endpoint L has b(L)=0, but the two inward branches may have different p there.

Define a=s^{-1/(p+1)}, B(y)=B_sign(y)|y|^p, and
    H_q(y)=1−2 B(y)∫_{ell}^y exp(−2∫_z^y B(v)dv) dz,
with ell=−∞ for interior zero (and for L, where only y≤0 is used), and ell=0 for q=0 (only y≥0). At y=0 and p>0 set B(0)=0, H_q(0)=1. For p=0 endpoint H_0(y)=exp(−2B_+ y).

Then for every continuous c, on each branch,
    U_s''(r)=Σ_q F(q) H_q((r−q)s^{1/(p_q+1)})+o(1) uniformly r∈[0,L],    (F)
where the sum includes the starting endpoint and all interior zeros; the maximum endpoint's contribution is zero since F(L)=0. Profiles (F) are supported only in their indicated one-sided ranges where needed. In particular noncritical points and critical points whose c equals c(x0) have no nonzero leading curvature layer; these exact formulas cover stationary inflections and finite-order zero endpoint slopes. Any interior zero with F(q)≠0 necessarily has a shrinking nonzero layer, not necessarily single signed throughout.

We give the uniform-kernel proof to avoid relying on formal matching. Set K_s(r)=2s b(r)∫_0^r exp(−2s∫_t^r b)dt. On finite-order neighborhoods b(q+h) is bounded above and below by positive constants times |h|^p. For r=q+a y with y in a fixed compact, a=s^−1/(p+1), rescale t=q+a z. The rescaled coefficient s a b(q+a y)=a^−p b(q+a y) converges uniformly to B(y), including y=0. Exponent integrals converge uniformly on compact z,y. For z→−∞ on the neighborhood use a dominating integrable C exp(−c|z|^{p+1}); outside the neighborhood use fixed positive M gap, which makes any polynomial factor in s negligible. The lower rescaled boundary tends ell. Thus K_s(r) converges to 1−H_q(y), uniformly on compact y; replacing F_s(t) by F(q) is justified by the same bounds and uniform F_s→F. At q=L use only y≤0 and F(q)=0.

We also need the intermediate region r→q but |r−q|/a→∞, and the analogous large-y profile tail. Set d=|r−q|>0, J=s d^{p+1}→∞. Fix 0<η<1/4. On t∈[r−η d,r], the ratio b(t)/b(r) is within bounds tending to 1 as η↓0, because both lie on the same side of q and the finite-order asymptotics hold uniformly in a sufficiently small neighborhood. The kernel restricted here has mass bounded between reciprocal slope ratios times (1−exp(−cηJ)), and constant F_s(r) may replace F_s(t) with uniform o(1). Its mass therefore tends 1 after η↓0. For earlier t in the fixed critical neighborhood, the exponential includes at least cηJ over the last η d segment. If r<q, for earlier t in the neighborhood b(t)≥c d^p; hence after factoring exp(−cηJ), integration contributes at most C/(s d^p) and multiplied kernel mass O(exp(−cηJ)). If r>q, split earlier integration into t∈[q−d,r−η d] of length O(d), and t<q−d within neighborhood. On the latter b(t)≥c d^p and again exponential integration bounds by C/(s d^p). The total remote kernel mass O((1+J)e^{-cηJ})→0. For q=0 omit nonexistent t<0. Earlier times outside the fixed neighborhood have a fixed positive M gap for r→q and vanish exponentially even after multiplying by s. This proves K_s→1 in the intermediate region and U_s''→0 there. Exactly the same argument with b=B on the profile line and s=1, d=|y|→∞ proves H_q(y)→0 along all allowed tails. For noncritical points away from endpoint the local positive slope approximate identity proves U_s''→0 as in section 2. For endpoints of nonzero b, the same reasoning with p=0 applies. Every possible sequence r_s has a subsequence tending to a noncritical point, or to a listed special point with scaled y bounded or unbounded. The above bounds prove uniform convergence in (F) by this subsequence criterion. At maximum L with g=0 all sequences yield zero. No rate of approach of b to its leading power is required.

## 5. Failure of locally uniform curvature in the full C¹ source class

A stronger universal local uniform assertion is false even when the maximum is the sole critical point and c is smooth. In fact sup curvature on any neighborhood of maximum can diverge along a sequence of advection strengths. This is not a counterexample to the final source's more restricted power-drift numerical expectation; it delimits extensions beyond the power/finite-order/concave classes.

Let r_j=2^{-j-4}, j≥1. Choose a nonnegative smooth bump ψ supported in (-1,1), ψ≤1, ψ(0)=1. On [0,1] set
    b(r)=r⁴+Σ_{j≥1} r_j ψ((r−r_j)/r_j⁸), b(0)=0.
The bump supports are disjoint; b continuous even at 0 as their heights tend to zero; b>0 for r>0 and smooth away from 0. Set
    m(x)=1−∫_0^{|x|} b(r)dr, c(x)=x².
Then m∈C¹, strictly increasing left/decreasing right with the only critical point 0. m positive and max m=||m||∞=1. Write D(r)=1−m(r). Uniformly for r∈[0,1],
    r⁵/5≤D(r)≤Cr⁵.
Indeed baseline integral is r⁵/5. Any bump with support meeting [0,r] has r_j≤2r; its area ≤2r_j⁹, and summing geometric r_j⁹ gives O(r⁹). Positivity of m follows also from the actual tiny sum of bump areas plus baseline integral ≤1/5+∑2r_j⁹<1.

For s large use (A), φ_s→1 and φ_s≤1 to obtain
    0≤λ_s≤C ∫_0^1 r²e^{-2s D(r)}dr / ∫_0^1 e^{-2s D(r)}dr
        ≤C s^{-2/5}.
Numerator ≤C s^{-3/5} by exact scaling with lower D bound; denominator ≥c s^-1/5 by integrating 0≤r≤s^-1/5 with upper D bound.

Now s_j=r_j^-6, x_j=−r_j. Then λ_{s_j}=O(r_j^{12/5})=o(r_j²), φ_{s_j}≥1/2 for sufficiently large j. Thus f_{s_j}(t)=(t²−λ_{s_j})φ_{s_j}(t)≥r_j²/4 for all t≤x_j. Over t∈[x_j−r_j²,x_j], m(x_j)−m(t) is the integral of b over the corresponding radial interval [r_j,|t|]. This interval meets only the jth bump for large j, with area≤2r_j⁹. Baseline contribution ≤16r_j⁶. Hence the exponential in (B-) is uniformly bounded below by a fixed positive constant on this interval. All other terms in the left integral are nonnegative. Consequently φ_{s_j}'(x_j)≥c_* r_j⁴. But m'(x_j)=b(r_j)≥r_j and
    φ_{s_j}''(x_j)
      =(r_j²−λ_{s_j})φ_{s_j}(x_j)−2s_j m'(x_j)φ_{s_j}'(x_j)
      ≤r_j²−2c_*/r_j →−∞.
The drift satisfies literal (Hm), c smooth, and all interior pointwise curvature limits are zero by section 2. Thus neither uniform nor local uniform curvature convergence follows from Hm plus unique critical point. The finite-order or concavity conditions in sections 3–4 prevent this rapid derivative-spike mechanism. No claim is made about all finite Lp norms in arbitrary Hm.

## 6. Source conclusion and release scope

The exact published arbitrary continuous c eigenvalue/central curvature question is resolved by (A) using the source-known uniform eigenfunction theorem (here reproved more directly under strict monotonicity). The published sharper curvature-layer question for power m=1−x^{2ν} is resolved with the stronger uniform formula (D). General finite-order stationary inflections and endpoint layers obey (F). The C¹ spike example shows a real limit to full-Hm uniform claims, even with only one critical point. These are theoretical interval PDE results, not multidimensional spectral geometry, time-dependent drift, physical device performance, or empirical validation. Prior source smooth eigenvalue results, integrating factor and observed boundary amplitudes credited. No publication, external contact, or priority claim; independent mathematical/source audits needed.
