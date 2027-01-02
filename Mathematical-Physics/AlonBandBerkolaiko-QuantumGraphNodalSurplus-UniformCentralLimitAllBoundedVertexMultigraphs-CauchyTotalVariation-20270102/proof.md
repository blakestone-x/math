# Nodal-surplus central limit theorem for every standard quantum-graph family with a bounded number of vertices

## Abstract

Alon, Band and Berkolaiko conjectured that the distribution of the nodal surplus of standard quantum graphs becomes Gaussian as the first Betti number grows, uniformly in rationally independent edge lengths. They established special families including mandarin and stower graphs and graphs with disjoint cycles. We prove their central limit law for the entire class of connected multigraphs whose number of vertices in the usual reduced standard convention remains bounded while the number of edges tends to infinity, including loops and bridges, without any comparable-multiplicity or length hypotheses beyond rational independence. If \(\beta\) denotes the first Betti number and \(\sigma\) the nodal-surplus random variable, then
\[
 \frac{2(\sigma-\beta/2)}{\sqrt{\beta}}
       \ \Longrightarrow\ \mathcal N(0,1),\qquad
 \frac{\operatorname{Var}\sigma}{\beta}\longrightarrow\frac14.
\]
Both limits are uniform over all rationally independent positive edge-length vectors and all graphs with at most a fixed number of vertices. The key probability lemma is stronger than a joint weak central limit theorem: for independent standard Cauchy variables, the count of positive signs becomes asymptotically independent in total variation of the two normalized sums of the variables and their reciprocals. This allows completely arbitrary adaptive vertex signs determined by a secular Dirichlet-to-Neumann matrix, even with diverging hierarchies of parallel-edge multiplicities. We use the exact edge-section probability representation of Alon–Band–Berkolaiko and a finite-dimensional inertia formula for the nodal surplus. The unrestricted conjecture for an unbounded number of vertices is not claimed.

## 1. The statement and the exact source representation

Let \(\Gamma\) be a finite connected multigraph with \(v\ge1\) vertices and \(N\) edges; parallel edges, loops and bridges are allowed. We adopt the exact standard reduced-graph convention of [1], Assumption 1: no vertex has degree two (such vertices ordinarily represent an artificial subdivision of an edge). The theorem concerns genericity at these vertices. We do not assert a separate result for a sampling rule that additionally excludes zeros at arbitrarily marked degree-two subdivision points. Assign positive, rationally independent lengths \(\ell=(\ell_e)\). Let \(\Gamma_\ell\) be the metric graph with the standard (continuity and Kirchhoff) Laplacian. Eigenvalues are ordered with multiplicities starting at \(k_1^2=0\). For a generic eigenfunction (simple eigenvalue and nonzero values at vertices), the nodal surplus is
\[
 \sigma(n)=\#\{\text{interior zeros of this eigenfunction}\}-(n-1),
 \quad 0\le\sigma(n)\le\beta:=N-v+1.
\]
The limiting distribution over generic eigenfunctions exists by the quantum-graph nodal-statistics theory [1,2]. Write \(\sigma\) for a variable with this law.

Our theorem concerns **all** such multigraphs with \(v\le v_0\), for any fixed finite \(v_0\ge1\), as \(N\) (or equivalently \(\beta\)) tends to infinity. In the resulting normal approximation, the Kolmogorov distance tends to zero and \(\operatorname{Var}\sigma/\beta\to1/4\) uniformly over this class and all rationally independent positive length vectors. There is no lower bound on the ratios of parallel-edge multiplicities; some may stay bounded, others may diverge at independent rates.

The primary source is Alon, Band and Berkolaiko, *Universality of nodal count distribution in large metric graphs*, arXiv:2106.06096 [1], Conjecture 3.1 and Theorems 3.2–3.4. Its exact probability representation will be an imported theorem, not re-proved or claimed as new.

Specifically, the source §6 expresses the nodal-surplus law as a mixture of distributions indexed by a distinguished edge \(e\). Proposition 6.1, equations (6.3)–(6.5), gives weights \(c_e\ell_e/\sum_f c_f\ell_f\), where \(c_e=1\) for a loop and \(c_e=2\) otherwise. By Lemma 6.7, equations (6.13)–(6.16), the edge-\(e\) law is sampled by choosing phases \((\theta_f)_{f\ne e}\) independently and uniformly in \(\mathbb R/(2\pi\mathbb Z)\), then choosing uniformly among the \(c_e\) generic secular phases \(\theta_e\) above these coordinates. Its proof explicitly identifies the almost-everywhere total fibre cardinality two and excludes one nongeneric loop phase for a distinguished loop, with the pullback of Lebesgue measure in equations (6.14)–(6.16). The source's Lemma 5.14 establishes the required generic-locus full-measure statement away from the loop-supported eigenfunctions. The exceptional fibres may be ignored. We will use this exact mixture and not assume equiprobability of eigenfunctions for arbitrary choices of lengths; all dependence on the lengths has already been accounted for by these mixture weights.

## 2. A direct formula for the surplus using the vertex matrix

For a secular phase point with \(\sin\theta_f\ne0\) on every edge, define a real symmetric \(v\times v\) matrix \(D(\theta)\) as the sum of edge contributions. For an edge \(f\) with endpoints \(i,j\), which may be equal for a loop, its contribution is
\[
 D_f(\theta_f)=\cot\theta_f(e_i e_i^T+e_j e_j^T)
             -\csc\theta_f(e_i e_j^T+e_j e_i^T),                 \tag{1}
\]
where \(e_i\) are real coordinate vectors. A loop has contribution \(2(\cot\theta_f-\csc\theta_f)e_ie_i^T\), the result of setting its equal endpoint values in the edge boundary energy. This is the vertex Dirichlet-to-Neumann matrix with the convention that its quadratic form is the boundary form of the Helmholtz energy rather than the negative of that form. In particular, its zero kernel determines the vertex values of the eigenfunction. At a generic secular point, that kernel is one dimensional; we may choose a nonzero real vector \(h\) spanning it with every \(h_i\ne0\). The products
\[
 s_{ij}=\operatorname{sign}(h_i h_j)\in\{+1,-1\}
\]
are independent of its overall scaling.

Write \(\varepsilon_f=\operatorname{sign}(\sin\theta_f)\). The following formula is useful:
\[
 \boxed{\quad
 \sigma=\sum_{f=(i,j)}{\bf1}_{\{\varepsilon_f s_{ij}=-1\}}
                      -n_-(D(\theta)).\quad}                   \tag{2}
\]
Here \(n_-\) means the number of strictly negative eigenvalues, counted with multiplicity.

We verify (2) with exact signs. At an actual generic eigenvalue \(k^2>0\) such that \(\sin(k\ell_f)\ne0\), decompose the form domain of the graph into the subspace of zero vertex values (the direct sum of the edge Dirichlet \(H_0^1\) spaces) and the finite-dimensional space of solutions of \(-u''=k^2u\) along each edge with prescribed vertex values. The decomposition is unique because no edge Dirichlet problem is at a pole. It is orthogonal for the quadratic form \(\sum_f\int_f(|u'|^2-k^2|u|^2)\), by integration by parts and the edge differential equation. On the latter finite-dimensional space its matrix is \(kD(k\ell\bmod2\pi)\): the edge solution with endpoint values \(a,b\) has boundary energy \(k\{\cot(k\ell)(|a|^2+|b|^2)-2\csc(k\ell)\operatorname{Re}(\bar a b)\}\). Thus the total negative index is
\[
 n-1=\sum_f m_f+n_-(D),\qquad
 m_f=\left\lfloor\frac{k\ell_f}{\pi}\right\rfloor.               \tag{3}
\]
This uses the simple eigenvalue at index \(n\) and the strictly negative count of the corresponding shifted selfadjoint form. The Dirichlet edge count in (3) is exact because the endpoints under consideration are not Dirichlet poles.

On an edge the nonzero real eigenfunction is an ordinary sinusoid. Since its zeros are spaced by \(\pi/k\), the number of internal zeros is either \(m_f\) or \(m_f+1\). The parity of that number equals whether the two nonzero endpoint values have opposite signs. Also \((-1)^{m_f}=\varepsilon_f\). Therefore the zero count equals \(m_f+{\bf1}_{\{\varepsilon_f s_{ij}=-1\}}\). Subtracting (3) from the sum of the edge counts proves (2).

The same formula defines the nodal-surplus oracle on the generic non-pole part of the secular manifold. One can see this without any density/extension ambiguity by realizing any such secular point as a metric graph eigenfunction at \(k=1\), choosing positive representatives of the phases as lengths, and repeating the above form and zero-count calculation. Formula (2) depends only on the phases, as required for the imported edge-section representation. The non-pole generic points have full probability under the relevant edge-section laws for every graph with at least two edges; this is checked explicitly in §5 below.

For each unordered pair \(\{i,j\}\) of vertices, including the repeated pair for a loop, define the fixed vectors
\[
 p_{ij}=(e_i+e_j)/\sqrt2,\qquad q_{ij}=(e_i-e_j)/\sqrt2.
\]
Put \(u_f=\tan(\theta_f/2)\) whenever neither pole occurs. From the half-angle identities (1) becomes
\[
 D_f=-u_f p_{ij}p_{ij}^T+u_f^{-1}q_{ij}q_{ij}^T,\qquad
 \varepsilon_f=\operatorname{sign}(u_f).                          \tag{4}
\]
For a loop these are \(p_{ii}=\sqrt2 e_i\), \(q_{ii}=0\), and \(s_{ii}=+1\). Thus for a given pair of vertices the aggregate matrix depends on its parallel-edge phases only through the two sums of \(u_f\) and \(u_f^{-1}\). In contrast, its contribution to the first term of (2) depends only on the count of positive and negative signs and on the vertex product sign \(s_{ij}\). This exact separation is the reason the next probability result is useful.

## 3. Cauchy sum/sign-count independence in total variation

Let \(U_1,\ldots,U_m\) be independent standard real Cauchy variables with density \((\pi(1+u^2))^{-1}\). Define
\[
 C_m=\#\{j:U_j>0\},\qquad
 S_m=\left(\frac1m\sum_{j=1}^m U_j,\,
                 \frac1m\sum_{j=1}^m U_j^{-1}\right).
\]
Let \(\nu\) be the product of two standard Cauchy laws.

**Lemma.** With total variation defined as \(\sup_A|\mu(A)-\lambda(A)|\),
\[
 \sup_{\substack{0\le k\le m\\|2k-m|\le m^{3/4}}}
  \left\|\mathcal L(S_m\mid C_m=k)-\nu\right\|_{\rm TV}
  \longrightarrow0,                                             \tag{5}
\]
and consequently
\[
 \left\|\mathcal L(C_m,S_m)
  -\mathcal L(C_m)\otimes\mathcal L(S_m)\right\|_{\rm TV}
     \longrightarrow0.                                          \tag{6}
\]
The second conclusion is what is needed below, rather than merely joint convergence in distribution.

### 3.1. Characteristic functions near zero

Let \(R\) denote a positive half-Cauchy variable with density \(a(r)=2/(\pi(1+r^2))\) on \(r>0\). The sign of a standard Cauchy is independent of its magnitude \(R\). Define
\[
 \phi(s,t)=\int_0^\infty e^{i(sr+t/r)}a(r)dr.
\]
This function is continuous, is 1 at the origin, and is symmetric in its arguments because \(R\) and \(1/R\) have the same law. For the latter fact, the density of \(1/R\) at \(r>0\) is \(a(1/r)/r^2=a(r)\).

If \(U\) is standard Cauchy, its joint characteristic function for \((U,U^{-1})\) is \(\operatorname{Re}\phi(s,t)\), by sign symmetry. Each marginal is standard Cauchy. Using the product expansion of the two exponentials gives the exact bound
\[
 \left|\operatorname{Re}\phi(s,t)
       -\left(e^{-|s|}+e^{-|t|}-1\right)\right|
 \le \mathbb E\!\left[
    |e^{isU}-1|\,|e^{it/U}-1|\right]\le |st|.                   \tag{7}
\]
The last inequality uses \(|e^{ix}-1|\le|x|\) for each real argument; the product of the absolute arguments equals \(|st|\) whenever \(U\ne0\).

Writing \(r_0=\max(|s|,|t|)\), for \(0<r_0\le1/2\), the imaginary part is bounded by
\[
 |\operatorname{Im}\phi(s,t)|
 \le\mathbb E|\sin(sR+t/R)|
 \le\mathbb E\min(1,|s|R)+\mathbb E\min(1,|t|/R)
 \le C r_0(1+|\log r_0|).                                       \tag{8}
\]
For the final bound, direct integration of the half-Cauchy density gives \(\mathbb E\min(1,\delta R)\le C\delta(1+|\log\delta|)\) for \(0<\delta\le1/2\), splitting at \(R=\delta^{-1}\); the reciprocal has the same law. Combining (7) and (8), and choosing the continuous argument near 1, yields
\[
 \begin{split}
 |\phi(s,t)|&=1-(|s|+|t|)
                    +O(r_0^2(1+|\log r_0|)^2),\\
 |\arg\phi(s,t)|&\le C r_0(1+|\log r_0|).
 \end{split}                                                     \tag{9}
\]
In particular for a fixed sufficiently small \(\delta>0\) we have \(|\phi(s,t)|\le e^{-c r_0}\) when \(r_0\le\delta\).

Conditional on \(C_m=k\), the multiset of signs has \(k\) plus signs and \(m-k\) minus signs. As the magnitudes are independent and identically distributed, the characteristic function of \(S_m\) is independent of their order and equals
\[
 \Phi_{m,k}(s,t)
   =\phi(s/m,t/m)^k\,\overline{\phi(s/m,t/m)}^{\,m-k}.              \tag{10}
\]
By (9), for every fixed \((s,t)\), the modulus in (10) tends to \(e^{-|s|-|t|}\), and its argument tends to zero, uniformly over \(|2k-m|\le m^{3/4}\). Indeed the argument is at most \(C_{s,t}m^{-1/4}(1+\log m)\). Thus (10) converges pointwise, uniformly over these counts, to the characteristic function of \(\nu\).

### 3.2. Integrable high-frequency control

Pointwise convergence alone would not imply the needed total variation result. We next establish a uniform polynomial bound
\[
 |\phi(s,t)|\le C(1+\max(|s|,|t|))^{-1/12}.                        \tag{11}
\]
By symmetry under \(R\mapsto1/R\), it suffices to take \(|s|=Q\ge|t|\), \(Q\) large. On the two tails \(r<Q^{-1/12}\) or \(r>Q^{1/12}\), the total half-Cauchy mass is \(O(Q^{-1/12})\) by its explicit density. On the central interval use the real phase \(F(r)=sr+t/r\) and the amplitude \(a(r)\), whose uniform supremum and total variation are bounded by constants independent of the interval.

If \(|t|<Q^{1/2}\), then
\[
 |F'(r)|=|s-t/r^2|\ge Q-Q^{2/3}\ge Q/2
\]
on this interval for large \(Q\); the derivative is monotone because \(F''(r)=2t/r^3\) has constant sign. The standard first-derivative oscillatory integral bound is \(O(Q^{-1})\), also for this amplitude by integration by parts or the first-derivative van der Corput estimate and variation of \(a\). If \(|t|\ge Q^{1/2}\), then
\[
 |F''(r)|=2|t|/r^3\ge2Q^{1/2-3/12}=2Q^{1/4},
\]
so the second-derivative van der Corput estimate gives \(O(Q^{-1/8})\) with the uniform amplitude supremum and variation. Both cases, together with the tails, imply (11). All phase parameters are real; the estimates are uniform in their signs. These are the elementary scalar van der Corput bounds, not a probabilistic approximation theorem.

Also
\[
 |\phi(s,t)|<1\quad\text{for }(s,t)\ne(0,0).
\]
Indeed equality in the triangle inequality for a probability unit-phase average would force \(e^{i(sr+t/r)}\) constant almost surely. The half-Cauchy density is strictly positive everywhere on the connected half-line, and the phase is continuous, so it would be constant everywhere modulo \(2\pi\), hence its derivative \(s-t/r^2\) would vanish for all \(r>0\). This forces \(s=t=0\).

Choose an integer \(m_0>24\); (11) gives \(\phi\in L^{m_0}(\mathbb R^2)\). Combining strictness off zero, continuity and decay at infinity, there is \(\rho_\delta<1\) such that \(|\phi(s,t)|\le\rho_\delta\) whenever \(\max(|s|,|t|)\ge\delta\). Consequently
\[
 \int_{\max(|s|,|t|)>\delta m}|\Phi_{m,k}(s,t)|\,ds\,dt
  =m^2\!\int_{\max(|s|,|t|)>\delta}|\phi(s,t)|^m\,ds\,dt
  \le m^2\rho_\delta^{m-m_0}\int|\phi|^{m_0}\longrightarrow0.     \tag{12}
\]
This bound is independent of \(k\), since \(|\Phi_{m,k}|=|\phi(s/m,t/m)|^m\).

On the complementary region \(\max(|s|,|t|)\le\delta m\), (9) gives
\[
 |\Phi_{m,k}(s,t)|\le e^{-c\max(|s|,|t|)},
\]
an integrable dominating function. The uniform pointwise convergence, dominated convergence applied to the supremum over the finite set of typical counts, and (12) give
\[
 \sup_{|2k-m|\le m^{3/4}}
  \int_{\mathbb R^2}|\Phi_{m,k}(s,t)-e^{-|s|-|t|}|\,ds\,dt
     \longrightarrow0.                                         \tag{13}
\]

### 3.3. Convergence of conditional laws in total variation

For sufficiently large \(m\), (12) and the small-frequency bound imply that every characteristic function (10) is in \(L^1(\mathbb R^2)\), so the conditional law has a continuous density \(f_{m,k}\) by Fourier inversion. By (13), these densities converge uniformly in the spatial variable and in typical \(k\) to the density \(f_\nu\).

Since they are probability densities, uniform convergence on compact sets implies uniform \(L^1\) convergence in typical \(k\). Explicitly, for a compact square \(A\), \(\int_A |f_{m,k}-f_\nu|\le |A|\sup |f_{m,k}-f_\nu|\). Also \(\int_{\mathbb R^2\setminus A} f_{m,k}\le \int_{\mathbb R^2\setminus A}f_\nu+|A|\sup|f_{m,k}-f_\nu|\). Make the limit-law tail small by choosing \(A\), then the supremum small by choosing \(m\). This establishes (5).

Finally \(C_m\sim\operatorname{Bin}(m,1/2)\), so \(\mathbb P(|2C_m-m|>m^{3/4})\le m^{-1/2}\) by Chebyshev. Averaging (5) over the counts and bounding the total variation by one for the atypical counts yields
\[
 \|\mathcal L(C_m,S_m)-\mathcal L(C_m)\otimes\nu\|_{\rm TV}\to0.
\]
Taking the marginal of \(S_m\) gives \(\|\mathcal L(S_m)-\nu\|_{\rm TV}\to0\), so the triangle inequality proves (6). Importantly, the second assertion replaces the conditional law by the **actual marginal law** of the matrix sums, not just by a limiting distribution. This retains the exact support and joint relationships within the matrix sums, and is valid even if subsequent measurable functions depend singularly on the scales of different pairs of vertices.

## 4. Applying the independence lemma to the edge-section mixture

Fix first a sequence of multigraphs with the same number \(v\) of vertices (relabelled by \(1,\ldots,v\)), \(N\to\infty\), and a distinguished edge \(e\) for each graph. Under its edge-section law from §1, for \(f\ne e\) the phases are independent uniform, so (4) gives independent standard Cauchy \(u_f=\tan(\theta_f/2)\). The event of a pole among these \(\theta_f\)'s has probability zero. For each unordered vertex pair \(p=\{i,j\}\) (including loop types) let \(m_p\) be the number of edges of this type after removing \(e\), and define
\[
 B_p=\sum_{f\ne e,\,f\in p}\varepsilon_f,\qquad
 T_p=\left(\sum_{f\ne e,\,f\in p}u_f,\,
           \sum_{f\ne e,\,f\in p}u_f^{-1}\right).
\]
For a pair with no such edges both quantities are zero. The matrices of the remaining edges depend on the phases only through the \(T_p\); explicitly
\[
 D_0=\sum_p(-T_{p,1}p_{ij}p_{ij}^T+
                      T_{p,2}q_{ij}q_{ij}^T).                   \tag{14}
\]
The sign counts \(B_p=2C_{m_p}-m_p\) are functions of the counts from the lemma; the unnormalised sums \(T_p=m_p S_{m_p}\) differ by a deterministic invertible scaling when \(m_p>0\). Thus (6) applies directly to the pair \((B_p,T_p)\).

There are at most \(v(v+1)/2\) types, a uniformly bounded number. By extracting a subsequence, we may assume each \(m_p\) either stays bounded or tends to infinity. Such an extraction is always possible for finitely many nonnegative integer sequences; if an integer sequence does not have a bounded subsequence it tends to infinity after passing to a subsequence. Let \(\mathcal L\) be the types tending to infinity, and \(\mathcal S\) the bounded ones. There is at least one type in \(\mathcal L\) since \(N\to\infty\). The total number of edges of types \(\mathcal S\) is bounded along this subsequence.

By independence of the phases across types and the lemma, the entire finite collection of random pairs \((B_p,T_p)\) may be replaced, with error tending to zero in total variation, by a random collection with the following properties:
* the joint distribution of all the \(T_p\)'s is unchanged;
* for types in \(\mathcal S\), retain the original full joint data;
* for types in \(\mathcal L\), the variables \(B_p\) are independent of all the \(T_p\)'s, the retained small-type data, and of each other, and each retains its exact marginal distribution as a sum of \(m_p\) independent symmetric signs.

For the second bullet one can retain the full individual phases, not merely their two sums. The third bullet follows from the bound on total variation of product measures by the sum of the individual bounds; there are finitely many types and each relevant bound tends to zero. The small-type laws need not converge at all. We call this the independent-sign replacement.

We need one further fact: in a generic non-pole edge section the selected secular phase and the global vertex product signs can be chosen as measurable functions of \(D_0\) and one independent uniform choice variable \(J\in\{1,\ldots,c_e\}\). Indeed the secular condition is
\[
 \det(D_0-u p_ep_e^T+u^{-1}q_eq_e^T)=0,                           \tag{15}
\]
with \(u=\tan(\theta_e/2)\ne0,\infty\), and the vertex values are the real one-dimensional kernel of this finite matrix. Hence the generic phases, ordered in a fixed interval \([0,2\pi)\), and the vertex product signs are measurable functions of \(D_0,J\). On any exceptional set define the functions arbitrarily. By §5 all the pole exceptions relevant to (15) are null, including the bridge and loop cases treated there directly. Thus this representation supplies the exact signs of the true edge-section law almost everywhere, including bridges and loops by §5. The replacement does not change \(D_0\) or its distribution; \(J\) remains independent. No matrix inverse stability, eigenvector continuity, or positive proportionality of the \(m_p\)'s is needed.

In particular, conditional on the selected vertex signs in the independent-sign replacement, each product \(s_{ij}B_p\), \(p\in\mathcal L\), retains the exact distribution of \(B_p\): its law is symmetric, and the sign selector does not depend on these independent large-type counts. These signed variables are still conditionally independent. Their sum therefore has the **exact** law of a sum of \(L_N:=\sum_{p\in\mathcal L}m_p\) independent symmetric signs. Here \(L_N=N-O(1)\).

Using formula (2), rewrite the centered surplus as
\[
 2(\sigma-\beta/2)
 =-\sum_p s_{ij}B_p-\varepsilon_e s_e
                         +(v-1)-2n_-(D).                        \tag{16}
\]
The last three terms have absolute value together at most \(3v\). The small-type count contribution \(\sum_{p\in\mathcal S}s_{ij}B_p\) is also bounded by the number of retained small-type edges, which is bounded along the extracted subsequence. Thus the law of \(2(\sigma-\beta/2)/\sqrt N\) differs, in the sense of weak convergence, from that of the normalized simple symmetric sign sum of length \(L_N\) by a total variation replacement error tending to zero before scaling, and by a deterministic \(O(N^{-1/2})\) perturbation after scaling. More explicitly, apply total variation monotonicity to the measurable sign-sum function; the remaining terms in (16) are bounded, so for any bounded Lipschitz test function their scaled contribution tends to zero. The classical independent-sign central limit theorem gives
\[
 \frac{2(\sigma-\beta/2)}{\sqrt N}\ \Longrightarrow\ \mathcal N(0,1)
                                                                    \tag{17}
\]
for the edge section. Since \(v\) is fixed, \(\beta/N\to1\), and \(\sqrt N\) may be replaced by \(\sqrt\beta\).

The subsequence extraction does not restrict the conclusion: if (17) failed for any sequence of graphs and distinguished edges with a bounded number of vertices, we could extract a subsequence violating convergence to the same normal law, fix the vertex number by another extraction, and classify its finitely many \(m_p\)'s into bounded and diverging types by further extraction. The proof would then give convergence along this latter subsequence, a contradiction. Consequently (17) holds uniformly over every choice of graph and distinguished edge with vertex number bounded and edge number tending to infinity.

## 5. Pole fibres and bridges: exact handling

We justify the almost-everywhere use of (2) and (15). For the distinguished edge \(e=(i,j)\), all other phases avoid \(0,\pi\) almost surely. The finite vertex matrix \(D_0\) of the remaining graph depends rationally on the independent continuous variables \(u_f\) of (4). It is invertible almost surely whenever each connected component of the remaining graph has at least one edge and no isolated vertices. More generally, we may have isolated vertices if \(e\) is a pendant edge; we discuss this explicitly below.

To show the invertibility assertion, take the same small nonzero \(u_f=u>0\) on each edge of a connected nontrivial component. Then
\[
 D_0(u)=u^{-1} L/2-u Q/2,
\]
where \(L=\sum(e_i-e_j)(e_i-e_j)^T\) is its ordinary combinatorial Laplacian and \(Q=\sum(e_i+e_j)(e_i+e_j)^T\) its signless Laplacian. On the constants \(L=0\) and \(Q\) has a strictly positive quadratic form; on the orthogonal complement of constants \(L\) has a positive lower bound. Schur complement with respect to that complement is strictly negative for small \(u\) (the leading negative constant term is nonzero, and the Schur correction is negative). Thus \(D_0(u)\) is invertible, proving that its rational determinant is not identically zero. Clearing denominators shows its zero set in the independent Cauchy variables has Lebesgue measure zero. The same argument applies componentwise, including a single vertex carrying loops: a loop contributes \(4e_ie_i^T\) to \(Q\) and zero to \(L\), so the same negative constant-direction argument covers that case. In particular a component with at least one edge is sufficient, even when its sole edge type is a loop.

If \(e\) is not a loop and removing \(e\) leaves the graph connected, \(v\ge2\) and it has no isolated vertices, so the above applies. Put \(a=p_e^T D_0^{-1}p_e\), \(b=q_e^T D_0^{-1}q_e\). Both rational functions are nonzero almost surely. At all \(u_f=u>0\) small, the inverse constant-direction term in \(p_e^TD_0^{-1}p_e\) has order \(-1/u\), since \(p_e\) has nonzero constant projection; the mixed and complement terms are \(O(u)\). Hence \(a\ne0\) for these parameters. For \(q_e\), which is orthogonal to constants, the inverse restricted to the complement is \(u\) times a strictly positive matrix to leading order, with only \(O(u^3)\) corrections from the constant block by the block inverse (the constant/off-diagonal couplings are \(O(u)\)); hence \(b\ne0\). This suffices to exclude their rational zero sets.

When all other phases avoid poles and \(D_0\) is invertible, at a candidate pole \(\theta_e=0\), an edge solution requires the vertex endpoint values to agree, that is \(q_e^Th=0\). The free derivative along the pole edge gives a vertex outward derivative vector proportional to \(q_e\), so the Kirchhoff equation says \(D_0h=cq_e\) for a scalar \(c\), up to an immaterial choice of its sign. Consequently \(c b=0\); since \(b\ne0\), it forces \(h=0\) and then \(c=0\), hence there is no nonzero eigenfunction. At \(\theta_e=\pi\) the analogous endpoint condition is \(p_e^Th=0\), free derivative vector proportional to \(p_e\), and \(a\ne0\) excludes it. Therefore both generic roots avoid poles almost surely in the nonbridge case.

If removing the nonloop edge \(e\) disconnects the graph into two components with at least one edge each, \(D_0\) is block diagonal and invertible almost surely as above. Then
\[
 a=b=\tfrac12((D_0^{-1})_{ii}+(D_0^{-1})_{jj}).
\]
This common rational function is not identically zero: setting all phases in both components to the same small \(u>0\) gives each inverse diagonal a leading strictly negative constant times \(u^{-1}\) from its constant component. Thus \(a,b\ne0\) almost surely, and the same pole exclusion works. No exception is needed for bridges between two nontrivial components.

If the nonloop edge \(e\) is pendant, removing it leaves one isolated vertex, say \(i\), and the other vertices form a connected component with at least one edge once \(N\ge2\). Both phases \(\theta_e=0,\pi\) still require \(h_i=\pm h_j\). The Neumann condition at the degree-one vertex \(i\) forces the free derivative on the pole edge to be zero, so Kirchhoff at the rest of the graph requires \(D_{\rm rest}h_{\rm rest}=0\), impossible for a nonzero eigenfunction because \(D_{\rm rest}\) is invertible almost surely. Thus there are no pole roots here either. For the remaining non-pole phases (15) is valid even though \(D_0\) itself is singular; it is the determinant of the full matrix, not of an inverse or Schur complement. The case of a single-edge graph is irrelevant in the asymptotic theorem.

Finally, if the distinguished edge \(e\) is a loop, removing it preserves connectivity, and the remaining graph has at least one edge for \(N\ge2\). The above invertibility argument gives invertible \(D_0\) almost surely, including a one-vertex graph carrying other loops. At the pole \(\theta_e=\pi\), a loop with equal endpoint values requires \(h_i=-h_i\), so every such eigenfunction vanishes at the vertex and is nongeneric. At the pole \(\theta_e=0\), an arbitrary free derivative along the loop contributes zero to the sum of its two outward derivatives. The other edges therefore require \(D_0h=0\); hence \(h=0\), leaving only a pure loop-supported eigenfunction, which is nongeneric as already specified by the imported source theorem. Thus the unique generic phase for a distinguished loop is non-pole almost surely and equation (15) with \(q_e=0\) is valid. The choice variable \(J\) is then deterministic.

It follows that for all sufficiently large graphs, in every edge-section law, (2) and (15) apply almost surely. The generic roots and their signs are measurable as asserted: the secular set is given by an analytic finite-dimensional determinant, its generic non-pole roots are the \(c_e\) generic simple sheets almost everywhere under the imported theorem, and ordering them by their phase gives a measurable selection (one can equivalently use the roots of the polynomial obtained by multiplying the rational determinant by a power of \(u\)). A real kernel projection of a one-dimensional kernel is a measurable matrix function, for instance by the spectral projection or the adjugate of a rank-\(v-1\) matrix, so each \(s_{ij}\) is measurable. This is enough for the total variation argument and uses no limiting regularity of the sign selector.

## 6. Moment asymptotics and uniformity in lengths

For the edge-section distribution the random normalized centered variable in (16) has uniformly bounded fourth moment when \(v\le v_0\). To see this on the exact law, use \(|s_{ij}B_p|=|B_p|\), \(|(v-1)-2n_-(D)-\varepsilon_e s_e|\le3v\), and the elementary inequality
\[
 \left(\sum_{\ell=1}^q |x_\ell|\right)^4
       \le q^3\sum_{\ell=1}^q |x_\ell|^4.
\]
Each \(B_p\) has the distribution of a sum of \(m_p\) independent symmetric signs, and its fourth moment is \(3m_p^2-2m_p\) (expand and use independence), including zero when \(m_p=0\). As \(q\le v_0(v_0+1)/2+1\) and \(\sum_p m_p^2\le N^2\), division by \(N^2\) proves the uniform fourth-moment bound. Pole and nongeneric exceptions are null by §5 and the primary source. Thus the squared normalized variables are uniformly integrable. The weak normal limit (17) therefore implies convergence of first and second moments to 0 and 1, respectively; this follows by approximating the identity and square by bounded continuous truncations and bounding the tails by the fourth moment. Hence
\[
 \operatorname{Var}(\sigma)/\beta\to1/4
\]
uniformly over graphs of bounded vertex number and distinguished edges, by the same subsequence contradiction argument. In fact each edge-section law has exact mean \(\beta/2\): phase inversion \(\theta\mapsto-\theta\bmod2\pi\) preserves the uniform edge-section law, sends \(D\) to \(-D\) with the same kernel and reverses every \(\varepsilon_f\). Since \(D\) has precisely one zero eigenvalue at a generic point, \(n_-(-D)=v-1-n_-(D)\). Formula (2) then sends \(\sigma\) to \(\beta-\sigma\). The global mean symmetry is also known from [1,2].

Weak convergence to a continuous cumulative distribution function implies convergence in Kolmogorov distance: partition the real line into finitely many grid points with small normal mass intervals and small two tails, then use monotonicity of the cumulative distribution functions to extend pointwise convergence on this finite partition. The subsequence argument proves uniformity for the edge-section laws in that metric.

Finally, as established in §1, the actual nodal-surplus distribution under any rationally independent positive edge lengths is a convex mixture of these edge-section laws, with weights \(c_e\ell_e/\sum_f c_f\ell_f\). The Kolmogorov distance of a convex mixture from the same target is at most the supremum of those distances over the component laws. The normalized means are the same (zero), and the second moments of the mixture are the weighted means of the component second moments. Thus both uniform convergence assertions pass to the actual nodal-surplus distributions, without any restriction on how the lengths can vary, even if nearly all length weight is concentrated at one edge. This completes the theorem.

## 7. Scope and antecedents

[1] L. Alon, R. Band and G. Berkolaiko, *Universality of nodal count distribution in large metric graphs*, Exp. Math. 33 (2024), arXiv:2106.06096, Conjecture 3.1, Theorems 3.2–3.4 (the disjoint-cycle, stower and mandarin cases) and particularly Lemma 6.7, equations (6.13)–(6.16), printed pp.32–34, plus Lemma 5.14 (nongeneric secular locus). https://arxiv.org/pdf/2106.06096 . The exact edge-section mixture is a central imported result, used with its exact generic normalization for both loops and nonloop edges. Its explicit mandarin and stower theorems cover important special classes; the present theorem extends the class of bounded vertex numbers to arbitrary standard multigraphs and allows completely arbitrary hierarchies of parallel-edge multiplicity.

[2] L. Alon, R. Band and G. Berkolaiko, *Nodal statistics on quantum graphs*, arXiv:1709.10413, proves known surplus symmetry and the exact binomial law for disjoint cycles. https://arxiv.org/abs/1709.10413 .

[3] Classical standard Cauchy characteristic function \(e^{-|t|}\), elementary first- and second-derivative van der Corput estimates, Fourier inversion and the independent-sign central limit theorem are used in §3. The novel probabilistic step here is the conditional **total variation** separation of the sign count from both nonlinear aggregate sums, not the individual Cauchy stability or binomial asymptotics.

Current focused searches for a quantum-graph nodal surplus central limit theorem with bounded number of vertices, growing parallel edges, fixed skeleton blowups or Cauchy aggregate sums found the original [1] results and discrete random-signing models (a different problem), but no matching bounded-vertex theorem. A fresh independent live WRS/AIRR check of these exact aliases (14,045/5,303 records) returned zero. Two independent cold mathematical reviewers reconstructed the complete proof, including the conditional characteristic-function total variation estimates and the source-normalized loop/nonloop secular fibres. The root's fresh complete canonical repository tree at 434035abaabe2cc76296c68d09f09d356f347363 yielded zero matches for the exact nodal-surplus, nodal-count-distribution, Alon–Band–Berkolaiko, bounded-vertex-multigraph, and Cauchy-total-variation aliases. No claim is made concerning graphs with unbounded vertex numbers, separate marked-degree-two genericity restrictions, arbitrary commensurate lengths, nongeneric eigenfunction statistics, or a first proof of any of the already covered families.
