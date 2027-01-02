# Exact all-rank positivity thresholds of graph-induced Schur maps: fractional spectral support, forests, cycles, and complete multipartite graphs

2 January 2027. Candidate complete theorem, pending independent cold verification.

## 1. Scope and statements

For an n-by-n Hermitian matrix W with zero diagonal and t≥0, define the complex-linear Hermiticity-preserving map
\[
                       \Phi_t^W(Z)=\operatorname{Tr}(Z)I_n-t\,W\odot Z
\]
on complex n-by-n matrices. Here \odot denotes entrywise multiplication. Let G(W) be the ordinary simple graph on [n] with an edge ij exactly when i≠j and W_{ij}≠0. Real nonnegative symmetric W will be called a nonnegative weighted graph. Its unweighted case is W=A_G, the adjacency matrix of G. The map is k-positive when \operatorname{id}_k\otimes\Phi_t^W preserves positive semidefiniteness; it is completely positive if and only if it is n-positive.

Gulati, Nechita and Park [GNP], *Positive maps and extendibility hierarchies from copositive matrices*, actual arXiv:2509.15201v4, §7, Theorem 7.4 and Eq. (22), establish exact ordinary positivity, complete positivity, complete copositivity, PPT, entanglement-breaking and decomposability thresholds for this map when W=A_G. In particular positivity holds precisely for t≤\omega(G)/(\omega(G)-1), and complete positivity precisely for t≤1/\lambda_{\max}(A_G) for nonempty G. These are exact antecedent endpoints, not claims of first graph-induced positivity. The intermediate k thresholds and the weighted spectral and combinatorial structure proved here are the new scope. The [GNP] theorem is not represented as having explicitly posed a general intermediate-rank question.

For 1≤k≤n let
\[
 M_k(W)=\max\left\{\lambda_{\max}(D_s^{1/2}WD_s^{1/2}):
                        s\in[0,1]^n,\ \sum_i s_i=k\right\},             \tag{1}
\]
where D_s=\operatorname{diag}(s). For k>n use M_k=M_n. For W=0 use the obvious M_k=0 (all t are permitted). If W≠0 with zero diagonal then M_k>0: a single nonzero offdiagonal pair and weights 1/2 on each vertex give a positive eigenvalue at budget one, and larger budgets retain it.

**Theorem 1 (exact thresholds and finite support).**
(a) For every Hermitian W with zero diagonal, including complex edge phases,
\[
                       \Phi_t^W\text{ is k-positive}
                             \quad\Longleftrightarrow\quad t M_k(W)\le1.       \tag{2}
\]
The maximum in (1) is attained. In evaluating it one may equivalently use the constraint \sum s_i≤k.

(b) There exists an optimizing vector s with budget at most k whose vertices with fractional nonzero weights form a clique of G(W). In particular at most k+\omega(G(W))-1 vertices have positive weight (at most k if s is integral). For a triangle-free support, at most k+1 vertices suffice. When k=1 in any nonempty triangle-free support, including arbitrary complex edge phases,
\[
                            M_1(W)=\tfrac12\max_{i,j}|W_{ij}|.
\]

(c) If \lambda_{\max}(W)>0, equality M_k(W)=\lambda_{\max}(W) holds exactly when there is a top eigenvector of W supported on at most k coordinates. For every connected nonnegative weighted graph W with at least one edge, one has the strict chain
\[
                       0<M_1(W)<M_2(W)<\cdots<M_n(W)=\lambda_{\max}(W).
\]
Thus this single graph-induced family has a nonempty interval of k-positive but not (k+1)-positive maps at every 1≤k<n. For a disconnected matrix the exact formula is the maximum of the component values at the same budget, clipped to their dimensions; no blanket strictness for disconnected or signed graphs is claimed.

**Theorem 2 (clique bound).** For an unweighted graph G with an edge and all 1≤k≤n,
\[
 M_k(A_G)\le \min\{\lambda_{\max}(A_G),\ k(1-1/\omega(G))\}.             \tag{3}
\]
Equality in the second bound occurs if and only if G has an induced complete \omega(G)-partite subgraph each of whose parts has at least \lceil k/\omega(G)\rceil vertices. In particular it always occurs for 1≤k≤\omega(G), so in this full range \Phi_t^G is k-positive exactly when
\[
                             t\le \frac{\omega(G)}{k(\omega(G)-1)}.
\]
The case k=1 agrees with the credited [GNP] ordinary positivity endpoint. In particular no k-positive map in this graph-induced family for k≥2 is indecomposable; it is automatically completely copositive, since the threshold is at most one (also directly seen using any edge).

**Theorem 3 (forest and high-girth exact integral reduction).** Suppose G(W) is a forest, or more generally its girth is greater than k+1 for a fixed integer 2≤k≤n (a forest has infinite girth). Then
\[
                       M_k(W)=\max_{S\subset[n],\ |S|\le k}
                                             \lambda_{\max}(W[S]).      \tag{4}
\]
This holds with arbitrary complex Hermitian edge phases, not merely nonnegative weights. Consequently, for an unweighted path P_n with n≥2,
 M_1=1/2 and M_k=2\cos(\pi/(k+1)) for 2≤k≤n.
For an unweighted cycle C_n with n≥4,
\[
\begin{split}
 M_1&=1/2,\qquad M_k=2\cos(\pi/(k+1))\quad(2\le k\le n-2),\\
 M_{n-1}&=\lambda_{\max}(D^{1/2}A_{C_n}D^{1/2}),\qquad
 M_n=2,                                                               \tag{5}
\end{split}
\]
where D is the diagonal weight matrix having weight 1/2 on two adjacent vertices and one on all other vertices. The last but one quantity lies strictly between 2\cos(\pi/n) and 2 and has the explicit unique polynomial-root description in §6. This is why (4) cannot be asserted for arbitrary triangle-free graphs at all budgets. For instance C_4,k=3 gives M_3=3/2>\sqrt2, violating integrality. The case n=3 is the complete graph, treated below.

**Theorem 4 (exact triangle-free algorithm).** For every Hermitian zero-diagonal W with triangle-free support, every rational \lambda≥0, and 2≤k≤n, the test M_k(W)≤\lambda is equivalent to the following finite collection of exact principal and Schur tests:

(i) \lambda I-W[S]\succeq0 for every S with 1≤|S|≤k.

(ii) For each S of size k−1 and each edge uv of G(W) outside S, set H=\lambda I-W[S], a=W[S,u], b=W[S,v]. By (i) a,b belong to the range of H. Compute
\[
       \alpha=a^*H^+a,\qquad \beta=b^*H^+b,\qquad
                     \gamma=W_{uv}+a^*H^+b ,
\]
where H^+ is the Moore–Penrose inverse. Then require
\[
                        |\gamma|\le\lambda+
                                 \sqrt{(\lambda-\alpha)(\lambda-\beta)}.       \tag{6}
\]
The factors inside the square root are nonnegative by (i). If W has rational real/imaginary parts, this is a polynomial bit-complexity decision algorithm for every fixed k, allowing singular thresholds exactly, with O(n^{k+1}) tests of bounded size. Neither fixed-parameter tractability in k nor an efficient algorithm for arbitrary support is claimed.

**Theorem 5 (complete multipartite closed form).** Let G be a complete r-partite graph with r≥2 and positive part sizes n_1,...,n_r, n=\sum n_i. Choose \tau≥0 with \sum_{j=1}^r \min(n_j,\tau)=k and set T_j=\min(n_j,\tau). Then M_k(A_G) is the unique positive solution of
\[
                              \sum_{j=1}^r\frac{T_j}{M_k+T_j}=1.        \tag{7}
\]
At k=n choose any \tau≥\max n_j, which gives the same T_j. In particular for a complete bipartite graph K_{a,b} the value is \sqrt{T_1T_2} for T_1+T_2=k as equally balanced as their caps a,b permit. For the star K_{1,n-1}, M_1=1/2 and M_k=\sqrt{k-1} for 2≤k≤n; for K_n, M_k=k(n-1)/n at every k. This includes exact rank-one and complete-positivity endpoints but goes beyond both.

## 2. Rank-constrained diagonal minimization and spectral budget

We first derive the exact bridge (1)–(2), with no restriction on signs or phases of W. The unnormalized Choi matrix of the map is
\[
                 C_t=I_{n^2}-t\sum_{ij}W_{ij}|ii\rangle\langle jj|.
\]
By the standard Choi/Schmidt-rank criterion for k-positivity, equivalently the variational rank-k test for its quadratic form, \Phi_t^W is k-positive exactly when
\[
                   \|X\|_F^2-t\,d^*Wd\ge0
                   \quad\text{for every } \operatorname{rank}X\le k,
                   \quad d=(X_{11},...,X_{nn}).                       \tag{8}
\]
Here a vector in \mathbb C^n\otimes\mathbb C^n is represented by its coefficient matrix X, with Schmidt rank equal to matrix rank and norm equal to the Frobenius norm; the diagonal coordinates pair with |ii\rangle. This is the classical k-block-positive Choi criterion, not a new characterization of general positive maps. One can obtain it directly by testing the amplified map on rank-one positive operators and evaluating their quadratic forms; any rank-at-most-k coefficient matrix is a product of n-by-k and k-by-n matrices, so the tests are exhaustive.

The following exact diagonal norm identity will be used:
\[
 \min_{\substack{\operatorname{rank}X\le k\\ \operatorname{diag}X=d}}
    \|X\|_F^2
    =\min_{\substack{0\le s_i\le1,\ \sum s_i=k}}
           \sum_i\frac{|d_i|^2}{s_i}.                                 \tag{9}
\]
We use the convention 0/0=0, and a nonzero numerator over zero is +∞. This quantity is the squared k-support norm in its standard variational form, but the matrix realization is particularly simple by projections. Let P be a rank-k orthogonal projection containing the column range of a competitor X (extend the column-space projection if needed), so PX=X. Put s_i=P_{ii}=\|Pe_i\|². We have 0≤s_i≤1 and \sum_i s_i=k. By Cauchy–Schwarz on each column,
\[
 |d_i|^2=|e_i^*P Xe_i|^2
        =|(Pe_i)^*Xe_i|^2\le s_i\|Xe_i\|^2.
\]
Summing the divided inequalities gives the lower bound in (9).

Conversely, for every such s, the finite-dimensional Schur–Horn theorem gives an orthogonal projection P of rank k with diagonal s: the eigenvalue vector (1^k,0^{n-k}) majorizes exactly the vectors in [0,1]^n of sum k. For finite right-hand side in (9), put D=\operatorname{diag}(d_i/s_i) with coefficient zero if s_i=0. Then X=PD has rank≤k, diagonal d, and
\[
                         \|PD\|_F^2=\sum_{s_i>0}|d_i|^2/s_i .
\]
Equality is achieved for this s. The compact feasible set and the lower-semicontinuity of these perspective terms ensure the minimum is attained. Thus (9) is exact even with zero diagonal coordinates and singular projections. Replacing equality of the budget by \sum s_i≤k gives the same minimum, since one may increase unused weights until the sum is k without increasing the objective.

For a given s, putting d=D_s^{1/2}x shows
\[
 \sup_{d\ne0}\frac{d^*Wd}{\sum_i|d_i|^2/s_i}
                    =\lambda_{\max}(D_s^{1/2}WD_s^{1/2})
\]
whenever the right side is positive (d is supported only at positive s_i). If it is zero and the support is nonempty, the quotient has supremum at least zero because the diagonal of W is zero; the same value follows, allowing isolated zero coordinates if desired. The zero weight vector is simply omitted. For any nonzero W, choosing an edge gives a positive feasible quotient. By (8)–(9) the exact maximal positive rank-k quotient is therefore (1). It is attained since s↦\lambda_{\max}(D_s^{1/2}WD_s^{1/2}) is continuous on a compact set. The equality-budget maximum is the same as for ≤k, by the quotient representation: increasing unused coordinates of s weakly decreases its denominator for any fixed d. This proves (2) in all cases.

## 3. Fractional support compression and strictness

Let W≠0. Use an optimizer (d,s) of the preceding quotient, with d≠0 and s carrying no wasted weight outside the positive support of |d|. We may first choose an optimal s for this d to minimize \sum_i |d_i|²/s_i under \sum s_i≤k; it cannot strictly improve the global quotient. This minimizer has s_i>0 whenever d_i≠0, and can be taken zero whenever d_i=0. If the support of d has size at most k, take s_i=1 on that support, which minimizes every term individually. Otherwise the budget is exactly k, as any slack can decrease a term at some weight s_i<1.

For every pair of fractional coordinates 0<s_i,s_j<1 we may vary their weights with their sum fixed and remain in the feasible interval for a sufficiently small change. Stationarity of the differentiable denominator at its optimum gives
\[
                     |d_i|^2/s_i^2=|d_j|^2/s_j^2 .
\]
Thus on all fractional positive coordinates write d_i=c\,s_i\,e^{\mathrm i\theta_i} with one positive common c (if there are zero or one nothing needs matching). The phases \theta_i are the actual phases of d; no all-positive assumption is made.

If two fractional vertices i,j are nonadjacent in G(W), keep s_i+s_j and every other variable fixed, let s_i,s_j vary through their entire closed admissible line segment, and simultaneously put
\[
                 d_i=c\,s_i\,e^{\mathrm i\theta_i},
                 \qquad d_j=c\,s_j\,e^{\mathrm i\theta_j}.
\]
At the endpoints where one weight vanishes the corresponding d vanishes, consistently with the quotient convention. Their contributions to the denominator are c²(s_i+s_j), exactly unchanged, and all other contributions are unchanged. The numerator is an affine real function of the redistribution: W_{ii}=W_{jj}=W_{ij}=0, so there are no quadratic terms involving these changing variables, and their cross terms with all other fixed variables are linear in s_i,s_j. Hence at least one endpoint attains a value no smaller than the current optimum. By global maximality it is still optimal. At that endpoint at least one of the two weights is 0 or 1, reducing the number of fractional coordinates. All other fractional coordinates satisfy the same proportionality, and any one of the modified coordinates that remains fractional does as well. No new fractional coordinate is created from elsewhere.

Repeat finitely many times until every pair of fractional coordinates is adjacent. Their support is a clique. If fractional weights remain, the total active budget is the integer k; at most k−1 weights can be equal to one and the fractional clique has at most \omega(G(W)) elements. Thus its total positive support has size at most k+\omega(G(W))−1. The case of integral support has size at most k. This proves Theorem 1(b). It also handles complex and negative edge weights because the argument varied the positive weights with phases fixed and used only zero pattern and absence of diagonal terms.

In particular if G(W) is triangle-free and k=1, any optimizer supported on at most two vertices is either an integral singleton of value zero or lies on an edge with weights summing to one. Its eigenvalue is |W_{ij}|\sqrt{s_i(1-s_i)}≤|W_{ij}|/2, with equality at the half pair of a largest edge. For k≥2 a fractional optimum over triangle-free support has exactly two fractional vertices (a single fractional would contradict the integer budget) and exactly k−1 integral weights equal to one, with the two fractional weights summing to one. This precise integer-budget consequence is used below.

To prove part (c), let \lambda=\lambda_{\max}(W)>0. For a maximizing normalized x and d=D_s^{1/2}x we have
\[
                   d^*Wd\le\lambda\|d\|^2\le\lambda\|x\|^2=\lambda .
\]
If M_k=\lambda, equality in the spectral bound makes d a top eigenvector, and equality in the last norm bound implies (1−s_i)|x_i|²=0 for every i. Thus each nonzero coordinate of d has s_i=1, so its support size is at most k. Conversely if such a top eigenvector exists, take s_i=1 on its support and pad other weights within the budget; evaluating on that vector gives equality. This proves the endpoint criterion.

For strictness in the connected nonnegative case, choose a maximizer d≥0 (replace the entries by absolute values without increasing the denominator; the nonnegative numerator can only increase), and choose the corresponding s as above. Suppose k<n. If some positive d_i has s_i<1, increase that weight slightly using the extra budget at k+1, holding d fixed. Its denominator strictly decreases and its positive numerator is unchanged, so M_{k+1}>M_k. Otherwise all positive d lie on integral weights one, hence their support has size at most k and is a proper nonempty vertex subset. By connectedness there is an outside vertex j with (Wd)_j>0. Extend the support by j with s_j=1 and replace d by d+\zeta e_j with \zeta>0 small. Its quotient has a strict positive first derivative at \zeta=0 (the numerator derivative is 2(Wd)_j>0 and the denominator increases only by \zeta²). This gives strict improvement within budget k+1 also in this case. Finally M_n=\lambda(W). This proves the asserted full strict hierarchy for connected nonnegative weighted graphs.

For block-diagonal W with connected support components W_i, the value M_k is the maximum of M_{\min(k,n_i)}(W_i). Indeed for a block-diagonal weighted compression the largest eigenvalue is the maximum of its blocks' largest eigenvalues; their individual weight budgets never exceed k, giving the upper bound. Conversely put all useful budget on one optimizing block, and pad other vertices if needed, to attain that bound. An isolated vertex with diagonal zero contributes value zero. This proves the disconnected convention.

## 4. Clique bound and its full equality characterization

For an unweighted graph A=A_G with clique number \omega≥2, choose d≥0 and s in a maximizing quotient as above. Motzkin–Straus gives
\[
                       d^\top A d\le (1-1/\omega)(\sum_i d_i)^2 .
\]
Also by Cauchy–Schwarz on positive s,
\[
            (\sum_i d_i)^2\le(\sum_i s_i)\sum_i d_i^2/s_i
                                      \le k\sum_i d_i^2/s_i.
\]
This proves the second bound of (3); the first is §3. We use the exact classical Motzkin–Straus theorem, with ordered adjacency products so that its maximum over a probability simplex is 1−1/\omega.

We give the required equality support argument explicitly. Suppose p≥0 has sum one and p^\top A p=1−1/\omega. Let S be its positive support. The point p is in the relative interior of the simplex on S, so the first derivative of the quadratic form in all tangent directions with coordinate sum zero vanishes; its second derivative there is nonpositive. The restricted symmetric form A[S] is therefore negative semidefinite on that tangent subspace. For any nonadjacent distinct i,j in S, put v=e_i−e_j. Its form value v^\top A[S]v=0. For a nonpositive semidefinite form on a subspace, a vector with value zero is in the kernel of the associated form on that subspace: otherwise the polynomial in a real parameter for v+xw would have a nonzero linear coefficient for some tangent w, contradicting nonpositivity for small x of either sign. Hence A[S]v is orthogonal to the coordinate-sum-zero subspace, i.e. constant over S. Its i-th coordinate is A_{ii}−A_{ij}=0, so it is identically zero. The i-th and j-th columns of A[S] agree.

Nonadjacency on S, with equality of a vertex to itself allowed, is therefore an equivalence relation: if i,j nonadjacent and j,l nonadjacent, the three corresponding columns agree and i,l are nonadjacent as well. Distinct equivalence classes are completely joined. Thus the induced graph on S is complete multipartite. If it has h parts of p-masses a_1,...,a_h>0, the objective equals 1−\sum a_i²≤1−1/h≤1−1/\omega, because choosing one vertex from each part gives a clique, so h≤\omega. Equality forces h=\omega and all part masses equal to 1/\omega. Conversely such a probability vector on such an induced graph attains equality. This verifies the particular equality statement used, not only the maximal value.

If equality holds in the clique bound in (3), a positive optimizing quotient has equality in both the Motzkin–Straus inequality and the Cauchy bound. Write p=d/|d|_1. Equality in Cauchy forces d_i proportional to s_i on their positive supports; no unused positive weight at d_i=0 can occur, and the total s budget is k. Thus s_i=k p_i. By s_i≤1, each p_i≤1/k. By the equality support characterization, its induced complete \omega-partite support has mass 1/\omega on each part. To provide that mass with each p_i≤1/k, each part must contain at least \lceil k/\omega\rceil vertices. This is the claimed necessary induced subgraph criterion.

Conversely, if there is such a subgraph, assign equal mass within each of its \omega parts with total 1/\omega per part; then p_i≤1/k. Set s_i=k p_i on its support and zero elsewhere. The denominator for d=p is \sum p_i²/(k p_i)=1/k; the numerator is exactly 1−1/\omega. The quotient reaches the upper bound. In particular for k≤\omega, a maximum clique already qualifies as \omega singleton parts. This proves Theorem 2 and its threshold corollaries, including the ordinary positivity formula of [GNP]. For k≥2 and any edge the rank-two integral compression has top eigenvalue at least one, so the bound in (2) gives t≤1; [GNP, Theorem 7.4(2)] then gives complete copositivity and hence decomposability. No claim of new indecomposable examples at higher k is made.

## 5. Exact Schur tests on triangle-free support

We next prove Theorem 4. The support compression lemma proves that to maximize M_k on a triangle-free support one need only consider integral choices of at most k positive vertices, or exactly k−1 fully weighted vertices S together with an adjacent fractional pair u,v outside S receiving weights s,1−s. The latter exists only if k+1≤n. The two endpoints s=0,1 are already integral and can freely be included in the interval.

The inequality \lambda_{\max}(D_s^{1/2} W D_s^{1/2})≤\lambda is equivalent to positive semidefiniteness of the corresponding difference from \lambda I. For integral choices this is exactly test (i); extra zero rows contribute the nonnegative scalar \lambda, given \lambda≥0. Fix now an S and an outside edge uv. Write H=\lambda I-W[S], a=W[S,u], b=W[S,v] as in the statement. Condition (i) gives H\succeq0 and also positivity of the block matrices on S∪{u},S∪{v}. The familiar (including singular) Schur complement criterion gives a,b∈\operatorname{ran}H and \alpha=a^*H^+a≤\lambda, \beta=b^*H^+b≤\lambda. To verify this criterion, for a PSD block with H≥0, testing along any vector in \ker H and varying the other coordinates forces its offdiagonal columns to be orthogonal to \ker H; if they are in the range, subtract their H^+-multiples by block congruence to obtain a direct sum of H and the generalized Schur complement. This proves necessity and sufficiency even if \lambda coincides with some principal eigenvalue.

Applying the same block elimination to the fractional compression on S,u,v shows it is bounded above by \lambda I exactly when
\[
 \lambda I_2-\begin{pmatrix}\sqrt s&0\\0&\sqrt{1-s}\end{pmatrix}
       \begin{pmatrix}\alpha&\gamma\\\overline{\gamma}&\beta\end{pmatrix}
       \begin{pmatrix}\sqrt s&0\\0&\sqrt{1-s}\end{pmatrix}\succeq0,\quad
 \gamma=W_{uv}+a^*H^+b.                                                \tag{10}
\]
Indeed its offdiagonal coupling columns to S are \sqrt{s}a, \sqrt{1-s}b and hence stay in the range. The direct u-v block is the original W_{uv} multiplied by \sqrt{s(1-s)}, giving precisely the displayed sign and conjugation in the Schur term. This handles singular H exactly, without a limiting inverse assumption.

Since \alpha,\beta≥0 and phases can be aligned in the 2-by-2 Rayleigh quotient by choosing a relative complex phase, the largest eigenvalue of the weighted 2-by-2 matrix uses the nonnegative entries \alpha,\beta,|\gamma|. The maximum of these largest eigenvalues over s∈[0,1] is exactly
\[
 \max_{0\le p\le1}\left[\alpha p^2+\beta(1-p)^2+
                                     2|\gamma|p(1-p)\right].          \tag{11}
\]
To see the upper bound, for a normalized nonnegative pair (x,y) set h_1=\sqrt s\,x,h_2=\sqrt{1-s}\,y. Then h_1+h_2≤1 by Cauchy–Schwarz, and its nonnegative quadratic value is at most the simplex maximum, by scaling up if the sum is smaller than one. For the reverse, prescribe any p and choose s=p,x=\sqrt p,y=\sqrt{1-p}; then h_1=p,h_2=1-p and equality is realized. The phase of the original \gamma can be absorbed by one of the two coordinates. This proves the exact maximization statement.

Requiring (11)≤\lambda, given \alpha,\beta≤\lambda, is equivalent to
\[
             (\lambda-\alpha)x^2+
             2(\lambda-|\gamma|)xy+
             (\lambda-\beta)y^2\ge0 \quad(x,y\ge0),
\]
by homogeneity with x+y=1. A symmetric two-variable quadratic with diagonal entries a,b≥0 and cross coefficient c satisfies this inequality precisely when c≥-\sqrt{ab}. Necessity follows by choosing x,y in the ratio that makes \sqrt a x=\sqrt b y when a,b>0, or by taking a small positive ratio when one of them is zero; sufficiency is the square identity a x²+b y²+2cxy=(\sqrt a x-\sqrt b y)^2+2(c+\sqrt{ab})xy. This includes a=b=0 (then require c≥0). With the displayed values it is exactly condition (6).

Thus (i),(ii) are necessary and sufficient for all compressed supports and hence for M_k≤\lambda, proving the theorem. For rational data, PSD of each fixed-size Hermitian rational principal matrix can be checked by signs of its principal minors (all real rational); for each S with H rational, its Moore–Penrose inverse has rational real/imaginary parts, obtained by solving linear systems on its range and kernel, which have rational bases by Gaussian elimination. These matrices are of order at most k. The remaining scalar inequality has only square roots of nonnegative rational numbers, and can be decided exactly by fixed-degree algebraic comparisons (or squaring with sign checks). Fixed-size rational linear algebra and algebraic comparisons have polynomial bit complexity in the input bit lengths. There are O(n^k) tests (i) and at most O(n^{k+1}) tests (ii), all of bounded size for fixed k. This gives the claimed algorithm, including equality cases. For k=n test (ii) is vacuous because no two vertices lie outside an (n−1)-subset, and the ordinary PSD criterion (i) includes the full matrix. For k=1 the direct max-edge result of §3 is already exact. If t=0 there is no test to perform; otherwise use \lambda=1/t for (2).

## 6. Integral reduction for forests, paths and cycles

We establish (4) first for triangle-free support that is a forest. Let k≥2 and put
\[
                  L=\max_{|T|\le k}\lambda_{\max}(W[T]).
\]
If W=0 the statement is immediate. Otherwise L>0, since any edge gives a 2-by-2 compression with eigenvalue |W_{uv}|. In particular L≥|W_{uv}| for every edge. Clearly M_k≥L by integral weights. The integral tests in §5 already hold at \lambda=L. For any eligible S,u,v, H=L I-W[S] may be singular, so it is convenient first to take \lambda>L and use the ordinary inverse R=(\lambda I-W[S])^{-1}.

The two corresponding vectors a,b have supports in disjoint connected components of the induced forest on S: if any vertex adjacent to u in S were in the same component as a vertex adjacent to v in S, there would be a path from u to v through S (also if they shared a common neighbor). Together with the base edge uv this would be a cycle, impossible. The matrix W[S] is block diagonal by those components, so a^*R b=0 even with arbitrary complex phases of the individual weights. The Schur term \gamma is therefore exactly W_{uv}, with absolute value ≤L<\lambda. Since \lambda>L also implies \lambda I-W[S∪{u}],\lambda I-W[S∪{v}]\succ0, both \alpha,\beta<\lambda. Hence the exact 2-by-2 condition (6) holds (indeed its left side is strictly below \lambda). By Theorem 4, M_k≤\lambda. Letting \lambda↓L proves M_k=L, without any need for differentiability of an optimum. Alternatively one can use the generalized inverse at L directly; it too is block diagonal on S components.

If instead the support graph has girth greater than k+1, then it is triangle-free for k≥2 and every induced subgraph on at most k+1 vertices is a forest. The optimizing-support reduction allows restricting M_k to just one such forest subgraph. The preceding exact equality there reduces its value to an integral induced ≤k subgraph. Since the original graph contains that integral support, M_k≤L in this case also. This proves (4) over the claimed fields and weights. No integral formula is asserted at smaller girth. In particular unweighted connected triangle-free graphs have M_2=1 even if not forests, since all support subgraphs up to three vertices are forests. For k=3, if there is no square and the graph has at least three vertices and is connected, the maximum induced three-vertex spectral radius is that of P_3, namely \sqrt2 (some path of length two exists, and triangle-freeness makes it induced). If a square exists, its induced complete bipartite K_{2,2} attains the second bound of (3) with k=3, and M_3=3/2. This gives the exact dichotomy \sqrt2 versus 3/2 for this family.

For P_n, the largest adjacency eigenvalue of P_j is 2\cos(\pi/(j+1)). Indeed its sine-coordinate vector at frequency \pi/(j+1) is strictly positive and satisfies the degree-two recurrence with endpoint Dirichlet zeros, so is the Perron eigenvector (or all sine modes can be enumerated). Induced subgraphs of an unweighted path are disjoint unions of shorter paths; a contiguous segment of k realizes P_k, and its eigenvalue is greatest among all induced subsets of size≤k. This proves the path formula for k≥2 by (4). The k=1 value is the already credited clique case 1/2.

For C_n,n≥4, all induced proper subgraphs are disjoint unions of paths. When 2≤k≤n−2 the girth is n>k+1, and the same formula follows from (4). At k=n the all-one weights give M_n=2. It remains to determine k=n−1. A fractional maximizing support, if not already integral, consists of k−1=n−2 full vertices and the two adjacent fractional vertices u,v, so it uses the entire cycle. All adjacent pair placements are equivalent by rotation. The integral maximum is L=2\cos(\pi/n), the eigenvalue of the induced path on n−1 vertices.

Removing the pair leaves S=P_m with m=n−2. Each removed vertex has exactly one neighbor in S, at its corresponding endpoint. For \lambda>\lambda_{\max}(A_{P_m}), let R=(\lambda I-A_{P_m})^{-1}. Reflection symmetry gives the two equal diagonal Schur values
\[
                 \alpha=\beta=R_{11}=R_{mm},\qquad
                 \gamma=1+R_{1m}.
\]
All three values are nonnegative, because for \lambda>\rho(A_{P_m}) the inverse has the convergent entrywise-nonnegative Neumann series. The symmetric quadratic in (11) has maximum equal to
\(\max\{\alpha,(\alpha+\gamma)/2\}\): it is \alpha+2(\gamma-\alpha)p(1-p), whose maximum occurs at an endpoint if \gamma≤\alpha and at p=1/2 otherwise. The endpoint choices are the integral P_{n-1}; the half choice is exactly the two adjacent weights 1/2. Therefore the largest possible fractional compression eigenvalue is at most the larger of L and the eigenvalue L_{1/2} of that half-weight cycle. More formally choose \lambda>\max(L,L_{1/2}), so both endpoint Schur and half Schur tests hold; the quadratic maximum formula verifies every intermediate weight. Then let \lambda decrease to the maximum. Both choices are feasible, so equality with the maximum follows.

We now show L_{1/2}>L and give an exact polynomial-root expression. Put D_0(\lambda)=1,D_1(\lambda)=\lambda,D_{j+1}(\lambda)=\lambda D_j(\lambda)-D_{j-1}(\lambda). These are the characteristic polynomials of paths P_j by tridiagonal determinant expansion. Their endpoint inverse entries are
\[
                    R_{11}=\frac{D_{m-1}(\lambda)}{D_m(\lambda)},
             \qquad R_{1m}=\frac{1}{D_m(\lambda)}                     \tag{12}
\]
by the diagonal minor and the unique consecutive offdiagonal cofactor product (the signs of the negative edges cancel the cofactor sign). At L=2\cos(\pi/n) one has L>\rho(A_{P_m}); putting \theta=\pi/n gives the elementary recurrence solution
\(D_j(L)=\sin((j+1)\theta)/\sin\theta\).
Hence D_m(L)=1 and D_{m-1}(L)=L, so \alpha=L, \gamma=2. At half weights the Schur interaction top eigenvalue at \lambda=L is (L+2)/2>L. Thus L I minus the half-weight cycle is not PSD, proving L_{1/2}>L.

By the same Schur formula the half-weight cycle's top eigenvalue in (L,2) is the unique \lambda solving
\[
               2\lambda D_{n-2}(\lambda)
                       -D_{n-3}(\lambda)-D_{n-2}(\lambda)-1=0.        \tag{13}
\]
In detail, for \lambda≥L the inverse entries in (12) are continuous and nonincreasing (Neumann series in 1/\lambda, termwise), so \lambda-(\alpha+\gamma)/2 is strictly increasing. At L it is strictly negative and at 2, where D_j(2)=j+1, it is positive: \alpha=(n−2)/(n−1), \gamma=1+1/(n−1), and (\alpha+\gamma)/2=1. There is exactly one root in that interval. The Schur inequality for the symmetric half pair changes sign at this root; its other eigenvalue is smaller and the S block remains positive definite. This identifies the top eigenvalue, establishes (13) and (5), and in particular proves it is the strictly better half-weight choice.

For C_4,k=3, D_2(\lambda)=\lambda²−1 and D_1(\lambda)=\lambda; substituting \lambda=3/2 gives equality in (13) and lies between \sqrt2 and 2. Thus M_3=3/2, an explicit strict fractional improvement. This supplies a concrete check and emphasizes the girth restriction in (4).

## 7. Complete multipartite graphs

Let G be complete r-partite with r≥2. For any weight vector s define the part totals T_j=\sum_{i\text{ in part }j}s_i. They range over all vectors with 0≤T_j≤n_j and \sum T_j=k, because each part can distribute any such total among its coordinates with weights between zero and one. In the weighted adjacency D_s^{1/2}A_G D_s^{1/2}, the block between distinct parts is the rank-one outer product of their respective coordinate vectors (\sqrt{s_i}); the within-part block is zero.

On each part with T_j>0 take its unit vector (\sqrt{s_i})/\sqrt{T_j}. The span of these part vectors is invariant and the orthogonal complement is annihilated by the entire weighted adjacency. In this orthonormal basis the matrix is
\[
                         B(T)=w w^\top-\operatorname{diag}(T),
                 \qquad w_j=\sqrt{T_j}.
\]
Zero parts can just be omitted, or included as zero rows. With at least two positive parts its top eigenvalue \mu is strictly positive and its eigenvector can be chosen nonnegative on the positive parts. The rank-one equation gives
\((\mu+T_j)x_j=\sqrt{T_j}(w^\top x)\),
and w^\top x>0. Taking the inner product with w yields exactly
\[
                                \sum_j T_j/(\mu+T_j)=1 .
\]
Its left side is continuous strictly decreasing for \mu>0, from the number of positive parts to zero, so it has a unique positive root. Conversely such a root gives the positive eigenvector and hence the top eigenvalue. If there is only one positive part, the weighted adjacency is zero.

For fixed \mu>0 the function T\mapsto T/(\mu+T) on T≥0 is concave and increasing. Thus among the capped vectors with prescribed sum k, the sum of these functions is maximized by the capped equalized totals T_j=\min(n_j,\tau) with \tau chosen as in (7), independently of \mu. One direct proof is to compare marginal derivatives: if two coordinates have different values and neither the lower one is capped nor the larger at zero, transferring mass from the larger toward the smaller increases the sum until they agree or the smaller reaches its cap. Equivalently, at the proposed equalized vector all uncapped entries have the common derivative f'(\tau), whereas a capped entry n_j<\tau has derivative at least this. Concavity gives for any competitor y
\(\sum f(y_j)-f(T_j)≤\sum f'(T_j)(y_j-T_j)≤ f'(\tau)\sum(y_j-T_j)=0\),
using y_j-T_j≤0 on capped entries. This explicitly verifies maximality, including all caps and k=n. The proposed T has every coordinate positive for k>0 and n_j>0; its root \mu_* exists. For all competitors, their root, if positive, is ≤\mu_* since the displayed sum at \mu_* is ≤1. Thus \mu_*=M_k, proving Theorem 5.

For r=2 the positive root reduces to \sqrt{T_1T_2}. In particular for K_{1,n-1}, k=1 gives equal totals 1/2 and eigenvalue 1/2; for k≥2 the first cap is one, leaving totals 1,k−1. For K_n, each part size one, so T_j=k/n, and the displayed root is k(n−1)/n. This yields every k threshold explicitly in these graph families.

## 8. References, exact antecedents, and scope

[GNP] Aabhas Gulati, Ion Nechita, Sang-Jun Park, *Positive maps and extendibility hierarchies from copositive matrices*, actual arXiv:2509.15201v4 (16 November 2025), https://arxiv.org/html/2509.15201v4 , §7 Theorem 7.4 and Eq. 22, lines around 1114–1168. The positive map in the unweighted case and its ordinary positivity, complete positivity, complete copositivity, PPT, EB and decomposability thresholds are exact prior results. Their §7.1 discusses cycles for the decomposability parameter, not the intermediate k-positivity threshold examined here. Remark 7.5 credits the opposite-sign Kennedy–Manor–Paulsen graph maps. We do not claim anything new about their source's decomposability classification or its extendibility questions.

The classical Choi matrix k-block-positive test (Schmidt rank ≤k), finite-dimensional Schur–Horn theorem (projection diagonal condition), the usual Rayleigh, Perron–Frobenius and positive-semidefinite Schur complement criteria, and the classical Motzkin–Straus clique formula are explicitly credited. For the specific fractional norm identity, the scalar minimization in (9) is the familiar k-support-norm variational expression; the proof here uses the projection realization and Cauchy–Schwarz on columns and does not claim novelty for the abstract norm. Earlier general k-positive-map criteria based on k-numerical ranges/Ky Fan norms (e.g. Hou–Li–Poon–Qi–Sze, *A new criterion and a special class of k-positive maps*, Linear Algebra Appl. 470 (2015), 51–69, DOI 10.1016/j.laa.2014.02.008) likewise are distinct antecedents to intermediate map-positivity methods, not these graph-budget/support and exact-family formulas.

The new assertions are the exact spectral budget formula for the entire weighted map family and its structural consequences, including complex phases, fractional clique-support certificate, strict connected nonnegative chain, complete clique-bound equality characterization, forest/high-girth integral reduction, exact cycles including their fractional last step, triangle-free compressed rational-threshold algorithm, and closed form complete multipartite values. No integral relaxation theorem for arbitrary graphs, no new general k-positive-map characterization outside the displayed family, and no claim that testing all graphs is polynomial in n and variable k are made.

Actual own canonical path gate at immutable main 2a95753c1d284ddf727e8883e9f018033130c55e: complete untruncated relevant subtrees Graph-Theory (5,898 entries), Linear-Algebra (871), Mathematical-Physics (3,746), Quantum-Information (777), Math-Physics (162), Matrix-Theory (14), Operator-Algebras (42), Optimization (886), Algebra (4,471), Convex-Optimization (9), notes (3,236), Papers (160), papers (89), Archive (20), Positive-Graph-Conjecture (46). Broad Gulati/Nechita/MarkovChoi/GraphInduced/KPositive/KSupport/fractional spectral/Schmidt graph/PositiveMap aliases found no exact packet. The closest own Nechita–Laurent finite-rank graphical quadratic comparison README was retrieved at the immutable pin and is about vector-correlation contraction/Grothendieck rank comparison, not this graph-induced weighted Choi map. No duplicate claim from that work.

Independent prior specialist's 16:26 UTC scope check: fresh AIRR 5,406 title/abstract records and cached complete WRS 14,045 titles after live 403, two independent queries around graph-induced positive maps/k-positivity/Schur/cliques and copositive/Schmidt rank/Hadamard/spectral radius. Closest AIRR Dec8 56NFH7FJ7E9NCB4D concerns PSD graph Turán Hadamard-square energy, not a rank-k matrix diagonal-support map threshold; Dec2 3ZN2S9WGDZ8WT9JD concerns graph homomorphism PSD positivity, and AIRR perfect-tensor reduction maps are distinct. Exact current focused direct searches returned [GNP] source and ordinary general k-positive criteria only; the source actual v4 theorem endpoints were read as above. Further direct fractional vertex-weighted spectral radius searches yielded ordinary fractional matching/factor conditions, not the present budget optimization. Scoped GREEN, not exhaustive priority proof; final independent cold verification complete.


**Final verification (16:34 UTC).** Three cold independent mathematical reconstructions (director, prior specialist, combinatorics worker) HARD on the exact 40,482-byte mathematical manuscript. Each independently checks the Choi Schmidt-rank reduction, Schur–Horn attainment, fractional nonadjacent redistribution with complex phases, strict connected hierarchy and Motzkin–Straus equality characterization, singular generalized Schur and exact two-variable threshold, weighted forest and high-girth integral collapse, unweighted cycle half-pair recurrence, and multipartite capped water filling. No mathematical gap identified. The final current directed gate at 16:32 UTC additionally checked the precise forest/cycle/multipartite weighted-budget results, rank-constrained graph Schur-map spectral threshold and Schmidt-rank diagonal witness aliases: ordinary symmetric-function Schur positivity and classical graph spectrum/fractional matching were distinct; no exact matching family formulas identified. Prior source GNP's exact endpoints and other statements remain explicitly credited. No Lean formalization or external peer review is claimed. Frozen for director publication.
