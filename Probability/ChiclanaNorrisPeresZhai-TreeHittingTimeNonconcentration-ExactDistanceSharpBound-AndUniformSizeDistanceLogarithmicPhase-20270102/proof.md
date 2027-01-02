# Sharp tree hitting-time nonconcentration: exact distance inequality and the uniform size–distance logarithmic phase

2 January 2027. Independently reconstructed research proof.

## 1. Main theorems and exact scope

Let \(T\) be a finite, simple, unweighted tree on \(n\ge2\) vertices. A simple random walk chooses a uniformly random neighbor at each integer step. For distinct starting and target vertices \(x,y\), set \(\tau=\inf\{t\ge0:X_t=y\}\), \(m=\mathbb E_x\tau\), \(V=\operatorname{Var}_x\tau\), and \(\ell=d_T(x,y)\). Write
$$
S_\ell=\sum_{j=1}^\ell\frac1{2j-1}.
$$
All logarithms below are natural.

**Theorem 1 (sharp distance constant).** Every such tree satisfies
$$
\frac{m^2}{V+m}\le S_\ell. \tag{1}
$$
For each fixed integer \(\ell\ge1\), the supremum on the left over all finite unweighted trees and pairs of distance \(\ell\) is exactly \(S_\ell\). Equivalently, the sharp universal inequality at that distance is \(V+m\ge m^2/S_\ell\). For \(\ell=1\), the graph consisting of a single edge attains equality. For all distances, a limiting construction by attaching leaves to a spine proves sharpness without a degree restriction.

**Theorem 2 (uniform size–distance phase).** There is an absolute finite constant \(C\) with the following property. For all integers \(n\ge3\) and \(2\le\ell\le n-1\), let \(R(n,\ell)\) be the supremum of \(m^2/V\) over all trees of exactly \(n\) vertices with ordered marks at distance \(\ell\). Let \(R_3(n,\ell)\) denote the same supremum restricted to trees of maximum degree at most three. Then
$$
\left|R(n,\ell)-\tfrac12\log\min(\ell,n/\ell)\right|\le C,qquad
\left|R_3(n,\ell)-\tfrac12\log\min(\ell,n/\ell)\right|\le C. \tag{2}
$$
The same statements hold with \(m^2/(V+m)\) replacing \(m^2/V\). The variance is positive when \(\ell\ge2\), as verified below. The error constant in (2) is independent of both \(n\) and \(\ell\).

Consequently, taking the supremum over all ordered marks at any distance for which the hitting time is nondeterministic,
$$
\sup_{T: |T|=n}\sup_{x,y:V>0}\frac{m^2}{V}
=\tfrac14\log n+O(1), \tag{3}
$$
and exactly the same sharp additive-order formula holds with maximum degree three. In particular the best asymptotic variance lower bound on unweighted trees (excluding deterministic hits) is \((4+o(1))m^2/\log n\), uniformly across all trees and ordered marks. The \(V+m\) normalization has the same optimal coefficient. Theorem 2 also identifies the cost of prescribing an unusually short or long marked distance. It does not address arbitrary simple graphs or pointwise-in-time hitting probabilities.

**Antecedents.** Chiclana [C], arXiv:2605.17513v1, May 17, 2026, Theorem 1.1 proves \(V+m\ge m^2/(1+\log n)\) for arbitrary connected simple graphs, while Corollary 1.5 proves a tree distance variance lower bound \((\log4/3)m^2/\log(\ell+1)\) for nondeterministic hits. Actual Lemma 3.2 gives the exact stopped electrical energy formula used below; Lemma 3.3 and §8 use its flow estimate and tree geometry. These are credited, not claimed new. Norris–Peres–Zhai [NPZ], Claim 2.2 and Lemma 2.3, construct bounded-degree trees showing logarithmic order, as [C, Appendix B] records explicitly. We strengthen these logarithmic-order tree results to (1) with its exact sharp constant at each fixed distance, and to the uniform additive-error two-parameter sharp logarithmic coefficient, including maximum degree three. The separate bounded-degree pointwise nonconcentration question in [C, Remark 7.2] already has an affirmative answer in He [H], December 10, 2026, Theorem 1. It is not a target or a contribution of this paper.

## 2. Exact electrical formula, including all off-spine energies

We derive the formulas for clarity, following the general identities [C, Lemmas 3.1–3.2]. Put \(h(v)=\mathbb E_v\tau_y\). The finite tree has exponential hitting-time tails (in blocks of \(n-1\) steps there is a uniformly positive chance of following a chosen shortest route to \(y\)), so all needed moments are finite. For \(v\ne y\), first-step conditioning gives
$$
\sum_{u\sim v}(h(v)-h(u))=\deg(v),\qquad h(y)=0. \tag{4}
$$
Root the tree at \(y\). For every edge oriented from a child \(v\) to its parent \(v^-\), write (s\(v\)) for the number of vertices in the descendant component containing \(v\) after that edge is cut. Summing (4) over that component cancels its internal edges. The sum of all degrees there equals \(2(s(v)-1)+1\), since the induced component is a tree and only the single cut edge leaves it. Hence
$$
h(v)-h(v^-)=2s(v)-1. \tag{5}
$$
This is positive on every rooted edge, not just on the marked path.

For the walk started at \(x\), define \(\mu(v)=\mathbb E_x\#\{0\le t<\tau:X_t=v}\) and \(g(v)=\mu(v)/\deg(v)\). It satisfies \(g(y)=0\). Expected net crossings of each oriented edge equal \(g(u)-g(v)\), and their divergence is \(\mathbf1_x-\mathbf1_y\), since the stopped walk starts at \(x\) and ends at \(y\). On a tree there is exactly one antisymmetric edge flow with that divergence: the unit flow on the marked path directed from \(x\) to \(y\), zero off that path. This follows either by balancing the cut at each edge or by leaf removal. Consequently, if the marked path is \(v_0=y,v_1,\ldots,v_\ell=x\),
$$
g(v_j)=j,\quad 0\le j\le\ell,
$$
and \(g\) equals the corresponding fixed \(j\) throughout every side branch attached at \(v_j\). For branches attached at \(y\) this value is zero.

The stopped martingale \(h(X_{t\wedge\tau})+t\wedge\tau\) has differences \(h(X_{t+1})-h(X_t)+1\) before the hit and zero afterward. Orthogonality of increments and exponential tails allow the square-integrable terminal limit:
$$
\begin{aligned}
V&=\mathbb E_x\sum_{0\le t<\tau}(h(X_{t+1})-h(X_t)+1)^2\\
&=\sum_{u\ne y}\sum_{v\sim u}g(u)(h(v)-h(u)+1)^2.
\end{aligned}
$$
Expand the square. Its cross term equals \(-2\sum_u\mu(u)=-2m\) by (4), and its constant term is \(m\). Grouping the two orientations yields
$$
E:=V+m=\sum_{\{u,v\}\in E(T)}(g(u)+g(v))(h(v)-h(u))^2. \tag{6}
$$
This is [C, Lemma 3.2]. Crucially, although the voltage has zero gradient on side branches, they can give positive contributions in (6).

Put \(s_j=s(v_j)\), \(j=1,\ldots,\ell\), and \(s_{\ell+1}=0\). From (5) the mean is
$$
m=h(x)=\sum_{j=1}^\ell a_j,\quad a_j=2s_j-1.
$$
The energy is exactly
$$
E=\sum_{j=1}^\ell(2j-1)a_j^2 + E_{\rm side},\qquad
E_{\rm side}=\sum_{j=1}^\ell 2j\sum_{v\text{ in side branches at }v_j}(2s(v)-1)^2. \tag{7}
$$
The inner sum includes the vertex at the first edge into each side branch and every vertex farther along it. Branches at \(y\) contribute zero. Necessarily \(n-1\ge s_1>s_2>\cdots>s_\ell\ge1\); in particular \(a_j\ge2(\ell-j+1)-1\), \(a_j\le2n\), and \(m\ge\ell^2\). Conversely any strictly decreasing positive integer sequence with \(s_1=n-1\) is realized by a spine and side branches: at \(v_j\) attach precisely \(b_j=s_j-s_{j+1}-1\ge0\) additional vertices. The sum of \(b_j\) is \(n-1-\ell\). One may use either \(b_j\) individual leaves at the attachment vertex, or a single finite rooted tree with \(b_j\) vertices attached by one edge. The latter yields maximum degree three if that rooted tree has at most two children per vertex. The counts \(s_j\) depend on the total side sizes but not on their internal shapes.

## 3. The exact distance bound

By (7) and Cauchy–Schwarz,
$$
m^2\le S_\ell\sum_{j=1}^\ell (2j-1)a_j^2\le S_\ell E.
$$
This proves the upper inequality. To attain its supremum for each fixed \(\ell\), let \(A\to\infty\) through positive integers and choose \(s_j=\lfloor A/(2j-1)\rfloor\) for \(1\le j\le\ell\). For all sufficiently large \(A\) these integers are strictly decreasing and positive; set tree order \(n=A+1\). Attach \(b_j=s_j-s_{j+1}-1\) individual leaves at \(v_j\). These leaf edges have \(s(v)=1\), and contribute \(E_{\rm side}=\sum_j2j b_j\le2\ell(A-\ell)=O_\ell(A)\). The mean and the path energy are
$$
m=2A S_\ell+O_\ell(1),\qquad
E_{\rm path}=4A^2 S_\ell+O_\ell(A).
$$
The errors follow directly from \(a_j=2A/(2j-1)+O(1)\). Thus \(m^2/E\to S_\ell\). For \(\ell=1\), even the single-edge graph has \(m=1,V=0\), attaining (1). This proves sharpness and does not confuse the normalization \(V+m\) with \(V\) alone.

The sum satisfies
$$
S_\ell=H_{2\ell}-\tfrac12H_\ell=\tfrac12\log\ell+O(1) \tag{8}
$$
uniformly for all \(\ell\ge1\), where \(H_k=\sum_{j=1}^k1/j\). We will also repeatedly use the integral comparison \(\sum_{a<j\le b}(2j-1)^{-1}=\frac12\log(b/a)+O(1)\) for integers \(1\le a\le b\). All such errors have absolute constants.

## 4. Uniform upper bound at prescribed \((n,\ell)\)

We first bound \(m^2/E\) and allow arbitrary degree. For \(2\le\ell\le\sqrt n\), (1) and (8) give
$$
m^2/E\le\tfrac12\log\ell+O(1),
$$
which has the required minimum because \(\ell\le n/\ell\).

Suppose \(\ell>\sqrt n\); put \(r=\lfloor\ell/2\rfloor\) and \(J=\min(r,\lfloor\ell^2/n\rfloor)\), an integer at least one. Let \(E_{\rm late}=\sum_{j=r+1}^\ell(2j-1)a_j^2\) and \(E_{\rm mid}=\sum_{j=J+1}^r(2j-1)a_j^2\), so their sum is at most \(E\). We have the absolute lower bound
$$
E_{\rm late}\ge c\ell^4 \tag{9}
$$
for some universal \(c>0\). Indeed for \(\ell\ge8\) take all integers \(r<j\le\lfloor3\ell/4\rfloor\): there are at least \(\ell/8\) of them, their weight \(2j-1\ge\ell-1\ge\ell/2\), and their \(a_j\ge2(\ell-j+1)-1\ge\ell/2\). This gives \(c=1/64\) for \(\ell\ge8\); reduce (c) finitely for \(2\le\ell<8\), where \(E_{\rm late}>0\). Hence the early part of the mean has
$$
\sum_{j=1}^J a_j\le2nJ\le2\ell^2\le C_0\sqrt{E_{\rm late}}.
$$
The late mean also has \(\sum_{j=r+1}^\ell a_j\le C_1\sqrt{E_{\rm late}}\) by Cauchy–Schwarz, since the odd harmonic sum over that half is bounded absolutely. The middle mean is bounded by \(\sqrt{S E_{\rm mid}}\), where \(S=\sum_{j=J+1}^r(2j-1)^{-1}\). Thus a second two-dimensional Cauchy–Schwarz gives
$$
m\le \sqrt{S E_{\rm mid}}+(C_0+C_1)\sqrt{E_{\rm late}},\qquad
\frac{m^2}{E}\le S+(C_0+C_1)^2. \tag{10}
$$
In particular no error of order \(\sqrt{\log n}\) is incurred by the early portion.

If \(J=r\), \(S=0\), which is enough. Otherwise \(J=\lfloor\ell^2/n\rfloor\ge \ell^2/(2n)\) since \(\ell^2/n>1\). Therefore
$$
S\le\tfrac12\log(r/J)+O(1)\le\tfrac12\log(n/\ell)+O(1).
$$
Together these cases give the uniform desired upper:
$$
m^2/E\le\tfrac12\log\min(\ell,n/\ell)+C_2. \tag{11}
$$

## 5. Matching lower bound with exactly \(n\) vertices and maximum degree three

A binary side-tree estimate is useful. For any integer \(b\ge1\), construct a rooted tree on \(b\) vertices by distributing the \(b-1\) descendants between two child subtrees as evenly as possible and repeat recursively. The child sizes are \(\lfloor(b-1)/2\rfloor,\lceil(b-1)/2\rceil\). Each is at most \(b/2\), and their sum \(b-1\le b\). At each depth \(d\) every subtree size is at most \(b2^{-d}\), and the sum of the subtree sizes at that depth is at most \(b\), since they are disjoint. Consequently
$$
\sum_{v\text{ in this rooted tree}} s(v)^2\le \sum_{d\ge0}b^2 2^{-d}\le2b^2. \tag{12}
$$
This remains valid on attaching its root by a single edge to the spine vertex; the descendant counts inside it do not change.

If \(\ell>n/2\), the target lower bound \(\frac12\log\min(\ell,n/\ell)\) is at most \(\frac12\log2\), and a degree-three tree at distance \(\ell\) exists by adding the \(n-\ell-1\) unused vertices in one rooted branch off \(x\). Nonnegativity then proves the stated bound with an absolute additive error. The same argument covers the finitely many pairs with \(n<4\).

We henceforth suppose \(n\ge4\), \(2\le\ell\le n/2\). Put
$$
B=n-\ell-1\ge n/4,\qquad A=\max(n,\ell^2),
$$
where \(A,B\) are integers. Define
$$
q_j=\min\!\left(B,\left\lfloor\frac{A}{2j-1}\right\rfloor\right),\qquad
s_j=\ell-j+1+q_j\quad(1\le j\le\ell),\qquad s_{\ell+1}=0. \tag{13}
$$
Then \(q_j\) is nonincreasing, so \(s_j-s_{j+1}\ge1\) for every \(j<\ell\); \(s_\ell=1+q_\ell\ge1\). Also \(q_1=B\) because \(A\ge n>B\), and \(s_1=\ell+B=n-1\). Thus (13) is realized at exact order \(n\) by a spine and side sizes \(b_j=s_j-s_{j+1}-1=q_j-q_{j+1}\) for \(j<\ell\) and \(b_\ell=q_\ell\). Attach a tree as in (12) at each nonempty side size using one edge. Spine interiors have degree at most three, the attached root has degree at most three including the spine attachment, all deeper vertices have degree at most three, and the marked distance is exactly \(\ell\).

Let \(J=\lfloor(A/B+1)/2\rfloor\), capped at \(\ell\). For \(j\le J\), \(A/(2j-1)\ge B\), so \(q_j=B\); for \(j>J\), \(q_j=\lfloor A/(2j-1)\rfloor\). (The endpoint equality is harmless.) Since \(A/B\ge1\), this \(J\ge1\). Put
$$
S=\sum_{j=J+1}^\ell \frac1{2j-1}.
$$
Uniformly,
$$
S=\tfrac12\log\min(\ell,n/\ell)+O(1). \tag{14}
$$
To see this, \(n/4\le B\le n\) implies that, before capping, \(J\) is between positive absolute multiples of \(A/n\) (use \(x/4\le\lfloor(x+1)/2\rfloor\le(x+1)/2\le x\) for \(x\ge1\)). If \(J<\ell\), then the integral comparison gives \(S=\tfrac12\log(\ell n/A)+O(1)\). Here \(\ell n/A=\min(\ell,n/\ell)\). If capping gives \(J=\ell\), then \(\ell\le C A/n\), so that minimum is bounded above absolutely; \(S=0\) still satisfies (14).

For \(j>J\), \(a_j=2s_j-1=2A/(2j-1)+d_j\), with \(|d_j|\le2\ell+3\); in fact \(d_j\ge-1\) because the integer floor differs by less than one and the compulsory spine has at least one vertex. Hence
$$
m\ge2A S-\ell. \tag{15}
$$
The contribution of these \(j>J\) to the path energy is at most
$$
4A^2 S + C A\ell^2+C\ell^4\le4A^2 S+C_3 A^2. \tag{16}
$$
Here the cross term per edge is \(4A d_j\) and the last term is summed over weights \(2j-1\le2\ell\); \(A\ge\ell^2\) is decisive. For the capped portion \(j\le J\), \(a_j\le2n\). Its path energy is therefore at most \(4n^2J^2\le C_4 A^2\) because \(J\le C A/n\), capping only decreasing it. These bounds hold also when \(J=\ell\).

Now account for every side edge. For \(j<\ell\),
$$
0\le b_j=q_j-q_{j+1}\le\frac{2A}{(2j-1)(2j+1)}+1\le C A/j^2+1.
$$
This follows from the 1-Lipschitz clipping at \(B\) and the floor inequality. For \(j=\ell\), \(b_\ell=q_\ell\le A/(2\ell-1)\). By (7),(12),
$$
\begin{aligned}
E_{\rm side}&\le 16\sum_{j=1}^\ell j b_j^2\\
&\le C\left(A^2\sum_{j=1}^{\ell-1}j^{-3}+\sum_{j=1}^{\ell-1}j+A^2/\ell\right)\le C_5 A^2.
\end{aligned} \tag{17}
$$
Indeed the factor in (7) is (2j), and \((2s(v)-1)^2\le4s(v)^2\), so (12) gives the first inequality. Thus no off-spine contribution is omitted or assumed zero.

Combining (16),(17),
$$
E\le4A^2(S+C_6),\qquad m\ge2A S-\ell. \tag{18}
$$
If \(S\le1\) the desired lower estimate \(m^2/E\ge S-O(1)\) is automatic. Otherwise \(\ell/(2A)\le1/2\) and the right side of (15) is positive, giving
$$
\frac{m^2}{E}\ge\frac{(S-1/2)^2}{S+C_6}\ge S-(C_6+1).
$$
The last inequality follows by expanding both sides after multiplication by \(S+C_6>0\) (or use \(S^2/(S+C_6)\ge S-C_6\) and \(S/(S+C_6)\le1\)). By (14) this is the required uniform lower bound at exact \(n,\ell\), attained by maximum-degree-three trees. In particular the unbounded-degree supremum is no smaller, and (11) proves both normalized-energy claims.

## 6. The variance normalization and global optimum

For \(\ell\ge2\), (7) additionally gives
$$
E\ge\sum_{j=1}^\ell(2j-1)a_j^2\ge\sum_{j=1}^\ell a_j^2\ge m,
$$
and strictly greater than \(m\) because, for example, \(j=2\) contributes at least \(3a_2^2>a_2\), so \(V=E-m>0\). Write \(R_E=m^2/E\); then
$$
\frac{m^2}{V}=\frac{R_E}{1-R_E/m}.
$$
For all \(\ell\ge2\), \(R_E\le S_\ell\le\ell\) by (1) and \(m\ge\ell^2\), so \(R_E/m\le1/\ell\le1/2\). It follows that
$$
0\le\frac{m^2}{V}-R_E
=\frac{R_E^2/m}{1-R_E/m}\le 2S_\ell^2/\ell^2\le2. \tag{19}
$$
Thus the two suprema differ by an absolute additive constant, and (2) is established in either normalization. (The exact distance constant at fixed \(\ell\) in Theorem 1 is only for \(R_E\), as specified.)

For adjacent marks \((\ell=1)\), (5) gives \(m=2s_1-1\). If \(s_1=1\), the walk has no choice but to hit \(y\) at its first step and is deterministic. Otherwise \(m\ge3\). From (7), \(E\ge m^2\), so \(V\ge m^2-m\ge(2/3)m^2\), and \(m^2/V\le3/2\). Thus distance one cannot affect the asymptotic logarithmic maximum. The maximum of \(min(\ell,n/\ell)\) over \(\ell\ge2\) is at most \(\sqrt n\) and is a constant multiple of \(\sqrt n\) at \(\ell=\lfloor\sqrt n\rfloor\) when \(n\) is large. Using (2) at that legitimate integer distance proves (3) in both graph classes. In fact the exact two-parameter assertion implies that a sequence of marked trees whose ratio attains the leading coefficient \(1/4\) must have
\(\log\ell/\log n\to1/2\): by (11),(19), any fixed slack from exponent \(1/2\) incurs a fixed leading deficit. This is a necessary condition on maximizing sequences, not a characterization of their internal tree shapes.

## 7. Prior work

[C] Rafael Chiclana, *Nonconcentration of hitting times for random walks on graphs*, arXiv:2605.17513v1, May 17, 2026, https://arxiv.org/html/2605.17513v1 . Actual Theorem 1.1 and Corollary 1.5 prove general and tree logarithmic-order variance bounds; Lemmas 3.1–3.3 and §8 give the electrical stopped energy argument and tree resistance refinement, fully credited. Appendix B invokes the earlier NPZ bounded-degree construction. The short arXiv:2312.07726 predecessor by the same author is explicitly marked obsolete in favor of the joint line; it gives logarithmic order, not the present sharp tree coefficient.

[NPZ] J. Norris, Y. Peres, A. Zhai, *Surprise probabilities in Markov chains*, Combinatorics, Probability and Computing 26(4) (2017), 603–627. Claim 2.2, Lemma 2.3 and Remark 2.4 supply bounded-degree logarithmic-order concentration examples; [C, Appendix B] quotes their expectation and variance orders. No first demonstration of sharp logarithmic order is claimed here.

[H] Zixuan He, *Sharp graph-size order for local hitting probabilities at bounded degree*, WRS-P004543 v1, December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P004543/v/1/ . Actual Theorem 1 answers the remaining pointwise bounded-degree square-root-logarithm question in [C, Remark 7.2]. That question and its solution are distinct from the normalized tree variance extremum here.

Closest neighboring current work: Lluis Eriksson, *A greatest hitting time in increasing convex order*, AIRR-2027-1A8TTFKMP39X3B5D v1, January 2, 2027, actual Theorem 1 maximizes the increasing convex hitting time in arbitrary order-\(n\ge105\) graphs by a lollipop. It concerns maximum unnormalized hitting time, not minimal normalized variance or the tree size–distance tradeoff. Eriksson, *Sharp exponential approximation for stationary hitting times at a prescribed relaxation ratio*, ARR-2026-6JB9W74VTV9BTBGW v1, December 25, 2026, actual Theorems 1–2 concern stationary hitting-time exponential TV and survival envelopes for a prescribed relaxation-to-mean ratio, also distinct.

This manuscript makes no claim for bounded degree pointwise hitting probabilities, the unrestricted graph optimal variance coefficient, or a limiting distribution of the optimal tree hitting time. Two independent mathematical-statement rankings of the native AIRR catalogue (5,395 records) and WRS index (14,045 titles) on January 2, 2027, together with direct current and Hexagon searches and actual primary-source checks, found no equivalent exact sharp distance constant and uniform size–distance logarithmic phase, as distinguished from the credited logarithmic-order and pointwise results above. This is a scoped search rather than an exhaustive priority or peer-review claim. Three additional research readers (including the coordinating reader) independently reconstructed the full proof and reported no remaining mathematical issue.