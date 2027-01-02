# All-order fixed-content matrix-word asymptotics and commutator-relative uniform remainders

**Scope and priority.** This is not a first solution to Hägele's refined Bessis–Moussa–Villani lower bound (IQOQI problem 40; QIQCOP op_6cb323ea3ec0b70e; OQM M14). Saturnboots, *The lower bound in the refined Bessis–Moussa–Villani conjecture*, 21 December 2026, actual manuscript [S26] at https://github.com/Saturnboots/quantum-research-notes/blob/7c093134d02286a9259ee4ffac502f908efd7479/M14-refined-bmv/paper.pdf, claims the full inequality and sharp global two-sided commutator bounds. Its §6, printed pp. 9–10, obtains the optimal coefficient nm(n+m−1)/24 times the extremal spectral exponential factors; the exact coefficient is a sharp small-log scalar coefficient, not a many-copy limit at fixed aggregate logarithms. Brett Kuprel's formalization of the full inequality is linked at https://github.com/Kuprel/oqm-m14/tree/ebb9968ecf611255464786fae9cdf7214ed09093 (OQM M14 records all dimensions/counts, excluding equality and commutator estimates). We credit these prior results; no new first inequality or strictness result is claimed. There is also an exact recent first-coefficient antecedent: Lluis Eriksson [E26], *Trace bounds for symmetrized matrix words*, 26 December 2026, actual primary https://airr.science/papers/ARR-2026-58K9HSA15A8SEVJC/ARR-2026-58K9HSA15A8SEVJC-v1.pdf, Theorem 7 in §8, proves the same operator-dependent first aggregate-logarithm coefficient with error O_{X,Y}(δ²) as both counts diverge in arbitrary relative proportion. The leading coefficient itself is explicitly credited to [E26]. Our distinct contribution is an explicit all-fixed-order two-count expansion with dimension-free, quadratically commutator-relative remainder at every order, plus a first-order expansion uniformly through the moving-proportion endpoints even if one count stays bounded. At first order the improvement over [E26] is the uniform relative error rather than the coefficient. No planar measure, BMV/ALT, or global lower bound is needed in the proof.

## 1. Statements

Write
\[
 \mathcal A_{n,m}(A,B)=\frac1{\binom{n+m}{n}}\sum_w \operatorname{Tr}w(A,B),
\]
where all words have n letters A and m letters B. The trace is real because reversal permutes these words when A and B are Hermitian. The trace is unnormalized. For Hermitian H,D let
\[
 \mathcal L_H(D)=\operatorname{Tr}(e^H D^2)-
      \int_0^1\operatorname{Tr}(e^{(1-u)H}D e^{uH}D)\,du. \tag{1}
\]
In an eigenbasis of H with eigenvalues h_i,
\[
 \mathcal L_H(D)=\sum_{i,j}
  \left[\frac{e^{h_i}+e^{h_j}}2-
    \int_0^1 e^{(1-u)h_i+u h_j}\,du\right]|D_{ij}|^2. \tag{2}
\]
Thus the coefficient is the arithmetic mean minus the logarithmic mean of the positive numbers e^{h_i},e^{h_j}; no inversion is required when they agree. If ||H||≤R, the trapezoidal error formula gives
\[
 \frac{e^{-R}}{12}\|[H,D]\|_2^2\le\mathcal L_H(D)
 \le \frac{e^R}{12}\|[H,D]\|_2^2. \tag{3}
\]
Here ||·|| is operator norm and ||·||_2 is Hilbert–Schmidt norm, not normalized by dimension. Indeed for a C² function g on [0,1], the trapezoidal defect equals (1/2)∫u(1−u)g''(u)du by two integrations by parts. Apply this to g(u)=exp((1−u)h_i+u h_j). Also \(\mathcal L_H(D)=0\) iff [H,D]=0.

**Theorem 1 (fixed aggregate logarithms, uniform strengthening and all orders of [E26]).** For every R≥1 there exists C_R<∞ independent of matrix dimension, of X,Y with ||X||,||Y||≤R, and positive integers n,m, such that, with H=X+Y and δ=1/n+1/m,
\[
 \left|\mathcal A_{n,m}(e^{X/n},e^{Y/m})-\operatorname{Tr}e^H
       -\frac{\delta}{2}\mathcal L_H(X)\right|
       \le C_R\,\delta^2\|[X,Y]\|_2^2. \tag{4}
\]
In particular whenever [X,Y]≠0 the quotient of the residual after subtracting the exact exponential trace by δ·||[X,Y]||_2² equals
\(\mathcal L_H(X)/(2\|[X,Y]\|_2^2)+O_R(\delta)\), uniformly even along arbitrary dimensions and almost commuting pairs with bounded aggregate logarithms. The positive first-order coefficient holds since [H,X]=[Y,X]. The native ratio δ may approach zero with arbitrarily unequal counts, as long as both diverge.

More generally for every integer M≥1 there are explicit, dimension-independent noncommutative entire power series \(\mathscr C_{a,b}(x,y)\), 1≤a+b≤M, given by (9) below, with commuting image zero, for which
\[
 \mathcal A_{n,m}(e^{X/n},e^{Y/m})-\operatorname{Tr}e^{X+Y}
 =\sum_{1\le a+b\le M}n^{-a}m^{-b}\operatorname{ReTr}\mathscr C_{a,b}(X,Y)
   +O_{R,M}(\delta^{M+1}\|[X,Y]\|_2^2). \tag{5}
\]
No sign is asserted for individual higher coefficients. The theorem gives an asymptotic expansion to every fixed order; it does not assert convergence of the inverse-count series.

**Theorem 2 (uniform endpoint-inclusive scaling).** Let N=n+m, q=m/N, p=1−q. For every R≥1 a finite constant C_R independent of matrix dimension and **all** positive n,m satisfies, for Hermitian U,V of norms at most R and H=pU+qV, D=V−U,
\[
 \left|\mathcal A_{n,m}(e^{U/N},e^{V/N})-\operatorname{Tr}e^H
       -\frac{pq}{2N}\mathcal L_H(D)\right|
 \le C_R\,\frac{pq}{N^2}\|[U,V]\|_2^2. \tag{6}
\]
In particular this formula still has relative O_R(1/N) error at the smaller scale pq/N if one count stays fixed while the other tends to infinity. It is not merely a limit on the interior proportions. Since [H,D]=[U,V], (3) supplies a strictly positive coefficient for noncommuting pairs, uniform relative to the commutator. Theorem 2 moreover admits a complete explicit fixed-order expansion (22) with remainder O_{R,M}(pq N^{-M-1}||[U,V]||₂²), uniformly through these same endpoints. The exact coefficient functions are constructed by (15), (19) and (21). All bounds extend to n=0 or m=0 in (6) and (22) as exact equality (the theorems are intended for N≥1). They also respect arbitrary scalar shifts in the logarithms, by the common scalar factor in both sides; our displayed constants use bounded norms.

The first coefficient (1) is the one already found by [E26] and is not claimed as new. The strengthened remainders remain uniform as dimension grows and as the commutator tends to zero; (6) also addresses an endpoint regime not contained in a theorem requiring both counts to diverge. Formula (9) specifies the two-count higher-order coefficients at every order, and (15), (19), (21) give a second full all-order expansion uniform even through the two moving-proportion endpoints.

## 2. A quadratic trace estimate for commuting-image-zero series

Use the free unital algebra in noncommuting real letters x,y completed for each weighted absolutely summable word norm
\(\|F\|_r=\sum_w |f_w|r^{|w|}\) (r≥1). We may complexify for analytic estimates. These norms are submultiplicative. Coefficients of all series used below are absolutely summable in every such norm. The *commuting image* of F is obtained by replacing each word of bidegree k,l by the single commutative monomial x^k y^l, so it is zero exactly when the coefficient sum in every bidegree is zero.

**Lemma.** If the coefficients are real and commuting image zero, X,Y Hermitian of operator norms at most R≥1, then
\[
 |\operatorname{ReTr}F(X,Y)|
 \le C\|F\|_{2R}\|[X,Y]\|_2^2. \tag{7}
\]
A dimension-dependent trace bound is used only for establishing convergence of the trace of each individual series on finite matrices; the estimate (7) itself is dimension independent.

To prove the lemma, sort a word w of length L by at most L² adjacent cross-letter swaps to x^k y^l. For one swap the trace difference, up to sign, is Tr(KZ), K=[X,Y] skew-Hermitian and Z a product of the other L−2 factors (move the preceding segment cyclically to the end). Therefore
\[
 |\operatorname{ReTr}(KZ)|=\tfrac12|\operatorname{Tr}K(Z-Z^*)|.
\]
In this identity the absolute value is legitimate: \(\overline{\operatorname{Tr}KZ}=-\operatorname{Tr}KZ^*\). Since factors in Z are Hermitian, Z* reverses their order. Reverse by at most (L−2)² adjacent swaps; each nontrivial swap has form P K Q with total L−4 other factors. Consequently \(\|Z-Z^*\|_2≤L^2 R^{L-4}\|K\|_2\) for L≥4. For L≤3 the reversed product Z is equal to Z* (length≤1; or if L=3 length1), so real trace differences vanish. Cauchy–Schwarz for the Hilbert–Schmidt product gives a bound \(\tfrac12L^4R^{L-4}\|K\|_2^2\) for the sorted-word difference. Use R≥1 and sup_{L≥4} L⁴2^{-L}<∞. Subtracting all sorted words makes no change to the sum because the commuting image is zero. Absolute convergence justifies this termwise estimate and summation, proving (7).

## 3. Exact collision allocation identity

Let U_{n,m}(x,y) be the free-algebra average of all products with n factors e^{x/n} and m factors e^{y/m}. Its commuting image is e^{x+y}. For nonnegative integers k,l, the homogeneous bidegree-(k,l) component of U_{n,m} is 1/(k!l!) times the expected monomial generated by the following finite experiment:

* Independently allocate k labelled x tokens uniformly to the n x factors, and l labelled y tokens uniformly to the m y factors.
* Uniformly shuffle the n distinctly labelled x factors and m distinctly labelled y factors. Read the tokens in the shuffled factor order, with each factor contributing its assigned identical letters consecutively. Empty factors emit no letters.

Indeed, given its ordered factor sequence, a token allocation with occupancies k_i, l_j has probability \(k!l!/(n^k m^l\prod k_i!\prod l_j!)\). After division by k!l! this is exactly the exponential coefficient in that product. The shuffle induces a uniform factor-color word. This proves the identity, including zero-degree cases.

Let Π_k denote the set of partitions of the k labelled x tokens, Π_l analogous (the empty set has one empty partition). The colliding tokens form blocks. For a particular partition π with r blocks, the probability of exactly π is (n)_r/n^k with falling factorial and (n)_0=1. Conditional on π and σ with s blocks, distinct occupied factors are uniformly relatively shuffled; the resulting monomial is the uniform average \(W_{\pi,\sigma}\) of products of r x-blocks x^{|B|} and s y-blocks y^{|C|}, each distinct block permuted among r+s block positions. This remains true even after conditioning on their allocated factor indices since the independent factor shuffle is uniform. The norm of this average at radius 1 is exactly 1. Introduce formal scalars z,w and the real-coefficient polynomial-valued monomial function
\[
 P_{k,l}(z,w)=\sum_{\pi\in\Pi_k,\sigma\in\Pi_l}
 z^{k-r}w^{l-s}\prod_{j=0}^{r-1}(1-jz)\prod_{j=0}^{s-1}(1-jw)
 W_{\pi,\sigma}. \tag{8}
\]
At z=1/n,w=1/m this is the exact expected monomial. In particular terms with too many occupied blocks automatically vanish, so the polynomial is valid for all positive integer counts. At zero the singleton partitions give the uniform ordinary word average, and
\(\sum P_{k,l}(0,0)/(k!l!)=e^{x+y}\). For all z,w the sum of scalar partition coefficients in each color is the polynomial identically 1: this is a total probability at infinitely many z=1/n, hence by polynomial identity everywhere. Thus every nonconstant coefficient in P has commuting image zero.

Define
\[
 \mathscr C_{a,b}(x,y)=\sum_{k,l\ge0}\frac{[z^a w^b]P_{k,l}(z,w)}{k!\,l!},\qquad a+b\ge1. \tag{9}
\]
This is explicit in finite set partitions and uniform block-word averages at each bidegree.

We show norm control at every fixed truncation M, allowing all l,k and all counts. Put L=k+l≥1. A partition of k with deficit a=k−r admits a canonical graph of a edges on its labels by joining the smallest label of each block to its remaining labels; its connected components recover the partition. Thus the number of such partitions is at most \(\binom{\binom{k}{2}}a≤(k²/2)^a/a!\). At radius \(|z|,|w|≤L^{-2}\), summing partition weights and bounding the products by \(\exp(\sum j|z|)\) gives
\[
 \|P_{k,l}(z,w)\|_1\le\exp(k²|z|+l²|w|)\le e.
\]
The final constant can harmlessly be replaced by e². Cauchy's coefficient estimate in the finite-dimensional word space (or coefficientwise circular integration and triangle inequality) gives \(\|[z^a w^b]P_{k,l}\|_1≤e^2 L^{2(a+b)}\). This implies convergence of (9) in every word norm. For \(\delta L²≤1/2\), geometric summation of the same estimate gives a norm-1 tail after total degree M at arguments z=1/n,w=1/m bounded by \(C_M(\delta L²)^{M+1}\): indeed the sum of monomials with a+b=j is bounded by (z+w)^j because all scalars are nonnegative and binomial coefficients dominate 1. If \(\delta L²>1/2\), at these arguments the full P has norm 1 by probability, and the truncated coefficients have sum of norms at most \(e^2\sum_{j=0}^M(\delta L²)^j\), which is again bounded by \(C_M(\delta L²)^{M+1}\). The L=0 term is identically 1 and has zero tail. Multiplying each bidegree by (2R)^L/(k!l!) and summing over k,l gives
\[
 \left\|U_{n,m}-e^{x+y}-
       \sum_{1≤a+b≤M}n^{-a}m^{-b}\mathscr C_{a,b}\right\|_{2R}
 \le C_{R,M}\delta^{M+1}.
\]
The remainder has real coefficients and zero commuting image because the full series and its constant term have the same commuting image and all other terms have zero commuting image. Apply (7) to obtain (5).

## 4. First collision, first asymptotic coefficient

For a,b=(1,0), the singleton x partition contributes −binom(k,2) ordinary word average to [z] P_{k,l}; the partitions with one merged pair contribute +binom(k,2) averages of a single x² block and k−2 x singletons, l y singletons. All other partitions have degree≥2. The combinatorial factor depends on which two labels merged, but all monomial averages agree. After division by k!l!, write binom(k,2)/(k!l!)=1/[2(k−2)!l!]. The negative term summed over bidegrees is precisely
\(-\tfrac12\partial_s^2 e^{s x+y}|_{s=1}\).
For the positive term, a block sequence with one distinguished x² block, k−2 x and l y, has probability \((k−2)!l!/(k+l−1)!\); even if multiple sequences concatenate to the same ordinary word, add their contributions separately. Thus its summed coefficient after multiplying is 1/[2(k+l−1)!] for each such block sequence. By the exponential derivative identity in the free word norm,
\[
 \mathscr C_{1,0}=\frac12\left(J(x+y,x^2)-
                     \partial_s^2 e^{s x+y}|_{s=1}\right),\qquad
 J(H,Q)=\int_0^1 e^{(1-u)H}Qe^{uH}\,du. \tag{10}
\]
The derivative identity follows termwise from the exponential series: replacing one of L letters by the distinguished Q has coefficient 1/L!, which is also the integral of \(u^j(1-u)^k/(j!k!)\) when L=j+k+1. The formula interchanging x and y is identical.

After evaluation at Hermitian X,Y, trace cyclicity gives Tr J(H,X²)=Tr(e^H X²). The second derivative of the exponential trace \(\partial_s^2\operatorname{Tr}e^{H+sD}|_{s=0}\) equals \(\int_0^1\operatorname{Tr}(e^{(1-u)H}D e^{uH}D)du\): differentiate the identity first derivative =Tr(e^{H+sD}D) once more, using J and cyclicity. Therefore (10) gives half of (1). In an eigenbasis of H=X+Y, offdiagonal entries of Y are negatives of X, and the kernel in (2) vanishes when h_i=h_j (including diagonals). Hence \(\mathcal L_H(X)=\mathcal L_H(Y)\). Taking M=1 in (5) proves exactly (4). The endpoint-inclusive expansion below is separate: a remainder of size δ² is intentionally not claimed to give a moving-proportion relative result when one count is bounded.

## 5. Exact Bernstein coefficient functional for all proportions

For N=n+m and q=m/N, use the degree-N polynomial in scalar s and the free letters u,v,
\[
 F_N(s)=[(1-s)e^{u/N}+s e^{v/N}]^N .
\]
Let B_{N,m} be the extraction of the coefficient at the degree-N Bernstein basis monomial \(\binom Nm s^m(1-s)^{N-m}\). By distributing the product factors, \(B_{N,m}F_N\) is exactly the free word average at these increments. For \(0≤k≤N\), the degree elevation binomial identity gives \(B_{N,m}(s^k)=(m)_k/(N)_k\). Explicitly, multiply \(s^k\) by \((s+(1-s))^{N-k}\), so the coefficient ratio is \(\binom{N-k}{m-k}/\binom Nm\). Denote p=1−q.

We prove, with an absolute constant and all N≥2,
\[
 \left|\frac{(m)_k}{(N)_k}-q^k+\frac{k(k-1)}{2N}q^{k-1}p\right|
 \le C pq\,k^5/N^2,\qquad 2≤k≤N. \tag{11}
\]
For \(k≤\sqrt N\), expand the product
\[
  \frac{(m)_k}{(N)_k}=\prod_{j=0}^{k-1}(q-\epsilon_j p),
  \qquad \epsilon_j=\frac{j}{N-j}.
\]
This is valid as an identity even when a numerator is zero. The factor at j=0 is q. Since N−j≥N/2 in this range, \(\sum_j\epsilon_j≤k^2/N≤1\) and
\(\sum_j\epsilon_j=k(k-1)/(2N)+O(k^3/N^2)\).
The term with l factors of \(\epsilon\) is \(q^{k-l}(-p)^l e_l(\epsilon)\); for 2≤l≤k−1 its modulus is at most pq e_l. Their sum is bounded by \(Cpq(\sum_j\epsilon_j)^2\) by \(e_l≤(\sum\epsilon)^l/l!\). The l=1 discrepancy is bounded by \(Cpq k^3/N^2\), proving (11). For \(k>\sqrt N\), both the falling factorial ratio and q^k are probabilities that k chosen labels out of N are all marked (without/with replacement). Each is at most q, and each complement at most kp by the union bound. Thus their difference is at most \(\min(q,2kp)≤4kpq\) (split q≤1/2 or q>1/2). The displayed first-order term is bounded by \(k^2pq/(2N)\). As \(k^4>N^2\), these give (11) with a larger constant. For k=0,1 the extraction is exact value at q and the second derivative zero.

For any finite word radius r≥1, \(F_N(s)\) is uniformly bounded in that norm on |s|≤2 by a constant depending only on r. In fact each factor is \(1+O_r(N^{-1})\) there (since \((1-s)+s=1\)); the Nth power is bounded exponentially using submultiplicativity. Consequently its monomial coefficient of degree k in s has word norm ≤C_r 2^{-k} by Cauchy. Summing (11) gives, in that norm,
\[
 B_{N,m}F_N=F_N(q)-\frac{pq}{2N}F_N''(q)+O_r(pq/N^2). \tag{12}
\]
This estimate remains valid at endpoints with exactly zero error.

Next put \(H(s)=(1-s)u+s v\), \(D=v-u\). Uniformly on |s|≤2 in any fixed word norm, for sufficiently large N (depending on r), the logarithm of the factor in F_N is given by its norm-convergent near-identity series, yielding
\[
 N\log[(1-s)e^{u/N}+s e^{v/N}]
    =H(s)+\frac{s(1-s)}{2N}D^2+O_r(N^{-2}).
\]
Indeed the quadratic term is \(((1-s)u²+s v²-H(s)^2)/(2N)\), equal as a free noncommutative polynomial to \(s(1-s)(v-u)^2/(2N)\). The exponential of this log equals the Nth power exactly because one element and its own analytic power series commute. By absolute exponential differentiation (identity J above, Taylor remainder controlled by the norm series),
\[
 F_N(s)=e^{H(s)}+\frac{s(1-s)}{2N}J(H(s),D^2)+E_N(s),
 \qquad \sup_{|s|≤2}\|E_N(s)\|_r≤C_r/N^2. \tag{13}
\]
At s=0 and 1 this remainder vanishes exactly; all matrix/word expressions coincide with the corresponding single exponential. In particular for q∈[0,1] the Cauchy derivative bound on a fixed smaller disk around each real point yields
\(\|E_N(q)\|_r≤C_r N^{-2}\min(q,1-q)≤2C_r pq/N^2\)
by integration from the nearer endpoint. Cauchy bounds on the second derivative likewise show \(F_N''(q)=(e^{H(s)})''|_{s=q}+O_r(N^{-1})\) uniformly. Substitute in (12):
\[
 B_{N,m}F_N-e^{H(q)}
  =\frac{pq}{2N}\left[J(H(q),D^2)-(e^{H(s)})''|_{s=q}\right]
   +O_r(pq/N^2). \tag{14}
\]
This word-norm estimate was shown for sufficiently large N, but extends to all smaller positive N by enlarging C_r: there are only finitely many such N and each positive p,q has pq>0; the two endpoints again give exact zero.

Crucially the **actual difference in (14) after subtracting its explicit first-order expression**, not just a chosen estimate, is a real-coefficient series with commuting image zero. Indeed the commuting image of the Bernstein coefficient is the product \(e^{(nu+mv)/N}=e^{H(q)}\), and in a commutative algebra both J(H(q),D²) and the indicated second derivative equal \(e^{H(q)}D²\). Therefore (7) with r=2R converts the last remainder in (14) to a real trace bound \(C_R pq/N²\|[U,V]\|_2²\). Taking the trace of the first-order term by cyclicity and the derivative identity in §4 gives (6). This proves the endpoint-inclusive estimate.

## 5.1. Explicit all-order endpoint-inclusive expansion

The endpoint-inclusive theorem itself has a complete fixed-order refinement. This does not require a new estimate on the trace: (7) again converts every word-norm remainder to a quadratically commutator-relative remainder. The construction below specifies all coefficient functions, including their dependence on the moving proportion.

For k≥2 define the rational scalar function
\[
 R_k(t;q)=q\prod_{j=1}^{k-1}\left(q-\frac{pjt}{1-jt}\right),
 \qquad R_0(t;q)=1,\quad R_1(t;q)=q ,
\]
where p=1−q. For each a≥0 define the linear operator on an analytic free-algebra-valued function \(G(s)=\sum_{k≥0}g_k s^k\) by
\[
 \mathcal B_a G(q)=\sum_{k≥0}g_k [t^a] R_k(t;q).
 \tag{15}
\]
The coefficient in brackets is an ordinary Taylor coefficient at t=0. In particular \(\mathcal B_0 G(q)=G(q)\) and
\(\mathcal B_1 G(q)=-pq G''(q)/2\).
For every fixed a≥1 the map (15), on functions bounded in word norm r on |s|≤2, has operator norm at most C_a pq (uniform all q∈[0,1]). To see this, for \(|t|≤1/(4k²)\) the sum of the moduli of \(jt/(1-jt)\) over 1≤j≤k−1 is at most a fixed constant (e.g. 1). Expand the product in these numbers as in (11). Every nonconstant-in-t product term has a factor \(q^{k-l}p^l\) with 1≤l≤k−1, so \(|R_k(t;q)-q^k|≤C pq\); the sum of absolute elementary symmetric terms is bounded exponentially in the sum of their argument moduli. Cauchy's estimate gives
\[
 |[t^a]R_k(t;q)|≤C pq(4k²)^a\qquad(a≥1).
 \tag{16}
\]
For the endpoints q=0,1 the coefficients are exactly zero. Now \(\|g_k\|_r≤2^{-k}\sup_{|s|≤2}\|G(s)\|_r\), proving the asserted operator bound and convergence.

At the actual integer proportions q=m/N and t=1/N, \(R_k(t;q)=(m)_k/(N)_k\) for k≤N. For every fixed M≥1, uniformly on 2≤k≤N,
\[
 \left|R_k(1/N;q)-\sum_{a=0}^M N^{-a}[t^a]R_k(t;q)\right|
 \le C_M pq\,\frac{k^{2M+3}}{N^{M+1}}. \tag{17}
\]
If \(k²/N≤1/8\), use (16) and sum the geometric tail with ratio \(4k²/N≤1/2\); this even gives exponent \(2M+2\) in k. Otherwise use \(|R_k(1/N;q)-q^k|≤4kpq\), proved by the two marked-label probabilities in (11), plus the sum of (16) for 1≤a≤M. Since \(k²/N>1/8\), the latter bound together with \(4kpq\) is at most \(C_M pq\,k(k²/N)^{M+1}\). For k=0,1 the remainder vanishes. Applying (17) to the polynomial F_N and summing its uniformly geometric s coefficients now strengthens (12) to
\[
 B_{N,m}F_N=\sum_{a=0}^M N^{-a}\mathcal B_a F_N(q)
             +O_{r,M}(pq/N^{M+1}) . \tag{18}
\]

Here are the explicit coefficient functions for F_N to combine with (15). Define
\[
 \Phi(t,s)=\exp\!\left(t^{-1}\log\!\left[(1-s)e^{tu}+s e^{tv}\right]\right),
 \qquad
 \Phi_b(s)=[t^b]\Phi(t,s).
 \tag{19}
\]
In each fixed word norm, this is analytic jointly on |s|≤3 and a sufficiently small complex disk |t|≤ρ_r about zero; the factor inside the logarithm is 1+O_r(t) uniformly on that s disk, so its norm-convergent logarithm is analytic, vanishes at t=0, and division by t has a removable singularity. The exponential is analytic by its entire series. Thus each \(\Phi_b(s)\) is analytic on |s|≤2 and the norm Taylor remainder after b=M is O_{r,M}(|t|^{M+1}) uniformly there, by the same circle estimates. At t=1/N and sufficiently large N one has \(\Phi(t,s)=F_N(s)\) for the same identity as in (13). At s=0 and 1 the expression is exactly \(e^u\) and \(e^v\) independently of t, respectively, so every \(\Phi_b(0)=\Phi_b(1)=0\) when b≥1, and the Taylor remainder vanishes at both endpoints. Cauchy's s-derivative estimate and integration from the nearer endpoint give the refined evaluation bound
\[
 \left\|F_N(q)-\sum_{b=0}^M N^{-b}\Phi_b(q)\right\|_r
 \le C_{r,M}pq/N^{M+1}. \tag{20}
\]
For each a≥1 in (18), use (15) and its norm bound \(C_a pq\) to apply \(\mathcal B_a\) to the t expansion through order M−a, uniformly on the disk |s|≤2. Multiplying by N^{-a} and using (20) for a=0 gives
\[
 B_{N,m}F_N-e^{H(q)}
  =\sum_{j=1}^M N^{-j}\mathscr E_j(q;u,v)
       +O_{r,M}(pq/N^{M+1}),
 \qquad
 \mathscr E_j(q;u,v)=\sum_{a+b=j}\mathcal B_a\Phi_b(q).
 \tag{21}
\]
The omitted j=0 term is \(\Phi_0(q)=e^{H(q)}\). The explicit first coefficient is the bracket in (14) times pq/2, since \(\Phi_1(s)=s(1-s)J(H(s),D²)/2\) and the formula for \(\mathcal B_1\) above. All coefficient functions in (21) have real word coefficients, depend continuously on q∈[0,1] in each word norm (uniform absolute convergence of (15)), and vanish at endpoints for j≥1 by (16) and the endpoint property of \(\Phi_b\).

It remains to verify commuting image zero for *each* coefficient in (21), not merely the first. Fix rational q∈(0,1), choose all N→∞ divisible by its denominator, and apply the bounded commuting-image map in the word norm to (21). The left side is exactly zero. For M=1, multiply by N and pass to the limit to obtain zero commuting image of \(\mathscr E_1(q)\). Inductively apply M=j, subtract the already zero lower coefficient images, multiply by N^j, let N→∞, and get zero image of \(\mathscr E_j(q)\). By the continuity in q just proved, the same is true for every real q∈[0,1]. This argument is legitimate for formal series completed in the weighted word norm: the commuting-image map sends a word to a monomial of the same length and is contractive into the analogous commutative weighted absolute coefficient norm. All limits thus occur in a Banach space, not only after numerical evaluation. The full remainder in (21) has real coefficients and zero commuting image. Bounds for each of the finitely many positive N with t outside the analytic disk are absorbed by increasing the constant, exactly as in (14) (at endpoints equality stays exact). Finally use (7) with r=2R. We obtain the claimed all-order endpoint refinement:
\[
 \boxed{\displaystyle
 \mathcal A_{n,m}(e^{U/N},e^{V/N})-\operatorname{Tr}e^{H(q)}
   =\sum_{j=1}^M N^{-j}\operatorname{ReTr}\mathscr E_j(q;U,V)
      +O_{R,M}\!\left(\frac{pq}{N^{M+1}}\|[U,V]\|_2^2\right).}
 \tag{22}
\]
This includes all n,m≥0 with N≥1; if N=1 or a count is zero the exact zero difference and zero coefficient functions make it automatic. It allows arbitrary sequences of dimensions, noncommuting nearly commuting matrices with bounded norms, and proportions even within a single count of either endpoint. Formulae (15) and (19) specify coefficients by exact exponential/logarithm series and rational coefficient extraction at every order, with no assertion of convergence as M→∞.

## 6. Checks and scope

The simple limiting test with X,Y both small is useful for checking the factors: expanding the arithmetic-logarithmic mean kernel gives \(\mathcal L_{tH}(tD)=t^4\|[H,D]\|_2²/12+O(t^5\|[H,D]\|_2²)\) for fixed H,D. Formula (4) is thus consistent to leading inverse counts with the known sharp scalar finite-count coefficient \((n+m-1)/(24nm)\) in the aggregate normalization (the difference in coefficients is the second-order term −1/(24nm)). We do not claim that finite-count coefficient or its associated perturbative inequality as new; [S26] explicitly supplies both upper and lower global exponential factors for it. Theorem 2 controls all moving proportions uniformly, including the fixed-count regime excluded from [E26, Theorem 7]; using the naive two-count asymptotic alone would lose relative precision at q→0 or 1. Equations (5) and (22) give explicit finite-order expansions but not claims on sign or summability of the all-orders series. The present proofs use only finite token allocations, word-algebra estimates, elementary analytic power series, and the Hilbert–Schmidt trace identity.

## References and status

* [H26] Daniel Hägele, *On the lower bound of the refined Bessis–Moussa–Villani conjecture: proof of the cases S_{6,3} and S_{7,3} for 3x3 matrices*, https://arxiv.org/abs/2611.00129 (v1, 29 Oct 2026). Earlier partial matrix-word lower bounds and definition.
* [S26] Saturnboots, *The lower bound in the refined Bessis–Moussa–Villani conjecture*, immutable 21 Dec 2026 primary PDF linked at start. Actual printed pp. 9–10 §6 equations (17)–(19) and doubling argument: global two-sided commutator comparison and sharpness as the logarithms tend to zero, no exact operator-dependent first coefficient at fixed aggregate logarithms. Full inequality and equality explicitly credited.
* [E26] Lluis Eriksson, *Trace bounds for symmetrized matrix words*, AIRR ARR-2026-58K9HSA15A8SEVJC v1, 26 Dec 2026, actual primary PDF linked above. Actual printed p. 9 §8 Theorem 7 exact first coefficient, error O_{X,Y}(δ²), min(n,m)→∞ without a fixed ratio. Theorems 1 and 3 quantitative perturbative inequalities also antecedents. No first-coefficient claim.
* Brett Kuprel, formalization as recorded at https://openquantumproblems.com/p/M14, Dec 25 2026, immutable formal repository above.
* [CL26] Cha–Lee, https://arxiv.org/abs/2603.19927, refines and disproves upper half; no claim to resolve that issue here.
* [DLV26] Dinh–Le–Vuong, https://arxiv.org/abs/2610.31851, planar spectral pinching measures; prior method in [S26].
* QIQCOP op_6cb323ea3ec0b70e https://qiqc-op.com/problem/op_6cb323ea3ec0b70e/; OQM M14 live actual source https://openquantumproblems.com/p/M14 reports full claimed/Lean-transcribed inequality, explicitly distinguishing paper and formal claims.

Own gate: actual main 6a5ab444203fbad0a330ca985e6314a716369a93, complete untruncated recursive trees Quantum-Information (791), Mathematical-Physics (3771), Math-Physics (162), Linear-Algebra (871), Analysis (4284), Functional-Analysis (351), Operator-Algebras (42), Matrix-Theory (14), Numerical-Linear-Algebra (179), Spectral-Theory (88), Information-Theory (247), Random-Matrices (15), Random-Matrix-Theory (159), Probability (14441), Algebra (4727), Papers (160), papers (89), research-review (3), Breakthrough-Mission (30) under BMV/Hägele/Bessis/Moussa/Villani/Trotter/Golden–Thompson/Stahl/matrix-word aliases; unrelated Villani kinetic Fisher only. Jan 1 private finite-word numerical/SOS scaffolding noted, not a proof of the present expansions. **Final audit and scope gate (2 January 2027, 18:13 UTC).** Native dual current statements screened AIRR 5,412 records and WRS 14,045 records. Closest exact primary is [E26], actual v1 Dec 26, printed p. 9 §8 Theorem 7 first coefficient only with O_{X,Y}(δ²) for both counts diverging. Actual Theorem 1 small-log regime and Saturnboots/Kuprel full prior credited; no all-order explicit collision partition expansion with dimension-free quadratically commutator-relative remainder, and no endpoint-inclusive coefficient multiplier theorem found. Scope GREEN only for (5) and (22) and strengthened remainders (4),(6), not for first refined inequality, first correction, strictness, or finite-count commutator coefficient. Independent prior and discovery lanes cold HARD on 23,266-byte core and 30,196-byte integrated all-order endpoint delta, reconstructing the real trace swap, collision and Cauchy tails, all endpoint pq factors, analytic logarithm, and rational-proportion commuting-image induction. Root independent cold HARD entire integrated proof, including those same steps. Frozen final; no extra claims.
