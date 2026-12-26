# Universal longest increasing subsequences of conjugation-invariant permutations: incomparable-pair Poisson interpolation
Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact pre-audit source SHA256: b8dd7aa27676bdfe636b7e27d4a93834bac1ecfb73ab45e75ffe08d99ed933f1.

## 1. Target and theorem
Victor Dubach, *A geometric approach to conjugation-invariant random permutations*, Probability Theory and Related Fields 194 (2026), 245–298, DOI 10.1007/s00440-025-01449-7, arXiv:2402.10116v4, §2.1, Conjecture 2.5 asks for convergence of LIS divided by \(\sqrt n\) to 2 in probability when conjugation-invariant permutations have \(o_{\mathbb P}(\sqrt n)\) fixed points. The published open-access source is https://link.springer.com/article/10.1007/s00440-025-01449-7 . Its Proposition 2.3 and Corollary 2.4 already give the matching lower bound under the relevant assumptions; the upper constant supplied there for the general no-fixed-point case is \(2\sqrt3\). We credit its geometric representation by independent vertex labels, classical uniform-permutation LIS asymptotics, Baik–Rains involution results, and Kammoun's few-cycle results. The gap addressed here is the exact universal upper constant 2, without any restriction on the number or types of nontrivial cycles.

**Theorem.** Write \({\cal D}_n\) for the cycle types of permutations of \(n\) having no fixed points. If \(P_\rho\) is uniform in the conjugacy class of \(\rho\in{\cal D}_n\), then for every \(\epsilon>0\),
\[
\sup_{\rho\in{\cal D}_n}{\mathbb P}\{\operatorname{LIS}(P_\rho)>(2+\epsilon)\sqrt n\}\longrightarrow0.
\]
In consequence, using the lower bound already established by Dubach, if \(\tau_n\) is any conjugation-invariant random permutation of \(n\) and its fixed-point count \(F_n=o_{\mathbb P}(\sqrt n)\), then
\[
\frac{\operatorname{LIS}(\tau_n)}{\sqrt n}\xrightarrow{\mathbb P}2.
\]
No fluctuation, critical fixed-point transition, or Tracy–Widom assertion is made.

## 2. Representation and notation
Fix a permutation \(\rho\) without fixed points on vertices \([n]\). Give its vertices independent labels \(X_i\) uniform on \([0,1]\). Define the point set
\[
{\cal P}_\rho=\{(X_i,X_{\rho(i)}):1\le i\le n\}.
\]
Almost surely all labels are distinct. Ranking the labels gives a uniform random bijection from vertices to ranks, so the rank permutation is uniform in the conjugacy class of \(\rho\). Its LIS is exactly the maximum length of a chain with both coordinates strictly increasing in \({\cal P}_\rho\). Call this function \(L(P)\) for a finite point configuration \(P\), and \(L_R(P)=L(P\cap R)\) for a rectangle \(R\). Treat configurations as finite multisets if necessary; a repeated point cannot appear twice in a strict chain. For finite configurations \(P,Q\), we use
\[
L_R(P\cup Q)\le L_R(P)+L_R(Q),
\]
because every chain splits into its component subsequences. This is deterministic and does not require independence.

We use the classical theorem that for \(k\) iid points uniform on a product \(I\times J\) of two intervals of positive lengths, their LIS divided by \(\sqrt k\) tends to 2 in probability as \(k\to\infty\). This follows by ranking each coordinate and applying the uniform permutation result (Logan–Shepp and Vershik–Kerov). The same law holds if \(I,J\) are measurable subsets of \([0,1]\) of positive measure with atomless normalized Lebesgue laws, because independently ranked iid coordinates again give a uniform permutation. It follows in particular that a uniform Poisson process of intensity \(bn\) restricted to a fixed positive-area rectangle \(R\) has
\[
\frac{L_R}{\sqrt{n|R|}}\xrightarrow{\mathbb P}2\sqrt b
\]
for fixed \(b>0\): condition on the Poisson number of points, divide by its square root, and use concentration of the count.

## 3. Incomparable-pair stochastic domination
The following finite-intensity Poisson comparison is the central observation.

**Lemma 1.** Let \(S\) have a probability law \(\nu\) on \([0,1]^2\) invariant under transposition \(p=(x,y)\mapsto p^T=(y,x)\). Assume \(\nu\{x=y\}=0\). Take a Poisson number with mean \(a\) of independent singleton points with law \(\nu\), and independently a Poisson number with mean \(b\) of independent parent points with law \(\nu\), each parent contributing both \(p,p^T\). For every fixed rectangle \(R\), the LIS \(L_R\) of the combined process is stochastically dominated by \(L_R\) of a Poisson process with total intensity measure \((a+2b)\nu\).

*Proof.* For any fixed finite configuration \(P\) and a pair \(p,p^T\) off the diagonal, these two points are incomparable in the strict product order. No strict increasing chain uses both. Therefore
\[
L_R(P\cup\{p,p^T\})
=\max\{L_R(P\cup\{p\}),L_R(P\cup\{p^T\})\}.
\]
This identity remains true if one or both points are outside \(R\) (an outside point contributes nothing). For a bounded nondecreasing real function \(\phi\) on the nonnegative integers, put \(H(P)=\phi(L_R(P))\). The identity and monotonicity of \(H\) give
\[
H(P+\{p,p^T\})-H(P+\{p\})-H(P+\{p^T\})+H(P)\le0.
\tag{1}
\]
Indeed the first term is the maximum of the middle values, so the difference equals \(H(P)\) minus their minimum, which is nonpositive.

For \(0\le t\le1\), let \(P_t\) combine independent Poisson components: singleton intensity \(a\nu\); paired parents of intensity \(tb\nu\); and two singleton processes each of intensity \((1-t)b\nu\). The pair parents are mapped to their two offspring as before. Write \(G(t)=\mathbb EH(P_t)\). For a finite intensity Poisson process with intensity \(\lambda\nu\), differentiating the conditional-on-count expansion gives the derivative of the expected bounded functional with respect to \(\lambda\) as
\[
\int \mathbb E[H(P+\{p\})-H(P)]\,\nu(dp).
\]
The same calculation holds for any independent component (with the other components as background), including a paired-parent insertion. To justify differentiation, the Poisson probability series and its first derivative are absolutely and locally uniformly convergent for bounded observables; at zero use a one-sided derivative. By the chain rule and transpose invariance (one of the singleton insertion integrals may be written with \(p^T\)),
\[
G'(t)=b\int \mathbb E[
H(P_t+\{p,p^T\})-H(P_t+\{p\})-H(P_t+\{p^T\})+H(P_t)]\,\nu(dp)
\le0.
\]
Thus \(G(1)\le G(0)\). The process at \(t=0\) is ordinary Poisson with intensity \((a+2b)\nu\), while at \(t=1\) it is the stated singleton/pair process. Taking \(\phi(k)={\bf1}_{\{k\ge m\}}\) for every integer \(m\) proves stochastic domination. \(\square\)

The lemma needs neither full submodularity of LIS nor independence of the two members of a pair. It uses exactly the incomparable-pair identity, which is why it does not erroneously compare decreasing subsequences (a reciprocal pair is comparable in the decreasing order).

## 4. Local upper bounds uniformly in the cycle type
Fix a rectangle \(R=I\times J\) with intervals of positive lengths in \([0,1]\). Set \(U=I\cup J\) and \(u=|U|>0\), with Lebesgue length. Hence \(R\subset U^2\). The set \(U\) is allowed to be disconnected. Fix also \(\eta>0\). All probability estimates below are uniform in the fixed-point-free permutation \(\rho\); the rectangle and \(\eta\) are held fixed as \(n\to\infty\).

Reveal just the independent Bernoulli indicators \(B_i={\bf1}_{\{X_i\in U\}}\), not the labels themselves. Conditional on these indicators, the labels at retained vertices are independent uniform on \(U\) (and the other labels independently uniform on its complement if that has positive measure). Retain all directed edges \(i\to\rho(i)\) with both endpoints in \(U\). Let \(D\) be their total number, counting both directions of a 2-cycle. Since no edge is a loop,
\[
\mathbb ED=nu^2.
\]
Changing one \(B_i\) affects at most two directed edges and thus changes \(D\) by at most 2. Consequently the bounded-differences inequality gives
\[
\sup_\rho\mathbb P\{D>(1+\eta)nu^2\}\to0.
\tag{2}
\]

On each cycle of length at least 3, call a retained edge bad if either of its neighboring edges along the cycle is also retained. Otherwise it is a good singleton. A retained 2-cycle is instead designated as a good reciprocal pair and neither of its edges is bad. Write \(D_{\rm bad}\) for the number of bad directed edges. For a cycle of length at least 3 the endpoints of two neighboring edges are three distinct vertices. A bad edge implies inclusion of one of these two triples of vertices in \(U\). Thus
\[
\mathbb ED_{\rm bad}\le2nu^3.
\]
Changing one membership indicator can affect only the bad status of edges incident to that vertex and their immediate neighboring edges in the cycle; at most 6 summands, independent of cycle length. Bounded differences therefore give
\[
\sup_\rho\mathbb P\{D_{\rm bad}>3nu^3\}\to0.
\tag{3}
\]
Equations (2) and (3) also hold when \(u=1\), where indicators are deterministic. For example the usual bound \(\mathbb P(D-\mathbb ED\ge t)\le\exp[-2t^2/(4n)]\) suffices for (2), and the bound with denominator \(36n\) suffices for (3) at \(t=nu^3\).

### 4.1 The bad edges
The bad edges lie on cycles of length at least 3. Ignoring orientation leaves a graph of maximum degree 2, without parallel edges; it is a disjoint union of paths and cycles. Color its edges into three matchings by any rule depending only on \(\rho\) and the membership indicators. This exists by alternating two colors on paths/even cycles and using a third on one edge of odd cycles. In each matching all endpoints are distinct. Conditional on the membership indicators, the points \((X_i,X_{\rho(i)})\) in that matching are thus iid uniform on \(U^2\). No independence between the three color classes is asserted or needed.

On event (3)'s complement, each class has at most \(M_n=\lceil3nu^3\rceil\) points. For a single class we may couple to \(M_n\) iid uniform points on \(U^2\) by adding unused independent points, since existing points have exactly the iid conditional law. The LIS of the class inside \(R\) is at most that of the enlarged configuration on \(U^2\). As \(M_n\to\infty\), the classical uniform-permutation theorem gives \(L/\sqrt{M_n}\to2\) in probability. In particular, with probability tending to one, uniformly in the membership conditions satisfying the count event, the class LIS is at most \(3\sqrt{M_n}\). Three classes and deterministic subadditivity show that
\[
\sup_\rho\mathbb P\{L_R(P_{\rm bad})>16\sqrt n\,u^{3/2}\}\to0,
\tag{4}
\]
since \(9\sqrt3<16\) and \(M_n/(nu^3)\to3\). The numerical constant 16 is immaterial; we record a fixed one uniform across rectangles.

### 4.2 Good singletons and pairs
Good singleton edges do not share endpoints with any other retained edge on their cycles, by definition. The 2-cycles are disjoint from every other cycle. Thus all good components (singletons and reciprocal pairs) have disjoint vertex sets. Conditional on memberships, write their counts as \(n_1,n_2\). The singleton points are independent uniform on \(U^2\), the pair parents are independent uniform on \(U^2\), each giving the two mutually transposed points. Between different components the labels are independent. Choose a deterministic representative edge per pair, depending only on its vertex identities, not labels. This makes its parent point uniform independently of all others.

We prove a conditional upper bound for every membership vector satisfying \(D\le(1+\eta)nu^2\). In particular \(n_1+2n_2\le(1+\eta)nu^2\). Generate independent infinite sequences of uniform singleton points and uniform pair parents on \(U^2\); the original good cloud has the law of the first \(n_1\) and \(n_2\) elements. Independently take Poisson counts
\[
N_1\sim{\rm Poi}(n_1+\eta nu^2),\qquad
N_2\sim{\rm Poi}(n_2+\eta nu^2).
\]
With probability tending to one uniformly over all these membership vectors, both \(N_i\ge n_i\). For example, Chebyshev bounds either failure probability by \((n+\eta nu^2)/(\eta nu^2)^2=O_{u,\eta}(1/n)\). In the above coupling the fixed-count good cloud is then a subconfiguration of the Poissonized cloud with \(N_i\) elements from each sequence (pairs contributing both points). Monotonicity bounds its tail probability by the Poissonized tail plus \(O_{u,\eta}(1/n)\).

Apply Lemma 1 to \(\nu\) uniform on \(U^2\) and the two displayed Poisson means. The comparator has constant planar intensity on \(U^2\) bounded by
\[
\frac{n_1+2n_2+3\eta nu^2}{u^2}\le (1+4\eta)n.
\]
Restrict to \(R\); this is an ordinary homogeneous Poisson process on that rectangle. By adding independent Poisson points, the comparator there is in turn dominated by intensity \((1+4\eta)n\). As recalled in §2 its LIS divided by \(\sqrt{n|R|}\) converges in probability to \(2\sqrt{1+4\eta}\). This final comparison does not depend on memberships or the cycle type. Adding the probability of the complement of (2), for every fixed \(\zeta>0\) we obtain
\[
\sup_\rho\mathbb P\{L_R(P_{\rm good})>(2\sqrt{1+4\eta}+\zeta)\sqrt{n|R|}\}\to0.
\tag{5}
\]
Every point inside \(R\) necessarily has both labels in \(U\), so is accounted for by one of these two clouds. Fix any \(\xi>0\) and choose fixed \(\eta,\zeta>0\) with \(2\sqrt{1+4\eta}+\zeta<2+\xi\). Equations (4), (5), and subadditivity prove the local bound
\[
\boxed{\quad
\sup_{\rho\in{\cal D}_n}\mathbb P\left\{
L_R({\cal P}_\rho)>(2+\xi)\sqrt{n|R|}+16\sqrt n\,|I\cup J|^{3/2}
\right\}\to0.
\quad}
\tag{6}
\]
Here \(\xi\), \(I,J\) remain fixed; we explicitly do not assert uniform convergence for shrinking rectangles depending on \(n\).

## 5. Chain stitching: the error goes to zero
We pass from finitely many fixed rectangles to all possible increasing chains, with no entropy estimate for a random adaptive chain required. Fix \(0<\delta<1\). Choose an integer \(m\) so that the uniform grid mesh \(h=1/m\le\delta^2\). For fixed \(\xi>0\), (6) holds simultaneously for all positive-area grid rectangles with probability tending to one uniformly in the cycle type, by a finite union bound. We work on this event. Almost surely no random label lies at any grid boundary, an event independent of chain selection.

Take any nonempty strictly increasing chain. Partition greedily into consecutive blocks: begin at the first point; keep adding successive points until the next point would have either coordinate exceed the first point's corresponding coordinate by more than \(\delta\); start the next block at that next point and repeat. In each block the coordinate spans are at most \(\delta\). Consecutive block starting points have difference greater than \(\delta\) in at least one coordinate. The sum of their increments in both coordinates is at most 2 by monotonicity. Consequently the number \(B\) of blocks satisfies \(B\le1+2/\delta\).

For block \(j\), enclose its smallest and largest first coordinates by the grid interval \([a_j,b_j]\) obtained by outward rounding of the endpoints, and analogously \([c_j,d_j]\) for the second coordinates. Their lengths \(w_j=b_j-a_j,\ v_j=d_j-c_j\) are strictly positive, even for singleton blocks because no label is on a grid boundary. Each width is at most \(\delta+2h\). The unrounded within-block first-coordinate spans sum to at most 1, as they are disjoint ordered subintervals on the first-coordinate axis, and likewise the second-coordinate spans sum to at most 1. Therefore
\[
\sum_jw_j\le1+2hB,\qquad \sum_jv_j\le1+2hB.
\tag{7}
\]
The grid rectangles may overlap, which is harmless since we only bound each block by the corresponding rectangle LIS. Their union-of-axis-interval lengths \(u_j=|[a_j,b_j]\cup[c_j,d_j]|\) satisfy \(u_j\le w_j+v_j\le2\delta+4h\). Using simultaneous (6), Cauchy–Schwarz and (7), the chain length divided by \(\sqrt n\) is at most
\[
\begin{aligned}
(2+\xi)\sum_{j=1}^B\sqrt{w_jv_j}+16\sum_{j=1}^B u_j^{3/2}
&\le (2+\xi)\sqrt{\Big(\sum_jw_j\Big)\Big(\sum_jv_j\Big)}
 +16B(2\delta+4h)^{3/2}\\
&\le (2+\xi)[1+2h(1+2/\delta)]
+16(1+2/\delta)(2\delta+4h)^{3/2}.
\end{aligned}
\tag{8}
\]
The final deterministic expression is \(2+\xi+O_\xi(\delta)+O(\sqrt\delta)\) as \(\delta\downarrow0\) with \(h\le\delta^2\). This bound applies to every chain, including a maximizing one, on the same simultaneous event.

For given \(\epsilon>0\), choose \(\xi<\epsilon/2\), then choose \(\delta>0\) sufficiently small that (8) is less than \(2+\epsilon\), and fix a mesh as described. Only now take \(n\to\infty\). The simultaneous event has probability tending to one uniformly in \(\rho\), proving the first theorem. The order of limits is important: no grid-size-versus-\(n\) assumption is hidden.

## 6. Fixed points and arbitrary conditional cycle laws
For a general conjugation-invariant \(\tau_n\), conditional on its full cycle type the permutation is uniform in the corresponding class. Delete its fixed points and renumber the remaining ranks monotonically. Conditional on cycle type, this is uniform in the fixed-point-free class of size \(m=n-F_n\) and with the remaining cycle type. This follows either by counting the uniform labels of the deleted and retained vertices or from the geometric representation: ranking the independent labels of the nonfixed vertices alone gives precisely that class. Any increasing subsequence of the original permutation contains at most \(F_n\) deleted ranks, and the remaining ranks give an increasing subsequence of the reduced permutation. Thus
\[
\operatorname{LIS}(\text{reduced})\le\operatorname{LIS}(\tau_n)\le F_n+\operatorname{LIS}(\text{reduced}).
\]
Under \(F_n=o_{\mathbb P}(\sqrt n)\), \(m/n\to1\) in probability and \(m\to\infty\) in probability. For every \(\epsilon>0\), the uniform upper result at size \(m\), conditionally on cycle type, fails with probability bounded by a deterministic sequence converging to zero as \(m\to\infty\); averaging gives unconditional failure probability tending to zero. The displayed inequality therefore gives the upper limit 2 on the original scale. Dubach's established lower bound in Proposition 2.3 or Corollary 2.4 gives the reverse bound in probability, proving the stated Conjecture 2.5 in its precise scope. In particular, no assumption on the number of 2-cycles or other cycles is needed.

## 7. Prior and scope
- Dubach's main source arXiv:2402.10116v4 and published §2.1 explicitly leave this conjecture; its geometric cycle-label construction and general lower bound are essential prior work, credited throughout.
- Dubach's 2025 dissertation, chapter on conjugation-invariant permutations (https://docnum.univ-lorraine.fr/public/DDOC_T_2025_0061_DUBACH.pdf), indexed pp.172 and 177–178, likewise describes the increasing-subsequence problem as only bounded up to multiplicative factors, while establishing full decreasing-subsequence asymptotics.
- Kammoun's *Monotonous subsequences and the descent process of invariant random permutations*, arXiv:1805.05253, and *Universality for random permutations and some other groups*, arXiv:2012.05845, cover strong conclusions for cycle-count-controlled classes; the present theorem applies even to linear numbers of short cycles. The Baik–Rains involution theorem is not new here. Uniform-permutation LIS asymptotics are classical.
- Borga–Dubach, *The longest increasing subsequences of Luce permutations and permutons*, arXiv:2610.30382v2, addresses Luce weights and a variational permuton model, not arbitrary conjugacy classes. Live repository search at indexed main 14d0c2451ddbe9e1f6e072e316e2a545d9b362a8 found the separate December 25 Luce optimizer packet but no corresponding 2402.10116 conjecture solution. Source/title/current author searches including the exact conjecture and indexed Left to Solve and aiXiv domains found no matching proof, but this is not a complete priority certification; the independent cold reviews are now recorded; complete priority certification remains outstanding.
- The mechanism is the local separation by membership in a small union of axis intervals, retaining most edges as independent singletons or reciprocal pairs. The latter have a universal Poisson LIS stochastic comparison because they are incomparable. The adjacent-edge contribution is of order \(u^{3/2}\sqrt n\) locally, which vanishes under deterministic stitching. The exact upper constant is not inferred from an unproved convergence of a dependent point process to Poisson.
- This manuscript does not address the genuinely different critical regime \(F_n/\sqrt n\to\alpha>0\) or any fluctuation scaling, rate, or large-deviation theorem. No accepted or first-priority claim is made.
