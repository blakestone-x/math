# The polar projection body determines the sharp random translative covering threshold in high dimension

Blake Stone — independent research with substantial AI assistance, December 25, 2026.

## Statement and source

Bukh, Gao, Liu, Pikhurko and Sun, *Covering large-dimensional Euclidean spaces by random translates of a given convex body*, arXiv:2510.25685v2 (August 17, 2026), Theorems 1.1–1.5, prove a universal lower density \((1/2+o(1))n\log n\) for random translative covering on packing tori, matching upper for the Euclidean ball, and the sharp larger leading threshold \(n\log n\) for the cube. They also construct Euclidean ball coverings at density \((1/2+o(1))n\log n\) with maximum multiplicity at most \((1.79556\ldots+o(1))n\log n\). Here we determine the sharp leading random threshold for **every sequence of convex bodies**, in terms of a single classical affine invariant, and the limiting minimum and maximum multiplicities. The ball/cube covering thresholds themselves are prior; the new claims are the universal shape-sensitive characterization, exact extrema, and consequent improvement of the ball multiplicity constant. This does not resolve the unrestricted optimal deterministic covering-density problem.

All logarithms are natural. For each dimension \(n\ge2\), let \(K=K_n\subset\mathbb R^n\) be an arbitrary convex body with nonempty interior, volume \(v=|K|\), and difference body \(D=K-K\). Let \(\Lambda=\Lambda_n\) be any full-rank lattice satisfying
\[
 \Lambda\cap\operatorname{int}(2D)=\{0\}.
 \tag{1}
\]
In particular, any packing lattice for \(D\) in the sense of the source satisfies (1). Boundary tangencies are permitted by our condition; they cause no positive-volume overlap. Write \(T=\mathbb R^n/\Lambda\), with volume \(V\). No upper bound on \(V/v\) is needed. On \(T\) take a homogeneous Poisson process \(X\) of intensity \(\lambda/v\). For \(x\in T\), denote the coverage multiplicity
\[
 M(x)=\#\{p\in X:x\in p+K\},\quad M_{\min}=\min_{x\in T}M(x),\quad M_{\max}=\max_{x\in T}M(x).
\]
Here sets are projected to the torus, each point of the process counted once. Condition (1) ensures that each projected translate of \(K\) is injective, so the same multiplicities are obtained in the periodic Euclidean extension. Every fixed point has Poisson mean \(\lambda\).

Let \(\Pi K\) be the classical projection body, with support function
\[
 h_{\Pi K}(z)=|z|\,\operatorname{vol}_{n-1}(\operatorname{proj}_{z^\perp}K)
\]
for \(z\ne0\), and zero at the origin. Write \(\Pi^\circ K\) for its polar. Define the normalized projection-body unit ball and two entropy quantities
\[
 S=v\Pi^\circ K,\qquad
 H(K)=\log\frac{v}{|S|}
      =-\log[v^{n-1}|\Pi^\circ K|],\qquad
 A=A(K,T)=\log\frac{V}{|S|}=H(K)+\log(V/v).
 \tag{2}
\]
Both quantities are affine-invariant when the body and lattice are transformed together. The following theorem is uniform over arbitrary sequences of shapes and packing tori.

**Theorem.** For each fixed \(\delta\in(0,1)\), if \(\lambda\le(1-\delta)A\), the probability of a complete covering tends to zero; if \(\lambda\ge(1+\delta)A\), it tends to one. More precisely, the lower conclusion holds whenever
\[
 0\le\lambda\le A-n\log(4\log A)-\omega_n,
 \qquad \omega_n\to\infty.
 \tag{3}
\]
For every deterministic intensity sequence \(\lambda/A\to\alpha\in(0,\infty)\), define
\[
 I(t)=t\log t-t+1\quad(t>0),\qquad I(0)=1.
\]
Let \(a_+(\alpha)>1\) be the unique root of \(\alpha I(t)=1\) on \((1,\infty)\). If \(\alpha>1\), let \(a_-(\alpha)\in(0,1)\) be the unique root on \((0,1)\); otherwise put \(a_-(\alpha)=0\). Then
\[
 \frac{M_{\max}}{\lambda}\xrightarrow{\mathbb P}a_+(\alpha),
 \qquad
 \frac{M_{\min}}{\lambda}\xrightarrow{\mathbb P}a_-(\alpha).
 \tag{4}
\]
For \(\alpha<1\), in fact \(M_{\min}=0\) with probability tending to one. The same conclusions hold for a deterministic number \(N=N_n\) of independent uniform centers in \(T\), with \(\lambda=Nv/V\) in the leading-threshold and extreme-multiplicity assertions. The more refined subcritical inequality (3) is stated for Poisson sampling only.

By the classical Petty and Zhang projection inequalities,
\[
 n\log(\kappa_{n-1}/\kappa_n)
 \le H(K)\le n\log n-\log\binom{2n}{n},
 \tag{5}
\]
where \(\kappa_n\) is the volume of the Euclidean unit ball. Consequently
\[
 \tfrac12 n\log n-O(n)\le H(K)\le n\log n+O(n).
 \tag{6}
\]
The lower expression in (5) is attained by ellipsoids and the upper by simplices, exactly as in the cited projection inequalities. For a packing torus with \(\log(V/v)=O(n)\), one has \(A\sim H(K)\). Thus (2) gives the sharp leading random covering threshold across the entire interval between the ball and cube scales, not merely universal upper and lower bounds.

**Corollary (products and near-minimum-density multiplicity).** If \(K=\prod_{i=1}^m B_{r_i}^{d_i}\) with arbitrary radii \(r_i>0\), dimensions \(d_i\ge1\) summing to \(n\), and \(m\) allowed to vary with \(n\), then
\[
 H(K)=n\log n-\tfrac12\sum_i d_i\log d_i+O(n),
 \tag{7}
\]
uniformly over all choices. Thus every leading coefficient between \(1/2\) and 1 is realized by suitable product families (for example blocks of dimension approximately \(n^\gamma\) give \(1-\gamma/2\)). For every sequence \(K_n\), choose reasonably efficient packing lattices for \(K_n-K_n\), with \(\log(V/v)=O(n)\). There exist periodic \(K_n\)-coverings with density \((1+o(1))H(K_n)\) and maximum multiplicity at most \((e+o(1))H(K_n)\). In particular there exist Euclidean unit-ball coverings with
\[
 \vartheta\le(1/2+o(1))n\log n,\qquad
 \mu\le(e/2+o(1))n\log n,
 \tag{8}
\]
where \(e/2=1.35914\ldots\), improving the coefficient \(1.79556\ldots\) from the cited source at the same density. This is an existence statement by random periodization, not a lower bound for every deterministic covering.

## 1. The exact covariogram norm

We use the elementary normalized covariogram
\[
 g(z)=\frac{|K\cap(K+z)|}{v},\qquad
 \|z\|_* =\frac{h_{\Pi K}(z)}{v}.
\]
The latter is a norm with unit ball \(S\), since the support function of the centrally symmetric projection body is a norm (this is the classical Cauchy projection formula). The decisive estimates are
\[
 1-g(z)\le\|z\|_*,\qquad
 g(z)\le e^{-\|z\|_*},\qquad S\subseteq D.
 \tag{9}
\]
Here is a direct proof valid for all convex bodies, without smoothness. For a unit vector \(u\), slice \(K\) by lines parallel to \(u\). The fiber at \(y\in u^\perp\) is an interval of length \(\ell(y)\ge0\). For \(t\ge0\), its loss of overlap with its shift by \(tu\) is \(\min(t,\ell(y))\). Fubini gives
\[
 1-g(tu)=v^{-1}\int_{\operatorname{proj}_{u^\perp}K}\min(t,\ell(y))\,dy
 \le t\operatorname{vol}_{n-1}(\operatorname{proj}_{u^\perp}K)/v.
\]
Almost every fiber over the projection has positive length (the projection of the interior is the interior of the projection, and its boundary has zero measure). Dividing by \(t\) and using dominated convergence gives right derivative at zero equal to \(-\|u\|_*\) for \(g(tu)\).

The intersection body at \((1-s)z+s w\) contains the Minkowski combination with weights \(1-s,s\) of the intersection bodies at \(z,w\), by convexity of both copies of \(K\). Brunn–Minkowski thus implies that \(g^{1/n}\) is concave on \(D\), and hence \(g\) is log-concave on its positive region. The concave function \(t\mapsto \log g(tu)\) starts at zero with right derivative \(-\|u\|_*\). Its tangent upper bound at zero is \(-t\|u\|_*\), yielding the exponential upper in (9) (trivial outside the positive region). The first inequality implies that whenever \(\|z\|_*<1\), overlap is positive and \(z\in D\). Closure gives \(S\subseteq D\). This proves all of (9). These facts about the covariogram and projection body are classical; the new role is as the exact metric entropy governing random covering.

For reference the exact affine inequalities of Petty (1971) and Zhang (1991) are
\[
 \frac1{n^n}\binom{2n}{n}
 \le v^{n-1}|\Pi^\circ K|
 \le (\kappa_n/\kappa_{n-1})^n;
\]
see, for example, *Affine isoperimetric inequalities for higher-order projection and centroid bodies*, Mathematische Annalen (2025), DOI 10.1007/s00208-025-03271-x, equation (3), which states both equality cases. Since \(|S|=v^n|\Pi^\circ K|\), taking minus logs gives (5) and Stirling gives (6). Also \(V\ge |D|\ge2^n v\), by condition (1), volume of packing bodies, and Brunn–Minkowski for \(K+(-K)\). In particular
\[
 A\ge\tfrac12 n\log n-O(n)\to\infty,\qquad
 n\log\log A=o(A),
 \tag{10}
\]
uniformly, even if the torus volumes grow extremely fast. The latter follows because \(x\mapsto \log\log x/x\) decreases for large \(x\), so its maximum for \(x\ge c n\log n\) is at that lower bound. The norm and volume ratios in (2) are affine invariant by change of variables in the covariogram and its directional derivative: for any invertible linear map \(L\), \(g_{LK}(Lz)=g_K(z)\) and thus \(\|Lz\|_{*,LK}=\|z\|_{*,K}\); consequently the norm ball transforms to \(LS\). Translations do not affect these objects.

## 2. Projection to the torus, metric entropy and small displacements

Equip \(T\) with the quotient norm metric \(d_*(a,b)=\min_{\ell\in\Lambda}\|\widetilde a-\widetilde b+\ell\|_*\), where tildes are any lifts; the minimum exists by discreteness and equivalence of norms in each fixed dimension. The lattice assumption (1) has three consequences.

First, every translate of \(cK\) is injective under projection for \(0<c<2\): if distinct points agree on the quotient, their difference is a nonzero lattice vector in \(cD\subset\operatorname{int}(2D)\), contradiction. Thus all its subsets project preserving volume. The same holds for \(aS\) when \(0<a<1\), since \(aS-aS\subset2aD\subset\operatorname{int}(2D)\).

Second, for distinct torus points the overlap of \(a-K\) and \(b-K\) in the torus has normalized volume
\[
 \frac{|(a-K)\cap(b-K)|_T}{v}
 \le \exp[-d_*(a,b)].
 \tag{11}
\]
Indeed their overlap volume is the sum of the ordinary Euclidean overlaps over all representatives \(z=\widetilde a-\widetilde b+\ell\) of their displacement, because projection is injective on each translated copy. A positive-volume term requires \(z\in\operatorname{int}D\); two such representatives would differ by a nonzero lattice vector in \(\operatorname{int}(D-D)=\operatorname{int}(2D)\), which is impossible. Thus at most one term is positive, and (9) and the definition of the quotient metric give (11). Boundary-only intersections have zero volume and do not affect any Poisson overlap probabilities.

Third, the one-sided measure of lost centers under a displacement is at most
\[
 |(a-K)\setminus(b-K)|_T\le v\,d_*(a,b).
 \tag{12}
\]
To see this, choose lifts with minimal norm displacement; every point of their ordinary Euclidean intersection projects into the torus intersection, and both individual sets project injectively. Apply the first inequality in (9). Interchanging \(a,b\) gives the same bound for gained centers.

For any \(s>0\) take a maximal \(s\)-separated finite set of torus points (distinct points have distance at least \(s\)). Existence and finiteness follow from compactness of the torus and the norm metric, for example by greedy choice until no further point can be added. It is an \(s\)-net. Its cardinality \(P_s\) satisfies the lower bound
\[
 P_s\ge V/(s^n|S|)=e^A s^{-n}
 \tag{13}
\]
because its projected radius-\(s\) sets cover \(T\) and projection never increases volume. For \(0<s<1\), the radius-\(s/2\) sets have mutually disjoint interiors, and each projects injectively by the first consequence above. Hence
\[
 P_s\le e^A(2/s)^n.
 \tag{14}
\]
The possible measure-zero boundaries do not affect these inequalities.

We also require a deterministic comparison between each point of the torus and a very fine net for coverage by small dilations of \(K\). Translate \(K\) so its origin is the center of a John ellipsoid. John's theorem gives \(E\subset K\subset nE\), so \(-K\subset nK\). Hence
\[
 S\subset D\subset(n+1)K.
 \tag{15}
\]
Let \(\eta=n^{-3}\), \(\gamma=(n+1)\eta\); then \(n\gamma=o(1)\). If \(d_*(y,b)\le\eta\), there is a representative of their displacement in \(\eta S\subset\gamma K\), with its negative also in \(\gamma K\) because \(S\) is symmetric. By addition of compatible lifts, and convexity,
\[
 \#X\cap[b-(1-\gamma)K]\le M(y)
 \le\#X\cap[b-(1+\gamma)K].
 \tag{16}
\]
Indeed a center covering \(b\) by the shrunken body covers all such \(y\) since \((1-\gamma)K+\gamma K=K\); a center covering \(y\) by \(K\) covers \(b\) by the enlarged body. Projection causes no difficulty, and these statements concern closed sets, so also include boundary points, not just almost every \(y\). Both dilations project injectively for large \(n\).

If \(a\) is a point with \(d_*(a,b)\le\varepsilon\), (12) and nesting of dilations about the chosen origin imply
\[
 \begin{split}
 |[a-K]\setminus[b-(1-\gamma)K]|_T
 &\le v(\varepsilon+1-(1-\gamma)^n),\\
 |[b-(1+\gamma)K]\setminus[a-K]|_T
 &\le v(\varepsilon+(1+\gamma)^n-1).
 \end{split}
 \tag{17}
\]
Both are at most \(v(\varepsilon+o(1))\), uniformly. These estimates need only the linear covariogram loss, not smooth boundary or control on aspect ratios. The upper comparison is the additional step that permits controlling the maximum multiplicity through the coarse net rather than using the much larger fine net directly for main Poisson tails.

## 3. Packing lower bounds: uncovered points and extreme counts

Take a maximal \(L\)-separated set \(P\subset T\) with \(L=4\log A\), for all sufficiently large \(n\). By (13) and (10),
\[
 \log |P|\ge A-n\log(4\log A)=A-o(A).
 \tag{18}
\]
For distinct \(p,q\in P\), their coverage counts are the sum of three independent Poisson variables:
\[
 M(p)=U+J,\quad M(q)=W+J,\quad
 U,W\sim\operatorname{Poisson}(\lambda-b),\quad J\sim\operatorname{Poisson}(b),
 \quad 0\le b\le\lambda e^{-L}.
 \tag{19}
\]
This is the partition of their covering center sets into intersection and two disjoint remainders, using (11). When \(\lambda=O(A)\), \(b=O(A^{-3})\) uniformly.

For complete covering, let \(Y\) count the points of \(P\) with zero covering count. Its mean is \(|P|e^{-\lambda}\). Under (3), \(\mathbb E Y\ge e^{\omega_n}\to\infty\) and \(\lambda\le A\), hence \(b\le A^{-3}\). The joint zero probability is \(e^{-2\lambda+b}\le(1+o(1))e^{-2\lambda}\) uniformly. Thus
\[
 \operatorname{Var}(Y)/(\mathbb EY)^2\le 1/\mathbb EY+o(1)=o(1).
\]
Chebyshev gives an uncovered point with probability tending to one. In particular \(\lambda\le(1-\delta)A\) satisfies (3) for some \(\omega_n\to\infty\) by (10).

For the precise extremes suppose \(\lambda/A\to\alpha>0\), so \(\lambda\to\infty\). For every fixed \(t>1\), the Poisson upper tail
\[
 p_+=\mathbb P(\operatorname{Poisson}(\lambda)\ge\lceil t\lambda\rceil)
 =\exp[-\lambda I(t)+o(\lambda)].
 \tag{20}
\]
For \(0\le t<1\), the lower tail with floor likewise equals \(\exp[-\lambda I(t)+o(\lambda)]\) (at \(t=0\) exactly). These familiar estimates follow from the exponential Chernoff upper bound and the mass at the relevant integer as lower bound by Stirling, including rounding. They are uniform over the shapes since only \(\lambda\) matters.

For high events in (19), put \(k=\lceil t\lambda\rceil\), and \(T_j(\lambda)=\mathbb P(\operatorname{Poisson}(\lambda)\ge j)\) with \(T_j=1\) for \(j\le0\). For \(1\le j\le k\),
\[
 \frac{T_{j-1}}{T_j}
 =1+\frac{\Pr(\operatorname{Poisson}(\lambda)=j-1)}{T_j}
 \le1+j/\lambda\le1+k/\lambda.
\]
Therefore \(T_{k-d}(\lambda)\le(1+k/\lambda)^d T_k(\lambda)\) for all integers \(d\ge0\), including \(d>k\). Conditional on the common Poisson variable \(J=d\), the two residual events are independent with probabilities bounded by \(T_{k-d}(\lambda)\), since their residual mean is \(\lambda-b\le\lambda\). Their joint probability is bounded by
\[
 p_+^2\,\mathbb E(1+k/\lambda)^{2J}
 =p_+^2\exp[b((1+k/\lambda)^2-1)]=(1+o(1))p_+^2
 \tag{21}
\]
uniformly over pairs. This is a **relative** joint estimate even for exponentially rare upper tails, not merely absolute total variation control.

For low events put \(k=\lfloor t\lambda\rfloor\) and let \(p_-\) be the lower tail. Conditional on \(J=d\), requiring \(U+d\le k\) and \(W+d\le k\) can only reduce the lower tail events from dropping the common contribution. Also for every integer \(j\ge0\),
\[
 \Pr(\operatorname{Poisson}(\lambda-b)=j)
 \le e^b\Pr(\operatorname{Poisson}(\lambda)=j),
\]
as is seen directly from the mass formula (including a zero residual mean by continuity). The joint lower-tail probability is thus at most \(e^{2b}p_-^2=(1+o(1))p_-^2\), again uniformly.

Whenever \(\alpha I(t)<1\) at a fixed high or low threshold, (18),(20) show that the expected number of points of \(P\) satisfying that threshold is at least \(\exp[(1-\alpha I(t)+o(1))A]\to\infty\). The relative pair bounds just proved and Chebyshev imply that such a point exists with probability tending to one. Letting high \(1<t<a_+(\alpha)\) approach \(a_+\) proves the lower bound in probability for \(M_{\max}/\lambda\). For \(\alpha>1\), low thresholds \(a_-<t<1\) prove the upper bound in probability for \(M_{\min}/\lambda\). If \(\alpha\le1\), arbitrary \(0<t<1\) have \(\alpha I(t)<1\), hence \(M_{\min}/\lambda\to0\); for \(\alpha<1\), take \(t=0\) to get actual uncovered points with high probability. This proves all the lower/upper sides needed from a net of nearly independent test points.

## 4. Sharp upper bounds on extremes, including complete covering

Suppose again \(\lambda/A\to\alpha\in(0,\infty)\). Use a maximal \(\varepsilon\)-separated coarse net \(P_\varepsilon\), where \(0<\varepsilon<1\) is a sufficiently small fixed constant to be chosen later. Use a maximal \(\eta\)-separated fine net \(P_\eta\) with \(\eta=n^{-3}\) as in (16). By (14),
\[
 \log|P_\varepsilon|\le A+n\log(2/\varepsilon)=A+o(A),
 \qquad
 \log|P_\eta|\le A+3n\log n+n\log2=O(A).
 \tag{22}
\]
For each fine point \(b\), choose one coarse point \(a(b)\) at distance at most \(\varepsilon\) (nets are deterministic). Each coarse point has Poisson mean \(\lambda\). For a fixed \(t>1\) with \(\alpha I(t)>1\), the Chernoff union bound over the coarse net shows that
\[
 M(a)< t\lambda+1\quad\text{for every }a\in P_\varepsilon
 \tag{23}
\]
with probability tending to one. For a fixed \(0<t<1\) with \(\alpha I(t)>1\), likewise all coarse counts exceed \(t\lambda-1\) with probability tending to one. The difference between the entropy of the coarse net and \(A\) is only \(o(A)\), not a positive fraction.

We now control both the lost and gained center counts in (17). For each fine point these are Poisson with means bounded by \(\lambda(\varepsilon+o(1))\). For a chosen fixed tolerance \(u>0\), pick \(\varepsilon\) so small that for large \(n\), these means are at most \(2\varepsilon\lambda<u\lambda\) and
\[
 \Pr(\text{lost or gained count}\ge u\lambda)
 \le 2\left(\frac{2e\varepsilon}{u}\right)^{u\lambda}
 \le 2e^{-C_0 A},
 \tag{24}
\]
where \(C_0\) is any sufficiently large fixed constant. This is the elementary Poisson upper-tail estimate, and the choice is possible since \(\lambda/A\to\alpha>0\). Choose \(C_0\) larger than the uniform coefficient in \(O(A)\) in the fine-net entropy bound (22). A union bound then proves that neither of these changes reaches \(u\lambda\) anywhere on the fine net, with probability tending to one. No assumption of independence among fine-point events is required.

For every \(y\in T\), choose its nearest fine-net point \(b\). Inequalities (16), (17), (24) yield simultaneously
\[
 M(a(b))-u\lambda\le M(y)\le M(a(b))+u\lambda.
 \tag{25}
\]
Combining (23)–(25) proves that \(M_{\max}/\lambda\le t+u+o(1)\) with high probability for every \(t>a_+(\alpha)\), and that \(M_{\min}/\lambda\ge t-u-o(1)\) for every \(0<t<a_-(\alpha)\) when \(\alpha>1\). Arbitrary closeness of thresholds and tolerances gives the remaining directions in (4). For \(\alpha\le1\) nonnegativity already supplies the minimum lower bound. If \(\alpha>1\), choose \(t,u\) such that \(0<u<t<a_-(\alpha)\); then (25) gives positive minimum with probability tending to one, proving full covering. The covering probability is monotone in the intensity, so fixed fractional supercritical intensities or larger all satisfy the claimed threshold conclusion. This also handles sequences not asymptotically proportional to \(A\) on the supercritical side.

The torus process has finitely many centers almost surely. The extrema over \(T\) are finite integers, so maxima and minima belong to its range; there is no continuity assertion about multiplicity. If desired measurability follows because the event of a point with at least \(k\) covers is a finite union of nonempty-intersection tests for closed translates on the compact torus, while the set of points with fewer than \(k\) covers is open (and hence tested against a countable dense set). Our net inequalities (16),(25) include all points, including tangencies. This completes the theorem for Poisson sampling.

## 5. De-Poissonization and deterministic periodic existence

For a fixed-size model with \(N\) independent uniform centers in \(T\), \(\lambda=Nv/V\). At the scale \(\lambda/A\to\alpha>0\), one has \(N\to\infty\) since \(V/v\ge2^n\). Generate one iid center sequence and independent Poisson sample counts of means \(N(1\pm N^{-1/4})\). Both means tend to infinity and, by Poisson variance, with probability tending to one the Poisson counts bracket \(N\). Their induced sets have exactly the corresponding homogeneous Poisson laws, and both extreme multiplicities and covering success are monotone when centers are added. Apply (4) to each, whose corresponding mean cover counts are \((1\pm N^{-1/4})\lambda\) and still have ratio \(\alpha\) to \(A\). This proves exact extreme limits and the leading threshold for the fixed-size model. Subcritical fixed-size sequences bounded above by a fixed fraction of \(A\), including vanishing scales, follow directly by monotonicity comparing to a larger fixed-size sequence at a fixed fraction below \(A\). Supercritical ones similarly. With continuous uniform sampling, centers are distinct almost surely.

For periodic Euclidean coverings choose a packing lattice of \(D\) with \(V\le4^n|D|\), by the classical Rogers packing bound as stated in the source immediately after Theorem 1.2, and \(|D|\le\binom{2n}{n}v\) by Rogers–Shephard. Thus \(\log(V/v)=O(n)\). For balls the source also gives this using Minkowski–Hlawka. By (6), \(A\sim H(K)\). Choose \(\lambda=(1+\delta_n)A\) with a positive deterministic sequence \(\delta_n\to0\) sufficiently slowly that full covering still occurs with probability tending to one: diagonalize the fixed-supercritical probability over \(\delta=1/j\), for the chosen sequence of bodies and lattices. Then \(\lambda/A\to1\), and (4) gives
\[
 M_{\max}/\lambda\xrightarrow{\mathbb P}a_+(1)=e
\]
because \(I(e)=1\). The actual periodic covering density is \(|X|v/V\); its ratio to \(\lambda\) tends in probability to1 by Poisson concentration since \(\mathbb E|X|=\lambda V/v\to\infty\). Thus configurations exist simultaneously covering completely, with density \((1+o(1))H(K)\) and maximum multiplicity \((e+o(1))H(K)\). Periodization is by all lattice lifts of the finite centers; each projected grain is injective so no extra multiplicity occurs in \(\mathbb R^n\). Its density in the conventional asymptotic Euclidean sense equals average density per fundamental domain, by periodicity. For balls \(H(K)=n\log(\kappa_{n-1}/\kappa_n)=(1/2)n\log n+O(n)\), yielding (8). The lower side of (4) also shows typical Poisson configurations with \(\lambda/A\to1\) have maximum multiplicity \((e+o_{\mathbb P}(1))A\), not just a constructed upper constant. This typical statement does not give a universal deterministic obstruction or assert behavior conditional on a rare covering event.

## 6. Explicit product evaluation

For a centered product of balls, \(g_K(z)=\prod_i g_i(z_i)\). Taking derivative along rays at zero as in Section 1,
\[
 \|z\|_*=\sum_i \frac{\kappa_{d_i-1}}{r_i\kappa_{d_i}}|z_i|.
 \tag{26}
\]
Writing \(b_i=\kappa_{d_i-1}/\kappa_{d_i}\), with \(\kappa_0=1\), integration in polar coordinates of each block over \(\sum t_i\le1\), \(t_i=b_i |z_i|/r_i\), gives
\[
 \frac{|S|}{v}=\frac{\prod_i d_i!\,b_i^{-d_i}}{n!}.
 \tag{27}
\]
Indeed each radial factor is \(d_i\kappa_{d_i}(r_i/b_i)^{d_i}t_i^{d_i-1}\,dt_i\), and the integral of the product of powers over the simplex is \(\prod_i\Gamma(d_i)/\Gamma(n+1)\). This proves (27) including one-dimensional blocks. Uniform Stirling (or the elementary estimates \(b_i\asymp\sqrt{d_i}\)) gives \(\log b_i=\tfrac12\log d_i+O(1)\) and \(\log(d_i!)=d_i\log d_i-d_i+O(\log(d_i+1))\), whose errors sum to \(O(n)\). Thus taking minus log in (27) gives (7). In the pure cube case, \(b_i=1/2\), hence \(H(K)=\log(n!)-n\log2=n\log n-O(n)\); the pure ball case was just computed. Choose all blocks of size \(\lfloor n^\gamma\rfloor\) except potentially a smaller remainder, for any \(0<\gamma<1\); then \(\sum d_i\log d_i=\gamma n\log n+o(n\log n)\). The endpoints \(\gamma=0,1\) are exact cubes and balls; arbitrary radii do not change the formula. This explains the continuum of possible leading constants.

## Prior work and limitations

- B. Bukh, J. Gao, X. Liu, O. Pikhurko, S. Sun, *Covering large-dimensional Euclidean spaces by random translates of a given convex body*, arXiv:2510.25685v2, direct PDF https://arxiv.org/pdf/2510.25685. Theorem 1.1 exact historical coefficient 1.79556; Theorem 1.2 ball upper, §2 two-scale net and loss transfer for coverage; Theorem 1.3 universal lower, Theorem 1.5 cube threshold and §3 separated-point Poisson-hole second moment. These concepts are prior, not new. We adapt both to the normalized projection-body geometry, and apply two-sided transfer also to maximum multiplicity. Their definitions use disjoint packing translates of K−K; our interior-disjoint version is enough by the exact injectivity and unique positive-overlap arguments. We do not claim a solution of the unrestricted deterministic density gap.
- The projection body, covariogram derivative, Brunn–Minkowski log concavity, and affine inequalities are classical. For exact normalized projection inequalities see D. Langharst et al., *Affine isoperimetric inequalities for higher-order projection and centroid bodies*, Mathematische Annalen (2025), DOI 10.1007/s00208-025-03271-x, Eq. (3), https://link.springer.com/article/10.1007/s00208-025-03271-x; also D. Alonso-Gutiérrez and J. M. Goñi, *Brunn–Minkowski inequality for θ-convolution bodies via Ball's bodies*, https://pmc.ncbi.nlm.nih.gov/articles/PMC10756892/, §2.4. John ellipsoid theorem, Rogers packing bound, Rogers–Shephard difference-body inequality and classical Poisson Cramér/Chernoff estimates are used in their standard stated forms.
- For symmetric bodies the recent Li–Huang sharp Zhang projection inequality arXiv:2612.00606 further bounds the affine invariant by the parallelotope extremizer; our result uses only the classical all-body Petty/Zhang inequalities and is compatible with this stronger restricted result. No novel projection inequality is asserted.

The new claims are the **all-shape, all packing-torus sharp leading PPP threshold governed by the volume of the normalized polar projection body**, exact normalized minimum and maximum multiplicities, arbitrary product interpolation, and the consequent improved existence constant \(e/2\) for Euclidean ball maximum multiplicity at the existing best-known leading density. This is a random-periodic covering theorem under (1); it does not characterize arbitrary distributions of centers or nonpacking quotient lattices, where multiple overlapping lifts can change coverage dependence. Exact critical-window fluctuations and second-order thresholds remain open here. Indexed December 25 searches for the exact source, random covering polar projection body, covariogram norm translative covering and product thresholds found the cited source, classical projection geometry and other random covering regimes (fixed dimension, boundary effects or spherical setting), not the full threshold/maximum law. Separate direct WRS exact identifier 2510.25685, product-body covering, random covering projection body, covariogram polar projection random covering, and Bukh covering multiplicity projection covariogram queries returned no matching work; this is provisional, not exhaustive. Priority remains provisional and independent mathematical audits are required before publishing; no formal or expert-peer-review claim.
