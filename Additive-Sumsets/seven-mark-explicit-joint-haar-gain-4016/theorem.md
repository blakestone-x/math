# Seven-mark joint Haar tail exponent 2+2/93 via weighted gap localization

In the ordered-uniform-weight/Haar-lattice limiting first-Betti count \(G\) for seven marks of [3880](https://github.com/blakestone-x/math/blob/main/Additive-Sumsets/higher-mark-finite-haar-generator-mean-3880/theorem.md), 
\[
  \Pr(G>N)\ll N^{-2-2/93}(1+\log N)^C.
\]
In particular the joint moments are finite strictly below \(2+2/93\), and \(O(N^{-2-1/47})\) is a clean bound after absorbing logs. This is not the exact joint cutoff, the conditional \(68/33\) after all collisions, or a finite-degree arithmetic statement. The argument strengthens the qualitative full-joint \(2+c_5\) of 3992. It uses [3992](https://github.com/blakestone-x/math/blob/main/Additive-Sumsets/all-full-joint-haar-moments-above-two-3992/theorem.md) for the protected normalized charts, shape/angular baseline and star coefficient; [4010](https://github.com/blakestone-x/math/blob/e849cc49cc8420a035a18b139054d1d09c1f116f/Additive-Sumsets/seven-mark-comparable-rank-two-joint-tail-4010/theorem.md) for primitive flag strip and unfolding; [4011](https://github.com/blakestone-x/math/blob/e849cc49cc8420a035a18b139054d1d09c1f116f/Additive-Sumsets/seven-mark-separated-full-haar-tail-4011/theorem.md) for the polar-flag shell proof. Those analytic ingredients rely on primitive parabolic disintegration and independent-tuple means; see [Kim](https://arxiv.org/pdf/2005.10874v3) Lemma 10 and Theorem 2, and [Rogers](https://doi.org/10.1007/BF02392493). Independent cold audit verified the extra-edge forest localization, support-wise singular bounds, polar scaling, and the exact three-way exponent balance. No priority or external review claim.

## 1. Weighted gap localization at exponent 1/3

Put \(\omega=\min_i(w_{i+1}-w_i)\). Use a fixed allowed chart label (anchor and dyadic scale), sign split and any one finite protected-removal sequence of 3992. The single-chart angular coefficient \(K\) is dominated by its two-star envelope
\[
 K(W)\ll\prod_{\mathrm{stars}}\left(x_1^{-2/3}\prod_{j=2}^m x_j^{-1}\right)
\]
for increasingly sorted center-to-satellite gaps \(x_j\) in each star. This bound is dimensionally uniform for eligible charts; it may be majorized even outside eligibility when integrating. If both fixed endpoints occur as satellites of one star, drop a gap at least \(1/2\), using the split on which half-interval contains the center. When that gap were the smallest, all gaps in that same star would be at least \(1/2\); hence the shortened envelope still dominates up to a constant. If one fixed endpoint is the center and the other a satellite in the same star, simply drop their constant gap 1. Thus each surviving forest component contains at most one fixed endpoint. Isolated vertices are allowed.

For a fixed ordering of the satellite gaps and a dyadic band \(x_j\asymp 2^{-k_j}\) with \(k_1\ge\cdots\ge k_m\ge0\), retain only the box upper constraints on all forest edge gaps, with widths \(b_e=2^{-k_j}\) up to constants. For a forest each of whose components has at most one fixed endpoint, the probability of these boxes is \(O(\prod b_e)\): root at the fixed endpoint if present or at an arbitrary free vertex otherwise, and integrate free leaf variables successively. The underlying free-unordered uniforms are independent; the original ordered weights can be handled by summing over finitely many assignments of free labels. All constants are uniform in weights/chart.

Consider also a designated pair of different labels of gap smaller than \(x\), with \(0<x<1/2\). If it consists of the two fixed endpoints the event is empty. Otherwise add this tested pair as an edge of width \(x\). If it duplicates an original edge or creates a cycle, remove an original edge on that cycle, retaining the added one. If it joins two distinct components both with fixed endpoints, remove one original edge on the unique path joining those endpoints (there is an original edge unless they are precisely the pair themselves). Otherwise no removal is needed. In each case the retained graph is a forest with at most one fixed endpoint per component. Consequently the probability of the original bands and tested pair is
\[
 \ll  \prod b_e \min(1,x\,2^{K_{\max}}),\qquad
 K_{\max}=\max_e k_e,
\]
with \(K_{\max}=0\) for no edges: in the replacement case use \(1/b_e\le2^{K_{\max}}\); in the addition case use \(2^{K_{\max}}\ge1\); combine with the original bound. The event requiring two fixed endpoints in an original star to be dropped on one specified side is only dropped for this upper bound, so creates no probabilistic conditioning. Union over all pairs covers \(\omega<x\).

After multiplying the forest box volume by the star envelope, the cost on each nonempty star is precisely \(\ll2^{-k_1/3}\) (every later edge exponent cancels). If \(K_{\max}=\kappa\) there are \(O((1+\kappa)^C)\) ordered dyadic tuples and the product across both stars is at most \(2^{-\kappa/3}\). Summation below and above \(\log_2(1/x)\) gives
\[
 \mathbb E[K(W)\mathbf 1_{\omega<x}]\ll x^{1/3}(1+\log(1/x))^C .
\]
The same forest computation without the extra edge gives \(\mathbb E[K]\ll1\). This weighted bound does not use independence between ordered gaps.

For later use the unsummed shell form of 3992 is
\[
 \Pr(G_{\mathrm{chart,split}}>L;\ R\text{ shell}\mid W)
     \ll K(W)\,L^{-4/3}R^{-10/3}(1+\log L)^C,
 \qquad R\gtrsim L^{1/5}.
\]
Indeed the angular/shape threshold equals \(L/R^{5/4}\), with exponent \(p=4/3\), and the primitive shell mass is \(O(R^{-5})\). Summing all lower-eligible shells, localized to \(\omega<x\), gives \(O(L^{-2}x^{1/3}(1+\log L+\log(1/x))^C)\). Integrating without localization and summing only \(R>L^\alpha\) gives \(O(L^{-4/3-10\alpha/3}(1+\log L)^C)\). These two operations use only the integrable coefficient, not any pointwise separated bound.

## 2. Polynomial gap costs in the sharper shell

For given chart and weights let \(\sigma(W)\) be the smallest span of any three marks, and set \(s=c\sigma(W)\le1\). Each relevant support \(S\) in the 4011 proof has size at least three (in the \(2+5\) split only the larger support requires an ellipsoid). For any such support at a chart with a possible real candidate, the common normalized column sum \(Z\) used in 3956 and 4010 satisfies \(Z_1\ge1/7\), is bounded, and has an expansion by each support with bounded nonnegative coefficients. For \(\Delta_S=\max_{i,j\in S}|\det(A_i,A_j)|\), this gives \(|\det(A_j,Z)|\lesssim\Delta_S\) for all \(j\in S\). When \(\Delta_S\) is small, the lower norm bound for each column forces its first coordinate bounded below and its slope to be within \(O(\Delta_S)\) of \(Z_2/Z_1\); as chart scale \(t\le2\), this implies \(\operatorname{span}(w_j:j\in S)\lesssim\Delta_S\). For larger \(\Delta_S\) the same bound is immediate from \(\operatorname{span}\le1\). Complete the outside coordinate rows to all five except the pair realizing \(\Delta_S\) in \(S\). The complementary-minor identity and norm at most one give least singular value \(\gtrsim\Delta_S\) for these five rows; restricting the adjoint to the outside row indices proves the same lower bound for the outside row map. Hence that map has least singular value \(\ge s\), including for the rank-two strip that uses the larger support. This avoids any penalty from a single pair of coincident marks. Let \(u\) be the first primitive shortest dual, with length \(\asymp1/R\), and \(M\) reciprocal of the shortest projected dual as in 4010/4011. Put \(m=c_0 L/R^4\) and \(m_*=s m\). Uniform claim on any eligible chart/sign:
\[
 \Pr(G_{\mathrm{chart,split}}>L;\ R\text{ shell}\mid W)
  \ll s^{-16/3} L^{-16/3}R^{15}(1+\log(L+R))^C
       +s^{-6}L^{-6}R^{35/2}.
\]
We detail the replacement of separated constants.

The rank-two strip proof of 4010 (or direct replacement of its \(\Delta_S\) by \(s\)) supplies the necessary angle \(\delta\ll R^4Q_2/(sL)\). The flagged dyadic event has mass \(O(s^{-1}L^{-1}R^{-7/3}M^{-13/3})\); sum \(M\ge\epsilon m_*\) to get \(O(R^{-19/3}m_*^{-16/3})\), the first term of the claim. The radii, layer counts, and deterministic \(CR^5\) cap are uniform in weights.

If \(M<\epsilon m_*\), the uniform physical covering radius of \(L_0\) is \(O(M)\) by transference. If every candidate has some coordinate no deeper than \(m\) times its restricted row norm on \(H=u^\perp\), the intrinsic-strip count after Voronoi padding is at most \(CR^4(m+M)<L\) by choosing \(c_0,\epsilon\) small enough. No inverse row norms enter here: the strip on an affine coset of \(L_0\) has its physical width after division by the restricted row norm, and padding has its physical covering radius. Null zero rows are omitted as in the existing chart proof. Hence there is a deep candidate, with all coordinates maintaining their sign under any \(H\)-displacement of norm \(<m\).

For support \(S\) with at least 3 labels, put \(W_S\) its supported space, \(k=7-|S|\), and \(\rho_S=\|P_{W_S}(u/\|u\|)\|\). The outside-coordinate map \(B:H\to\mathbb R^k\) has \(\sigma_{\min}\ge s\rho_S\), operator norm \(\le1\), and Jacobian \(\le \rho_S\), by factoring projection onto the outside-row span. In the inward ellipsoid construction of 3991/4011, use outside ball radius \(e=c m_*\rho_S\) and center \(2e\mathbf 1\), and kernel radius \(c'm\). The center and all points after pullback have physical norm \(<m\) because the inverse on \((\ker B)^\perp\) has norm \(\le1/(s\rho_S)\). All outside coordinates are positive. The inward ellipsoid is lattice-free and its centered shape has volume \(\gtrsim (m_*)^k m^{4-k}\rho_S^{k-1}\ge(m_*)^4\rho_S^{k-1}\) and smallest semiaxis \(\gtrsim m_*\rho_S\). The corresponding polar transference witness has radius \(\ll1/(m_*\rho_S)\) and region volume \(\ll m_*^{-4}\rho_S^{-(k-1)}\).

The full-space thinness used in 4011 still holds with \(m_*\): for unit \(w\in W_S\), \(\|BP_Hw\|\le \rho_S\) since \(Bw=0\) for the outside map interpreted on the full relation space, \(\|B\|\le1\), and \(|\langle w,u/\|u\|\rangle|\le\rho_S\). The centered primal ellipsoid therefore contains \(c'' m_*P_Hw\): the outside component fits in its ellipsoid of radius \(e\), and the physical component in its kernel fits in radius \(c'm\). Thus any witness \(y_S\in H\) has \(\|P_{W_S} y_S\|\ll m_*^{-1}\) by polarity. Moreover \(\rho_S\lesssim M/m_*\) since \(\lambda_1(L_0^*)=M^{-1}\). Taking \(\epsilon\) small ensures the same graph chart angle window. For a shared shortest line the comparative rank-two necessary angle here is \(\delta\ll Q_2/m_*\) by the deterministic strip inequality and \(m_*=c_0 sL/R^4\). These are all the inputs used by 4011's three polar-line integrations; support subspaces and angular dimensions are unchanged. They give, with the same proofs:
- Two independent polars: \(O(R^{-19/3}m_*^{-16/3}\log(2+R+m_*+m_*^{-1}))\).
- Shared polar distinct from the shortest line: \(O(R^{-13/2}m_*^{-6})\) after summing \(M\gtrsim R^{-1/4}\).
- Shared polar equal to the shortest line: \(O(R^{-19/3}m_*^{-16/3})\).
The orientation/quotient independence is only that justified by positive unfolding, as in 4010/4011. In the range \(\omega\ge N^{-4}\) used below all existing log factors are bounded by a power of \(1+\log(N+R)\). Substituting \(m_*=s c_0 L/R^4\) proves the asserted low-shell bound in that range. (For unrestricted pointwise \(\omega\), add \(|\log\omega|\) to the displayed logarithm; it will not be needed.)

## 3. Split and integrate, rather than using the worst gap

Discard \(\omega<N^{-4}\) at probability \(O(N^{-4})\); as in 3992, all other eligible chart labels are among \(O(\log N)\) fixed labels. Sum over them and the finitely many sign splits, replacing \(N\) by \(L=N/(C(1+\log N))\). Work for \(N\) sufficiently large so \(L\ge2\). This changes polynomial quantities in \(L\) versus \(N\) by powers of \(1+\log N\) only.

Choose \(\beta=2/31\) and \(\alpha=32/155\). On \(\sigma<N^{-\beta}\), we have \(\omega<N^{-\beta}\); apply the weighted localization from §1 (per chart), giving exponent \(2+\beta/3\). For \(R>N^\alpha\), apply the full-joint baseline from §1 (without restricting \(\omega\)), giving exponent \(4/3+10\alpha/3\). For the remaining low radii on good weights, integrate §2. The minimum three-mark span is achieved by three consecutive marks, and each such span is a sum of two adjacent simplex gaps, so \(\Pr(\sigma<x)\ll x^2\). For every \(A>2\)
\[
 \mathbb E[\sigma^{-A}1_{\sigma\ge N^{-\beta}}]\ll_A N^{(A-2)\beta}
\]
by dyadic bands (or a layer-cake integral). The two factors \(s^{-16/3}\), \(s^{-6}\) respectively cost \(N^{10\beta/3}\), \(N^{4\beta}\) after integration. Their powers in \(R\) in §2 are positive, so sum the low dyadic shells through \(N^\alpha\) at the upper end. The resulting two exponents are \(16/3-15\alpha-10\beta/3\) and \(6-(35/2)\alpha-4\beta\). Directly,
\[
 2+\beta/3=4/3+10\alpha/3=16/3-15\alpha-10\beta/3=2+2/93,
 \qquad
 6-(35/2)\alpha-4\beta=66/31>2+2/93 .
\]
Keeping polynomially many logs gives the stated tail. The small-weight estimate is genuinely weighted by one extra forest edge, and the large-radius baseline is already integrated; neither step substitutes a worst-case pointwise cutoff on all scales.
