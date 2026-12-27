# Absolute continuity of Galton–Watson conductance: Question 4.1 by Furstenberg Fourier decay and a Sobolev component bootstrap

**Private frozen candidate, 27 December 2026.** Complete author proof, pending two independent mathematical/source audits and continued priority screening. Do not claim external acceptance, first priority or publish until appropriate checks.

## 1. Source and theorem

Russell Lyons, Robin Pemantle, Yuval Peres, *Unsolved Problems Concerning Random Walks on Trees*, in K.B. Athreya and P. Jagers (eds.), *Classical and Modern Branching Processes*, Springer, 1997, pp.223–238, DOI 10.1007/978-1-4612-1862-3_18. Author's current version of 25 October 2025, https://rdlyons.pages.iu.edu/pdf/opentree7.pdf , printed p.13, **Question 4.1**, asks whether the conductance distribution is absolutely continuous. Printed §4 pp9–10 Eqs(4.1)–(4.2) define the escape variable \(\gamma=C/(1+C)\) for unit tree conductances and its distributional equation. The paper assumes \(p_0=0\) in this section, earlier §3 explicitly treats nondegenerate finite-mean supercritical offspring. Regular tree deterministic offspring is of course an atomic exception, which the authors' figures and discussion already make apparent. Thus the genuine question is about nonconstant offspring in the supercritical regime. The author's own October 2025 version still displays this question, not an answer.

We prove the following, including the source case at \(\lambda=1\).

**Theorem.** Let \(T\) be a Galton–Watson tree with nonconstant offspring law on the nonnegative integers, finite mean \(m>1\), conditioned on survival. For every fixed \(0<\lambda<m\), assign electrical conductance \(\lambda^{-j}\) to each edge from generation \(j\) to \(j+1\), so the associated walk has parent-to-individual-child transition ratio \(\lambda\). Let \(C_\lambda\) be the effective conductance from the root to infinity, and
\[
X_\lambda=\gamma_\lambda=\frac{C_\lambda}{\lambda+C_\lambda}.
\]
Then both \(X_\lambda\) and \(C_\lambda\) have absolutely continuous distributions. Moreover for \(X_\lambda\) there exist \(c,\eta>0\), allowed to depend on the fixed offspring law and bias, such that
\[
\left|{\mathbb E}\exp(it X_\lambda)\right|\le c(1+|t|)^{-\eta}\quad(t\in\mathbb R).
\]
If not conditioned on survival, the law of each variable is a mixture of the single atom zero (with extinction probability) and an absolutely continuous law. No claim about pointwise positive, bounded, or globally smooth densities; no parameter-uniform exponent. For constant offspring \(k\ge2\) and \(0<\lambda<k\), the regular tree law is the deterministic \(C_\lambda=k-\lambda\), \(X_\lambda=1-\lambda/k\). In the recurrent range \(\lambda\ge m\), conductance is zero almost surely (also follows from the nonnegative recursive expectation inequality below). This distinguishes all the degenerate cases from the source's intended question.

The primary imported theorem is Jialun Li, *Fourier decay, renewal theorem and spectral gaps for random walks on split semisimple Lie groups*, Ann. Sci. Éc. Norm. Sup. 55 (2022), 1613–1686, DOI 10.24033/asens.2525, arXiv:1811.06484, https://arxiv.org/pdf/1811.06484 , **Theorem 1.5**, printed p.4 (and preceding stationary definition). This result, not a new proof of Fourier decay of arbitrary Furstenberg measures, provides the analytic input. Our proposed contribution is the exact Möbius reduction and the finite Sobolev gain followed by zero-one propagation of the absolutely continuous component for the GW recursion.

## 2. The general recursive-law lemma

Let \(K\) be a nonconstant integer random variable with \(K\ge1\) almost surely, \(\mathbb EK<\infty\) and \({\mathbb P}(K\ge2)>0\). Fix \(\lambda>0\), define \(g_\lambda(u)=u/(\lambda+u)\) for \(u\ge0\). Suppose a probability law \(\nu\) on \([0,1]\), not the point mass at zero, satisfies
\[
X\ \stackrel{d}{=}\ g_\lambda(X_1+\cdots+X_K),
\qquad X_i\text{ iid law }\nu\text{ independent of }K. \tag{R}
\]
We prove \(\nu\) has polynomial Fourier decay in the ordinary real coordinate and is absolutely continuous.

First \(z={\mathbb P}(X=0)\) satisfies \(z={\mathbb E}z^K\). For \(0<z<1\), the latter is strictly less than \(z\), since K≥1 and sometimes K≥2. Thus the assumed nonzero law has \(z=0\). In addition \(X<1\) almost surely by K finite. Its mean is therefore positive. The sum
\[
S=\sum_{i=2}^K X_i
\]
(with empty sum zero) is independent of \(X_1\), since all children and the offspring variable are independent. It is nonconstant: \({\mathbb E}[S\mid K]=(K-1){\mathbb E}X\) is not constant, and its expectation is finite. Observe \(0\le S\le K-1\). For \(\lambda\ge\mathbb EK\), no such nonzero fixed point exists: the strict inequality \(g_\lambda(u)<u/\lambda\) for \(u>0\) gives \(0<\mathbb EX<(\mathbb EK)\mathbb EX/\lambda\le\mathbb EX\), contradiction.

### 2.1 Projective stationarity and exact Zariski-density check

The random map \(x\mapsto g_\lambda(x+S)\) is the Möbius action, in the real affine coordinate \([x:1]\in\mathbb{RP}^1\), of
\[
B_s=\lambda^{-1/2}\begin{pmatrix}1&s\\1&\lambda+s\end{pmatrix}
=G_\lambda U(s),\quad
G_\lambda=\lambda^{-1/2}\begin{pmatrix}1&0\\1&\lambda\end{pmatrix},
\quad U(s)=\begin{pmatrix}1&s\\0&1\end{pmatrix}.
\]
Every matrix has determinant one. If \(\mu\) denotes the law of \(B_S\) on \(\mathrm{SL}_2(\mathbb R)\), (R) and independence show that \(\nu\), pushed to this projective chart, is \(\mu\)-stationary. This is exactly the stationary-measure convention in Li's preceding definition: \(\nu=\int g_*\nu\,d\mu(g)\).

To verify the Zariski-density hypothesis rather than assume it, choose two distinct \(s,t\) in the topological support of S (possible since S not a.s. constant). The continuous injective map s→B_s puts both matrices in the support of \(\mu\). Their relative product \(B_s^{-1}B_t=U(t-s)\) is a nontrivial upper unipotent. The Zariski closure of the group generated by the support contains all \(U(n(t-s))\) for integer n. Any polynomial vanishing on those matrices vanishes on the entire real upper unipotent one-parameter subgroup, by infinitely many roots of its restriction to the parameter. Thus the closure contains every \(U(v)\), and in particular \(G_\lambda=B_sU(-s)\).

The conjugated upper subgroup \(G_\lambda U(v)G_\lambda^{-1}\) fixes \(G_\lambda[\!1:0\!]=[1:1]\), the affine point 1. Conjugating further by \(U(-1)\) sends this point to \([0:1]\), the affine origin. A determinant-one unipotent subgroup fixing \([0:1]\) has the lower triangular form \(\left(\begin{smallmatrix}1&0\\w&1\end{smallmatrix}\right)\); the present conjugation is nontrivial and its parameter w is a nonzero linear multiple of v (or simply use all powers of any nonidentity member and the same polynomial argument). Hence the closure contains the full lower unipotent subgroup as well. The two elementary unipotent subgroups generate \(\mathrm{SL}_2(\mathbb R)\), by elementary row elimination (diagonal determinant-one matrices also products of elementary unipotents). Therefore the generated group is Zariski dense. In particular no affine or triangular exceptional group is being passed to Li's theorem.

Finally \(\|B_S\|\le C_\lambda(1+S)\le C_\lambda K\) for standard matrix operator norm. Thus \(\int\|g\|^\varepsilon\,d\mu(g)<\infty\) for, e.g., \(\varepsilon=1\). This is exactly finite exponential moment of the matrix logarithmic norm in Li's theorem, not an exponential moment of K. Finite offspring mean suffices even for unbounded support.

### 2.2 Polynomial Fourier decay in the correct coordinate

Li Theorem 1.5 states: for a Zariski-dense Borel probability on \(\mathrm{SL}_2(\mathbb R)\) with finite exponential moment and its stationary projective law, for every fixed Hölder exponent \(\gamma>0\) there exist \(\varepsilon_0,\varepsilon_1>0\) such that for large positive \(\xi\), a real \(C^2\) phase \(\varphi\) and \(C^\gamma\) amplitude \(r\) with \(\|r\|_\infty\le1\), \(|\varphi'|\ge\xi^{-\varepsilon_0}\) on support of r and \(\|\varphi\|_{C^2}+c_\gamma(r)\le\xi^{\varepsilon_0}\), their oscillatory integral against the stationary law is at most \(\xi^{-\varepsilon_1}\) in modulus. Uniqueness of the stationary law under Zariski density is stated just above; our stationary law is therefore the one in that theorem. This is the quantitative smooth-phase version, **not** merely decay of integer Fourier coefficients in angular coordinates.

The projective support of our law is contained in the compact affine segment [0,1]. Choose a smooth amplitude r, equal to 1 on that segment, 0≤r≤1, supported in a slightly larger compact affine interval, say (-1/2,3/2). Pick a smooth global phase \(\varphi\) that agrees with the affine coordinate x on a neighborhood of the support of r (smooth cutoffs in the affine chart away from the point at infinity suffice). In the angular projective metric the derivative of this coordinate has magnitude \(1+x^2\), up to harmless normalization, bounded below away from zero on that support. Both the C² phase norm and Hölder amplitude norm are fixed finite constants. All Li inequalities are satisfied for sufficiently large \(\xi>0\). Since r=1 on the stationary support, Li gives
\[
|\widehat\nu(t)|=|\int e^{itx}\nu(dx)|\le C(1+|t|)^{-\eta}
\tag{F}
\]
for some \(\eta>0\); extend to negative t by complex conjugation and enlarge C on the finite-frequency interval. No nonlinear pushforward invariance of ordinary Fourier decay has been assumed. The affine coordinate actually used in the convolution recursion is the phase to which Li is applied.

## 3. Polynomial Fourier decay yields a positive \(L^2\) component

A positive Fourier exponent alone is not enough for absolute continuity, since it may be very small. The missing amplification is supplied by repeated independent branching plus Sobolev invariance under a smooth coordinate change.

For real \(s\), use the standard one-dimensional inhomogeneous Sobolev space \(H^s(\mathbb R)\) with norm square
\(\int(1+t^2)^s|\widehat f(t)|^2dt\) (irrelevant Fourier normalization). A probability measure belongs to \(H^s\) for every \(s<-1/2\) because its Fourier transform is bounded by one. By (F), convolution by \(\nu\) maps \(H^s\) boundedly into \(H^{s+\eta}\): multiply Fourier transforms and use \((1+|t|)^{-\eta}\asymp(1+t^2)^{-\eta/2}\). Repeated convolution gains again, but we only need one power per step.

We justify the coordinate-change fact needed for the intervening nonlinear map without invoking unsupported preservation of Fourier dimension. Suppose \(h\) is a smooth increasing diffeomorphism of \(\mathbb R\) with \(0<c\le h'\le C<\infty\). Composition \(\phi\mapsto\phi\circ h\) is bounded on \(H^t\) for \(0\le t\le1\): at t=0 use change of variables, at t=1 also the derivative chain rule. For \(0<t<1\), the equivalent fractional norm
\[
\|\phi\|_2^2+\int_{\mathbb R^2}\frac{|\phi(x)-\phi(y)|^2}{|x-y|^{1+2t}}dxdy
\]
has this property directly by the bi-Lipschitz bounds and change of variables in both coordinates. Equivalence with the Fourier norm follows from Plancherel by integrating the squared translation difference against \(|h|^{-1-2t}dh\), whose Fourier multiplier is a finite positive constant times \(|\xi|^{2t}\). By duality, pushforward \(h_*\) is bounded on \(H^s\) for \(-1\le s\le0\): pair a distribution with \(\phi\circ h\), and use the \(H^{-s}\) composition bound. At s=0 this also follows directly by the density Jacobian formula.

Fix one integer \(\ell\ge2\) with \(a={\mathbb P}(K=\ell)>0\). On a neighborhood of [0,\ell], \(g_\lambda(u)=u/(\lambda+u)\) is smooth with strictly positive derivative bounded above and below (choose the neighborhood away from its pole −λ). It agrees there with a global smooth increasing bi-Lipschitz diffeomorphism: smoothly extend its positive derivative from a slightly larger compact interval, using a convex cutoff mixture with the constant derivative one outside a still larger interval; integrate and fix the additive constant to give the original map on [0,\ell]. This verifies the preceding Sobolev mapping property for any measure supported on [0,\ell], under pushforward by \(g_\lambda\).

Define recursively probability laws supported on [0,1]:
\[
\nu_0=\nu,\qquad \nu_{j+1}=(g_\lambda)_*\big(\nu_j * \nu^{*(\ell-1)}\big).
\tag{B}
\]
The supports of convolutions in (B) are contained in [0,\ell], so all pushforwards occur in the just-checked compact interval. Starting from \(\nu_0\in H^{-3/4}\), reduce \(\eta\) if necessary so \(0<\eta\le1/4\). At each step convolution by the independent \(\ell-1\ge1\) original children gains at least \(\eta\) in Sobolev index, and the diffeomorphism step preserves the resulting index while it lies in [-1,0]. As soon as the convolution reaches index≥0, inclusion in \(H^0=L^2\) and positive bounded derivative preserve \(L^2\) under the final pushforward. Thus after a finite number J of steps, \(\nu_J\) is a probability law with an \(L^2\) density.

Crucially, these laws are not merely approximations of the target: they are actual positive-mass components. Equation (R) gives the measure inequality
\[
\nu\ge a (g_\lambda)_*(\nu^{*\ell}).
\]
If \(\nu\ge a^j\nu_j\), positivity of convolution and pushforward gives
\[
\nu\ge a (g_\lambda)_*(\nu*\nu^{*(\ell-1)})
\ge a^{j+1}\nu_{j+1}.
\]
Induction starting with \(\nu_0=\nu\) proves \(\nu\ge a^J\nu_J\). Consequently the absolutely continuous mass of \(\nu\) is strictly positive. For intuition this amounts to conditioning the offspring on \(\ell\) along one finite downward spine while leaving all its side branches independent with their original law; the inequality already makes the construction rigorous. No inference from one fixed law's Fourier exponent directly to its density has been made.

## 4. Zero-one elimination of singular mass

Write the Lebesgue decomposition \(\nu=\nu_{\rm ac}+\nu_{\rm s}\), and let \(b=\nu_{\rm s}(\mathbb R)\). Convolution of an absolutely continuous finite measure with any finite measure is absolutely continuous, by translation invariance of Lebesgue null sets and Fubini. Therefore the possibly singular mass of \(\nu^{*k}\) is at most \(b^k\), since every term in its product expansion containing any absolutely continuous factor is absolutely continuous. The map \(g_\lambda\) on [0,k] is locally bi-Lipschitz and preserves absolute continuity under pushforward, so the same bound holds after applying the map. Sum the countably many offspring terms in (R). The singular mass of the resulting mixture is at most the sum of the singular masses (one may collect the absolutely continuous components explicitly), hence
\[
b\le{\mathbb E}b^K.
\]
Section 3 has given \(b<1\). If \(0<b<1\), \(K\ge1\) and \(\mathbb P(K\ge2)>0\) yield \({\mathbb E}b^K<b\), contradiction. Thus \(b=0\). This completes the general recursive-law lemma. In particular it uses neither an assumed density nor a uniform bootstrap constant over all offspring sizes.

## 5. Apply to actual GW conductance, including extinction and bias

For a tree with the electrical weights of Section 1, the child-to-infinity conductance in the actual network is \(C_\lambda(T_i)/\lambda\), measured relative to the root-normalized version of the child's subtree. The first edge has conductance one. The series rule yields combined branch conductance \(C_\lambda(T_i)/(\lambda+C_\lambda(T_i))\); branches in parallel add. Thus
\[
C_\lambda(T)=\sum_{i=1}^{N} \gamma_\lambda(T_i),\qquad
\gamma_\lambda(T)=g_\lambda\left(\sum_{i=1}^N\gamma_\lambda(T_i)\right).
\]
For λ=1 these are exactly source Eq4.1 and the relation preceding it. For general λ the edge parent/child conductance ratio gives the standard λ-biased walk, and γ corresponds to escape before an attached parent edge of conductance λ. Finite subtrees have conductance zero. Every subtree conductance is finite because the root has finitely many children, each branch conductance at most one.

If \(p_0=0\), offspring N already satisfies K≥1 and the original assumptions. Standard transience theorem for GW trees (Lyons 1990/1992 and explicitly recalled in source introduction pp1–2: critical bias is m) gives \(C_\lambda>0\) a.s. for \(0<\lambda<m\). Thus the law is a nontrivial probability solution (R) and Sections 2–4 apply. No speed assumption is needed.

If \(p_0>0\), let \(\theta>0\) be the survival probability, which is strictly less than one. Conditional on N, the number K of infinite child subtrees is Binomial(N,\(\theta\)); the event of survival is K≥1. The distribution of K given survival has mean \(\mathbb E N\theta/\theta=m\). It is nonconstant and has positive probability of K≥2, since a supercritical offspring law has some N≥2 with positive probability and \(0<\theta<1\), yielding both K=1 and K≥2 with positive probability. Conditional on any offspring count and prescribed survival subset, the surviving child subtrees are independent with the original law conditioned on survival, by independence of branches. Ordering just the survivors by their original labels leaves this joint law unchanged; mixing over subsets and counts given K does not change it. Thus conditional on survival the escape variable has exact recursion (R) with this K and independent copies of its conditional law. The infinite-child pruned tree is itself a no-leaf GW tree with these offspring probabilities by the same branching argument; it has mean m and the ordinary transience theorem gives positive conductance for \(\lambda<m\). Finite branches do not alter conductance; conditional operator recursion is consequently justified. Sections 2–4 now apply on survival. Extinction gives conductance zero, so the unconditional measure has precisely the stated atom and absolutely continuous remainder.

Since \(\gamma_\lambda\in(0,1)\) a.s. on survival and \(x\mapsto \lambda x/(1-x)\) is a smooth diffeomorphism \((0,1)\to(0,\infty)\), absolute continuity transfers to \(C_\lambda\). For clarity, any Lebesgue-null target set has null preimage by local bi-Lipschitzness on an increasing compact exhaustion. The claimed Fourier estimate is for the bounded escape coordinate; no global Fourier-rate assertion for unbounded \(C_\lambda\).

For \(\lambda\ge m\), the strict expectation argument in Section 2 rules out any nonzero solution of the physical recursion (or use original unconditioned N, since a positive variable on any event still gives strict inequality). Thus recurrent conductance is zero. Constant supercritical offspring k gives regular conductance \(k-\lambda\) for transient bias, by the deterministic series-parallel network or the positive solution of the fixed-point equation. This atomic exception is why the nonconstant hypothesis is essential.

## 6. Priority and scope

The original problem source is 1997, not 1999 (author errata explicitly identify Springer 1997, and Lyons–Peres book bibliography confirms it). Current direct author's version dated October 25 2025 still presents Question 4.1, and author's publication page continues to describe it as a question. Aldous–Fill online book §13.4 independently records the challenge for nonconstant offspring. Direct current literature searches with exact authors, source title, conductance distribution absolutely continuous, Furstenberg/SL2 Fourier decay connection and source question number did not identify an exact answer. Addario-Berry–Broutin–Lugosi *Effective resistance of random trees* Section 5 treats a different scaled-edge model and explicitly distinguishes the source question. The very recent Bordiga–Cipolloni–Salvi arXiv2612.26946 addresses averaged adjacency spectral measure and is not this conductance-law distribution. Recent Li paper gives precisely the required general Fourier theorem and must be explicitly credited. No assumption of novel underlying Fourier theory.

Live default-branch repo queries for original title, Galton Watson conductance distribution, author names and opentree7.pdf found only adjacent Gantert–Müller–Popov–Vachkovskaia random-conductance speed and CSZ polymer contexts, no exact AC candidate (links at main snapshot 739bcc40034cfd179d68d34c6f72fc8a4c9171dd). Indexed direct-specialist checks using exact terms on Hexagon, aiXiv, WRS, Left to Solve, whatAIfound, Zenodo found no exact answer within the accessible search results; direct search URL attempts on Hexagon and aiXiv were inaccessible via this tool, so no exhaustive catalog claim and no access bypass. Current direct primary source remains the strongest evidence of problem identity, not absolute proof of priority. No first-priority claim; request independent expert checking before external announcement.

The proof applies to every fixed positive transient bias under the stated finite mean nonconstant offspring assumptions, including source unit conductance. It does not settle random conductance laws with additional edge randomness, multitype GW, arbitrary correlations, or continuity in λ, all of which would require separate analysis. No generic smooth-density claim beyond actual absolute continuity.
