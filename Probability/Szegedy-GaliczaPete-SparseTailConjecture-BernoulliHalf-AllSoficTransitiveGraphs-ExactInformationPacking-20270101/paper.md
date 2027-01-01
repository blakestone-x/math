# Bernoulli sparse-tail triviality of factors of iid on every sofic transitive graph

## A quantitative information-packing theorem resolving the nonamenable Bernoulli case of Szegedy's conjecture

Blake Stone — January 1, 2027

## Abstract

Szegedy's sparse-tail conjecture, explicitly recorded as Conjecture 8.12 by Galicza and Pete in *Probability Theory and Related Fields*, asserts that a factor-of-iid process should contain no nonconstant function reconstructable from arbitrarily sparse observations. The published paper proves its Bernoulli-observation version on amenable Cayley graphs by an entropy argument but identifies an obstruction to extending that proof through finite graph approximation: small local-model errors could destroy a reconstruction algorithm. We resolve the Bernoulli-observation half of the conjecture on every locally finite transitive graph admitting finite Benjamini–Schramm approximations, including all regular trees. More strongly, for any fixed square-integrable observable of any finite-alphabet factor of iid, its expected clue from independent Bernoulli observations of density \(\epsilon\) tends to zero as \(\epsilon\downarrow0\). For a finite-valued observable of the source labels in a radius-r ball we obtain the quantitative bound \(I(f;\text{observations})\le |B_{2r}|\,\epsilon\log|\Omega|\). The proof packs disjoint local source-label blocks into a finite approximating graph and bounds the sum of their mutual informations by the entropy of the entire sparsely observed output. Conditional-entropy continuity controls errors separately for each packed observable, rather than demanding that an approximate process be correct at every sampled vertex. We make no assertion about deterministic separated-tail reconstruction, or arbitrary varying global observables in finite-volume approximations.

## 1. Precise original question and theorem

Let \(G=(V,E)\) be an infinite connected simple locally finite transitive graph with a specified root \(o\). Its degree is a finite constant and its vertex set is countable. Write \(B_r(o)\) for the radius-r graph ball. By a finite Benjamini–Schramm approximation of G we mean finite graphs \(G_n\) with \(|V_n|\to\infty\) such that, for every fixed R,
\[
 \frac{|\{v\in V_n:(B_R^{G_n}(v),v)
                  \simeq(B_R^G(o),o)\}|}{|V_n|}\longrightarrow1 .
\tag{1}
\]
A locally finite sofic transitive graph means one admitting such an approximation (the definition is for the graph, not that of a particular presentation of its automorphism group). The result does not require the approximating graphs to be transitive. In particular it applies to the Cayley graph of every finitely generated sofic group (after forgetting edge directions and generator labels where appropriate) and every infinite regular tree, which has finite large-girth regular approximants. We do not assert that every transitive graph admits these approximants.

Let \(U=(U_v)_{v\in V}\) be iid labels, with the usual standard uniform source \([0,1]\) (a general standard probability label alphabet can be used). Let \(X=\Phi(U)\in\Omega^V\) be an \(\operatorname{Aut}(G)\)-equivariant measurable factor of iid with a fixed finite output alphabet \(\Omega\). Almost-sure equivariance separately for each fixed automorphism is sufficient. No finitary radius or coding-tail hypothesis is imposed.

For \(0<\epsilon<1\), independently reveal each vertex with probability \(\epsilon\). Write \(M=(M_v)\) for the iid Bernoulli mask, independent of all U, and put
\[
    Y_v^\epsilon=\begin{cases}X_v,&M_v=1,\\ *,&M_v=0,\end{cases}
\qquad
    \mathcal Y_\epsilon=\sigma(Y_v^\epsilon:v\in V),
\tag{2}
\]
where \(*\notin\Omega\) is the erasure symbol. Thus the observer knows both the mask and the observed spin values, including their vertex identities. If \(f(X)\) is a nonconstant square-integrable observable, its average clue from the Bernoulli set is
\[
 C_\epsilon(f)=
 \frac{\operatorname{Var}(\mathbb E[f(X)\mid\mathcal Y_\epsilon])}
      {\operatorname{Var}(f(X))}.
\tag{3}
\]
This equals the expectation over masks of the clue in Definition 1.1 of [GP], because the mask is independent of X, so \(\mathbb E[f(X)\mid M]\) is constant, and the conditional distribution given a mask is exactly the fixed-subset observation law. All conditional statements are understood up to null sets.

The original source is Galicza and Pete, *Sparse reconstruction in spin systems II: Ising and other factor of IID measures* [GP, Defs. 1.5–1.6 and Conj. 8.12]. They call a fixed function sparse Bernoulli reconstructable when its clue equals one for almost every realization of every positive-density Bernoulli sampling mask. Their separate definition of deterministic sparse reconstructability uses a decreasing sequence of increasingly separated vertex sets. Conjecture 8.12 asserts the triviality of both sparse tails. Proposition 4.2 proves the former for amenable Cayley graphs with binary spins, using an entropy argument attributed to Szegedy. The paragraph immediately following that proof explicitly describes the apparent difficulty of using sofic entropy or finite approximating graphs: small local-model errors could invalidate the recovery procedure. Our result answers that specific nonamenable extension for the Bernoulli half. The deterministic half is distinct and remains outside the present proof.

**Theorem 1 (strong Bernoulli sparse-tail triviality).** Suppose G satisfies (1) and X is any finite-alphabet FIID as above.

(a) If \(g=g(U_{B_r(o)})\) is any finite-valued measurable function of the iid labels in a fixed ball, not necessarily equivariant under the root stabilizer, then with natural logarithms
\[
         I(g;\mathcal Y_\epsilon)
                     \le |B_{2r}(o)|\,\epsilon\log|\Omega|.
\tag{4}
\]
Here mutual information with an arbitrary sigma-algebra is \(H(g)-H(g\mid\mathcal Y_\epsilon)\). The mask itself is included in the observations. If g is constant, the statement is immediate.

(b) For every fixed finite-valued measurable observable \(f=f(U)\) of the whole iid source, not only of its output factor X,
\[
                 \lim_{\epsilon\downarrow0}
                           I(f;\mathcal Y_\epsilon)=0.
\tag{5}
\]
In particular this applies to every finite-valued function of X, without any locality or symmetry condition. More quantitatively, if f has range of size k≥2 and admits a same-range approximation \(g_r(U_{B_r(o)})\) with error \(e_r=\mathbb P[f\ne g_r]\), then
\[
 I(f;\mathcal Y_\epsilon)\le
 2\{h(e_r)+e_r\log(k-1)\}
                     +|B_{2r}(o)|\,\epsilon\log|\Omega|,
\tag{6}
\]
where \(h(e)=-e\log e-(1-e)\log(1-e)\).

(c) For every fixed \(f\in L^2\) of the whole iid source,
\[
 \left\|\mathbb E[f\mid\mathcal Y_\epsilon]-\mathbb E f\right\|_2
                                      \longrightarrow0.
\tag{7}
\]
In particular \(C_\epsilon(f)\to0\) for every fixed nonconstant square-integrable function of X. Thus every sparse Bernoulli reconstructable function in Definition 1.5 of [GP] is constant on this class of graphs. This proves the Bernoulli half of their Conjecture 8.12 on all locally finite sofic transitive graphs, and in fact excludes even nonvanishing partial reconstruction of a fixed function as the revealment tends to zero.

We make no uniform-in-f assertion for f changing with \(\epsilon\) or with the graph approximation, and no claim about the deterministic separated-set half of Conjecture 8.12. The latter is not a consequence of the definitions of (2)–(3).

This theorem also specializes to the perfect matching FIID on the 3-regular tree, independently recovering the already proved matching-specific Bernoulli assertion of He [H5, Theorem 1(i)] for [GP, Question 8.13(a)]. It also applies to newly available free Ising FIID constructions, including the announced exact range in OpenAI [O]. Section 6 explains the precise scope. It does not require the Ising measure to be finitary.

## 2. Entropy facts and finite-coordinate approximation

We record elementary estimates used repeatedly, with special attention to errors whose size must be independent of the number of observed coordinates.

For random variables \(A,A'\) in the same finite alphabet of k≥2 symbols, let \(e=\mathbb P[A\ne A']\). The usual coupling estimate (Fano's elementary entropy inequality) is
\[
 H(A\mid A'),\ H(A'\mid A)
       \le h(e)+e\log(k-1)=:\gamma_k(e).
\tag{8}
\]
Indeed let D indicate disagreement. Conditional on \(D=0,A'\), A is known, while conditional on \(D=1,A'\) it has at most \(k-1\) possible values. Add at most \(H(D)\le h(e)\) to obtain the first inequality, and exchange variables for the second. Adding any observed sigma-algebra \(\mathcal Y\) as further conditioning reduces these conditional entropies. In particular
\[
 |I(A;\mathcal Y)-I(A';\mathcal Y)|\le2\gamma_k(e).
\tag{9}
\]
To see this, subtract the two decompositions \(I=H-H(\cdot\mid\mathcal Y)\) and bound separately the unconditional and conditional entropy differences by (8). One could get a slightly sharper single-\(\gamma\) bound by using the chain rule for mutual information; the displayed factor 2 suffices.

We will also compare two observation vectors \(Z,Z'\) (whose alphabets may be large) on a common probability space, with \(\mathbb P[Z\ne Z']=\eta\). For a k-valued target A,
\[
 |I(A;Z)-I(A;Z')|\le h(\eta)+\eta\log k.
\tag{10}
\]
For proof, since the target is the same the left side is the absolute difference of conditional entropies. Set D to indicate that the observations differ. Then
\[
 H(A\mid Z')\le H(D)+H(A\mid Z',D)
 \le h(\eta)+(1-\eta)H(A\mid Z,D=0)+\eta\log k
 \le H(A\mid Z)+h(\eta)+\eta\log k .
\]
The second inequality uses equality of the observation values on the event \(D=0\); the last uses \(H(A\mid Z,D)\le H(A\mid Z)\), discarding the nonnegative other conditional entropy term. Reverse Z,Z' for the opposite bound. Importantly the logarithmic term depends only on the target alphabet, not on the size of the observed vector. This is why a very large finite decoding window causes no uniformity problem.

Let W increase along any finite exhaustion of V. The conditional distribution of a finite-valued target A given \(Y^\epsilon_W\) converges to its conditional distribution given \(\mathcal Y_\epsilon\), by the martingale convergence theorem. Since entropy is bounded and continuous on the finite target simplex, dominated convergence yields
\[
        I(A;\mathcal Y_\epsilon)=\sup_{W\subset V\ {\rm finite}}
                                              I(A;Y^\epsilon_W).
\tag{11}
\]
Thus the mutual information from an infinite observation set can be handled by a separate calculation on each fixed finite observation window. The size and radius of W can be arbitrarily large; they need not be controlled uniformly in \(\epsilon\).

Finally every finite-valued measurable \(f(U)\) has a local same-range approximation \(g_r(U_{B_r(o)})\) with \(\mathbb P[f\ne g_r]\to0\), by selecting a maximizing value of its conditional distribution given that ball, with a fixed tie rule. Indeed the conditional probability vector converges to the actual point mass as the balls exhaust V. This uses no finitary assumption. For an arbitrary square-integrable observable, finite-valued quantization also approximates it in \(L^2\).

## 3. Intrinsic block-factor approximations on general sofic graphs

For a Cayley graph with specified edge labels, finite local model approximation is familiar. Since we require only the unlabelled assumption (1), a small invariance issue must be addressed explicitly. The original factor map may be equivariant under global graph automorphisms but not under every automorphism of a particular finite rooted ball. We show how to make a local approximation canonical on all finite copies of a sufficiently large ball.

Let \(X_o\) be the symbol at the root. For fixed m, choose a finite-ball estimator \(F_m(U_{B_m(o)})\) by taking a maximum-likelihood symbol from the conditional distribution of \(X_o\) given the labels in that ball, with a fixed deterministic tie order. The conditional probability vector is invariant almost surely under the restrictions of global root-fixing automorphisms, by equivariance of the factor and invariance of the label law. Although the root stabilizer itself may be uncountable, its action on the finite ball is through a finite permutation group. Choose one global automorphism for each such restriction. Intersect their finitely many full-measure invariance statements, and redefine the estimator on the resulting exceptional invariant null set by a constant (equivalently symmetrize the conditional probability vector under this finite group). This gives an estimator invariant on every label configuration under those restrictions. By the preceding martingale approximation,
\[
                  \mathbb P[F_m(U_{B_m(o)})\ne X_o]\longrightarrow0.
\tag{12}
\]

**Lemma 3.1 (extension of local symmetries).** For each fixed m there is \(R\ge m\) such that every root-preserving automorphism of the finite induced ball \(B_R(o)\), restricted to \(B_m(o)\), is the restriction of a global root-preserving automorphism of G.

*Proof.* Let \(K_{R,m}\) be the image of the automorphism group of rooted \(B_R(o)\) under restriction to \(B_m(o)\). Rooted ball automorphisms preserve all distance layers up to R because the root-to-vertex shortest paths remain within the ball; restrictions therefore make sense as rooted automorphisms of each smaller induced ball. The \(K_{R,m}\) are finite nested decreasing groups inside the permutation group of \(B_m(o)\). Their intersection is exactly the image of the global root stabilizer. One inclusion is trivial. Conversely let a permutation belong to every \(K_{R,m}\). For each growing R choose a rooted ball automorphism realizing that fixed permutation on \(B_m(o)\). Repeatedly pass to subsequences with constant restrictions on \(B_{m+1},B_{m+2},\ldots\), which is possible by their finite sizes, and take a diagonal sequence. The compatible restrictions define a bijection of the exhaustively increasing balls (each restriction is itself bijective), preserving every adjacency and fixing the root, hence a global automorphism. Its restriction is the prescribed permutation. Since the groups are finite and decreasing, their intersection is attained at some finite R. This proves the lemma. \(\square\)

Apply Lemma 3.1 to \(F_m\) and regard it as a function of all the labels on the larger ball \(B_R(o)\), ignoring those outside \(B_m\). Then it is invariant under all rooted automorphisms of that finite large ball. Consequently whenever a vertex v of a finite approximating graph has a rooted \(B_R(v)\) isomorphic to \(B_R(o)\), we can apply the estimator to the iid labels on that ball using **any** rooted isomorphism; its output is independent of the chosen isomorphism, by the invariance just obtained. We now call it \(F\), with effective input radius R and error probability as in (12). If a finite vertex does not have the appropriate rooted R-ball, assign any fixed default symbol. This specifies an approximate finite FIID model on every finite graph without requiring its unlabeled ball isomorphisms to extend to global symmetries. The approximant is not assumed to define a perfect coupling globally, or to agree with the actual infinite factor simultaneously on all observed sites.

On the infinite graph, the same rule at any vertex (via a global automorphism sending o to that vertex, or equivalently via the intrinsic local ball) has error probability equal to that at the root by transitivity. Denote this finite-radius approximant by \(X^{(R)}_v\). In particular, for every fixed finite W we may choose m and then R so that
\[
          \mathbb P[(X^{(R)}_u)_{u\in W}\ne(X_u)_{u\in W}]
                 \le |W|\,\mathbb P[F_m\ne X_o]
\tag{13}
\]
is as small as desired. This is a union bound on a *single fixed finite W*, not on the sampled sites of an entire increasing finite graph.

## 4. The packing and entropy argument

Fix the radius r, the finite-valued local label observable g in (4), \(0<\epsilon<1\), and an arbitrary finite observation set W in the infinite graph. Choose \(D\) so large that \(W\subset B_D(o)\). Take \(R\) from §3 with error small enough that the probability in (13) is at most \(\eta\). Then choose
\[
                       L\ge\max(r,2r,D+R)
\]
for the local finite graph approximation (1). Here L is fixed before n increases; it may depend on \(\epsilon\), W and \(\eta\). The argument requires no uniform rate in any of these quantities.

Let \(G_n\) be a finite approximating graph. Call a vertex good if its rooted ball of radius L matches that of the original graph. There are \((1-o(1))|V_n|\) good vertices. Select greedily a set \(J_n\) of good centers with mutual graph distance greater than \(2r\). Its size is at least
\[
             |J_n|\ge \frac{(1-o(1))|V_n|}{|B_{2r}(o)|}.
\tag{14}
\]
Indeed each greedy choice excludes at most its own \(2r\)-ball, whose size is exactly \(|B_{2r}(o)|\) as it is a good center. The \(r\)-balls of the selected centers are pairwise disjoint.

Equip the finite graph with iid input labels \(U_v^{(n)}\) and independent iid Bernoulli masks \(M_v^{(n)}\) of density \(\epsilon\). At every vertex define the intrinsic local rule \(X_v^{(R,n)}\) of §3 (using the default symbol at vertices with wrong R-ball). The entire finite masked output array is \(Y^{(n)}\) given by (2) with \(X^{(R,n)}\). Let \(\mathcal Y^{(n)}=\sigma(Y^{(n)})\). It records the mask \(M^{(n)}\) as well as all revealed spins.

For each selected center \(v\in J_n\), choose in advance **one** rooted isomorphism \(\iota_v:B_L(o)\to B_L^{G_n}(v)\). It may be chosen arbitrarily and need not be canonical. Define \(g_v=g\big((U^{(n)}_{\iota_v(x)})_{x\in B_r(o)}\big)\). The variables \(g_v\) are identically distributed as g and are mutually independent, because their radius-r label supports are disjoint and the input labels are iid. They are also jointly independent of the entire Bernoulli mask \(M^{(n)}\). This is the source independence on which the proof rests. We do **not** assert independence of the output spin windows at different centers.

For each such v, consider its subarray of masked observations \(Y^{(n)}_{\iota_v(W)}\) in the indexing inherited from \(\iota_v\). Since every W-site lies within the root \(D\)-ball, its radius-R neighborhood lies inside the large root L-ball. Any path of length ≤R starting at that site remains there. Therefore restriction of \(\iota_v\) identifies its complete induced radius-R ball with the corresponding ball in the infinite graph; it is not just an injection of some of its vertices. The local output rule at that site is invariant under rooted R-isomorphism by §3. As a result, the joint law
\[
             (g_v,Y^{(n)}_{\iota_v(W)})
\]
in the prescribed indexing is exactly the same as
\[
             (g,Y^{\epsilon,(R)}_W)
\]
on the infinite iid-label space with the same independent mask and the radius-R factor approximation. This step does not require g itself to be invariant under rooted ball automorphisms. The orientation chosen by \(\iota_v\) is consistently inherited by its local g and the indexing of its observation set, while the spin approximation is intrinsic. The mask at every corresponding position is iid and independent, so the equality is one of the full joint distributions, not merely single-spin marginals.

Using the coupling (13), these latter infinite observations disagree with the exact \(Y^\epsilon_W\) with probability at most \(\eta\) when evaluated on the original joint label/mask sample. Equation (10) applied to the fixed finite target alphabet of g shows
\[
 \begin{split}
  I(g_v;\mathcal Y^{(n)})
  &\ge I(g_v;Y^{(n)}_{\iota_v(W)})\\
  &=I(g;Y_W^{\epsilon,(R)})
   \ge I(g;Y_W^\epsilon)-h(\eta)-\eta\log|\operatorname{range}(g)|.
 \end{split}
\tag{15}
\]
Here if the disagreement is only bounded by \(\eta\), we choose \(\eta\le1/2\), so that the error expression is bounded above by the displayed value. The first inequality is data processing, since the indexed subarray is a deterministic extraction of the entire array (the isomorphism was fixed in advance). The approximation error is controlled **individually for each target**, by conditional-entropy continuity. We do not require that the entire finite field share the same error-free coding event across all vertices.

Write \(Z=(g_v)_{v\in J_n}\). By independence of these finite-valued targets,
\[
 \sum_{v\in J_n} I(g_v;\mathcal Y^{(n)})
  =H(Z)-\sum_v H(g_v\mid\mathcal Y^{(n)})
  \le H(Z)-H(Z\mid\mathcal Y^{(n)})
  =I(Z;\mathcal Y^{(n)}).
\tag{16}
\]
The inequality is the conditional chain rule (joint conditional entropy at most the sum of marginal conditional entropies). Independent masks provide an even sharper upper bound than the entropy of the entire masked table:
\[
 \begin{split}
 I(Z;\mathcal Y^{(n)})
  &= I(Z;M^{(n)},X^{(R,n)}_{\{v:M_v^{(n)}=1\}})\\
  &= I(Z;X^{(R,n)}_{\{v:M_v^{(n)}=1\}}\mid M^{(n)})\\
  &\le H(X^{(R,n)}_{\{v:M_v^{(n)}=1\}}\mid M^{(n)})\\
  &\le \mathbb E|\{v:M_v^{(n)}=1\}|\log|\Omega|
   = \epsilon |V_n|\log|\Omega|.
 \end{split}
\tag{17}
\]
The second line uses exact independence of the whole mask from the packed input-label observables, including after the graph and all chosen isomorphisms have been fixed. The entropy bound requires no conditional independence among revealed spins and no assumption on their factor approximation at incorrectly matched balls. It uses only the finite output alphabet.

Combining (14)–(17), dividing by \(|J_n|\) and letting n→∞ gives
\[
 I(g;Y_W^\epsilon)\le |B_{2r}(o)|\,\epsilon\log|\Omega|
                           +h(\eta)+\eta\log|\operatorname{range}(g)|.
\tag{18}
\]
For each \(\eta>0\) the approximant radius R and the graph quality radius L may increase. Yet the density lower bound (14) depends only on the **fixed source observable radius r**, not on R or L or W; all we needed was that each of those separately fixed radii occurs at asymptotically almost every vertex. This is the decisive order of limits: choose the finite target and decoding window, then its approximation error and larger ball, then take the large graph limit. No error probability is multiplied by \(|V_n|\). Letting \(\eta\downarrow0\) in (18) proves
\[
           I(g;Y_W^\epsilon)\le |B_{2r}(o)|\,\epsilon\log|\Omega|
\]
for arbitrary finite W. Take the supremum over W using (11) to obtain (4).

This proof implements the sofic approximation idea mentioned but not completed in [GP, paragraph immediately following Proposition 4.2]. It is not an appeal to monotonicity of ordinary sofic entropy under factor maps, which would be invalid on nonamenable groups. Rather, the only entropy additivity used in (16) comes from **independent local observables of the underlying iid labels**, not from the potentially strongly dependent output spins.

## 5. Arbitrary fixed observables and average clue

For a finite-valued f of the whole iid source, take the local approximation \(g_r\) described in §2 and put \(e_r=\mathbb P[f\ne g_r]\). Apply (9) with the full observation sigma-algebra and use (4):
\[
 I(f;\mathcal Y_\epsilon)
 \le2\gamma_k(e_r)+ I(g_r;\mathcal Y_\epsilon)
 \le2\gamma_k(e_r)+|B_{2r}(o)|\,\epsilon\log|\Omega|.
\]
This proves (6). First fix a large finite r, then let \(\epsilon\downarrow0\), and finally let r increase so \(e_r\to0\). Entropy continuity gives (5).

For a binary observable \(f\in\{0,1\}\) let \(p=\mathbb P(f=1)\) and \(p_\epsilon=\mathbb E[f\mid\mathcal Y_\epsilon]\). Its conditional mutual information formula is
\[
 I(f;\mathcal Y_\epsilon)=
   \mathbb E D_{\rm KL}(\operatorname{Ber}(p_\epsilon)
                                          \Vert\operatorname{Ber}(p)).
\]
If \(p\in(0,1)\), Pinsker's inequality in natural logarithms gives
\[
  \mathbb E(p_\epsilon-p)^2\le\tfrac12 I(f;\mathcal Y_\epsilon)\to0 .
\tag{19}
\]
The constant cases are automatic. By linearity, (19) gives \(L^2\)-convergence of conditional means for every finite-valued function of U, expressing it as a finite linear combination of indicator functions.

For arbitrary real \(f\in L^2\) of U, choose a finite-valued approximation \(f_m\) converging in \(L^2\). Contractivity of conditional expectation gives
\[
 \|\mathbb E[f\mid\mathcal Y_\epsilon]-\mathbb E f\|_2
 \le2\|f-f_m\|_2
       +\|\mathbb E[f_m\mid\mathcal Y_\epsilon]-\mathbb E f_m\|_2 .
\]
Take the upper limit as \(\epsilon\downarrow0\) then \(m\to\infty\). This proves (7) and hence the average-clue claim for every fixed observable of X.

If an observable f is sparse Bernoulli reconstructable in Definition 1.5 of [GP], then the average clue (3) is one at every \(\epsilon>0\) (for a nonconstant square-integrable observable). This contradicts (7). More generally, exact measurability of a nonconstant random variable given every such masked observation implies the same for a nonconstant indicator of one of its superlevel events, which is square-integrable, so the conclusion also covers that formulation without an integrability assumption on the original random variable.

We can also phrase this as a genuine tail-sigma-algebra statement. Let all masks be coupled by independent uniform labels \(Z_v\), with \(M_v(\epsilon)={\bf1}_{Z_v\le\epsilon}\). The sigma-algebras of the erased arrays alone need not be nested, since the thinner mask is not determined by the thicker erased array. Instead augment the observer by **all** mask uniforms, independent of the original U:
\(\mathcal H_\epsilon=\sigma((Z_v)_{v\in V}, X_v:Z_v\le\epsilon)\).
The added uniforms disclose no more about f(U) than the mask at density \(\epsilon\) and its observed values. Indeed conditional on the mask, the within-interval uniform labels are independent of both U and the observed spin values, by the product construction. Thus
\(\mathbb E[f(U)\mid\mathcal H_\epsilon]=\mathbb E[f(U)\mid\mathcal Y_\epsilon]\).
Now the \(\mathcal H_\epsilon\) decrease as \(\epsilon\) decreases. Along any sequence \(\epsilon_j\downarrow0\), (7) and the reverse martingale convergence theorem show that their intersection is uninformative about every fixed input-label observable. This does not say the intersection itself is trivial on the joint space, because it contains the independent auxiliary mask uniforms. It clarifies the precise sparse-tail formulation without silently assuming nesting of the erased-array sigma-algebras.

## 6. Scope, applications, and limitations

**Regular trees and perfect matchings.** Every infinite regular tree of finite degree d≥3 has finite graphs converging to it in the sense (1), for example by finite simple d-regular random graphs and their local weak convergence (an explicit sequence can be selected, since for each fixed radius the fraction of vertices with the tree ball tends to one in probability), or by a high-girth sequence. Thus the theorem answers the **Bernoulli** reconstruction question for every finite-alphabet FIID on a regular tree. In particular a perfect matching can be observed via the finite set of incident matching choices at each vertex, and its invariant FIID construction by Lyons and Nazarov [LN] applies on the regular tree. There is a minor output-coordinate detail: the matching choice at a vertex refers to an incident edge, not an automorphism-invariant scalar category. This can be handled by the same proof with an equivariant finite fiber of at most d possible symbols at each vertex and the induced permutation of incident-edge names under each rooted isomorphism. The local estimator is the conditional mode of the matching choice, with all ties symmetrized, e.g. use the additional iid continuous labels on neighboring vertices as a tie-breaking order. The true matching choice and local approximation then transform covariantly under all rooted ball isomorphisms that extend to global graph automorphisms, and Lemma 3.1 extends this to a larger ball. On the finite graph each observed choice can be named by its local incident edge (with any fixed ordering of the at most d neighbors at good vertices and a default at other vertices). When extracting the W-subarray at a good root, transfer the names back under the selected isomorphism. This is a deterministic relabeling of observed symbols, so (15)–(17) are unchanged, using \(\log d\) (or \(\log(d+1)\) including defaults). Thus for the invariant perfect matching measure of the 3-regular tree, its Bernoulli sparse observation of matching choices at vertices contains asymptotically no information about any fixed square-integrable matching observable. This specializes our general all-sofic FIID argument to the cubic-tree matching, independently recovering the matching-specific Bernoulli assertion already established by He [H5, Theorem 1(i)] for [GP, Question 8.13(a)]. His separate likelihood-recursion argument also identifies the exact intersection of the deterministic separated observation fields as the field of the at most one permanently observed vertex [H5, Theorem 1(ii)]. We do not claim a new solution of either matching-specific question or of the finite approximations in Question 8.13(b), also treated by [H5, Theorem 3]. The present estimate is uniform for every finite-alphabet FIID on a transitive infinite graph admitting finite Benjamini–Schramm approximations, not a matching-specific recursion.

More generally the theorem allows a finite output fiber at each vertex of uniformly bounded cardinality if local isomorphisms specify its natural permutation, determined by a fixed-radius neighborhood (as for a distinguished incident edge). The permutation property is the only extra local ingredient needed in (15); entropy bound (17) uses the common finite cardinality bound. Alternatively for Cayley trees one can fix generator labels on the finite approximations, encode matching choices by those labels, and use the simpler scalar version directly. The natural edge-choice observation is stronger than only seeing a scalar statistic of those choices, so its conclusion also covers such statistics by data processing.

**Free Ising measures.** For a regular tree the announced OpenAI theorem [O, Theorem 1.1] gives a FIID of free zero-field Ising spins exactly when \(\tanh\beta\le(d-1)^{-1/2}\), including equality. In that entire announced FIID range, our theorem therefore excludes nonvanishing expected Bernoulli clue for every fixed square-integrable spin observable as the revealment tends to zero. Previously known FIID ranges (e.g. [NSZ]) are covered unconditionally as well. The application of [O] is conditional on accepting that source's announced existence theorem; the abstract FIID theorem proved here is independent of it. We do not make a claim about finitary realizations at intermediate inverse temperatures or at the reconstruction threshold, nor about varying observables such as magnetization on growing balls. In particular no contradiction arises with usual tree reconstruction at other parameters or finite-volume sparse reconstruction of global observables.

**Finite alphabet and fixed target.** The finite output-alphabet or finite entropy bound is important for (17). If a vertex is allowed to output infinitely much labeled source information, there is no such bound. We do not claim the arbitrary infinite-entropy output version. Also the local approximation radius r in (6) depends on the fixed function f, and its volume may grow without bound for a sequence \(f_n\). Thus one cannot use (6) to infer absence of sparse reconstruction for varying fixed-volume functions or global observables.

This last distinction is particularly relevant to the related recent WRS result [H1]: He directly answers Galicza–Pete Question 8.6 negatively via an exponentially finitary binary factor on the line for which *varying* global run indicators admit sparse reconstruction on finite cycles. This does not conflict with our fixed-observable theorem, and we explicitly do not reassert the finite-volume conjecture. He [H2] answers their Question 8.2 concerning a uniform linear revealment bound when every subsequence excludes varying-function random reconstruction; [H3] studies a different finite entropy-ratio question, and [H4] answers a direction of their finite Glauber-gap versus random reconstruction question. Those are distinct problems. Our fixed-target information bound on general sofic infinite graphs does not provide their hypotheses for arbitrary varying functions.

**Historical relation.** The Bernoulli sparse-tail question appears in Szegedy's motivating discussions of tree factors, documented in earlier talks and formulated explicitly in [GP]. The present theorem gives the Bernoulli half on every graph admitting finite unmarked local approximations as in (1), not just the exact previously treated amenable Cayley graphs. It is also stronger than that exact-measurability half, because it gives vanishing average partial clue for every fixed square-integrable observable. The deterministic sparse-tail half of Conjecture 8.12 and graphs outside (1) remain unclaimed, and no result here assumes the now-problematized general Aldous–Lyons approximability conjecture.

## References and priority

[GP] Pál Galicza and Gábor Pete, *Sparse reconstruction in spin systems II: Ising and other factor of IID measures*, Probability Theory and Related Fields 195 (2026), 1359–1454, published online June 21, 2025, [DOI 10.1007/s00440-025-01395-4](https://link.springer.com/article/10.1007/s00440-025-01395-4), [arXiv:2406.09232](https://arxiv.org/abs/2406.09232). Actual Definitions 1.1, 1.5 and 1.6, Proposition 4.2, the paragraph immediately after Proposition 4.2, Conjecture 8.12 and Question 8.13 checked. Their amenable entropy proof of the Bernoulli case is credited. The exact open extent and sofic approximation difficulty discussed there motivate the per-target error mechanism proved here.

[SZ] Balázs Szegedy, source [88] in [GP], credited there for the sparse-tail conjecture and amenable entropy argument. The 2016 talk on FIID correlation and one-ended tails available [here](https://www.renyi.hu/~harangi/msc/bme.pdf) already mentions Szegedy's sparse-tail problem. We rely on the explicit published formulation in [GP] for the exact definitions.

[LN] Russell Lyons and Fedor Nazarov, *Perfect matchings as IID factors on non-amenable groups*, European Journal of Combinatorics 32 (2011), 1115–1125, [arXiv:0911.0092](https://arxiv.org/abs/0911.0092). Prior FIID perfect matching mechanism, as cited in [GP]. The matching-specific sparse reconstruction theorem is prior [H5]; it is an application of the present general mechanism.

[NSZ] Danny Nam, Allan Sly and Lingfu Zhang, *Ising model on trees and factors of IID*, Communications in Mathematical Physics 389 (2022), [arXiv:2012.09484](https://arxiv.org/abs/2012.09484). Earlier intermediate-regime FIID result.

[O] OpenAI, *The sharp factor-of-IID threshold for the free Ising model on regular trees*, September 26, 2026, [actual source manuscript](https://github.com/openai/math/tree/main/preprints/The-sharp-factor-of-IID-threshold-for-the-free-Ising-model-on-regular-trees-September-26-2026), family 236. Its threshold includes equality; its explicit Lean scope note excludes finitary coding and coding-radius estimates. Used solely as a reported antecedent for the stated free Ising application.

[H1] Zixuan He, *Sparse reconstruction from regular finite-volume approximations of an exponentially finitary factor*, [WRS-P002039 v1](https://worldresearchstate.com/research/papers/WRS-P002039/v/1/paper.pdf), actual abstract and Theorem 1. Direct counterexample to Question 8.6 of [GP], with global run indicators that vary with cycle size, even under a regular finite-volume approximation. Distinct from fixed function reconstruction on an infinite sample.

[H2] Zixuan He, *Linear revealment bounds for dependent fields without sparse reconstruction*, [WRS-P001757 v1](https://worldresearchstate.com/research/papers/WRS-P001757/v/1/paper.pdf), actual abstract and Theorem 3.2. Finite families and varying targets under absence of random sparse reconstruction along all subsequences.

[H3] Zixuan He, *Low-entropy spin systems with an iid local limit and no sparse reconstruction*, [WRS-P002037 v1](https://worldresearchstate.com/research/papers/WRS-P002037/v/1/paper.pdf), actual abstract and introduction. Distinct Question 8.4 finite entropy-ratio problem.

[H4] Zixuan He, *Vanishing Glauber gaps without sparse reconstruction*, [WRS-P002038 v1](https://worldresearchstate.com/research/papers/WRS-P002038/v/1/paper.pdf), actual abstract and theorem. Distinct Question 8.11 finite-volume gap comparison.

[H5] Zixuan He, *Sparse information, coding volume and finite approximations of the invariant tree matching*, [WRS-P002042 v1](https://worldresearchstate.com/research/papers/WRS-P002042/v/1/paper.pdf). Actual §3 Theorem 1(i) proves Bernoulli sparse-tail triviality of the invariant cubic-tree matching; Theorem 1(ii) proves the exact deterministic separated intersection (the field of the permanently observed vertex, if any). Theorem 2 proves the necessary lower coding-radius tail at the reciprocal sphere-growth scale on every regular tree; Theorem 3 answers Question 8.13(b) on a finite connected high-girth cubic host sequence. The Bernoulli theorem here has the broader finite-alphabet FIID and sofic transitive-graph scope, with a quantitative per-target bound. We credit [H5] for the matching-specific results.

The proof also uses elementary conditional-entropy continuity, Fano's and Pinsker's inequalities, and finite local approximation of a measurable function of independent labels. The ordinary amenable entropy input is prior, and no use of an unjustified monotonicity of sofic entropy under factor maps is made.

Broad current direct primary-source searches under Szegedy sparse-tail/factor of iid/sparse Bernoulli reconstruction and exact Conjecture 8.12, and raw WRS (14,045 entries) and AIRR (5,205 entries) checks found [H1]–[H5] and other distinct finite-volume questions, all relevant bodies examined and credited. The matching-specific results of [H5] were located by a broader coding-volume and matching-information search after the initial version; its actual body proves the special cubic-tree case, not the all-finite-alphabet FIID theorem or the general quantitative information-packing bound on nonamenable sofic transitive graphs. No matching proof of that general theorem was located. Own semantic searches and untruncated category trees (Probability, Combinatorics, Graph-Theory, Information-Theory, Dynamical-Systems, Mathematical-Physics) likewise found adjacent FIID and unrelated reconstruction work, not the exact theorem. Scope is stated without an exhaustive priority assertion. Independent full cold mathematical reviews by two reviewers reconstructed the finite-stabilizer, intrinsic local approximation, information-packing, and nested-mask arguments without unresolved mathematical gaps.
