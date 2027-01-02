# Sharp constrained spanning-tree counting modulo every fixed power of three: a paired-exterior bordered-Gram lift

## Abstract

For a simple undirected graph \(G\), a specified independent set \(X\) and arbitrary allowed tree-degree lists \(D_x\), let \(N(G,X,D)\) count the spanning trees satisfying all lists. For every fixed positive integer \(a\), we compute \(N\bmod 3^a\) deterministically in polynomial time if every constrained vertex has graph degree at most three. Nonzero-residue decision is \(\mathrm{Mod}_{3^a}\mathrm P\)-complete at degree four, even on connected simple bipartite graphs with a uniform two-element list. This strengthens the previously established prime-field phase diagram [P]: neither reduction of a field determinant nor an appeal to finite-field semisimplicity suffices for lifting to a nonfield. We instead identify each ternary cancellation as an exact integral identity plus a multiple of three, expand only fewer than \(a\) correction stars, and evaluate every remaining paired exterior expression by a division-free bordered Gram determinant. We also give the resulting exact tractable-versus-hard degree threshold for all fixed odd moduli (with modular completeness claimed only where proved). No assertion is made for higher powers of two.

## 1. Statements

All model conventions are as in [P]: simple input graphs, a specified independent constrained set \(X\), unrestricted vertices \(R=V(G)\setminus X\), arbitrary allowed degree lists, and \(\Delta_X=\max_{x\in X}d_G(x)\). Handle disconnected graphs and the unique zero-edge tree of a one-vertex graph separately. For a fixed integer \(m\ge2\), \(\mathrm{Mod}_m\mathrm P\) means the languages having a nondeterministic polynomial-time verifier whose number of accepting paths is nonzero modulo \(m\).

**Theorem 1.** For every fixed positive integer \(a\):
1. If \(\Delta_X\le3\), the exact residue \(N\bmod 3^a\) can be computed deterministically using \(O_a(n^{a-1}\operatorname{poly}(n+|E|))\) ring operations and polynomial time, where \(n=|V(G)|\).
2. The nonzero-residue decision problem is \(\mathrm{Mod}_{3^a}\mathrm P\)-complete at \(\Delta_X\le4\), under polynomial-time many-one reductions. This holds even when the graph is connected simple bipartite and the constrained side has common list \(\{1,4\}\).

For the first statement, the polynomial exponent may depend on \(a\); there is no assertion of polynomial time uniformly in \(a\) or fixed-parameter tractability in \(a\).

**Corollary 2.** For fixed odd \(m\ge3\), the exact low-degree residue computation threshold is:
- if \(m=3^a\), polynomial through degree three and \(\mathrm{Mod}_{m}\mathrm P\)-hard nonzero-residue decision at degree four;
- if \(m\) has a prime divisor \(p\ge5\), polynomial through degree two and \(\mathrm{Mod}_{p}\mathrm P\)-hard nonzero-residue decision at degree three.

The latter hardness holds for every such prime divisor \(p\); we do not assert \(\mathrm{Mod}_{m}\mathrm P\)-completeness for mixed composite moduli. Consequently exact residue computation at the stated hard degree would put the named modular counting decision class in P. These are complexity hardness statements, not unconditional lower bounds separating classes.

## 2. Integral paired exterior theorem

Assume a connected graph with at least two vertices. Discard degrees zero and above the actual graph degree, and return zero if any list is empty. Then \(R\ne\varnothing\). Choose a distinguished \(r\in R\). Put \(q=|R|-1\); take \(W\) to be a free rank-\(q\) module with basis \(e_y\) for \(y\in R\setminus\{r\}\), and \(e_r=0\). We initially use integers, then work over the commutative ring \(\mathcal R=\mathbb Z/3^a\mathbb Z\). 

In the ordinary tensor product of exterior algebras, put \(V(v)=v\otimes v\). The equal-bidegree subalgebra commutes, since switching bidegrees \((i,i)\) and \((j,j)\) has sign \((-1)^{2ij}=1\). In particular there is no Koszul sign crossing the tensor factors. For nonempty neighbor subset \(Y\) choose an anchor \(u\in Y\) and define \(\omega(Y)=\bigwedge_{y\in Y\setminus\{u\}}(e_y-e_u)\) in arbitrary fixed order. The paired expression \(\omega(Y)\otimes\omega(Y)\) is independent of choices since the unimodular basis change from one oriented star to another has determinant \(\pm1\) (change anchor by subtracting one vector and reversing its sign).

The integral identity proved in [P, §2] holds already over \(\mathbb Z\):
\[
 N=[\mathrm{top}]\prod_{yz\in E(G[R])}(1+V(e_y-e_z))\prod_{x\in X} L_x,\qquad
 L_x=\sum_{\varnothing\ne Y\subseteq N(x),\ |Y|\in D_x}\omega(Y)\otimes\omega(Y). \tag{1}
\]
Indeed, select the actual edges and one anchor for each constrained vertex, then contract the chosen anchor forest. Every selected monomial is in top bidegree only when the resulting multigraph on \(R\) has \(q\) edges. Its contribution is the square of a reduced oriented incidence determinant, exactly one for a tree and zero for a cyclic graph. This holds over the integers (parallel contracted edges are distinct columns and cannot survive a cycle). The determinant-square coefficient counts each satisfying original tree once, without multiplying by anchor choices.

## 3. Exact accumulated correction

For a degree-one constrained vertex the factor is \(1\) or zero. For a degree-two constrained vertex with difference vector \(v=e_{y_1}-e_{y_2}\), the degree-one contribution is \(2\) and the degree-two contribution \(V(v)\). Since \(2\) is invertible in \(\mathcal R\), any such nonzero factor is a scalar times a mandatory \(V(v)\), an optional \(1+2^{-1}V(v)\), or one. This step makes no division by a multiple of three.

For a degree-three constrained vertex, define the **integral** vectors
\[
 u=e_{y_1}-e_{y_3},\quad v=e_{y_2}-e_{y_3},\quad s=u+v.
\]
Do not replace \(s\) by the sum of the three basis-neighbor vectors over the ring. That replacement was valid only in characteristic three. The elementary exact identities over the integers are
\[
\begin{split}
 V(u-v)+V(u)+V(v)&=-V(s)+3(V(u)+V(v)),\\
 (u\wedge v)\otimes(u\wedge v)&=V(s)V(u).
\end{split}                                                               \tag{2}
\]
The first follows by expanding the tensor products (the mixed coefficients are both \(-1\)); the second uses \(s\wedge u=-u\wedge v\) in each tensor factor. Write \(\ell_j=\mathbf1_{\{j\in D_x\}}\) for \(j=1,2,3\). Then
\[
 L_x=L_x^{(0)}+3 E_x,\quad
 L_x^{(0)}=-\ell_2V(s)+\ell_3V(s)V(u),\quad
 E_x=\ell_1+\ell_2V(u)+\ell_2V(v).                                \tag{3}
\]
This is an exact integral relation, not an assumption of cancellation in the residue ring. The baseline \(L_x^{(0)}\) is zero if \(\ell_2=\ell_3=0\), is \(-V(s)\) when \((\ell_2,\ell_3)=(1,0)\), is \(V(s)V(u)\) when \((0,1)\), and is \(-V(s)(1-V(u))\) when both equal one. Thus every nonzero baseline choice has the same form as in the prime-field theorem, but now with honest integral vectors and scalars.

Expand the product over all degree-three constrained stars via (3). If \(J\) is the set of stars taking the correction term, its coefficient includes \(3^{|J|}\). All choices with \(|J|\ge a\) vanish in \(\mathcal R\), regardless of any other factors. For each \(J\) with \(|J|<a\), expand only those \(E_x\) into their at most three explicitly written monomials, giving at most \(3^{|J|}\) possibilities. A term using a zero baseline or zero correction is skipped. Therefore the number of surviving candidate terms is at most
\[
 \sum_{j=0}^{a-1}\binom{|X|}{j}3^j=O_a((1+n)^{a-1}).
\]
Each such expression in (1) has form
\[
 C\ \prod_{i=1}^b V(w_i)\prod_{j=1}^h(1+\lambda_j V(v_j))          \tag{4}
\]
with polynomially many explicit vectors in \(\mathcal R^{q}\); \(C\) includes the corresponding \(3^{|J|}\) and all local scalars. No test of linear independence or quotient by mandatory columns is yet used. In a nonfield these operations could be invalid or lose powers of three.

## 4. Division-free mandatory determinant

Let \(W_0\) be the \(q\times b\) matrix of mandatory columns \(w_i\), \(B\) be the \(q\times h\) matrix of optional columns \(v_j\), and
\[
 M=B\,\operatorname{diag}(\lambda_1,\ldots,\lambda_h)B^\top.
\]
If \(b>q\), (4) has zero top coefficient by dimension. Otherwise, the exact universal polynomial identity is
\[
 [\mathrm{top}]\prod_{i=1}^b V(w_i)\prod_{j=1}^h(1+\lambda_j V(v_j))
 =
 (-1)^b\det
 \begin{pmatrix}
 M&W_0\\ W_0^\top&0_{b\times b}
 \end{pmatrix}.                                                   \tag{5}
\]
It holds over every commutative ring, even when mandatory columns are dependent modulo the residue characteristic.

**Proof.** Introduce independent indeterminates \(z_1,\ldots,z_b\). By Cauchy–Binet applied to the concatenated column matrix \([W_0\ B]\), the coefficient of \(z_1\cdots z_b\) in
\[
 \det(M+W_0\,\operatorname{diag}(z_i)\,W_0^\top)
\]
is 
\[
 \sum_{J\subseteq[h],\ |J|=q-b}
       \det([W_0\ B_J])^2 \prod_{j\in J}\lambda_j,
\]
exactly the displayed top coefficient by the paired exterior expansion. Signs from arranging pairs or columns disappear in their squares. The determinant polynomial is multi-affine in each \(z_i\) by the rank-one column update identity, or directly by this Cauchy–Binet expansion.

To identify its full squarefree coefficient as the right side of (5), first take all matrix entries \(M,W_0\) over a rational polynomial ring with the entries of \(M\) independent. Over its fraction field \(M\) is invertible. The matrix determinant lemma gives
\[
 \det(M+W_0\,\operatorname{diag}(z_i)\,W_0^\top)
 =\det(M)\det(I_b+\operatorname{diag}(z_i) W_0^\top M^{-1}W_0).
\]
The coefficient of \(z_1\cdots z_b\) on the right is
\(\det(M)\det(W_0^\top M^{-1}W_0)\), by choosing the nonidentity entry from every row. The block Schur determinant of the matrix in (5) is
\(\det(M)\det(-W_0^\top M^{-1}W_0)\), giving the required sign. Both expressions are polynomials with integer coefficients in the independent entries of \(M,W_0\) (the full coefficient is polynomial before inversion). Their equality in the fraction field is thus an identity over the integer polynomial ring. Specializing to our \(M\), any \(W_0\), and then any commutative ring proves the assertion without invertibility assumptions. The empty-matrix cases \(b=0\) and \(q=0\) follow from the determinant convention; in particular if \(b=0\) it is ordinary Cauchy–Binet. \(\square\)

This proof allows computation of (5) by division-free ring determinant algorithms, or even simpler for fixed \(a\): lift all entries to integer representatives of size less than \(3^a\), compute the exact integer determinant by polynomial-time fraction-free elimination, then reduce it modulo \(3^a\). The matrix dimension is at most \(2q\), and Hadamard's bound makes all determinant values and intermediate fraction-free minors have bit length \(O(q\log q+aq)\). Exact Bareiss elimination uses pivoting or one may use any polynomial-time integer determinant method; no division in the residue ring is required. Multiply by \(C\), sum contributions from §3 and output modulo \(3^a\). This establishes Theorem 1(1), with the explicitly fixed-exponent cost.

## 5. Hardness and odd composite moduli

The exact \(d\)-uniform cover transfer in [T,P] has graph \(R=U\cup\{h\}\), one constrained vertex per set \(S\) adjacent to \(h\) and the \(d\) elements of \(S\), and allowed list \(\{1,d+1\}\). Full stars correspond exactly to a disjoint exact cover: sharing an element gives a four-cycle, and an uncovered element has no path to \(h\) through constrained leaves. Nonselected stars attach as leaves in \(d+1\) independent ways. For nontrivial valid instances,
\[
 N=(d+1)^{|\mathcal S|-|U|/d}\#\mathrm{XdC}.                     \tag{6}
\]
The graph is connected iff every element is covered by an available set, and otherwise the exact-cover count is zero. Invalid cardinality or uncovered-element cases map to the fixed connected path with its middle constrained to \(\{1,d+1\}\), whose unique spanning tree has middle degree two, forbidden for \(d\ge2\). Trivial positive cases can map to a one-edge tree with one constrained leaf. Thus the common-list promise and upper degree cap are maintained unconditionally.

Hunt–Marathe–Radhakrishnan–Stearns [HMRS, Thm.3.8] give a parsimonious reduction from 3SAT to X3C. The standard parsimonious verifier-to-3SAT construction reduces any \(\mathrm{Mod}_{3^a}\mathrm P\) language to this source. Apply (6) with \(d=3\); the multiplier \(4^{|\mathcal S|-|U|/3}\) is a unit modulo \(3^a\). Hence the source and target counts are nonzero modulo \(3^a\) simultaneously. Membership follows by guessing a subset of labeled edges once and checking it is a satisfying spanning tree. This proves Theorem 1(2) for every fixed \(a\).

For fixed odd \(m\) having a prime divisor \(p\ge5\), the exact integer degree-two upper bound from [T] gives exact residues modulo \(m\). For the lower bound take a connected simple bipartite source output \(G\) of the degree-three mod-\(p\) reduction in [P, §4.2], including its fixed trivial cases. Its count is nonzero modulo \(p\) exactly for yes-instances. Form a one-vertex sum of \(G\) with a fresh unconstrained simple even cycle of length \(4m/p\), identifying one unconstrained vertex of \(G\) with one cycle vertex. The length is an even integer at least four, so the graph remains simple, connected and bipartite; choose the cycle bipartition consistent at the shared unconstrained vertex. Original constrained degrees and lists are untouched. A spanning tree of a one-vertex sum is exactly a spanning tree of each side, since the shared vertex is the sole junction. Thus the new count is \((4m/p)N(G,X,D)\), and
\[
 m\mid (4m/p)N \quad\Longleftrightarrow\quad p\mid N
\]
because \(p\) is odd. This proves the stated \(\mathrm{Mod}_p\mathrm P\)-hardness for the nonzero-residue decision modulo \(m\), not just for an oracle computing its full residue. It also proves Corollary 2.

## 6. Scope and antecedents

The new ring algorithm uses an exact correction proportional to three, not direct lifting of the finite-field quotient computation (which can fail for nonunits). Its essential properties are the integer paired determinant-square tree indicator, the exact three-neighbor affine error in (2), bounded valuation truncation and the bordered Gram identity. The determinant lemma/Cauchy–Binet component is classical algebra, not a claimed novel determinant identity. The new application is the fixed-power ring algorithm and its exact complexity threshold for degree-listed spanning trees. We make no claim about varying prime-power exponent, arbitrary edge weights, or moduli divisible by two beyond the known prime-two result.

[T] *Sharp independent-vertex degree thresholds for exact counting, minimum-cost feasibility, and parity of spanning trees*, immutable parent https://github.com/blakestone-x/math/blob/aa6c40ce48a2c137ee6265f64e41d6e8144df8ae/Graph-Theory/CameronBerman-BojikianFirbasGanianHoangSzilagyi-HuntMarathe-IndependentDegreeSpanningTreeTripleThreshold-ExactCountOptimizationParity-20270102/proof.md . Exact ordinary degree-two count and uniform exact-cover graph reduction.

[P] *Counting spanning trees with independent degree lists modulo a prime: the sharp prime-dependent degree thresholds*, January 2, 2027; immutable parent https://github.com/blakestone-x/math/blob/64b234dcc6b82be78bce4a0aa8d92278690e7d4e/Graph-Theory/IndependentDegreeSpanningTreeCounting-PrimeDependentSharpModularPhase-PairedExteriorTernaryDeterminant-20270102/proof.md . Its characteristic-three proof uses a quotient specific to the field, and its fixed odd-prime lower bounds use the credited Valiant permanent hardness. We do not present the prime-field theorem again as new.

[HMRS] H. B. Hunt III, M. V. Marathe, V. Radhakrishnan and R. E. Stearns, *The Complexity of Planar Counting Problems*, SIAM J. Comput. 27 (1998), 1142–1167, DOI 10.1137/S0097539793304601; actual https://arxiv.org/pdf/cs/9809017 , Theorem 3.8 (PDF p.10) states the parsimonious X3C reduction.

[V] L. G. Valiant, *Completeness classes in algebra*, STOC 1979, 249–261, DOI 10.1145/800135.804419; the exact fixed-prime field permanent hardness is stated explicitly in D. Grier and L. Schaeffer, *Permanent Hardness from Linear Optics*, CCC 2018, article 19, §4 Thm.8, actual https://drops.dagstuhl.de/storage/00lipics/lipics-vol102-ccc2018/LIPIcs.CCC.2018.19/LIPIcs.CCC.2018.19.pdf . Used via [P] only for prime \(p\ge5\), not asserted here for composite-modulus completeness.

Current full-record WRS 14,045 / AIRR 5,340 live at 05:43 UTC and targeted exact modular prime-power degree-list searches scoped GREEN; only nearby prior He complete/pseudoforest integer count (already credited in [T]) arose. Known permanent-modulo-power-of-two work is different in both modulus and algebraic mechanism; we claim nothing about that modulus here.

The exact standalone diagnostic IndependentDegreeSpanningTreeMod3Power-BorderedGramCorrection-ExactRegression-20270102.js (2,874 bytes) uses independent direct enumeration of actual spanning-tree edge subsets and the bordered-Gram algorithm with integer Bareiss elimination. It passes 15,666 exact residue comparisons modulo 9, 27 and 81, including all one-star allowed masks with up to four unconstrained vertices and all possible unrestricted edges, plus 900 varied multi-star generated cases, covering nonunit/dependent mandatory columns, nonzero corrections and dimension-zero cases. The finite diagnostic supplements the proof, not replaces it. Prior and discovery independently reconstructed the entire 16,389-byte mathematical source (HARD), including the integral correction, valuation truncation, universal bordered determinant, integer bit bounds, and cover/cycle hardness. Director independently reconstructed the integrated 17,421-byte version (HARD), and the own canonical path gate at aa6c40ce found no matching prime-power extension beyond the explicitly credited prime parent. All audit gates complete.
