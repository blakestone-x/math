# Central and conditional Gaussian fluctuations of Erdős matrices

Blake Stone — January 1, 2027

## Abstract

An Erdős matrix is a doubly stochastic matrix attaining equality in the 1959 Marcus–Ree inequality. Recent work of Schubr proves that almost all dense binary support patterns support a unique Erdős matrix and obtains the first-order enumeration that was conjectured in the literature. We identify two different fluctuation scales for the squared Frobenius norm X of a random Erdős matrix. For independent Bernoulli(p) support, n(X−1/p) converges to a normal distribution with mean 2(1−p)/p² and variance (1−p)/p³. For uniform support of exactly m ones, with p_n=m/n²→p∈(0,1), the larger n-scale randomness is removed: n^{3/2}(X−1/p_n−2(1−p_n)/(np_n²)) converges to a centered normal distribution of variance 4(1−p)²/p⁴. Both statements apply to the actual uniform equivalence-class ensembles as well as labeled supports. We prove the two laws by a signless-Laplacian expansion, an elementary quadratic-form moment count, and an exact coupling between sampling with fixed and binomial edge counts. A uniform deterministic dense-support certificate also provides a short independent proof of the previously known first-order enumeration, with exponentially small relative error at densities bounded away from zero and one. No first enumeration or first characterization of Erdős matrices is claimed.

## 1. Main results and ensembles

Write `J` for the n×n all-ones matrix. For a real n×n matrix E with E_{ij}≥0 and all row and column sums one, set
\[
 X(E)=\sum_{i,j}E_{ij}^2,\qquad T(E)=\max_{\pi\in S_n}\sum_i E_{i,\pi(i)} .
\]
The Marcus–Ree inequality [1] is X(E)≤T(E). Equality defines Erdős matrices. The binary support S has S_{ij}=1 precisely if E_{ij}>0. Each support admits at most one Erdős matrix [3, Theorem 1.8], also proved below for completeness. Call a pattern admissible when it admits one.

For 0<p<1, draw the n² entries of S independently from Bernoulli(p), condition on admissibility, and let E(S) be the corresponding matrix. The conditional law is invariant under independent row/column permutations and transposition. We call it the labeled Bernoulli-support ensemble. Alternatively assign to each equivalence class a weight p^m(1−p)^{n²−m}, where m is its number of occupied positions, but assign this weight once per class, not once per labeled matrix. Normalize the weights to obtain the class Bernoulli-support ensemble. Either grouping by row/column permutations alone or additionally transposition is allowed. For p=1/2 this is precisely the uniform distribution on labeled matrices or classes respectively.

For a fixed integer m=m_n∈[0,n²], draw uniformly from admissible patterns containing precisely m ones. The class version is uniform over equivalence classes having exactly m ones. In the theorem assume p_n=m/n²→p∈(0,1).

**Theorem 1.** In the labeled or class Bernoulli-support ensembles, for any fixed p∈(0,1),
\[
 n\big(X(E)-1/p\big)\ \Longrightarrow \mathcal N\left(\frac{2(1-p)}{p^2},\frac{1-p}{p^3}\right).
\tag{1}
\]
In particular a uniform n×n Erdős matrix, or a uniform equivalence class (under either convention), satisfies n(X−2)⇒N(4,4).

**Theorem 2.** In the labeled or class fixed-count ensembles,
\[
 n^{3/2}\left(X(E)-\frac1{p_n}
                 -\frac{2(1-p_n)}{np_n^2}\right)
 \ \Longrightarrow\
 \mathcal N\left(0,\frac{4(1-p)^2}{p^4}\right).
\tag{2}
\]
The centering uses actual p_n, with no assumption on its rate of convergence to p. At density exactly one half (or when m is the nearest integer to n²/2, using the prescribed centering), the limiting variance is 16. These are weak limits, not local limit theorems for the rational-valued statistic.

**Corollary 3.** In the iid ensembles the empirical-density fluctuation n(P_n−p) and plug-in residual-energy fluctuation at scale n^{3/2} converge jointly to independent centered Gaussians with variances p(1−p) and 4(1−p)²/p⁴, respectively; exact centering and proof appear in §5.3.

The current direct literature [2–5] establishes finiteness, rationality, support uniqueness, enumeration, and leading energy consistency. Schubr [4, Theorem 9.1 and Corollary 9.2] in particular gives first-order enumeration for fixed densities and asymptotic E_{ij}≈1/(pn) on occupied positions. An adjacent online analytic candidate [5] treats rare upper tails at speed n and a non-good large-deviation rate at speed n², not the central scales n and n^{3/2}. We use exactly the standard support/assignment potential representation and credit these antecedents.

## 2. Dense supports and the class law

We first give a convenient full-probability certificate, also ensuring conditioning on admissibility costs exponentially little. Let d_i=Σ_j S_{ij}, e_j=Σ_i S_{ij}, and define the diagonal matrices D=diag(d_i), F=diag(e_j). The bipartite signless Laplacian and the all-ones vector are
\[
 L=\begin{pmatrix}D&S\\S^T&F\end{pmatrix},\qquad
 y=(\mathbf1,\mathbf1)^T.
\tag{3}
\]
Its nullspace always contains w=(1,−1)^T, where the two blocks have n coordinates each. If the graph is connected then this is its exact nullspace, since the quadratic form is Σ_{ij:S_{ij}=1}(a_i+b_j)^2. Whenever a real vector z=(a,b) satisfies Lz=y and a_i+b_j>0 for all i,j, the matrix
\[
 E_{ij}=S_{ij}(a_i+b_j)
\tag{4}
\]
is positive on its precise support and doubly stochastic. Its squared norm is
\[
 X(E)=z^TLz=z^Ty=\sum_i a_i+\sum_j b_j.
\tag{5}
\]
For every permutation the score is at most (5), since omitted entries are zero and a_i+b_j>0. Birkhoff's theorem supplies a permutation supported on S (from any decomposition of E into permutation matrices), with score equal to (5). Thus E is an Erdős matrix. The sufficient positivity hypothesis in this direction is for the full outer sum, not merely its support.

For any two arbitrary Erdős matrices with the same support S, every supported permutation π has score equal to X(E): indeed for a sufficiently small ε>0, subtract εP_π and divide by 1−ε, which produces another doubly stochastic matrix. Birkhoff decomposition then expresses X(E) as a weighted average of permutation scores including the score of π, all at most T(E)=X(E), so equality holds for π. Consequently for any doubly stochastic F on S, ⟨E,F⟩=X(E) by Birkhoff. Apply this also to F Erdős to obtain ⟨E,F⟩=X(F), proving E=F by the squared distance identity. This is the known support uniqueness.

Fix a closed density interval [p_-,p_+]⊂(0,1) for all probability estimates below. For an independent Bernoulli(p) support define a good event as follows. For a small fixed δ>0 depending only on p_-,
\[
 |d_i-np|,|e_j-np|\le\delta n\quad\text{for all }i,j,
 \qquad
 \sum_i S_{ij}S_{ik}\ge p_-^2n/2\quad\text{for every }j\ne k.
\tag{6}
\]
By the ordinary Hoeffding inequality for sums of independent bounded variables, the failure probability is O(e^{-c n}) with constants uniform on the density interval: use at most 2n+n² events, each failing with probability exp(−c'n). Include δ<p_-/2, so every row/column is nonempty and common neighborhoods make the graph connected.

To solve Lz=y, start both potential blocks at 1/(2np), put corrections a',b', and define r_i=1−d_i/(np), s_j=1−e_j/(np). Let P=D^{-1}S and Q=F^{-1}S^T, both row-stochastic. The equations are exactly
\[
 a'=D^{-1}r-Pb',\qquad
 b'=c+QPb',\qquad c=F^{-1}s-QD^{-1}r.
\tag{7}
\]
Every entry of K=QP is at least κ/n, κ=p_-²/2, since for j≠k common neighbors give Σ_i S_{ij}S_{ik}/(e_j d_i)≥p_-²/(2n), and for j=k the same lower bound follows from e_j≥np_-/2 and d_i,e_j≤n. The stationary weights of K are proportional to e_j, by the detailed balance equality e_jK_{jk}=Σ_i S_{ij}S_{ik}/d_i. Moreover Σ_j e_jc_j=Σ_j s_j−Σ_i r_i=0. For any vector f, osc(Kf)≤(1−κ)osc(f), since K is κ times the completely uniform stochastic matrix plus 1−κ times another stochastic matrix. Thus b'=Σ_{k≥0}K^k c converges on the zero-weight-mean space, with osc(b')≤osc(c)/κ; the absolute bound follows by mean zero. On (6), ||D^{-1}r||∞,||F^{-1}s||∞≤2δ/(p_-²n). Hence ||b'||∞≤8δ/(κ p_-²n), and ||a'||∞≤2δ/(p_-²n)+||b'||∞. Choose δ so that both are less than 1/(4n). Then a_i+b_j>0 for all i,j, indeed each individual potential is positive since 1/(2np)≥1/(2n). Equations (4)–(5) produce the matrix exactly. This proves uniform exponential admissibility.

For fixed m, take p=m/n² and condition Bernoulli support on M=Σ S_{ij}=m. This event is a binomial mode, with probability at least 1/(n²+1). Thus the same good event fails with probability O(e^{-c'n}) after conditioning, decreasing c if needed. Both ensemble conditionings on admissibility have vanishing total variation cost.

For later use we also prove that the labeled and class invariant-statistic laws differ by O(e^{-c n}) in total variation. Let G be the row/column permutation group, or its extension by transpose. For the weighted Bernoulli law π(S) before conditioning put b(S)=|Stab_G(S)|. Under the weighted orbit ensemble on the same invariant observables, the labeled law is reweighted by b(S): each orbit has |G|/b(S) equally weighted patterns, so applying factor b(S) gives mass proportional to its one class weight. Thus it suffices that Eπ[b−1]=O(e^{-cn}). This holds also after conditioning on admissibility, since b≥1 and admissibility probability tends to one. For g=(σ,τ) acting on cells, if σ moves k indices and τ moves l indices, the number of moved cells is
\[
 B=n^2-(n-k)(n-l)\ge n(k+l)/2 .
\]
A cycle of length t≥2 is constant in a Bernoulli pattern with probability p^t+(1−p)^t≤(p²+(1−p)²)^{t/2}≤ρ^{t/2} for one ρ<1 uniform over the density interval. Independence over cycles bounds Pr(gS=S)≤ρ^{n(k+l)/4}. There are at most n^k n^l choices with these moved counts. Sum over k+l≥2 to bound the nonidentity contributions by O(n²ρ^{n/2}) (the sum of (s+1)x^s for x=nρ^{n/4}→0). For an element involving transpose, a fixed cell (i,j) must have i=σ(j), j=τ(i), yielding at most n fixed cells. The contribution of all (n!)² such elements is at most (n!)²ρ^{(n²−n)/2}, exponentially smaller. Burnside's identity E[b−1]=Σ_{g≠1}Pr(gS=S) proves the asserted expectation bound. For fixed m condition on the binomial mode, multiplying the bound by at most n²+1. This justifies orbit-law transfer at every density on compact subintervals of (0,1), even after admissibility.

In particular the standard first-order enumeration of [4] has the quantitative strengthening
\[
 \#\{\text{Erdős matrices with }m\text{ ones}\}
  ={n^2\choose m}(1-O(e^{-cn})),
\tag{8}
\]
and the number of equivalence classes is this binomial coefficient divided by |G|, times 1+O(e^{-cn}), uniformly on compact density intervals. The latter follows either from the reweighting argument or from Burnside restricted to admissible patterns. At p=1/2 the same argument without conditioning on M gives 2^{n²} and 2^{n²}/|G| respectively, with relative exponential errors. We include (8) to support the limiting laws and as a rate improvement, not as first enumeration.

## 3. Signless-Laplacian perturbation and exact energy expansion

For any p∈(0,1), write
\[
 C=S-pJ,\qquad R_i=d_i-np,\quad T_j=e_j-np,
 \qquad u=(R,T)^T,\quad W=M-n^2p.
\]
Use the mean signless Laplacian
\[
 L_0=\begin{pmatrix}npI&pJ\\pJ&npI\end{pmatrix},\qquad
 V=L-L_0=\begin{pmatrix}\mathrm{diag}(R)&C\\ C^T&\mathrm{diag}(T)\end{pmatrix}.
\tag{9}
\]
Let H be the inverse of L_0 restricted to the orthogonal complement w^⊥; extend it by zero on w. Then Hy=y/(2np), H acts as 1/(np) on the space orthogonal to w and y, and Vw=0, Vy=2u, ⟨u,y⟩=2W, ⟨u,w⟩=0. On the good event of §2 the graph is connected and its unique mean-zero-gauge solution to (3) is L^{-1}y on w^⊥. Equation (5) gives X=y^TL^{-1}y.

Uniformly for p in the density interval, the Bernoulli support satisfies
\[
 \|V\|=O_{\Pr}(\sqrt{n\log n}),\qquad
 \|u\|=O_{\Pr}(n),\qquad
 W=O_{\Pr}(n).
\tag{10}
\]
Here O_Pr denotes tightness after normalization. For the diagonal blocks use Hoeffding and a union bound over 2n degrees; the off-diagonal centered matrix has operator norm O_Pr(√n), with exponentially small exceptional probability beyond a large fixed multiple. For a proof, for any fixed real unit vectors a,b, the sum a^TCb has Hoeffding tails 2exp(−ct²), since the sum of squares of coefficients is 1. A 1/4-net of the unit sphere has size at most 9^n by disjoint-ball packing; applying the tail to both nets and approximating bilinear forms bounds the norm by twice their maximum. A sufficiently large constant yields exp(−c'n) failure. Also E||u||²=2n²p(1−p) and Var W=n²p(1−p). At exact count m with p=m/n², the same bound on ||V|| follows by conditioning on the binomial mode, choosing the degree-bound constant sufficiently large. The hypergeometric degree variance gives E||u||²≤C n² in that ensemble as well, and W=0.

Since ||H||≤1/(np), (10) justifies a Neumann expansion on w^⊥ with probability tending to one. The zero-, first- and second-order terms are
\[
 y^THy=1/p,\qquad
 -y^THVHy=-\frac{W}{n^2p^2},\qquad
 y^THVHVHy=\frac{u^THu}{n^2p^2}.
\tag{11}
\]
The sum of all terms of order at least three is bounded in absolute value by
\[
 \frac{u^THu}{n^2p^2}
 \frac{\|H^{1/2}VH^{1/2}\|}{1-\|H^{1/2}VH^{1/2}\|},
\tag{12}
\]
provided the denominator positive. To see this use F=H^{1/2}VH^{1/2} on w^⊥, and q=H^{1/2}y. The k-th term equals (−1)^k q^T F^k q; for k≥2 its absolute value is at most ||Fq||²||F||^{k−2}, with ||Fq||²=y^THVHVHy. No commutation assumption is used. Consequently (12) is O_Pr(√log n/n^{3/2})=o_Pr(1/n). Since u's projection on y has squared norm 2W²/n and H eigenvalue there half the other eigenvalue, we have the exact identity
\[
 \frac{u^THu}{n^2p^2}
    =\frac{\|u\|^2-W^2/n}{n^3p^3}.
\tag{13}
\]

For Bernoulli support put σ²=p(1−p). Independence within the row-degree family and within the column-degree family yields
\[
 \|u\|^2/n^2\ \longrightarrow\ 2\sigma^2
\]
in probability. Indeed each R_i is a centered sum of n bounded independent variables with variance nσ² and fourth moment O(n²); the variance of Σ_i R_i² is O(n³). The same holds for T_j², and Cauchy–Schwarz bounds the covariance of the two sums by O(n³). Equations (10)–(13) give
\[
 n(X-1/p)=-W/(np^2)+2\sigma^2/p^3+o_{\Pr}(1).
\]
The binomial CLT W/n⇒N(0,σ²) proves (1). The result is unchanged upon admissibility or conversion to either class law by §2.

For the finer fixed-count theorem let p=p_n=m/n², so W=0 and u⊥y,w exactly. In this case retain the cubic term and bound all remaining terms of order ≥4 by
\[
 \frac{u^THu}{n^2p^2}
 \frac{\|H^{1/2}VH^{1/2}\|^2}{1-\|H^{1/2}VH^{1/2}\|}
             =O_{\Pr}(\log n/n^2)=o_{\Pr}(n^{-3/2}).
\tag{14}
\]
The cubic term is exactly −u^TVu/(n⁴p⁴), since Hu=u/(np). We shall prove
\[
 u^TVu=o_{\Pr}(n^{5/2})\quad\text{in the fixed-count ensemble}.
\tag{15}
\]
Together with (11)–(14), this gives
\[
 X=1/p+\frac{\|u\|^2}{n^3p^3}+o_{\Pr}(n^{-3/2}).
\tag{16}
\]
The next two sections establish the cubic bound and the normal fluctuations of ||u||², without using a conditional CLT based on an event of probability tending to zero.

## 4. Coupling and control of the cubic term

### 4.1. Binomial cubic estimate

For independent Bernoulli(p) support, V as in (9) gives
\[
 u^TVu=\sum_i R_i^3+\sum_j T_j^3+2R^TCT .
\tag{17}
\]
The first sum has mean O(n²) and variance O(n⁴): each R_i has third signed moment O(n) and sixth absolute moment O(n³), by expanding independent centered bounded summands and retaining only index multiplicities at least two. The rows are independent. Columns have identical bounds. Thus the first two sums are O_Pr(n²).

For the cross sum write X_{ij}=S_{ij}−p. Then
\[
 R^TCT=\sum_{i,j,k,l}X_{ik}X_{ij}X_{lj}.
\tag{18}
\]
We claim its second moment is O(n⁴), with a constant uniform in p. All X variables are independent centered and bounded by 1. A triple in (18) either has three distinct cells (k≠j,l≠i), two distinct cells with one repeated (one equality), or one cell repeated three times (both). In the second moment, a product of two triples has nonzero expectation only if every cell appearing has total multiplicity at least two. If either triple has three distinct cells, the other must have precisely those same three distinct cells; there are O(n⁴) choices for the first and O(1) arrangements for the second. If both have two distinct cells, their singleton cells must either coincide, in which case there are n² choices for the singleton and O(n) choices per triple for its other neighboring cell, or be distinct, in which case both singleton cells must coincide with the opposite repeated cell, giving at most O(n³) choices. If one triple has a single cell repeated three times and the other has two distinct cells, its unique cell must be the other's singleton, giving O(n³) choices; if both have one cell, at most n⁴ choices. Multiplicities of possible orderings are bounded uniformly. This proves the second moment bound. Equations (17)–(18) now prove u^TVu=O_Pr(n²) for the Bernoulli law.

### 4.2. The common random permutation of cells

Write N=n² (only in §§4–5), and choose a uniform ordering of all N cells independent of B∼Bin(N,p), with p=m/N. Put S(k) equal to the support of the first k cells. Then S(m) is uniform over count m and S(B) is exactly the independent Bernoulli(p) pattern. In this coupling B−m=O_Pr(n); with probability tending to one |B−m|≤n log n. Conditional on B, the set of changed cells between S(B) and S(m) is a uniformly random subset of size |B−m| of all N cells (these are a consecutive interval of a uniform ordering). It follows that the maximum number of changed cells in any row or column is O_Pr(log n): for a fixed row, the count has hypergeometric sampling law with mean ≤log n in the indicated event. Its kth falling factorial moment is ≤(log n)^k, since the probability specified distinct cells appear is (L)_k/(N)_k≤(L/N)^k when the subset size is L. Hence Pr(count≥t)≤(e log n/t)^t for integer t≥log n using factorial denominator; take t≥C log n, C large, and union bound over 2n vertices. Therefore, with V,u constructed relative to the same baseline p=m/N for both supports,
\[
 \|V(B)-V(m)\|=O_{\Pr}(\log n),\qquad
 \|u(B)-u(m)\|=O_{\Pr}(\sqrt n\log n).
\tag{19}
\]
Indeed the changed matrix has all row and column absolute sums bounded by the maximum count; its operator norm is at most the square root of the product of those maxima, by the elementary inequality ||A||_{2→2}≤√(||A||_1||A||_∞). The same bound applies to each degree diagonal, while the degree-vector difference has 2n coordinates bounded by that maximum. Signs of all changes are the same, but only absolute sums are needed.

Using (10) in the Bernoulli and fixed ensembles, expand the difference of the cubic expressions:
\[
 |u(B)^TV(B)u(B)-u(m)^TV(m)u(m)|
 \le \|V(B)\|\|u(B)-u(m)\|(\|u(B)\|+\|u(m)\|)
          +\|V(B)-V(m)\|\|u(m)\|^2
 =O_{\Pr}(n^2(\log n)^{3/2}).
\]
This is \(o_{\Pr}(n^{5/2})\). The binomial cubic bound in §4.1 proves (15). This transfer of a cubic estimate uses only maximum changed degrees; the finer quadratic fluctuation requires a separate, less crude coupling estimate below.

## 5. Gaussian law of the degree quadratic statistic at fixed count

### 5.1. Independent support: elementary pair count

Let p=p_n stay in a compact subinterval of (0,1), and σ²=p(1−p). For independent Bernoulli support, define `Q_B=Σ_iR_i²+Σ_jT_j²` using baseline np. It satisfies
\[
 Q_B=2\sum_e X_e^2+2 U_n,\qquad
 U_n=\sum_{\{e,f\}\in\mathcal A_n}X_e X_f ,
\tag{20}
\]
where e,f are distinct cells and `A_n` consists of unordered pairs sharing a row or a column. Its size is 2n·binom(n,2)=n²(n−1). The diagonal sum centered by 2n²σ² has variance O(n²) and is negligible on scale n^{3/2}. The summands of U_n have mean zero and any two distinct unordered pairs have product expectation zero, since at least one cell appears once. Hence
\[
 \operatorname{Var}(U_n)=\sigma^4 n^2(n-1).
\]

We give a self-contained moment proof that U_n/(σ² n^{3/2})⇒N(0,1). In the kth moment expand ordered k-tuples of unordered neighboring-cell pairs. Regard such a tuple as a loopless multigraph whose vertices are the distinct cells that appear, with one edge per selected pair (edges may repeat). A nonzero expectation requires every vertex degree at least two, because any cell appearing only once annihilates the expectation. Thus the number v of vertices is at most k. Each connected component has at least two edges (one edge would give two degree-one endpoints), so the number c of components is at most k/2. For any fixed multigraph shape, the number of possible cell assignments satisfying the adjacency conditions is O_k(n^{v+c}): in each component choose its first vertex in n² ways and then sequentially choose the next vertex along a rooted spanning tree, with at most 2(n−1) neighbors each; remaining conditions can only reduce choices. There are finitely many shapes for fixed k, and each expectation is bounded by 1. If k is odd or if v<k or c<k/2, then v+c<3k/2, so the contribution divided by n^{3k/2} tends to zero.

Equality requires k even, c=k/2,v=k, hence every component consists of two equal copies of one edge on two distinct vertices (the minimum-degree condition excludes any other two-edge type). For each of (k−1)!! pairings of the k positions, choose k/2 unordered neighboring-cell pairs with no shared cells. If N_a=n²(n−1), their number is N_a^{k/2}(1+o(1)): sequentially after a bounded number of selected pairs exclude only O_k(n) edges incident to their vertices among N_a≈n³ edges. Each expectation is exactly σ^{2k}, since each of the k distinct variables appears twice. This yields the Gaussian moments after normalization, with odd moments zero in the limit. The Gaussian moment sequence determines its law (e.g. Carleman's criterion), and bounded second moments give tightness, so the moment method proves convergence. The varying σ is bounded away from zero and all negligible estimates uniform, as needed.

Together with the diagonal term in (20),
\[
 \frac{Q_B-2n^2\sigma^2}{n^{3/2}}
     \ \Longrightarrow\ \mathcal N(0,4p_*^2(1-p_*)^2),
\tag{21}
\]
where p_*=lim p_n.

### 5.2. Removing the binomial count randomness

In the common ordering of §4.2, let d_i(k),e_j(k) be the degrees of S(k), and define
\[
 q(k)=\sum_i(d_i(k)-k/n)^2+\sum_j(e_j(k)-k/n)^2.
\]
At k=m this equals ||u(m)||². At k=B, expanding squares relative to the fixed baseline m/n gives
\[
 Q_B=q(B)+2(B-m)^2/n.
\tag{22}
\]
This last term is O_Pr(n), negligible on scale n^{3/2}.

We prove q(B)−q(m)=o_Pr(n^{3/2}) in the coupling, exploiting conditional cancellation. Work on the deterministic index interval [m−L,m+L] with L=⌈n log n⌉ (for sufficiently large n entirely inside (0,N)); Pr(B outside)→0. At step k, define r_i=d_i(k)−k/n and t_j=e_j(k)−k/n. Adding the next uniformly chosen absent cell (i,j) gives the exact increment
\[
 q(k+1)-q(k)=2(r_i+t_j)+2-2/n .
\tag{23}
\]
Indeed one row increment has square norm change 2r_i+1−1/n in the centered degree vector, and similarly one column.

Let F_k be the sigma-field of the first k chosen cells. Because Σ_i r_i=Σ_j t_j=0, summing r_i over all absent cells gives Σ_i(n−d_i(k))r_i=−Σ_i r_i², with the same identity for columns. Thus the conditional mean of (23) is
\[
 a_k=2-2/n-2q(k)/(N-k).
\tag{24}
\]
The conditional variance of the increment is at most its second moment, hence ≤C[1+ n q(k)/(N−k)]: use (r_i+t_j)^2≤2r_i²+2t_j² and at most n absent entries per row or column. On the index interval N−k≥cN with a constant c>0 from the compact density interval. The uniform-support hypergeometric variance at every fixed k gives E q(k)=O(n²) uniformly. For completeness, each degree is the number of successes when reading n designated cells in a uniform sample of k of N, with variance n(k/N)(1−k/N)(N−n)/(N−1)≤n; summation over 2n gives the bound. Consequently E|a_k|≤C and the unconditional martingale-increment second moment after subtracting (24) is O(n).

Over the deterministic interval of at most 2L steps, the expected summed absolute drift is O(n log n), and the martingale's maximal second moment is O(n² log n) by orthogonality of martingale differences and the L² Doob inequality. Therefore Markov's inequality on the absolute drift and Chebyshev on the martingale show
\[
 \max_{|k-m|\le L}|q(k)-q(m)|=o_{\Pr}(n^{3/2}).
\]
This argument starts the martingale at m−L and compares both positions with that common start; no stopping assumption about B is needed. Equations (21)–(22) transfer the law to q(m):
\[
 \frac{\|u(m)\|^2-2n^2p_n(1-p_n)}{n^{3/2}}
 \ \Longrightarrow\ \mathcal N(0,4p^2(1-p)^2).
\tag{25}
\]
Notice that replacing the fixed-count hypergeometric expectation by 2n²p_n(1−p_n) costs only O(n), so (25) is correctly centered at this scale; the coupling already establishes this without a separate mean computation.

Finally apply (25) to (16), multiply by n^{3/2}, and note that p_n^3→p³. The resulting variance is 4p²(1−p)²/p^6=4(1−p)²/p⁴, as in (2). The event of admissibility and the class reweighting change the distribution of every invariant statistic by a vanishing amount as proved in §2. This completes the proof.

### 5.3. Joint independent density and residual-energy fluctuations

In the iid Bernoulli(p) ensembles with p fixed, write P_n=M/n² for the empirical support density. On the negligible event P_n=0 define all expressions below arbitrarily (and on the actual admissible ensemble this event is impossible). Then
\[
 \left(n(P_n-p),\ 
 n^{3/2}\left[X-\frac1{P_n}-\frac{2(1-P_n)}{n P_n^2}\right]\right)
 \Longrightarrow
 \mathcal N(0,p(1-p))\ \otimes\
 \mathcal N(0,4(1-p)^2/p^4).
\tag{26}
\]
In particular the two displayed centered limit Gaussians are independent, not merely uncorrelated.

To prove this, put m=⌊n²p⌋ and couple the iid Bernoulli(p) pattern as S(B) with B∼Bin(n²,p) independent of the uniform cell ordering. The same deterministic interval and martingale proof of §5.2 applies around m (B−m=O_Pr(n)), and q(B)−q(m)=o_Pr(n^{3/2}). The statistic q(m) is a function of the independent ordering alone. Thus the exact independence of q(m) from B, the fixed-count law (25) with p_m=m/n², and the binomial CLT give the independent joint limits of (B−n²p)/n and (q(B)−2n²p(1−p))/n^{3/2}. Replacing the latter centering by 2n²P_n(1−P_n) changes it by O_Pr(n)=o_Pr(n^{3/2}).

Use the Laplacian expansion of §3 for S(B), now relative to its empirical baseline P_n. With probability tending to one P_n lies in a compact density interval, and its centered degree vector has norm squared q(B) and is orthogonal to w and y. The changes from the deterministic p baseline in its V and u are O_Pr(1) and \(O_{\Pr}(\sqrt n)\) respectively: V changes by (P_n−p) times the fixed block matrix with blocks nI and J, of norm 2n; and each of the 2n coordinates of u changes by n(P_n−p). The iid bounds (10) and cubic O_Pr(n²) for the deterministic baseline, together with these bounds and the quadratic difference estimate used in §4.2, yield the same (15), \(o_{\Pr}(n^{5/2})\), for the empirical baseline. Formula (14) and then (16) therefore apply with P_n and q(B), with error \(o_{\Pr}(n^{-3/2})\). Multiplying the independently convergent centered q statistic by 1/P_n³ proves (26) by Slutsky. Admissibility and conversion to the class law again cost exponentially little by §2.

## 6. Bibliographic source and novelty scope

[1] Marvin Marcus and Rimhak Ree, *Diagonals of doubly stochastic matrices*, Quarterly Journal of Mathematics 10 (1959), 296–302. Classical inequality; the equality question is attributed to Erdős in [2–3].

[2] Raghavendra Tripathi, *Some observations on Erdős matrices*, arXiv:2410.06612, https://arxiv.org/abs/2410.06612; Linear Algebra Appl. 708 (2025), establishes finiteness and rationality in all dimensions. No first finiteness or rationality claim here.

[3] Priyanka Karmakar, Hariram Krishna, Souvik Pal and G. Krishna Teja, *Characterization of Erdős matrices by their zero entries*, arXiv:2512.04766, https://arxiv.org/abs/2512.04766; Linear Algebra Appl. 739 (2026), 154–169. Actual publisher Theorem 1.8 establishes support uniqueness and Remark 1.9 proposes the asymptotic class count; the paper also treats the additive-potential representation.

[4] Scott Schubr, *The number of Erdős matrices: first-order asymptotics and at least n! classes*, edition 2, December 22, 2026, https://research.luminaryoddities.org/LO-2026-0700/v/2/files/number_of_erdos_matrices_asymptotics_and_n_factorial_classes_ed2.pdf. The actual primary PDF abstract states first-order 2^{n²}/(n!)², half when transpose included, and fixed-count analogues. Theorem 9.1 and Corollary 9.2 (printed pp. 12–16) prove a quantitative potential bound and enumerative result uniformly for p in compact subintervals, in particular O(1/n) relative error for fixed count. They give leading energy consistency X≈1/p, not the Gaussian fluctuation laws. The first-order asymptotic is explicitly credited. Our §2 is an elementary two-step Markov contraction proof with an exponential error sufficient for our purposes, avoiding the more detailed numerical finite-n thresholds of [4].

[5] cjc0013, *Erdős matrix asymptotics* (online analytic proof candidate), https://huggingface.co/datasets/cjc0013/erdos-matrix-asymptotics, actual README https://huggingface.co/datasets/cjc0013/erdos-matrix-asymptotics/raw/main/README.md (read January 1, 2027). Its Theorems A–C are described as enumeration, staircase upper-tail exponent for fixed x>2 at speed n, including strict half-integer endpoints, and a two-scale/global large-deviation law. The accompanying formal checks do not formalize the full probability arguments, as its README explicitly states. Those large-deviation and first-order statements do not imply the two central laws derived here. No validation of those imported rare-tail claims is required for our proofs.

[6] Morneau-Guérin, *A nonnegativity criterion for Erdős matrices*, Bulletin of the Australian Mathematical Society (2026), direct publisher abstract https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/abs/nonnegativity-criterion-for-erdos-matrices/8E47249057B536B5B003B68D73EAE862. The characterization and related electrical interpretation are antecedents. Our argument uses only the elementary sufficient additive-potential criterion in §2, not a first characterization.

The actual Schubr primary PDF and [5] candidate's full README were inspected directly. Current broad title/topic searches for Erdős matrices, random support, energy fluctuations, central limit and Gaussian laws found [1–6] and unrelated random matrix CLTs, but no matching central law. Own full category tree search (Algebra, Combinatorics, Linear-Algebra, Matrix-Theory, Number-Theory, Probability) explicitly returned no author/title/synonym hits for Erdős matrices, Marcus–Ree, Karmakar, or Kushwaha–Tripathi. Fresh 14,045-entry WRS and 5,212-entry AIRR full-record semantic searches returned no direct CLT or energy-fluctuation result; native Luminary exact query likewise found no further result beyond the credited Schubr predecessor. Independent internal cold mathematical audits by the root and prior-review lanes reconstructed the full two-scale proof. This is not a claim of external peer review or machine verification.
