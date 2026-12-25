# The exact covariance-operator criterion for random sparse reconstruction in zero-field ferromagnetic Ising systems, with a sharp regular-tree phase diagram

**Candidate research manuscript, December 25, 2026.** Independent mathematics and priority review required.

## Abstract

We prove a sharp covariance-operator criterion for zero-field ferromagnetic Ising measures on arbitrary finite graphs, their marginals, and finite-dimensional limits: the optimal uniform linear clue coefficient for every independent-of-spins random reveal distribution is the top covariance eigenvalue. Along arbitrary sequences, random sparse reconstruction occurs exactly when these eigenvalues tend to infinity, in which case independent Bernoulli samples give full nondegenerate Boolean reconstruction. This includes every weighted tree with any gaugeable edge signs. We give a dimension-uniform sharp phase diagram for random sparse reconstruction of the free Ising measure on the regular tree. Put \(b=d-1\) and \(\theta=|\tanh\beta|\). If \(\theta\sqrt b<1\), arbitrary finite marginals, arbitrary independent-of-spins random reveal sets, and every square-integrable observable satisfy the sharp uniform bound
\[
\mathbb E\,\operatorname{clue}(f\mid U)
\le \min\left\{1,\frac{1-\theta^2}{(1-\sqrt b\,\theta)^2}\delta(U)\right\},
\]
where \(\delta(U)=\max_x \mathbb P(x\in U)\). The coefficient is optimal as a uniform linear bound over real \(L^2\) observables. If \(\theta\sqrt b\ge1\), every exhaustion admits full nondegenerate Boolean reconstruction from vanishing-density Bernoulli samples. In particular, the literal Question 8.9(a) of Galicza and Pete (2026), which includes the endpoint \(1-2\epsilon=1/\sqrt{d-1}\), has a negative answer at that endpoint and a positive answer at every strict intermediate temperature. The upper argument applies to arbitrary correlated reveal sets, not only independent Bernoulli samples. It uses the averaged conditional-expectation operator and a weighted Hamming contraction whose tree weight is adapted to an end. The lower argument uses the exact leaf covariance, a fourth-moment bound, and threshold averaging.

## 0. General zero-field ferromagnets: the exact covariance criterion

The regular-tree theorem below has a general form. Let \(W\) be a finite graph (degrees and graph size need not be bounded), with finite nonnegative edge interaction strengths \(J_{xy}\) absorbing inverse temperature. Its zero-field ferromagnetic Ising measure has mass function proportional to
\[
\exp\left(\sum_{xy\in E}J_{xy}\sigma_x\sigma_y\right).
\]
Let \(\mu_F\) be its marginal on any nonempty subset \(F\subset W\), and let
\[
K_F(x,y)=\mathbb E_{\mu_F}[\sigma_x\sigma_y],\qquad
\Lambda_F=\lambda_{\max}(K_F).
\]
Zero-field global spin symmetry gives centered individual spins, so \(K_F\) is the ordinary covariance matrix, positive semidefinite with diagonal one. Its entries are nonnegative by the first Griffiths inequality. The definition of clue and revealment is in §1 below.

**Theorem 0A (optimal general revealment constant).** For every such law, every real \(L^2\) function \(f=f(\sigma_F)\), and every independent-of-the-spins random subset \(U\subset F\), irrespective of the dependencies within \(U\),
\[
\mathbb E_U\operatorname{clue}(f\mid U)\le
\min\{1,\Lambda_F\delta(U)\}.
\tag{G1}
\]
The coefficient \(\Lambda_F\) is optimal even considering just independent Bernoulli(\(p\)) reveals as \(p\downarrow0\) on the given finite \(F\) and real linear observables. More quantitatively, some nonnegative-coefficient linear observable \(f=\sum_x a_x\sigma_x\) satisfies
\[
\mathbb E_U\operatorname{clue}(f\mid U)\ge
\frac{p\Lambda_F}{1-p+p\Lambda_F},\qquad 0<p\le1 .
\tag{G2}
\]
Both conclusions also hold for any finite-dimensional weak limit of such marginal laws, including limits with zero-probability configurations.

**Theorem 0B (all sequences, exact phase criterion).** Let \(\mu_n\) be any sequence of zero-field ferromagnetic Ising measures on finite graphs or their finite marginals, or finite-dimensional weak limits of such laws, on coordinate sets \(F_n\), with covariance matrices \(K_n\) and top eigenvalues \(\Lambda_n\). There is random sparse reconstruction, in the sense that for some Boolean functions and independent-of-spins random subsets with revealment tending to zero the expected clue stays bounded away from zero, if and only if
\[
\Lambda_n\longrightarrow\infty .
\tag{G3}
\]
In this case there is in fact full, nondegenerate Boolean random-sparse reconstruction by independent Bernoulli reveals. If the sequence \(\Lambda_n\) is unbounded but does not tend to infinity, these assertions of full-sequence reconstruction fail, while a subsequence tending to infinity admits full reconstruction. In particular, bounded covariance operator norms forbid RSR uniformly for all real \(L^2\) functions and arbitrary reveal sets.

For an infinite-volume law obtained by consistent finite-dimensional limits of zero-field ferromagnetic finite-graph laws, these statements apply along every exhaustion. The numbers \(\Lambda_n\) increase for an increasing exhaustion by the principal-submatrix Rayleigh formula, and their limiting value, finite or infinite, is independent of the exhaustion. This value equals the supremum of covariance quadratic forms on finitely supported unit vectors. Finiteness is precisely boundedness of the covariance matrix as a positive operator on \(\ell^2\): a uniform bound on finite quadratic forms gives a bounded bilinear form by the Cauchy–Schwarz inequality for a positive semidefinite form, then Riesz representation. Thus the original regular-tree question fits a general, exact covariance-operator criterion. If the spin law and coordinates are transitive and the spins are zero-field ferromagnetic, \(\Lambda_F\) equals the common row sum (susceptibility), because that row sum is an eigenvalue and is also an upper bound on the spectral radius. In this special setting the positive susceptibility criterion is already present in Galicza–Pete Theorem 1.6; (G1) gives the sharp converse and the full result does not require transitivity.

### 0.1. The general upper inequality

We first prove (G1) for finite couplings on a finite graph \(W\), hence a full-support marginal on \(F\). Suppose two input configurations on \(F\) differ only at \(x\). For a fixed retained set \(U\) containing \(x\), its two boundary assignments differ only in that pin, and agree at all other retained sites. Extend the common pins at \(U\setminus\{x\}\) to external fields \(g_y=\pm\infty\) at these sites and zero elsewhere in \(W\); take \(h_x=+\infty\), \(h_y=0\) elsewhere. The hypothesis \(\min(|g_y|,h_y)<\infty\) holds at every site.

We invoke the exact all-graph inequality of J. Ding, J. Song and R. Sun, *A new correlation inequality for Ising models with external fields*, Probab. Theory Relat. Fields 186 (2023), 477–492, arXiv:2107.09243, Theorem 1.1, equation (1.3). For every finite graph and nonnegative edge couplings it states, in the above notation,
\[
\langle\sigma_y\rangle_{g+h}-\langle\sigma_y\rangle_{g-h}
\le \langle\sigma_y\rangle_h-\langle\sigma_y\rangle_{-h}.
\tag{G4}
\]
The left side is the spin-mean difference under the two retained data assignments. The right side is the spin-mean difference in the original zero-field model when the sole pin is \(x\). Global spin flip and symmetry show this is exactly \(2\langle\sigma_x\sigma_y\rangle_0=2K_F(x,y)\). The pin interpretation with infinite fields is explicit in the cited theorem; also it follows by taking finite fields to their limiting pinned values. This theorem includes general inhomogeneous nonnegative pair couplings, with all other retained spins allowed arbitrary signs. It is important that the comparison on the right uses the original whole graph \(W\) with its couplings and no common pins, rather than asserting a possibly false comparison with a graph in which unobserved intermediate vertices have been removed.

As in §2 below, use the simultaneous monotone coupling of the two conditional laws on \(W\), e.g. common-uniform heat-bath updates on its unpinned sites. Its disagreement probability at any \(y\in F\) is half the left side of (G4), hence at most \(K_F(x,y)\). Project this coupling onto \(F\). If \(x\notin U\), the retained data agree, so the outputs may be identical.

To choose the weights for the metric, for any \(\varepsilon>0\) let \(K^\varepsilon=K_F+\varepsilon {\bf1}{\bf1}^{\mathsf T}\). It is real symmetric and strictly entrywise positive. A top eigenvector \(w^\varepsilon\) can be chosen strictly positive: maximize the Rayleigh quotient on the unit sphere, replace all coordinates by their absolute values without decreasing it, and use the eigenvector equation to see that no coordinate of this nonnegative eigenvector can vanish. Write \(\Lambda^\varepsilon\) for its top eigenvalue. Then
\[
\sum_y K_F(x,y)w^\varepsilon(y)
\le\Lambda^\varepsilon w^\varepsilon(x).
\tag{G5}
\]
Also \(\Lambda^\varepsilon\to\Lambda_F\) as \(\varepsilon\downarrow0\), by the variational formula (the norm of the perturbation is \(\varepsilon |F|\)). This handles all zero covariance entries, disconnected components and zero couplings without requiring irreducibility of \(K_F\).

Use the same retained set in the two block heat-bath updates and take the weighted Hamming metric with weights \(w^\varepsilon\). The preceding disagreement coupling and (G5) give, for the two states differing only at \(x\),
\[
\mathbb E D(\sigma',\widetilde\sigma')
\le \delta(U)\sum_y w^\varepsilon(y)K_F(x,y)
\le \delta(U)\Lambda^\varepsilon w^\varepsilon(x).
\]
The averaged conditional expectation is a positive semidefinite self-adjoint operator as in (9)–(10) below. Its action contracts the weighted Lipschitz seminorm by at most \(\delta(U)\Lambda^\varepsilon\), first for single flips and then by summing along shortest coordinate-flip paths. Each nonconstant eigenfunction has positive Lipschitz seminorm on this full-support finite cube; thus every eigenvalue on the mean-zero subspace is at most \(\delta(U)\Lambda^\varepsilon\), and also at most one. Apply (10), then send \(\varepsilon\downarrow0\). This proves (G1). This proof credits Ding–Song–Sun for precisely the comparison that makes the all-graph extension possible, and Galicza–Pete for the block dynamics representation and path-coupling strategy. On trees the needed comparison is elementary; Ding–Song–Sun themselves credit Berger–Kenyon–Mossel–Peres Lemma 4.1 for that tree case, and §2 below also includes a direct proof.

To transfer (G1) to finite-dimensional weak limits, identify all the coordinate sets of the approximating marginals with the fixed finite \(F\). Covariance matrix entries and the top eigenvalue are continuous. For any fixed \(f\) defined on the finite cube and any fixed retained set \(S\),
\[
\mathbb E_\mu\big[\mathbb E_\mu(f\mid\sigma_S)^2\big]
=\sum_{z:\mu(\sigma_S=z)>0}
\frac{\big(\sum_{\sigma:\sigma_S=z}f(\sigma)\mu(\sigma)\big)^2}{\mu(\sigma_S=z)}.
\]
This expression is continuous in the probability vector, including at zero denominator interpreted as term zero, since the absolute numerator before squaring is bounded by \(\max|f|\) times the denominator. Means and variances are also continuous. If the limiting function has nonzero variance, divide by it for large approximants; if it is constant under the limiting law the clue is zero by definition. Average over the finite set of possible \(S\), with the prescribed \(U\)-distribution, to pass to the limit. Consequently no full support in the limiting law is needed. This also supplies every fixed finite marginal of a zero-field free infinite-volume Ising weak limit.

### 0.2. Exact lower bound, sharpness, and full reconstruction on arbitrary sequences

In every finite marginal, including the weak-limit class, choose a unit nonnegative top eigenvector \(a\) of \(K_F\) by the same Rayleigh absolute-value argument (strict positivity is unnecessary). Put \(S=\sum_x a_x\sigma_x\); then its mean is zero and variance is \(\Lambda_F\ge1\). If \(U\) is independent Bernoulli(\(p\)), use the unbiased estimator \(T=p^{-1}\sum_{x\in U}a_x\sigma_x\). Conditional on the spins its mean is \(S\) and its variance is \((1-p)\sum_x a_x^2/p=(1-p)/p\). It follows that
\[
\operatorname{Cov}(S,T)=\Lambda_F,\qquad
\operatorname{Var}(T)=\Lambda_F+(1-p)/p.
\]
The estimator \(T\) is measurable with respect to the reveal data, so by conditional orthogonality and Cauchy–Schwarz,
\[
\operatorname{Var}(\mathbb E[S\mid U,\sigma_U])
\ge \operatorname{Cov}(S,T)^2/\operatorname{Var}(T).
\]
Dividing by \(\operatorname{Var}(S)\) proves (G2). Its ratio to \(p\) tends to \(\Lambda_F\) as \(p\downarrow0\). This proves optimality in (G1) for every finite marginal, without requiring any additional small-reveal expansion.

For a sequence with some positive clue lower bound \(c\) at revealments \(\delta_n\to0\), (G1) forces \(\Lambda_n\ge c/\delta_n\to\infty\), proving necessity in (G3). For sufficiency take \(a_n,S_n\) as above and \(p_n=\Lambda_n^{-1/2}\) (for the finitely many initial terms, cap at one). Then
\[
\mathbb E[(T_n-S_n)^2]/\Lambda_n=(1-p_n)/(p_n\Lambda_n)\to0 .
\tag{G6}
\]
To pass from the real statistic to a nondegenerate Boolean one, use the classical zero-field Lebowitz four-spin inequality for ferromagnetic Ising pair interactions (J. L. Lebowitz, *GHS and other inequalities*, Commun. Math. Phys. 35 (1974), 87–92, §2, nonpositivity of the fourth Ursell function at zero field). It states precisely
\[
\langle\sigma_i\sigma_j\sigma_k\sigma_l\rangle_0
\le K(i,j)K(k,l)+K(i,k)K(j,l)+K(i,l)K(j,k).
\tag{G7}
\]
For coincident indices the same inequality follows directly from \(\sigma_i^2=1\) and nonnegativity of two-spin correlations. This is a theorem for arbitrary finite ferromagnetic pair couplings, not only lattice models; it also passes to the specified marginal limits. Both the estimator and the four-spin inequality have antecedents in Galicza–Pete Theorem 1.6 and its proof (see their Section 7.1); our use of a nonnegative covariance eigenvector replaces uniform magnetization, and the lower-tail threshold step gives full nondegeneracy without any graph transitivity or giant-cluster assumption.

Since \(a_n\ge0\), summing (G7) with coefficients \(a_i a_j a_k a_l\ge0\) proves \(\mathbb E S_n^4\le3\Lambda_n^2\). Global spin flip gives symmetry in law of \(S_n\), hence the same Paley–Zygmund estimate as in §5: both tails beyond \(\pm\sqrt{\Lambda_n}/2\) have mass at least \(3/32\). Apply the threshold-averaging argument of §5 with \(s_n=\sqrt{\Lambda_n}\), using (G6). It constructs deterministic thresholds \(t_n\in[-s_n/4,s_n/4]\) and Boolean functions \(2{\bf1}_{\{S_n>t_n\}}-1\), with both signs bounded away from probability zero and one, whose predictors \(2{\bf1}_{\{T_n>t_n\}}-1\) have error probability tending to zero. This proves full nondegenerate Boolean RSR and completes (G3).

### 0.3. Arbitrary weighted trees and the scope of signs

On an arbitrary locally finite tree, with finite edge couplings of either sign and zero external field, take the free spin law using independent bond signs as in (1), with edge-specific correlations \(\tanh J_e\). A deterministic choice of signs at vertices (propagate from any root) gauges every edge to nonnegative coupling, including zero edges. This is possible for a tree because there is no cycle-consistency condition; we do not make this claim for frustrated signed graphs. Under the gauge map the covariance is conjugated by a diagonal sign matrix, whose square is the identity, so its eigenvalues are unchanged. The gauged covariance kernel has entries
\[
K(x,y)=\prod_{e\in[x,y]}|\tanh J_e|,
\]
including the empty product one. For every finite \(F\) its law is the projection of the free law on the finite spanning subtree, so Theorems 0A and 0B apply. Along any exhaustion the sharp criterion is whether this kernel has bounded quadratic form on \(\ell^2\), as described above. This includes arbitrarily irregular degrees, varying couplings, and zero couplings. No growth rate, uniform ellipticity, or transitivity is needed. In the regular constant-coupling tree, §3–4 below compute the exact bounded operator norm and §5 shows its divergence on spheres at and above Kesten–Stigum. Theorem 0B therefore subsumes the sharp regular-tree phase diagram, while the subsequent sections give a fully elementary tree proof independent of Ding–Song–Sun and Lebowitz.

## 1. Statements and original question

Let \(d\ge3\), \(b=d-1\), and let \(\mathbb T_d\) be the infinite \(d\)-regular tree. The free zero-field Ising measure at finite real inverse temperature \(\beta\) is the law obtained by choosing the root spin uniformly from \(\{-1,1\}\) and independently transmitting along each edge with correlation \(\tanh\beta\). Equivalently, if \(\sigma_o\) is uniform and independent of edge signs \(\xi_e\), \(\mathbb P(\xi_e=1)=(1+\tanh\beta)/2\), then
\[
\sigma_x=\sigma_o\prod_{e\in[o,x]}\xi_e .
\tag{1}
\]
This law does not depend on the choice of root. Every finite connected induced subtree has the zero-field free Gibbs law proportional to \(\exp(\beta\sum_{xy}\sigma_x\sigma_y)\). For an arbitrary finite set \(F\subset V(\mathbb T_d)\), its marginal is the projection of this finite-tree Gibbs law on the finite minimal subtree spanning \(F\).

For \(f=f(\sigma_F)\in L^2\) with positive variance and a deterministic subset \(S\subset F\), put
\[
\operatorname{clue}(f\mid S)=
\frac{\operatorname{Var}(\mathbb E[f\mid \sigma_S])}{\operatorname{Var}(f)}.
\tag{2}
\]
If \(U\) is a random subset independent of the entire spin configuration, its revealment is \(\delta(U)=\max_{x\in F}\mathbb P(x\in U)\). The expectation \(\mathbb E_U\operatorname{clue}(f\mid U)\) means the average of (2) over the set \(U\); equivalently the numerator is \(\operatorname{Var}(\mathbb E[f\mid U,\sigma_U])\), since \(U\) is independent of \(f\). For constant \(f\) put clue equal to zero.

Galicza and Pete, *Sparse reconstruction in spin systems II: Ising and other factor of IID measures*, Probab. Theory Relat. Fields 195 (2026), 1359–1454, DOI 10.1007/s00440-025-01395-4, arXiv:2406.09232, Definitions 1.1 and 1.4, use these notions. Their Question 8.9(a), at preprint p.70, asks whether the projected free Ising measures along every exhaustion have no random sparse reconstruction in the regime
\[
\frac{1}{b}<1-2\epsilon\le\frac{1}{\sqrt b},\qquad
\epsilon=(1+e^{2\beta})^{-1}.
\tag{3}
\]
Thus \(1-2\epsilon=\tanh\beta\), and the upper inequality in their printed formulation is nonstrict. They call reconstruction full if the expected clue tends to one, and allow arbitrary random subsets independent of the spins with revealment tending to zero. We use their exact quantifiers. In particular, (3) includes the Kesten–Stigum boundary. Question 8.9(b), concerning arbitrary Benjamini–Schramm approximations, is distinct and is not answered here.

**Theorem 1 (uniform no-reconstruction, sharp constant).** Suppose \(0\le\theta=|\tanh\beta|<1/\sqrt b\). For every finite \(F\subset V(\mathbb T_d)\), every real \(f=f(\sigma_F)\in L^2\), and every random \(U\subset F\) independent of the spins, with arbitrary law,
\[
\mathbb E_U\operatorname{clue}(f\mid U)
\le \min\{1,C_{d,\theta}\delta(U)\}, \qquad
 C_{d,\theta}=\frac{1-\theta^2}{(1-\sqrt b\,\theta)^2}.
\tag{4}
\]
The constant in the linear part is optimal, in the following precise sense: for every \(c<C_{d,\theta}\) there exist a finite \(F\), a nonconstant real linear spin observable \(f\) on \(F\), and arbitrarily small positive Bernoulli revealment \(p\) for which
\[
\mathbb E_U\operatorname{clue}(f\mid U)>c p.
\tag{5}
\]
Consequently no exhaustion admits random sparse reconstruction in this region, even for arbitrary real observables.

**Theorem 2 (full reconstruction at and beyond the boundary).** Suppose \(1/\sqrt b\le\theta<1\). Along every increasing exhaustion \(F_n\uparrow V(\mathbb T_d)\) by finite sets, there are Boolean functions \(f_n:\{-1,1\}^{F_n}\to\{-1,1\}\) with \(\inf_{n\ge n_0}\operatorname{Var}(f_n)>0\) and independent Bernoulli random subsets \(U_n\subset F_n\) of density \(p_n\to0\) such that
\[
\mathbb E_U\operatorname{clue}(f_n\mid U_n)\longrightarrow 1 .
\tag{6}
\]
For both the positive- and negative-coupling free measure, \(1/\sqrt b\) is therefore the exact threshold for full nondegenerate Boolean random-sparse reconstruction along every exhaustion. Theorem 1 answers the strict interior of (3) in the affirmative; Theorem 2 refutes the universal claim of no reconstruction at the permitted equality endpoint. No claim is made about arbitrary finite graph approximations or about Gibbs measures other than the free one.

We may assume \(\beta\ge0\) below. For negative \(\beta\), multiply each spin by \((-1)^{\operatorname{dist}(o,x)}\), a deterministic coordinatewise bijection on the bipartite tree. Formula (1) becomes the positive-coupling model with correlation \(\theta\). This bijection preserves all clue and revealment assertions, and transports Boolean observables back to the original variables.

## 2. One-boundary-spin influence in a finite subtree

Let \(H\) be any finite connected subtree. Its Gibbs law has coupling \(\beta\ge0\) along edges, and the arguments below even allow arbitrary finite external fields at vertices. Fix a subset \(S\subset V(H)\) of pinned spins and two assignments on \(S\) agreeing except at one \(x\in S\), with the spin at \(x\) respectively \(+\) and \(-\). Denote the two resulting conditional laws by \(\mu^+\) and \(\mu^-\).

There is a simultaneous coordinatewise monotone coupling, with \(\sigma_y^+\ge\sigma_y^-\) for every \(y\). One direct construction is to run common-uniform single-site heat-bath updates on the unpinned vertices in both systems from respectively the maximal and minimal configurations. For finite \(\beta\) and finite fields these chains are finite, irreducible and aperiodic (if there are no unpinned vertices, use the fixed configurations). The single-site probability of \(+\) increases in every neighbor spin because \(\beta\ge0\). Thus order is preserved; a subsequential limit in time has the two stationary conditional marginals and is still ordered. Pinned spins are also ordered. In such a coupling the disagreement probability at \(y\) equals the difference of the two marginal probabilities of \(+\).

We claim
\[
\mathbb P(\sigma_y^+\ne\sigma_y^-)
\le \theta^{\operatorname{dist}(x,y)}
\tag{7}
\]
for every \(y\in V(H)\), with the value one at \(y=x\). If a common pinned vertex separates \(x\) from \(y\), the conditional laws in the component containing \(y\) coincide, by factorization on the tree. Otherwise marginalize all off-path branches of the simple path \(x=x_0,x_1,\dots,x_k=y\), keeping their fixed pins; each gives a positive factor depending only on its unique attachment spin. The path therefore has nearest-neighbor coupling \(\beta\) and some vertex fields. After integrating the part of the path after \(x_i\) into an effective field \(h_i\), the Markov transition at \(x_i\) given the previous spin \(s\) has probability
\[
\mathbb P(\sigma_{x_i}=+\mid \sigma_{x_{i-1}}=s)
=\frac{1+\tanh(h_i+\beta s)}2 ,
\]
where \(h_i\) is the same in the two boundary problems: it uses only downstream fields and common pins. The difference between these probabilities for \(s=+\) and \(s=-\) is at most \(\tanh\beta\). Indeed, for \(t=\tanh h_i\) and \(q=\tanh\beta\), the difference is \(q(1-t^2)/(1-q^2t^2)\le q\). For a two-state transition, differences of the input probability of \(+\) are multiplied by exactly this transition difference. Iteration along the path yields (7). This argument is valid also for pinned \(y\ne x\) (the difference is then zero). The coupling bound therefore holds simultaneously at all sites.

For later use, (7) applies to any marginal on \(F\), and conditional observations on \(S\subset F\). Simply take the minimal connected subtree \(H\) containing \(F\), use the above coupling there, and project onto \(F\). Intermediate vertices not in \(F\) are integrated out, not spuriously treated as absent edges.

## 3. A weighted tree sum and the averaged projection operator

Orient the infinite tree towards any fixed end (equivalence class of infinite rays). Every vertex then has one parent towards the end and \(b\) children away from it. Choose an integer height function \(h\) with height decreasing by one towards the end and increasing by one away from it; it is determined up to an additive constant. Define
\[
w(x)=b^{-h(x)/2}>0 .
\]
For any \(x\) and \(k\ge1\), a geodesic of length \(k\) from \(x\) first takes \(a\) steps towards the end and then \(k-a\) steps away, for exactly one \(0\le a\le k\). The endpoint weight ratio is \(b^{a-k/2}\). If \(a=0\), there are \(b^k\) endpoints; if \(a=k\), one. If \(0<a<k\), the first away step must avoid the edge just traversed towards the end, leaving \(b-1\) choices and \(b\) choices at each subsequent step, hence \((b-1)b^{k-a-1}\) endpoints. Therefore
\[
\sum_{y:\operatorname{dist}(x,y)=k}\frac{w(y)}{w(x)}
=\left(2+(k-1)\frac{b-1}{b}\right)b^{k/2}.
\]
Writing \(r=\sqrt b\,\theta<1\), this gives the exact and uniform sum
\[
\sum_y\theta^{\operatorname{dist}(x,y)}w(y)
=w(x)\left(1+\frac{2r}{1-r}
+\frac{(b-1)r^2}{b(1-r)^2}\right)
=C_{d,\theta}w(x).
\tag{8}
\]
For \(\theta=0\) interpret \(0^0=1\) in this sum.

For the free Ising marginal \(\mu_F\) define a transition kernel \(P\) on the finite set \(\{-1,1\}^F\) as follows: draw \(U\) independently of the input, retain the input spins at \(U\), and sample all other spins from their correct conditional marginal law given the retained values. Thus as a linear operator on \(L^2(\mu_F)\),
\[
Pf=\mathbb E_U \mathbb E_{\mu_F}[f\mid\sigma_U].
\tag{9}
\]
Each conditional-expectation operator is a self-adjoint orthogonal projection, so \(P\) is self-adjoint and positive semidefinite, fixes constants, preserves expectation, and all its eigenvalues lie in \([0,1]\). For centered \(f\),
\[
\langle f,Pf\rangle
=\mathbb E_U\|\mathbb E[f\mid \sigma_U]\|_2^2
=\operatorname{Var}(f)\,\mathbb E_U\operatorname{clue}(f\mid U).
\tag{10}
\]
Consider the weighted Hamming metric \(D(\eta,\eta')=\sum_{y\in F}w(y)\mathbf1_{\{\eta_y\ne\eta'_y\}}\). For two inputs differing only at \(x\), couple their transitions using the same \(U\). If \(x\notin U\), retained boundary data agree and the two outputs can be identical. If \(x\in U\), use the coupling (7) with all common pinned spins fixed. It follows that
\[
\mathbb E D(\eta_{\rm new},\eta'_{\rm new})
\le \mathbb P(x\in U)\sum_{y\in F}w(y)\theta^{\operatorname{dist}(x,y)}
\le \delta(U)C_{d,\theta}w(x).
\tag{11}
\]
This holds without any independence among the site membership indicators of \(U\).

For any real function \(g\) on the finite cube, let \(L(g)\) be its Lipschitz seminorm for \(D\). By comparing paired updates in (11),
\[
|Pg(\eta)-Pg(\eta')|\le L(g)\,\delta(U)C_{d,\theta}D(\eta,\eta')
\]
when the inputs differ at one coordinate. Every pair of configurations is connected by single-coordinate flips whose total metric length equals their mutual distance, so the same inequality holds for every pair. Consequently
\[
L(Pg)\le \delta(U)C_{d,\theta}L(g).
\tag{12}
\]
Every nonconstant eigenfunction of \(P\) has finite strictly positive Lipschitz seminorm, because the cube is finite, has positive mass everywhere, and all weights are positive. If its eigenvalue is \(\lambda\), (12) gives \(|\lambda|\le\delta(U)C_{d,\theta}\). In particular this bounds the largest eigenvalue on the mean-zero subspace even when \(P\) is not irreducible. Its independent bound \(\lambda\le1\) follows from the orthogonal-projection description. By the finite-dimensional spectral theorem and (10), this proves (4).

## 4. Optimality of the uniform linear constant

Continue with \(r<1\). Let \(A\) be the adjacency operator on \(\ell^2(V(\mathbb T_d))\), and let \(K\) be the kernel \(K(x,y)=\theta^{\operatorname{dist}(x,y)}\). The Schur estimate (8) with the positive weights \(w\) implies \(\|K\|_{2\to2}\le C_{d,\theta}\) (apply weighted Cauchy–Schwarz to a finitely supported vector and use the symmetric weighted row bound in both indices). The analogous weighted row bound for adjacency gives \(\|A\|\le2\sqrt b\), since the parent contributes \(\sqrt b\) and the \(b\) children together contribute \(\sqrt b\).

The supremum of the Rayleigh quotient of \(A\) equals \(2\sqrt b\). To see the lower bound, fix an ordinary root \(o\), take a vector \(u_R(x)=b^{-\operatorname{dist}(o,x)/2}\) on the ball of radius \(R\), zero outside, and observe
\[
\|u_R\|_2^2=1+(d/b)R,\qquad
\langle u_R,Au_R\rangle=2dR/\sqrt b .
\]
Their ratio tends to \(2\sqrt b\). Thus \(B=(1+b\theta^2)I-\theta A\) is a strictly positive invertible self-adjoint bounded operator, with infimum of spectrum \((1-\sqrt b\,\theta)^2\). Entrywise multiplication on finitely supported vectors gives
\[
BK=(1-\theta^2)I,
\]
since for \(x\ne y\) there is one neighbor of \(x\) one step closer to \(y\), and \(b\) farther, while for \(x=y\) there are \(d\) neighbors at distance one. The bounded operators therefore satisfy
\[
K=(1-\theta^2)B^{-1},\qquad
\|K\|=C_{d,\theta}.
\tag{13}
\]
This includes \(\theta=0\), where \(K=I\). By positivity and density of finitely supported vectors, the supremum of the largest eigenvalues \(\Lambda_F\) of finite principal covariance matrices \(K_F\) is exactly \(C_{d,\theta}\).

For a fixed finite \(F\), use a unit eigenvector \(a=(a_x)_{x\in F}\) of \(K_F\) for \(\Lambda_F\), and let \(f=\sum_x a_x\sigma_x\). The free measure has centered symmetric spins and covariance \(K_F\), by (1). Thus \(\operatorname{Var}(f)=\Lambda_F>0\). As each individual spin is uniform in \(\{-1,1\}\), \(\operatorname{Var}(\mathbb E[f\mid\sigma_x])=(K_F a)_x^2\). For independent Bernoulli(\(p\)) reveals on this fixed \(F\), the empty set contributes zero to the average clue, each singleton probability is \(p(1-p)^{|F|-1}\), and the total probability of two or more revealed sites is \(O_F(p^2)\). Hence
\[
\lim_{p\downarrow0}\frac{\mathbb E_U\operatorname{clue}(f\mid U)}p
=\frac{\|K_Fa\|_2^2}{a^\top K_Fa}=\Lambda_F .
\]
Taking finite \(F\) with \(\Lambda_F\) arbitrarily close to \(C_{d,\theta}\) proves (5). This is sharpness of the uniform constant for real observables; no matching optimal Boolean coefficient is asserted.

## 5. Full nondegenerate Boolean reconstruction at and above the boundary

Assume \(b\theta^2\ge1\). Fix an ordinary vertex \(o\) and let \(L_m\) denote the distance-\(m\) sphere around it, \(m\ge1\). Write \(N_m=|L_m|=d b^{m-1}\), \(S_m=\sum_{x\in L_m}\sigma_x\), and \(s_m^2=\operatorname{Var}(S_m)\). For each fixed leaf \(x\), the other leaves whose least common ancestor with \(x\) is \(k\) levels above the leaf are at distance \(2k\). There are \((b-1)b^{k-1}\) of these for \(1\le k<m\), and \((d-1)b^{m-1}\) for \(k=m\) (the last common ancestor is the root). Therefore by (1),
\[
\begin{aligned}
s_m^2/N_m
&=1+(b-1)\sum_{k=1}^{m-1}b^{k-1}\theta^{2k}
 +(d-1)b^{m-1}\theta^{2m}.
\end{aligned}
\tag{14}
\]
This grows without bound whenever \(b\theta^2\ge1\). At equality the sum is exactly \((b-1)(m-1)/b\) and the final term is one, giving \(s_m^2/N_m=2+(b-1)(m-1)/b\). The source's suggestion of bounded normalized variance in the intermediate regime is thus inapplicable to the printed critical endpoint, already on spheres.

We next obtain a uniform nondegeneracy estimate for thresholding \(S_m\), without assuming a central limit theorem. For any four vertex labels \(x_1,x_2,x_3,x_4\) (repetitions allowed), (1) gives
\[
\mathbb E\prod_{j=1}^4\sigma_{x_j}=\theta^{|E_{\rm odd}|},
\]
where \(E_{\rm odd}\) consists of the edges lying on an odd number of the four root-to-vertex paths. This is a finite forest whose odd-degree vertices are precisely the vertices with odd multiplicity among the labels. If four distinct odd vertices occur, pair incident edges at each even-degree vertex and leave a single unpaired incident edge at each odd-degree vertex. Because the graph has no cycles, this partitions all edges into two edge-disjoint paths pairing the four odd vertices. If only two odd vertices occur, the analogous decomposition gives one path, and the other two equal labels may be paired with each other; if no odd vertices occur, the odd-edge set is empty (a nonempty finite forest has a leaf) and labels can be paired in equal pairs. This also covers multiplicity three of one label. Thus in every case there is a pairing of the four label positions for which the sum of pair distances is exactly \(|E_{\rm odd}|\). Since \(\theta\ge0\), the other pair correlation products are nonnegative. We have proved the elementary four-spin bound
\[
\mathbb E\prod_{j=1}^4\sigma_{x_j}
\le \sum_{\text{three pairings }\{(i,j),(k,l)\}}
\theta^{\operatorname{dist}(x_i,x_j)}
\theta^{\operatorname{dist}(x_k,x_l)} .
\tag{15}
\]
Summing over ordered quadruples of sphere vertices yields \(\mathbb E S_m^4\le3s_m^4\). Paley–Zygmund applied to \(S_m^2\), with threshold \(s_m^2/4\), gives
\[
\mathbb P(|S_m|\ge s_m/2)\ge (1-1/4)^2/3=3/16.
\]
By spin symmetry, each of the events \(S_m\ge s_m/2\), \(S_m\le-s_m/2\) has probability at least \(3/32\).

Now take \(p_m=(N_m/s_m^2)^{1/2}\) for large \(m\) (or cap at one if necessary at small \(m\)). This tends to zero. Reveal each sphere vertex independently with probability \(p_m\), and let
\[
T_m=p_m^{-1}\sum_{x\in L_m}\sigma_x\mathbf1_{\{x\in U\}} .
\]
Conditional on all spins, \(T_m\) has mean \(S_m\) and variance \(N_m(1-p_m)/p_m\). In particular
\[
\mathbb E[(T_m-S_m)^2]/s_m^2
= N_m(1-p_m)/(p_m s_m^2)\to0 .
\tag{16}
\]
Choose \(\eta_m\downarrow0\) sufficiently slowly that the last ratio is \(o(\eta_m^2)\). Averaging the probabilities \(\mathbb P(|S_m-t|\le\eta_m s_m)\) over \(t\) uniformly in \([-s_m/4,s_m/4]\) gives at most \(4\eta_m\): for each fixed value of \(S_m\), the interval of such thresholds has length at most \(2\eta_m s_m\). Thus a deterministic \(t_m\) in that interval has this probability at most \(4\eta_m\). Define Boolean functions and predictors by \(f_m=2\mathbf1_{\{S_m>t_m\}}-1\) and \(\widehat f_m=2\mathbf1_{\{T_m>t_m\}}-1\). The two tails just proved ensure both signs of \(f_m\) have probability at least \(3/32\), irrespective of any atoms or ties at \(t_m\). By (16) and the threshold choice,
\[
\mathbb P(f_m\ne\widehat f_m)
\le 4\eta_m+\mathbb P(|T_m-S_m|\ge\eta_m s_m)\longrightarrow0.
\tag{17}
\]
The predictor is a function of the reveal data. The conditional expectation of \(f_m\) is the best mean-square predictor from those data, hence its expected squared error is bounded by \(4\mathbb P(f_m\ne\widehat f_m)\). Since the variance of \(f_m\) is bounded below, the law of total variance proves \(\mathbb E_U\operatorname{clue}(f_m\mid U)\to1\).

For an arbitrary increasing exhaustion \(F_n\), choose the largest integer \(m=m(n)\) with the ball of radius \(m\) about \(o\) contained in \(F_n\). This tends to infinity (initial empty or radius-zero cases may be treated arbitrarily). Use the function \(f_m\) as a function of \(\sigma_{F_n}\), and draw a Bernoulli subset of the entire \(F_n\) of density \(p_m\), ignoring the revealed sites off \(L_m\) in the predictor. The same bound (17) holds, while revealing the extra sites cannot worsen conditional mean-square prediction. All requirements in (6) follow. This proves Theorem 2 and the sharp phase diagram.

## 6. Prior work and scope

The original question and all terminology come from P. Galicza and G. Pete, cited above. Their Section 5.1 and Lemma 5.1 identify the averaged conditional expectation with the heat-bath block dynamics operator and its clue spectrum; this is not a new identity. Their proof of non-reconstruction under aggregate strong spatial mixing, in Section 5.2, in particular Lemma 5.6 and the ensuing path-coupling estimates, uses unweighted disagreement counts. We credit that coupling framework. The weighted tree sum (8) succeeds even where the ordinary sum of pointwise influences diverges, and the finite-dimensional Lipschitz bound makes no assumption on the law of the reveal set beyond independence of the spins. Their Proposition 3.2 and Corollary 3.3 provide a general connection between diverging normalized magnetization variance and sparse estimation of a real observable; the direct Bernoulli estimator in (16) uses this established principle. Their Corollary 5.5 gives a general passage to full Boolean reconstruction, potentially for degenerate events. Our fourth-moment and threshold averaging arguments supply explicitly nondegenerate Boolean full reconstruction by Bernoulli samples, which is not a consequence of a diverging second moment alone. The Kesten–Stigum threshold of tree reconstruction and the extremality/spectral-gap literature are classical (see e.g. the discussion in their Section 8 and M. Mézard and A. Montanari, *Reconstruction on trees and spin glass transition*, J. Stat. Phys. 124 (2006), 1317–1350; N. Berger, C. Kenyon, E. Mossel and Y. Peres, *Glauber dynamics on trees and hyperbolic graphs*, Probab. Theory Relat. Fields 131 (2005), 311–340). No claim is made to originate the classical local root reconstruction threshold or tree spectral estimates. Ding–Song–Sun Theorem 1.1 explicitly credits Berger–Kenyon–Mossel–Peres Lemma 4.1 for the single-pin tree comparison; these ingredients are separated from the new covariance-operator criterion. For arbitrary finite graphs, the indispensable comparison is Ding–Song–Sun's prior Theorem 1.1, and the four-spin inequality is Lebowitz's 1974 prior result. Galicza–Pete Theorem 1.6 already exploits the latter in the transitive susceptibility-divergence setting, including Bernoulli samples with (p_nchi_n	oinfty); we neither claim priority for that positive half nor for the ingredient inequalities.

Our stated new scope, subject to full priority review, is the exact all-graph covariance-operator characterization, sharp universal linear coefficient on arbitrary random-set clue in all finite marginals, and the full nondegenerate Boolean phase diagram for all exhaustions, including the original Question 8.9(a)'s equality endpoint. A different Q8.13 concerning perfect matching measures is not claimed here. No extension to all Benjamini–Schramm approximations (Q8.9(b)), or to all spin systems with a positive Glauber gap, is asserted.


Priority screening (December 25, 2026): indexed searches for free Ising sparse reconstruction on regular trees, weighted Hamming estimates, and the exact Galicza–Pete question located the primary source but no matching later theorem. Direct independent WRS gate (12,447 indexed works): title/abstract queries 'free Ising sparse reconstruction' and 'Galicza Pete Kesten Stigum' both zero; identifier 2406.09232 returned WRS-P002042-v1 (He, December 3, concerning perfect matchings and Q8.13, not the present Ising theorem) and WRS-P002039 (concerning exponentially finitary finite-volume approximations); full text 'Ising tree random sparse reconstruction' returned two pages of P002042, no Q8.9(a) overlap. Broader direct WRS gate: title/abstract queries 'Ising sparse reconstruction covariance spectral' and 'sparse reconstruction susceptibility arbitrary Ising' both zero; full text 'Galicza Pete spectral norm covariance reconstruction' and 'Ding Song Sun sparse reconstruction covariance' both zero. P002039 was separately checked to concern source Q8.6, a non-Ising binary finitary factor on a line/cycle, not the graph covariance criterion. These searches are provisional, not a guarantee of originality. The manuscript is analytical; independent human review and machine formalization remain outstanding.
