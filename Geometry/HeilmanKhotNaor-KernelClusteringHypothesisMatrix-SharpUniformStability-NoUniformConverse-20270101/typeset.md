# Quantitative stability of the simplex hypothesis matrix for kernel clustering, and limits of its converse

## 1. Main results and relation to the propeller theorem

A real \(k\times k\) matrix \(B=(b_{ij})\) is called a centered spherical Gram matrix here if \(B\succeq0\), \(b_{ii}=1\) for all i, and \(B{\bf1}=0\). Equivalently it is the Gram matrix of k unit vectors with sum zero. Let \(\gamma_d\) be standard Gaussian probability on \(\mathbb R^d\) and, for a measurable labeled partition \(\mathcal A=(A_1,\ldots,A_k)\), write \(m_i=\int_{A_i} x\,d\gamma_d(x)\), including empty cells. Define the Khot–Naor Gaussian parameter
\[
 C(B)=\sup_{\mathcal A\text{ partition of }\mathbb R^{k-1}}
        \sum_{i,j=1}^k b_{ij}\langle m_i,m_j\rangle .
 \tag{1}
\]
For \(k\ge3\) let
\[
 B_k^{\triangle}=\frac{k}{k-1}I_k-\frac1{k-1}{\bf1}{\bf1}^{\mathsf T},
 \qquad M^2=\frac9{8\pi},
 \qquad C_k^{\triangle}=\frac{k}{k-1}M^2 .
 \tag{2}
\]

The exact Gaussian propeller inequality is the input
\[
 \sum_i\|m_i\|^2\le M^2
 \tag{P}
\]
for any finite Gaussian partition in any dimension, attained by three congruent \(120^\circ\) sectors in a two-plane extended over the orthogonal complement. Thus \(C(B_k^{\triangle})=C_k^{\triangle}\). This is the classical Khot–Naor propeller conjecture, proven in the September 2026 OpenAI manuscript (family 096), with a simplified proof and full finite equality classification in Steven Heilman, *On the Propeller Conjecture*, arXiv:2610.32158, Theorem 1.1 and Remarks 1.2, 1.4, 1.6, https://arxiv.org/pdf/2610.32158 . Heilman's proof of Remark 1.6 in Section 2 also explicitly establishes \(C(B)\ge C(B_k^{\triangle})\), with equality only at \(B_k^{\triangle}\), by averaging the three-label propeller test over triples and using its interface first variation. We credit that exact minimization and equality result and use its three-label test, rather than claim a first solution. The original parameter and approximation connection appear in Khot–Naor, *Sharp kernel clustering algorithms and their associated Grothendieck inequalities*, https://cs.nyu.edu/~khot/papers/kernel-B.pdf .

Our result is a quantitative theorem uniform over growing matrix sizes, together with an obstruction to a natural converse. It does not reprove (P), or the separate quantitative stability theorem for near-optimal Gaussian propeller partitions. In particular Myeongjin Kang, *Dimension- and label-uniform stability of Gaussian propellers*, Theorem 1.2, MathDB 2611.00120v1 (November 2026), primary PDF https://mathdb.com/pdf/2611.00120v1 , DOI 10.5281/zenodo.23274166, already proves the sharp square-root distance-to-partition bound uniformly in ambient dimension and label count, conditional on the finite propeller theorem and equality classification. Its score-array stability is also a different optimization problem: our variable matrix B specifies the target hypothesis, not the normalized scores of one near-maximizing unweighted partition.

**Theorem 1 (sharp matrix-order uniform stability).** Put \(\Delta(B)=C(B)-C_k^{\triangle}\) for centered spherical Gram matrices of every \(k\ge3\). Under (P), one has \(\Delta(B)\ge0\), and there is an absolute \(c>0\) such that
\[
 \Delta(B)\ge c\,\frac{\|B-B_k^{\triangle}\|_{\mathrm F}^2}{k^2}.
 \tag{3}
\]
Here \(\|\cdot\|_{\mathrm F}\) is the ordinary (not normalized) Frobenius norm. For \(k\ge5\) the following stronger one-sided and normalized entrywise estimates also hold:
\[
 b_{ij}\ \ge\ -\frac1{k-1}
       -\frac{8\pi}{3}\frac{k-2}{k-4}\,\Delta(B)
   \quad(i\ne j),
 \qquad
 \frac1{k^2}\sum_{i,j}|b_{ij}-(B_k^{\triangle})_{ij}|
   \le 16\pi\,\Delta(B).
 \tag{4}
\]
In (4) the numerical constant is valid since \((k-2)/(k-4)\le3\). No linear entrywise-\(\ell_1\) conclusion is asserted at \(k=4\), where the direct triple averaging degenerates; (3) still holds there. For \(k=3\) centering already forces \(B=B_k^{\triangle}\).

The exponent \(1/2\) in the equivalent estimate \(\|B-B_k^{\triangle}\|_{\mathrm F}/k\le C\sqrt{\Delta(B)}\) is best possible uniformly in \(k\). The linear exponent in the normalized \(\ell_1\) estimate is likewise best possible. The witnesses are simplex vertices repeated exactly twice, with \(k=2m\to\infty\).

**Theorem 2 (no uniform converse).** There are absolute \(\delta_*>0\) and centered spherical Gram matrices \(B^{(G)}\) of sizes \(k_G\to\infty\) with
\[
 \frac{\|B^{(G)}-B_{k_G}^{\triangle}\|_{\mathrm F}}{k_G}\to0,\qquad
 \frac1{k_G^2}\sum_{i,j}|B^{(G)}_{ij}-(B_{k_G}^{\triangle})_{ij}|\to0,
 \qquad
 \max_{i\ne j}\big[-B^{(G)}_{ij}-1/(k_G-1)\big]_+\to0,
 \tag{5}
\]
but
\[
 C(B^{(G)})-C_{k_G}^{\triangle}\ge\delta_*
 \tag{6}
\]
for all sufficiently large G. In particular no modulus tending to zero can reverse (3), or (4) with its normalized metrics and one-sided bound taken jointly, uniformly over matrix order. This counterexample uses (P) only to identify the simplex benchmark; its Gaussian test value and every matrix property are constructed explicitly below.

For the centered spherical subclass the least enclosing Euclidean ball radius of the unit-vector family is one: the mean square distance to any possible center y is \(1+\|y\|^2\), using that the vector sum is zero. Thus the Khot–Naor approximation parameter \(R(B)^2/C(B)\) on this class is \(1/C(B)\). Theorem 1 gives a quantitative rigidity statement for approaching its worst-case simplex value. Theorem 2 shows that normalized matrix proximity does not conversely force proximity of the algorithmic parameter, when the number of labels grows. The statement here is about that Gaussian parameter, not a new hardness reduction or a complexity claim for variable target B.

## 2. Three-label interface perturbations

Write \(B^0=B_k^{\triangle}\) and \(a_{ij}=b_{ij}-b^0_{ij}\), so \(a_{ii}=0\) and \(\sum_{j\ne i}a_{ij}=0\) for every i. Fix a triple of distinct labels i,j,\(\ell\). Use three congruent sectors in a two-plane given those three labels and all other cells empty. If
\[
 \kappa=\frac1{2\sqrt{2\pi}},
\]
its moment vector for a planar sector with polar angle interval \([\theta_-,\theta_+]\) is
\[
 m=\kappa\int_{\theta_-}^{\theta_+}(\cos\theta,\sin\theta)\,d\theta ,
 \tag{7}
\]
since \((2\pi)^{-1}\int_0^\infty r^2 e^{-r^2/2}\,dr=\kappa\). Its orthogonal extra coordinates have zero moment by independence. At the regular propeller, the three norms are \(\sqrt3\kappa\), their sum is zero, and their mutual inner products are \(-3\kappa^2/2\). Hence the three-label test value is
\[
 T_{ij\ell}=3\kappa^2(3-b_{ij}-b_{i\ell}-b_{j\ell})
 = C_k^{\triangle}-\frac3{8\pi}(a_{ij}+a_{i\ell}+a_{j\ell}).
 \tag{8}
\]
This is the triple formula used in the proof of Heilman's Remark 1.6. Averaging over all \(\binom k3\) triples gives \(C_k^{\triangle}\) because \(\sum_{i<j}a_{ij}=0\) and each pair occurs \(k-2\) times. Every such value is at most \(C(B)\), proving \(\Delta(B)\ge0\).

Now vary just the common interface between labels i and j by a signed angle \(u\), \(|u|\le\pi/6\), with the other two interfaces fixed. Choose its orientation so increasing u transfers angular interval from j to i. Let \(v\) be the common boundary's unit radial direction at the regular partition. Equation (7) gives
\[
 m_i'(0)=\kappa v,\qquad
 m_j'(0)=-\kappa v,\qquad m_\ell'(0)=0.
\]
Write \(T(u)=\sum_{r,s\in\{i,j,\ell\}}b_{rs}\langle m_r(u),m_s(u)\rangle\). Then
\[
 T'(0)=2\kappa\left\langle
     (1-b_{ij})(m_i-m_j)+(b_{i\ell}-b_{j\ell})m_\ell,\ v\right\rangle .
 \tag{9}
\]
The first dot product vanishes by reflection symmetry across the boundary ray. The third sector's moment is parallel or antiparallel to that ray, with magnitude \(\sqrt3\kappa\); in fact it points oppositely to the ray. Therefore
\[
 |T'(0)|=d_*\left|b_{i\ell}-b_{j\ell}\right|,
 \qquad d_*:=2\sqrt3\kappa^2>0 .
 \tag{10}
\]
Because all \(b_{rs}\) have absolute value at most one (Gram matrix of unit vectors), (7) supplies a universal second derivative bound \(|T''(u)|\le L\) throughout \(|u|\le\pi/6\), independent of k and B. To see this directly, each moment norm is at most \(2\pi\kappa\) and each first and second derivative norm for the varying moments is at most \(\kappa\); expanding the nine quadratic entries bounds the total second derivative by \(9(4\pi+2)\kappa^2\), or any larger fixed L. The third cell is constant.

Choose a fixed \(h>0\) small enough that \(2h\le\pi/6\) and \(Lh\le d_*\). For \(d=b_{i\ell}-b_{j\ell}\), take \(u\) of magnitude \(h|d|\) and sign equal to the sign of \(T'(0)\), or u=0 when d=0. This is allowed since \(|d|\le2\). Taylor's lower estimate gives
\[
 C(B)-T(0)\ge T(u)-T(0)
 \ge d_*h d^2-\tfrac12 Lh^2 d^2
 \ge c_1 d^2
 \tag{11}
\]
for \(c_1=d_*h/2>0\). The same construction, with the interface of each of the three pairs moved separately, supplies (11) for each of the three differences of the offdiagonal entries in the triple. Since the left-hand side is the same \(C(B)-T_{ij\ell}\), it follows by taking the average of these three analytic lower estimates that
\[
 C(B)-T_{ij\ell}\ge\frac{c_1}{3}
 \left[(a_{ij}-a_{i\ell})^2+
       (a_{ij}-a_{j\ell})^2+
       (a_{i\ell}-a_{j\ell})^2\right] .
 \tag{12}
\]
The shift by the same offdiagonal baseline cancels in every difference. This explicit second-order improvement is a quantitative refinement of the first-variation test used for qualitative equality in Heilman.

## 3. Averaging and sharp uniform exponents

For a fixed row i, the zero row sum of the offdiagonal entries implies
\[
 \sum_{\substack{j<\ell\\j,\ell\ne i}}(a_{ij}-a_{i\ell})^2
 = (k-1)\sum_{j\ne i} a_{ij}^2
       -\left(\sum_{j\ne i}a_{ij}\right)^2
 = (k-1)\sum_{j\ne i}a_{ij}^2 .
 \tag{13}
\]
Summing over i counts exactly once each of the three within-triple differences in square brackets in (12). Averaging (12) over triples, using (8), yields
\[
 \Delta(B)\ge
 \frac{c_1}{3}\frac{k-1}{\binom k3}
                \sum_{i\ne j}a_{ij}^2
 =\frac{2c_1}{k(k-2)}\,\|B-B^0\|_{\mathrm F}^2
 \ \ge 2c_1\frac{\|B-B^0\|_{\mathrm F}^2}{k^2}.
 \tag{14}
\]
This proves (3) simultaneously for all k. In particular there is no exceptional gap at k=4, even though the unperturbed triple sums alone cannot distinguish matrices of that order.

For (4), use the unperturbed test (8) in the form
\[
 a_{ij}+a_{i\ell}+a_{j\ell}\ge-(8\pi/3)\Delta(B).
 \tag{15}
\]
Sum over \(\ell\ne i,j\). Since \(\sum_{\ell\ne i,j}a_{i\ell}=-a_{ij}\) and likewise in row j, the result is
\[
 (k-4)a_{ij}\ge -(k-2)(8\pi/3)\Delta(B).
 \tag{16}
\]
For \(k\ge5\), division gives the first inequality in (4). Thus every negative entry of A has absolute magnitude at most \(8\pi\Delta(B)\). In each row the positive and negative parts have the same total, so the sum of absolute values of that row is at most twice \(8\pi(k-1)\Delta(B)\). Dividing over all k rows by \(k^2\) gives the asserted \(16\pi\) constant. At k=4 the factor \(k-4\) vanishes; we intentionally use the stronger perturbative argument above instead of dividing by it.

To verify sharpness, take a regular centered simplex of m unit vectors and give each vector exactly two labels, so \(k=2m\), \(m\to\infty\), \(m\ge3\). Its Gram matrix B is centered and spherical. For any partition the moments of the two labels associated to a vertex enter \(F_B\) only through their sum. Equivalently merge each pair of cells; their m merged moments \(n_1,\ldots,n_m\) satisfy \(\sum n_i=0\), so the value is
\[
 \sum_{i,j=1}^m (B_m^{\triangle})_{ij}\langle n_i,n_j\rangle
 =\frac m{m-1}\sum_i\|n_i\|^2\le\frac m{m-1}M^2
\]
by (P) in the original Gaussian ambient dimension. This value is attained using a regular propeller on three distinct simplex vertices, putting all other labels empty (including an empty second label for each chosen vertex). Consequently
\[
 C(B)=\frac m{m-1}M^2,\qquad
 \Delta(B)=M^2\frac m{(m-1)(2m-1)}\asymp k^{-1}.
 \tag{17}
\]
The offdiagonal matrix entry associated with the repeated copy of each vertex equals one, giving k ordered entries of A at least one. This yields
\[
 \frac{\|A\|_{\mathrm F}}k\ge k^{-1/2},
 \qquad \frac1{k^2}\sum_{i,j}|a_{ij}|\ge k^{-1}.
\]
Combining these lower bounds with (17), no universal estimate with exponent greater than \(1/2\) in \(\Delta\) for the normalized Frobenius distance, or greater than one for the normalized entrywise distance, can hold.

## 4. An explicit family defeating a uniform converse

We first construct a single finite family of nonnegative unit vectors giving a Gaussian width test strictly above \(M=3/(2\sqrt{2\pi})\) when tested by a unit Hilbert–Schmidt map.

Let \(\varphi\) and \(\Phi\) denote the standard normal density and distribution function, set \(a=1/2\), and put \(\alpha=1-\Phi(a)\in(0,1)\). For large positive integers d let \(m_d=\lfloor\alpha d\rfloor\) (so \(1\le m_d<d\)). Consider the \(L_d=\binom d{m_d}\) vectors
\[
 v_S=\frac{\mathbf1_S}{\sqrt{m_d}}\in\mathbb R^d,
 \qquad |S|=m_d .
 \tag{18}
\]
They have norm one, nonnegative pairwise inner products, and common mean
\[
 \bar v=\frac{\sqrt{m_d}}d\,{\bf1},
 \qquad \|\bar v\|^2=m_d/d=:\alpha_d,\qquad
 \langle v_S,\bar v\rangle=\alpha_d .
 \tag{19}
\]
For independent standard normals \(g_1,\ldots,g_d\), order them decreasingly as \(g_{(1)}\ge\cdots\ge g_{(d)}\). The score under the unit Hilbert–Schmidt map \(d^{-1/2}I_d\) is
\[
 W_d=\mathbb E\max_{|S|=m_d}
             \frac1{\sqrt d}\langle v_S,g\rangle
       =\frac1{\sqrt{d m_d}}\,
          \mathbb E\sum_{j=1}^{m_d}g_{(j)} .
 \tag{20}
\]
Let \(N_d=\#\{j:g_j>a\}\); almost surely \(N_d/d\to\alpha\) by the strong law on an infinite iid sequence. The set of indices of the top \(m_d\) scores and the set of indices above the threshold a are nested. Their sums therefore differ in absolute value, after division by d, by at most
\[
 \left(\frac{|N_d-m_d|}{d}\right)^{1/2}
 \left(\frac1d\sum_j g_j^2\right)^{1/2}\ \longrightarrow0
 \tag{21}
\]
almost surely. The thresholded sum divided by d converges to \(\mathbb E[g_1\mathbf1_{g_1>a}]=\varphi(a)\), also by the strong law. The normalized top sums are uniformly integrable because their absolute values divided by d are bounded by \(d^{-1}\sum_j |g_j|\), which has bounded second moment by Cauchy–Schwarz. Hence \(W_d\to\varphi(a)/\sqrt{\alpha}\).

We record a simple strict comparison without relying on floating point evaluation:
\[
 \frac{\varphi(1/2)^2}{\Phi(-1/2)}>\frac9{8\pi}=M^2 .
 \tag{22}
\]
Equivalently \(\Phi(-1/2)<(4/9)e^{-1/4}\). Since \(\pi<22/7\), one has \(1/\sqrt{2\pi}>39/100\) (square and compare rational values), while \(e^{-1/8}>7/8\). Thus
\[
 \Phi(-1/2)=\tfrac12-\int_0^{1/2}\varphi(t)\,dt
 \le\tfrac12-\tfrac12\varphi(1/2)
 <\tfrac12-\tfrac12\cdot\tfrac{39}{100}\cdot\tfrac78
 =\frac{527}{1600}<\frac13 .
\]
On the other hand \((4/9)e^{-1/4}>(4/9)(3/4)=1/3\). This establishes (22). We can now fix once and for all a sufficiently large finite d with \(W_d^2>M^2\). This choice is independent of future matrix order. The formulas are explicit in d, and the proof by convergence supplies existence without a numerical threshold. From now on denote \(m=m_d\), \(L=L_d\), and \(\alpha_d=m/d\).

Make G mutually orthogonal copies of \(\mathbb R^d\), \(G=2,3,\ldots\); in each copy take the same family (18), denoting its vector in the direct sum by \(v_{g,S}\). The total family size is \(k=GL\). Its global mean is
\[
 \mu_G=\frac1G\sum_{g=1}^G \bar v^{(g)},\qquad
 \|\mu_G\|^2=\alpha_d/G,\qquad
 \langle v_{g,S},\mu_G\rangle=\alpha_d/G .
\]
Define centered renormalized unit vectors
\[
 w_{g,S}=\frac{v_{g,S}-\mu_G}{\sqrt{1-\alpha_d/G}},
 \tag{23}
\]
and let \(B^{(G)}\) be their Gram matrix. These are exactly unit vectors whose sum is zero, so \(B^{(G)}\succeq0\), its diagonal is one and its row sums vanish. For labels in different groups their inner product is
\[
 -\frac{\alpha_d/G}{1-\alpha_d/G},
 \tag{24}
\]
and for those in the same group it is
\[
 \frac{|S\cap T|/m-\alpha_d/G}{1-\alpha_d/G}.
 \tag{25}
\]
All offdiagonal entries are at least the cross-group value (24). There are only \(G L^2=k^2/G\) ordered same-group pairs, including the diagonal; their absolute entrywise differences from \(B_k^{\triangle}\) are bounded by two. The other entries differ from the common offdiagonal baseline \(-1/(k-1)\) by \(O(1/G)\). Thus the normalized entrywise-\(\ell_1\) distance is \(O(1/G)\), normalized Frobenius distance is \(O(G^{-1/2})\), and the maximum negative offdiagonal deviation is \(O(1/G)\). This proves all three limits in (5).

It remains to bound \(C(B^{(G)})\) from below. For general Gram vectors \(w_i\) in a Euclidean space E, the value in (1) is
\[
 \sum_{i,j}\langle w_i,w_j\rangle\langle m_i,m_j\rangle
 =\left\|\sum_i w_i\otimes m_i\right\|_{\mathrm{HS}}^2 ,
 \tag{26}
\]
where \(w_i\otimes m_i\) is the linear map \(x\mapsto w_i\langle m_i,x\rangle\) from the Gaussian ambient to E. For any linear map \(T:\mathbb R^{k-1}\to E\) of unit Hilbert–Schmidt norm, and any nonempty subset J of labels, choose the measurable partition that at each Gaussian point x selects a label in J maximizing \(\langle w_i,Tx\rangle\), breaking ties by a fixed order. All labels not in J are empty. Equation (26) and Hilbert–Schmidt Cauchy–Schwarz then give
\[
 \sqrt{C(B)}\ge
 \left\langle T,\sum_i w_i\otimes m_i\right\rangle_{\mathrm{HS}}
 =\mathbb E\max_{i\in J}\langle w_i,TX\rangle .
 \tag{27}
\]
The right side is nonnegative since each centered linear score has mean zero; this also allows squaring.

For \(B^{(G)}\), when G is large enough that \(k-1\ge d\), choose T that projects the first d Gaussian coordinates into the first group's \(d\)-space and divides them by \(\sqrt d\), all other output coordinates being zero. This has Hilbert–Schmidt norm one. Choose J to consist of the labels of that first group. By (23) each score subtracts the same centered Gaussian variable coming from \(\mu_G\); its expectation is zero. Therefore (27) and (20) imply
\[
 \sqrt{C(B^{(G)})}
 \ge \frac{W_d}{\sqrt{1-\alpha_d/G}},
 \qquad C(B^{(G)})\ge\frac{W_d^2}{1-\alpha_d/G}.
 \tag{28}
\]
Our fixed choice of d ensures \(W_d^2>M^2\), whereas \(C_k^{\triangle}\to M^2\) as \(G\to\infty\). Taking for example \(\delta_*=(W_d^2-M^2)/2>0\) proves (6). This completes the counterexample and the two theorems.

## 5. Scope

The recent exact finite propeller theorem is the only non-elementary input, and it is used to identify \(C_k^{\triangle}\) and in the repeated-simplex sharpness computation. The quantitative triple inequality, averaging argument, and centered-block counterexample are separate from that theorem. Heilman's qualitative matrix minimizer and its interface variation are explicitly credited. No priority is claimed for uniqueness of finite propellers, their independent dimension- and label-uniform partition stability, nor the existing hardness-ratio theorem.

The counterexample concerns specifically the normalized Frobenius and entrywise distances and the maximum *negative* deviation in (5). It does not assert failure of a converse in the maximum absolute entrywise distance, operator norm, or any stronger matrix metric. It also does not claim a new efficient variable-B algorithm: that computational problem requires additional work beyond stability of the fixed-target Gaussian parameter.
