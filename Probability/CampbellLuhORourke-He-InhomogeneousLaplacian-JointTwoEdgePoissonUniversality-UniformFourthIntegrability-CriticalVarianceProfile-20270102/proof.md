# Joint extreme-eigenvalue universality for inhomogeneous random Laplacians at the critical variance-profile scale

2 January 2027. Independently reconstructed research proof.

## 1. Statement and exact priority

Campbell, Luh and O'Rourke [CLO] prove the upper spectral Poisson limit for real Wigner Laplacians with a fixed sub-Gaussian atom and ask whether finite fourth moment suffices. Zixuan He [H], WRS-P002010 v1, December 3, 2026, already answers that question affirmatively: the actual Theorem 2.1 is for a **fixed common** centered real variance-one atom with finite fourth moment, and proves the upper spectral Poisson process; applying it to the negative atom also yields the lower marginal process. The exact high-row Schur-complement mechanism and the spectral centering correction of 1/a_n are also already present in [H]. We do not claim the finite-fourth-moment iid result, its proof mechanism as such, or the value of that correction to be new.

Here we prove joint two-sided Poisson universality for **nonidentically distributed triangular arrays** under uniform fourth-moment integrability and near-regular variance profiles, including the whole critical scale of row variance variation. The proof uses a global vanishing truncation at o(√n), direct independent tilted sums, a uniform sparse-submatrix norm bound and high-row incidence control. It requires no common atom at a given n, let alone a fixed atom across n. In particular a common moving distribution is included. The variance-profile correction is explicit and depends only on the row variances, not on higher entry distributions.

For every n≥2 let X_{ij}=X_{ji}, i<j, be independent real random variables (their laws may depend on i,j,n) with E X_{ij}=0. Set A_{ij}=X_{ij}/√n for i≠j, A_{ii}=0, D_{ii}=d_i=Σ_{j≠i} A_{ij}, and L=D−A. An arbitrary diagonal of A would cancel in L, so the zero diagonal convention is harmless. No coupling across n is required. Put
    v_i = n^{-1} Σ_{j≠i} E X_{ij}² .
Assume
    lim_{T→∞} sup_{n,i<j} E[|X_{ij}|^4 1_{|X_{ij}|>T}]=0,            (U)
    sup_{n,i}|η_i|<∞,       η_i=(v_i−1)log n.                       (V)
In (U), the supremum is over the entire triangular family, not only within a fixed row. Individual variances may vanish and need not be equal, while all total row variances are near one. Define
    a_n=√(2 log n),   b'_n=a_n−[log log n+log(4π)]/(2a_n),
    b_n=b'_n+1/a_n,
    c_n=n^{-1}Σ_i exp(η_i),      B_n=b_n+(log c_n)/a_n.              (1)
The positive c_n are bounded above and below; no convergence assumption is made.

**Theorem 1.** For either sign s∈{+1,−1}, let \mathcal E_n^s put one point at a_n(s λ−B_n) for each eigenvalue λ of L (with multiplicity). Then
    (\mathcal E_n^+,\mathcal E_n^-)
       ⇒ (\mathcal P^+,\mathcal P^-),                              (2)
in the product vague topology, where \mathcal P^+,\mathcal P^- are independent Poisson point processes on R, each of intensity e^(−x)dx. More precisely, the joint vectors of upper-tail counts \mathcal E_n^s((x,∞)) at any fixed finite collection of thresholds and signs converge in law to the corresponding counts of the independent limit processes; this gives convergence of every finite set of extreme eigenvalues on both sides. In particular, with λ_max and λ_min the largest and smallest eigenvalues,
    (a_n(λ_max−B_n), a_n(−λ_min−B_n))
          ⇒ (G_+,G_-),                                          (3)
with independent standard Gumbel random variables. If max_i|v_i−1|=o(1/log n), then c_n→1 and B_n may be replaced by b_n. If c_n→c∈(0,∞) without subtracting log c_n, the two limiting intensities at center b_n are c e^(−x)dx.

The same statement for diagonal extremes uses b'_n rather than b_n. A critical-order perturbation v_i−1=η_i/log n therefore changes the common location by log c_n/a_n even though its variance error vanishes uniformly. The exact spectral additional shift remains 1/a_n. These centers and both-sided limits do not require identical entry distributions or a fixed variance profile across n.

**Application to Bayesian graph Laplacians.** In the complete-potential-pair Poisson/Gamma posterior of our separately established Bayesian theorem [B27], take constant true a_{ij}=d/(n−1), d>0, and any deterministic time sequence t_n≥0 for which t_n+b>0 (flat b=0 or proper b=1 prior). Let s_n=t_n+b, v_n=1+2t_nd/(n−1), γ_n=nd/(n−1), and G_b sampled posterior gap. For both conventions,
    a_n( [n+t_nγ_n−s_n G_b(t_n)]/√(n v_n) − b_n )
          ⇒ G.                                                   (4)
Here the Gumbel random variable G is standard. The full finite extreme processes on the constant-orthogonal subspace, after the exact reflected deterministic shift and scaling above, have the independent Poisson edge laws (2). Unlike [B27]'s already proved first-order diffuse formula, (4) is exact fluctuation order throughout all moving times. It uses [H] for historical attribution of the fixed-atom law, but the triangular laws in (4) genuinely change with time.

We give a separate proof even in the common-atom subcase because it establishes the uniform-in-array conditions and the joint two-sided result at once. The first-order spectral extreme theorem of Ding–Jiang is not needed in this proof. This manuscript does not address arbitrary unbounded row variance differences or a moment condition weaker than (U). In particular it is not a full characterization of all distributions yielding Gumbel extremes.

## 2. Global truncation, preservation of centers and row variances

Write M_4(T)=sup E[|X_{ij}|^4 1_{|X_{ij}|>T}]. By (U), M_4(T)→0. In particular there is a constant M bounding all fourth moments and hence also all variances and third absolute moments. Choose a deterministic ε_n↓0 so slowly that ε_n≥n^(−1/16) and
    ε_n^(−4) M_4(ε_n√n)→0.                                      (5)
Such a choice follows by a diagonal argument: for each positive integer k choose N_k increasing and sufficiently large that for n≥N_k, n^(−1/16)≤1/k and k^4 M_4(√n/k)≤1/k; set ε_n=1/k on successive intervals [N_k,N_{k+1}). Initial finitely many n are irrelevant.

Put T_n=ε_n√n, m_{ij}=E[X_{ij}1_{|X_{ij}|≤T_n}], and
    Y_{ij}=X_{ij}1_{|X_{ij}|≤T_n}−m_{ij}.
Then the Y_{ij} are independent centered real variables with |Y_{ij}|≤2T_n for large n, uniformly bounded fourth moments, and uniformly integrable fourth moments as well. The latter follows by bounding |a-b|^4≤8(|a|^4+|b|^4), and observing that if |Y| exceeds a growing threshold then |X| exceeds a comparable threshold, since the |m_{ij}| are uniformly bounded. Let A^0,L^0,D^0 be the corresponding matrix and Laplacian with scaling 1/√n. By Markov and (5),
    P(any |X_{ij}|>T_n)≤(n²/2)T_n^(−4)M_4(T_n)=o(1).              (6)
The deterministic means satisfy |m_{ij}|≤M T_n^(−3), since E X=0; and
    |E Y_{ij}²−E X_{ij}²|≤M T_n^(−2)+M² T_n^(−6).
The maximum row variance correction is therefore O(T_n^(−2))=O(n^(−7/8)) by the lower bound on ε_n. In particular the η_i from (V) computed using Y differ uniformly by o(1), and all statements below may equivalently use the original η_i. On the event in (6) that no entry is removed, A−A^0 is the deterministic offdiagonal matrix with entries m_{ij}/√n. It has maximum absolute row sum at most √n max|m_{ij}|=O(n^(−13/16)), as does the corresponding diagonal row-sum error. The symmetric Laplacian difference therefore has operator norm at most twice this bound by the Euclidean symmetric row-sum norm inequality. Hence
    max_i |d_i−d_i^0| + ||L−L^0|| = o_P(1/a_n).                   (7)
This handles centering even when the discarded means vary by edge: no uniform scalar or symmetry of the laws is assumed. The same comparison applies to the negative matrices. Weyl and elementary threshold sandwiches imply that convergence at the Gumbel scale transfers from the truncated model to the original. Thus from now on use Y as the entries, write A,D,L for the truncated matrices, keep the original η_i and c_n from (V),(1), and recall that
    max |Y_{ij}| ≤ 2ε_n√n=o(√n),  
    n^{-1}Σ_{j≠i} E Y_{ij}² = 1+η_i/log n + o(1/log n)             (8)
uniformly. In particular the original near-regular variance profile is not changed at its critical scale.

The use of a cutoff that misses all entries with probability tending to one differs from simply truncating at a fixed sublinear power. It is useful for the joint relative tail calculation below: no rare unbounded atom remains after conditionally revealing the finitely many shared edges.

## 3. Uniform relative moderate-deviation lemma for nonidentical sums

We record a precise lemma for the independent row sums. In a single row delete any fixed number at most r of summands, where r is independent of n, and choose either sign. Let Z_j be the signed remaining unscaled Y entries, independent but not necessarily identical, and let S=Σ Z_j. Its variance is
    V = Σ E Z_j² = n[1+η_i/log n+o(1/log n)]=n v_i^0,
where the row i is fixed for this application, and the o-term is uniform over the row, sign and deletion choice. The deletion changes the total variance by O(r) which is negligible after division by n. Here the notation v_i^0 denotes the variance of this sum divided by n, not the variance of an individual entry.

For any fixed 0<c<C<∞ and thresholds x∈[c√log n,C√log n],
    P(S/√n>x) = (1+o(1)) \overline Φ(x/√v_i^0),                   (9)
uniformly over all such choices. The same holds with ≥. The tail need not be taken at an attainable lattice point. We prove (9), including the required uniformity.

Let K(h)=Σ_j log E exp(h Z_j). For |h|≤C_1√log n/√n, Taylor expansion under the bounded cutoff yields, uniformly,
    K(h)=V h²/2+O(n |h|³ n^{o(1)}),
    K'(h)=Vh+O(n h² n^{o(1)}),
    K''(h)=V+O(n |h| n^{o(1)}).                                  (10)
Here all n^{o(1)} factors are deterministic uniform factors. To justify them, each tilted exponential factor is bounded by exp(2C_1 ε_n√log n)=n^{o(1)}; the absolute third moments are uniformly bounded, and denominators E exp(hZ_j)≥1 by Jensen. The third derivative of log E exp(hZ_j) is the centered third moment under the tilt and its absolute value is at most a fixed multiple of the tilted absolute third moment. Summing gives |K'''(h)|≤C n^{1+o(1)} throughout this range. Since K(0)=K'(0)=0 and K''(0)=V, integration supplies (10). In particular K''(h)∼V uniformly and is positive for large n. Choosing C_1 larger than a fixed multiple of C ensures that for b=x√n the equation K'(h)=b has a unique solution h>0 in this range, with
    h=b/V+O(n^(−1+o(1))),   h√{K''(h)}=(1+o(1))b/√V ,
    K(h)−h b = −b²/(2V)+o(1).                                    (11)
For the first formula use the mean value theorem together with the error in K'(b/V), O(log n n^{o(1)}); division by V≈n gives O(n^(−1+o(1))). For the third, complete the quadratic square and use K(h)−V h²/2=O(n^(−1/2+o(1))) so the change in its exponent tends to zero. All estimates are uniform in the indicated x interval.

Under the exponential tilt dQ/dP=exp(h S−K(h)), the summands remain independent. Their sum has mean b and variance V_h=K''(h)∼n. The sum of their centered absolute third moments is O(n^{1+o(1)}), from the same bounded-tilt moment argument. The classical Berry–Esseen bound for independent not necessarily identical summands therefore gives
    sup_z |Q((S−b)/√V_h≤z)−Φ(z)| ≤ O(n^(−1/2+o(1))).             (12)
The change-of-measure identity is
    P(S>b)=exp(K(h)−hb) E_Q[e^(−h(S−b))1_{S>b}].
Let τ=h√V_h∼b/√V∼√log n. The function z↦e^(−τ z)1_{z>0} has total variation at most two (one jump, one monotone tail); including equality at zero gives the same bound, and the one-sided CDF error controls atoms at zero. Thus (12) bounds the error in replacing its expectation by the standard normal expectation by O(n^(−1/2+o(1))), uniformly. The Gaussian expectation is
    ∫_0^∞ e^(−τ z) φ(z)dz = (1+o(1))/(√(2π) τ)
as τ→∞, by rescaling z→z/τ and dominated convergence. The error from (12) is o(1/τ). Combining with (11) yields the standard normal Mills asymptotic at b/√V, with relative error o(1), proving (9). This derivation works also for lattice variables and zero-variance individual summands; the whole-row total variance is bounded below by (8).

For later counting we also note a coarser Chernoff consequence. With the same uniform K expansion, for x=(log n)^{1/4}, a tilt of order x/√n gives
    P(|d_i|>(log n)^{1/4}) ≤ 2 exp(−c_2√log n)                   (13)
with fixed c_2>0, uniformly. For example choose h=x/(2√n), use V≤2n and (10), or use the exact variance near n to sharpen. There is no claim of relative normal accuracy for this smaller x from (9); the coarse upper bound suffices.

## 4. Diagonal extremes: joint mixed factorial moments

For the moment write
    u_n(x)=b'_n+(log c_n+x)/a_n .
For any fixed real x in a bounded set, (8),(9) and Mills' formula yield, uniformly in the row i and sign s,
    P(s d_i>u_n(x))=(1+o(1)) n^(−1)e^(η_i−x)/c_n.                (14)
Here is the critical variance calculation. One has u_n(x)²/2=log n−(log log n+log(4π))/2+log c_n+x+o(1). Dividing by v_i^0=1+η_i/log n+o(1/log n) subtracts η_i+o(1) from this exponent, uniformly because η_i and log c_n are bounded. The Mills prefactor differs from the unit-variance one by 1+o(1). This proves (14), including rows with distinct individual entry laws.

Fix a positive integer r, distinct row indices i_1,...,i_r, signs s_1,...,s_r and bounded real thresholds x_1,...,x_r. Condition on the r(r−1)/2 entries between these selected row indices. Write the signed row sum as the signed sum of its entries to unselected indices divided by √n, plus a shared offset q_a coming from these revealed entries. The remaining sums for distinct selected rows use disjoint unordered edge variables, hence are **exactly independent** conditionally on the revealed shared edges. By (8), |q_a|≤2(r−1)ε_n=o(1). The variance of the unrevealed row sum still satisfies the deletion version in §3. Uniform (9) applies to threshold u_n(x_a)−q_a, which lies between positive constant multiples of √log n for all possible shared values. The ratio of its normal tail to the same tail with q_a=0 lies between exp(−O_r(ε_n√log n+1)) and exp(O_r(ε_n√log n+1)), hence is n^{o(1)} in either direction. This follows directly by comparing squares in the Mills exponent, using v_i^0 bounded above and below, and comparing the bounded prefactor. The ratio tends uniformly to 1 on any event where max_a |q_a|=o(1/√log n).

Take the good shared-edge event on which all the r(r−1)/2 entries have |Y|≤n^{1/8}. Its complement has probability O_r(n^(−1/2)) by the uniform fourth moment, and on the event |q_a|≤(r−1)n^(−3/8), so the relative ratios tend to one. On the complement the conditional joint probability is still bounded by the unconditional reference product times n^{o(1)}, by the uniform relative comparison just established and conditional independence. Multiplication by O_r(n^(−1/2)) makes that contribution negligible relative to the reference product. Thus uniformly over all distinct indices and fixed thresholds,
    P(s_a d_{i_a}>u_n(x_a) for all a)
       =(1+o(1)) n^(−r) c_n^(−r)
                    exp(Σ_a(η_{i_a}−x_a)).                     (15)
The same argument works with inclusive inequalities. The point of conditioning is that merely discarding shared large entries with a small *absolute* probability would not suffice for a probability of order n^(−r). The n^{o(1)} conditional relative bound supplies exactly the needed control.

Define a point process of the upper and lower diagonal values on two disjoint marked copies of R, using normalized coordinates a_n(s d_i−b'_n)−log c_n for sign s. For a finite collection of disjoint marked intervals with finite left endpoints and right endpoints possibly infinity, mixed falling factorial moments of their counts are computed by summing over distinct selected row labels. Opposite signs cannot come from the same label once n is large, since the underlying upper and lower thresholds are both positive after signing. The same is true for disjoint intervals of the same sign. Thus all mixed factorial moments reduce exactly to selections of distinct labels. An interval probability is the difference of its two tail probabilities; for its joint event with other intervals, expand that difference in each coordinate. Each threshold combination has (15) with a common leading n^(−r)c_n^(−r) exp(Ση_i). For any fixed intervals of positive length, the resulting leading interval factors are the positive products of e^(−left)−e^(−right), with e^(−∞)=0. Hence (15) gives a uniform relative asymptotic for every such fixed collection and ordered distinct row labels.

Writing w_i=e^{η_i}/c_n, these deterministic weights are uniformly bounded above and below, Σ_i w_i=n. For fixed r,
    n^(−r) Σ_{distinct i_1,...,i_r} ∏_a w_{i_a}→1,
since the sum over all indices equals 1 after normalization, and selections with a repeated index are O(n^{r−1}) in count and bounded in weight. As a result every mixed factorial moment converges to the corresponding product of powers of the stated interval intensities. This proves the joint independent Poisson count limits. For clarity, the factorial moments of every fixed order are bounded by (15); these bound ordinary moments of every order of the counts. Tightness follows from the first moments, uniform integrability of each moment from a higher moment, and any subsequential limit has the product Poisson moments. This moment sequence determines the product Poisson law (e.g. the joint moment generating function is finite in a neighborhood of zero; one may also use its one-dimensional linear combinations). Thus this is a valid moment-method identification, not a formal assertion of convergence of a divergent power series.

Count convergence on disjoint relatively compact intervals with null limit boundaries and first-moment local tightness gives convergence in the marked vague topology. To see it directly, approximate each continuous compactly supported nonnegative test function by upper and lower step functions on a sufficiently fine finite interval partition; the Laplace functional difference is bounded by the uniform approximation error times the count on a compact support neighborhood, which is tight. The independent Poisson counts determine the limiting Laplace functional. We have thus proved joint diagonal PPP, including the tail counts above every fixed threshold and the largest points on both sides (the count above x is tight and its limiting mean e^(−x) tends to zero as x→∞).

## 5. Uniform sparse adjacency estimates with only fourth-moment integrability

To transfer (15) to the spectral edges we need control of blocks chosen *from the same random matrix*. Throughout the following estimates all relevant small-submatrix and small-row Gram bounds hold simultaneously for deterministic index sets, and a separate incidence argument handles the selected high-high block. We never assume that the set of high rows is independent of the adjacency entries.

Fix δ=1/32 and let
    S={i:d_i≥√{(2−δ) log n}},       S_*=ceil(n^δ).
By (9) applied at this threshold, P(i∈S)≤n^(−1+δ/2+o(1)) uniformly. Thus E|S|≤n^(δ/2+o(1)), and
    P(|S|>S_*)→0.                                              (16)
By (13) and Markov,
    T={i:|d_i|>(log n)^{1/4}},    T_*=ceil(n exp(−c_2√log n/2)),
    P(|T|>T_*)→0.                                             (17)
Here T_*/n→0 faster than every negative fixed power of log n. No joint moment bound is needed for (16),(17).

We will use Latała's classical independent-entry norm bound [La]:
    E||M|| ≤ C [ max_i(Σ_j E M_ij²)^{1/2}
               + max_j(Σ_i E M_ij²)^{1/2}
               + (Σ_ij E M_ij^4)^{1/4} ]                       (18)
for rectangular matrices of independent mean-zero entries. For our symmetric matrices, apply it to the strictly upper triangular array (zeros elsewhere are deterministic) and its transpose, and use the triangle inequality. Since our entries are centered and scaled by 1/√n with uniformly bounded moments, (18) implies
    ||A||=O_P(1).                                              (19)
It also gives a useful tail decomposition. With cutoff l_n=(log n)^2, define U with offdiagonals
    U_ij = [Y_ij 1_{|Y_ij|≤l_n}−E(Y_ij 1_{|Y_ij|≤l_n})]/√n
and zero diagonal, and put R=A−U. The offdiagonals of R above the diagonal are independent centered tail variables divided by √n. By uniform fourth integrability of Y, their unscaled second and fourth moments tend to zero uniformly. Thus all three terms on the right of (18) tend to zero uniformly for R's upper triangle, and
    ||R||=o_P(1),     ||U||=O_P(1).                            (20)
Uniform integrability, rather than a mere bound on changing fourth moments, is crucial here. It implies uniform norm smallness of the removed large entries without needing a quantitative tail decay.

### 5.1. All sparse-submatrix bounds

We claim
    max_{|I|≤S_*, |J|≤T_*} ||A_{I,J}||=o_P(1).                 (21)
For U first, its entries before 1/√n scaling are bounded by 2l_n for large n. For fixed support sets I,J and unit vectors x,y supported there, x^TU y is a sum over independent unordered pairs, with coefficients x_i y_j+x_j y_i whose squares sum to at most two (expand and apply (a+b)^2≤2a²+2b²). Thus Hoeffding's bound gives
    P(|x^TUy|>z)≤2 exp(−c n z²/l_n²),
uniformly over these deterministic vectors. This includes overlapping I,J, because each independent unordered edge is used just once with the indicated combined coefficient.

For each set choose a 1/4-net of its unit sphere of cardinality at most 9^{|I|} or 9^{|J|}. The standard bilinear-net inequality bounds the matrix norm by twice the maximum over net pairs; this follows by approximating both unit vectors and absorbing the sum of the two errors, each at most one-quarter of the norm. One can pad sets with extra indices to the deterministic sizes S_*,T_* (for large n both ≤n); every smaller submatrix is a compression of such a padded block. The number of padded support choices and net pairs is at most exp(C(S_*+T_*)log n). Taking z=C_3 l_n √{(S_*+T_*)log n/n} with sufficiently large absolute C_3, the union bound gives this simultaneous norm control with probability tending to one. Because S_*/n is a negative power of n and T_*/n decays faster than any inverse polylogarithm, z→0. Hence the left side for U is o_P(1). The contribution of R is bounded by its whole operator norm, o_P(1) by (20), proving (21).

### 5.2. All small-row Gram matrices

For U, the diagonal entries of U² are row sums of independent nonnegative squares, and their expectations are n^{-1}Σ_{j≠i} E[(unscaled U_ij)²]=1+o(1) uniformly, by (8) and the uniformly vanishing second-moment tails at l_n. Offdiagonal entries (U²)_ij are sums over k∉{i,j} of products U_ik U_kj. The terms for distinct k are independent (four distinct unordered edges for two different k) and each has mean zero. Each term before the 1/n scaling is bounded in absolute value by 4l_n². Hoeffding and union over n² coordinate pairs yield
    max_{i,j}|(U²)_ij−E(U²)_ij|
          =O_P(n^(−1/2) l_n² √log n).                           (22)
For every |I|≤S_* the norm of the centered principal block is at most |I| times this entrywise maximum, which tends to zero in probability because δ<1/2 and l_n is polylogarithmic. The expectation block is diagonal with entries 1+o(1). Therefore
    max_{|I|≤S_*} ||(U²)_{I,I}−I_{|I|}||=o_P(1).
By (19),(20), ||A²−U²||≤||R||(||A||+||U||)=o_P(1). Compression preserves the bound. Thus
    max_{|I|≤S_*} ||(A²)_{I,I}−I_{|I|}||=o_P(1).                (23)
In this formula I_{|I|} denotes the identity, despite using I for an index set.

### 5.3. The high-high adjacency block at the finer scale

The estimate (21) with I=J=S would give only o_P(1), not the o_P(1/a_n) needed for the internal high block. We prove the finer estimate by a high-row incidence bound. For any fixed unordered pair i,j, condition on its entry Y_ij. The remaining row sums in i and j are independent, since their unordered edge variables are disjoint. The shared scaled contribution has absolute value ≤2ε_n=o(1) by (8). By (9) at the threshold √{(2−δ) log n} shifted by this contribution, the conditional probability that both indices belong to S is at most
    n^(−2+δ+o(1))                                             (24)
uniformly over the actual value of the shared entry. This is the same Mills exponent comparison as in §4, with the offset o(1) contributing only n^{o(1)}. It holds even for the worst allowable shared entry, and it does not assume the high rows are independent of that entry.

Take κ=1/8. By the uniform fourth moment, P(|Y_ij|>n^κ)≤C n^(−4κ). Multiplying by the conditional bound (24) and summing over all unordered pairs, the expected number of pairs within S having |Y_ij|>n^κ is ≤C n^(δ−4κ+o(1))→0. Thus with probability tending to one no such pair occurs. On that event and (16),
    ||A_{S,S}|| ≤ |S| max_{i,j∈S}|A_ij|
                ≤ S_* n^(κ−1/2)=o(1/a_n),                      (25)
because δ+κ<1/2. The row-sum norm inequality justifies the first bound for the symmetric block. This is a separate fine estimate for the random selected set; applying a crude whole-matrix truncation norm at this step would not give the required rate.

Let C=S^c. Equation (23) on the event (16), together with
    A_{S,C} A_{C,S}=(A²)_{S,S}−A_{S,S}²,
and (25), proves
    ||A_{S,C} A_{C,S}−I_{|S|}||=o_P(1).                         (26)
All statements remain true with d replaced by −d and A by −A; we can take their intersection for the two-sided argument.

## 6. Schur complement, spectral correction and joint tail transfer

We give a uniform-in-threshold comparison, though fixed finite thresholds suffice. Put
    I_n=[√{(2−δ/2)log n}, 2√log n].
If λ∈I_n, every diagonal d_i for i∈C=S^c is less than √{(2−δ)log n}. Thus λ−d_i≥c_δ√log n for a fixed c_δ>0. On an event of probability tending to one, (19) gives ||A||≤o(√log n), for example by choosing an increasing deterministic bound smaller than c_δ√log n/2. Then
    λI_C−L_{C,C}=λI_C−D_C+A_{C,C}
is positive definite uniformly over λ∈I_n. Its inverse R_C(λ) has norm O(1/√log n) uniformly. The elementary resolvent identity now gives
    ||R_C(λ)−(λI_C−D_C)^(−1)||
       ≤ ||R_C(λ)|| ||A_{C,C}|| ||(λI_C−D_C)^(−1)||
       =O_P(1/log n)=o_P(1/a_n),                              (27)
uniformly in λ∈I_n. The last statement uses the tight bound ||A||=O_P(1), not a growing bound in the numerator.

The Schur quadratic correction is A_{S,C} R_C(λ) A_{C,S}. Its error when replacing R_C by the diagonal inverse in (27) is still o_P(1/a_n), since the other two norms are ≤||A||=O_P(1). On the good diagonal indices C\T, |d_i|≤(log n)^{1/4}; thus
    |(λ−d_i)^(−1)−λ^(−1)|
       = |d_i|/(λ |λ−d_i|)
       ≤ C_4 (log n)^(−3/4)=o(1/a_n)                          (28)
uniformly on I_n. The contribution of these indices to the Schur correction after subtracting λ^(−1) A_{S,C}A_{C,S} is bounded by this maximum times ||A||². For C∩T, both inverse diagonal terms are bounded by C_δ/√log n, and the submatrix A_{S,C∩T} has norm o_P(1) on (16),(17) by the simultaneous bound (21). Hence the exceptional contribution is also o_P(1/a_n), since it is bounded by C_δ ||A_{S,C∩T}||²/√log n. The fact that T is selected using row sums of the same A causes no independence issue because (21) holds for *all* sets of the requisite sizes.

Combining (26)–(28), we obtain the uniform effective-matrix statement
    M(λ):=D_S−A_{S,S}+A_{S,C}R_C(λ)A_{C,S}
       =D_S+λ^(−1) I_{|S|}+o_P(1/a_n)                        (29)
in operator norm, uniformly for λ∈I_n. In (29) use (25) for the separate high-high term, and λ^(−1)=O(1/a_n) times the o_P(1) Gram error (26). If S is empty, all block claims are interpreted vacuously and subsequent count sandwiches remain valid.

The inertia theorem for a block Hermitian matrix with invertible positive complementary block states that the number of negative eigenvalues of λI−L equals the number of negative eigenvalues of its Schur complement λI_S−M(λ). This follows directly from block Gaussian congruence; it is valid with multiplicities and possible zeros, which are simply not counted as negative. Therefore the number of eigenvalues of L *strictly larger* than λ equals the number of eigenvalues of M(λ) strictly larger than λ, on the event above.

Take λ_n(x)=B_n+x/a_n, with x in any fixed bounded set. By (1), λ_n(x)∈I_n for large n and
    λ_n(x)−λ_n(x)^(−1)
       = b'_n+(log c_n+x)/a_n+o(1/a_n)
       = u_n(x)+o(1/a_n),                                     (30)
uniformly on that set. Indeed λ_n/a_n→1 and a_n/λ_n→1 uniformly, so subtracting λ_n^(−1) cancels the 1/a_n correction to o(1/a_n). The spectral error in (29) multiplied by a_n tends to zero in probability. By Weyl and inertia, for any fixed ζ>0 with probability tending to one, simultaneously for a fixed finite list of thresholds x,
    # {i:d_i>u_n(x+ζ)}
         ≤ # {λ_j(L)>λ_n(x)}
         ≤ # {i:d_i>u_n(x−ζ)} .                               (31)
The counts on the right and left can range over all vertices, not merely S: C's diagonals lie strictly below all u_n(x−ζ) for large n by the fixed leading square-root gap. No endpoint simplicity is assumed. The strict threshold inequalities can be obtained, for example, by bounding the norm error with ζ/(3a_n) and the deterministic centering error likewise; then perturbing the diagonal thresholds by ζ/a_n gives strict margins. Equality at an actual eigenvalue threshold is harmless.

Apply the identical construction to −A,−D,−L, and intersect the two high-probability events. We have (31) jointly for both signs. By §4 the marked diagonal tail-count vectors converge to those of independent Poisson processes. For a fixed finite list of thresholds, the probability that any limiting process has an atom between x−ζ and x+ζ is at most the sum of their interval intensities; this tends to zero as ζ↓0. The corresponding finite-n disagreement probability is bounded via the known diagonal count law and the sandwich failure, and its limsup tends to zero with ζ. Thus (31) transfers joint convergence of all fixed spectral tail-count vectors to the independent limits, including intervals obtained by subtraction. This reasoning does not assert that independent high-row and resolvent events were used; all comparisons hold on one common probability-one-asymptotic event.

As in §4, interval-count convergence plus local tightness implies joint vague convergence by step-function approximations to continuous compactly supported test functions. Tail-count convergence controls the maximum and each fixed top order statistic (for the maximum, event of zero count above x; for kth, count ≤k−1), with tightness at large x and all finite thresholds. Restoring the original untruncated matrices via (7) and the same threshold sandwiches preserves these joint limits. This proves Theorem 1, including (2),(3). The choice of leading scale and correction in (30) is precisely the [CLO,H] centering for the known fixed iid case; the additional log c_n shift accounts for the genuinely nonidentical row variance profile.

## 7. Bayesian consequence

For the posterior model of [B27], the unscaled independent edge weights Y_e=s_n W_e have mean 1+λ_n and variance v_n=1+2λ_n, λ_n=t_n d/(n−1). Their standardized centered variables X_e=(Y_e−1−λ_n)/√v_n have unit variance and mean zero. As proved from the exact He Poisson–Gamma transform in [B27], for |h|<1,
    log E exp(h X_e) ≤ h²/[2(1−|h|)]                            (32)
uniformly in λ_n≥0. In particular h=±1/2 gives uniformly bounded exponential absolute moments, which imply the uniform fourth-integrability assumption (U). Each vertex row has n−1 standardized entries, so its v_i in the notation of §1 equals (n−1)/n, and η_i=−log n/n→0. The center B_n in (1) may therefore be replaced by b_n. This is a moving common atom subcase of the triangular theorem, not covered by simply applying a theorem with one fixed atom at all sizes.

On the orthogonal complement of the constant vector, the sampled unscaled Laplacian has exact decomposition
    s_n L(W)|H=(n+t_nγ_n)I_H+√(n v_n) L_X|H,
where L_X is the centered Laplacian using X_e/√n entries as in §1. Its smallest eigenvalue corresponds to λ_min(L_X|H). In the full centered Laplacian the constant vector always contributes eigenvalue zero. By Theorem 1 both extremes diverge in absolute value at order √log n with probability tending to one, so this trivial zero does not affect any fixed extreme eigenvalue or compact normalized extreme window. Taking the negative smallest centered eigenvalue and its limit (3) proves (4), and the same affine transformation proves the joint upper/lower posterior eigenvalue process assertion. This is exact for every deterministic time sequence, including t_n→0 and t_n/n→∞, for either prior convention when defined. No new claims about posterior means, pathwise-time coupling or nonhomogeneous true graph spectral shifts are made.

## 8. References and scope

[CLO] Andrew Campbell, Kyle Luh, Sean O’Rourke, *Universality for the extreme eigenvalues of Laplacian random matrices*, arXiv:2610.09076v1, October 6, 2026, https://arxiv.org/html/2610.09076v1 , actual §1.1 Theorems 1.4–1.6 (fixed common sub-Gaussian atom Gumbel/PPP, upper/lower marginal via sign flip), finite fourth moment conjecture immediately following Theorem 1.6, and Proposition 4.1 upper row-sum PPP already for subexponential atoms.

[H] Zixuan He, *Extreme eigenvalue universality for Wigner Laplacians with finite fourth moment*, WRS-P002010 v1, December 3, 2026, https://worldresearchstate.com/research/papers/WRS-P002010/v/1/ (actual pp.1–3 model fixed common atom, Theorem 2.1 upper PPP, exact Schur correction displayed on p.2; §§3–5 buffered removal matching, diagonal high-row PPP, Gram and conditional coupling estimates). This exact finite-fourth-moment answer to [CLO] is prior. We credit the high-row Schur correction and inertia framework as well; we do not claim first iid finite fourth moment, even if that subcase also follows here.

[La] Rafał Latała, *Some estimates of norms of random matrices*, Proceedings of the American Mathematical Society 133 (2005), 1273–1282, Theorem 2, independent centered arbitrary entries bound (18), classical. Other classical inputs are Hoeffding's inequality, independent-summand Berry–Esseen, the Gaussian normal-tail formula, and Hermitian Schur congruence/inertia. All probabilistic approximation steps invoking these inputs are specified above.

[B27] B. Stone, *Sharp observation scales and log-free gap variance for the complete-pair Bayesian graph Laplacian*, January 2, 2027, companion paper, immutable main https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Probability/AldousLi-He-BayesianGraphLaplace-CompletePotentialPairPrior-SharpObservationScales-LogFreeGapVariance-20270102/proof.md (proof blob 6b3deaefc60d7a4f8128600d10b1f3967b2337c8). It explicitly credits He WRS-P004067 for posterior normalization and matrix transforms and Ding–Jiang for first-order extreme-eigenvalue law. Only its exact elementary Poisson–Gamma transform and diffuse deterministic spectral shift are used here.

The mathematical contribution is the independent nonidentically distributed arrays/critical variance profile and joint upper–lower Poisson limit plus its moving Bayesian application, not resolution of the already answered fixed-atom conjecture. Current scope screening separately targeted nonidentical arrays, inhomogeneous variance profiles, joint two-sided edge laws and the critical row scale. Two independently designed normalized mathematical-statement rankings of the native AIRR catalogue (5,394 records) and WRS index (14,045 titles) on January 2, 2027, followed by direct current and Hexagon searches and actual source checks, found no exact equivalent of this nonidentical two-edge theorem. The exact nearest WRS result [H] is fully credited. This scoped search is not a claim of exhaustive priority or peer review. The mathematical proof was independently reconstructed by three other research readers (including the coordinating reader), with no remaining mathematical issue reported.