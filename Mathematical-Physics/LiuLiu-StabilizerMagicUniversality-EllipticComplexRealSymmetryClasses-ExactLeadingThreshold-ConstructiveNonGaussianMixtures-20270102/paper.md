# Universality of the stabilizer magic threshold for elliptic random mixed states

## Abstract
We determine the sharp leading magic typicality threshold for normalized random covariance matrices with independent identically distributed complex amplitudes, without assuming Haar invariance or Gaussian entries. The law of an entry z is centrally symmetric, has E|z|²=1 and a finite exponential-square moment. Its single symmetry parameter is τ=|Ez²|∈[0,1]. For d=2^n and ρ=ZZ*/Tr(ZZ*) from a d×k amplitude array, the threshold is
$$
 k_\tau(d)\sim
 \frac{(\sqrt{1+\tau^2}+\sqrt{1-\tau^2})^2}{4\ln2}\frac{d^2}{n^2}.
$$
Thus proper complex laws (τ=0) have the same threshold as Haar-induced states, while real laws have exactly half that leading threshold. The result includes discrete symmetric amplitudes, and all fixed intermediate elliptic symmetry classes. Our proof gives a positive stabilizer mixture above threshold and a matching gauge lower bound below it. It combines the geometry of real stabilizer states, a covariance whitening, and a truncated non-Gaussian exponential tilt with a mixed-third-moment estimate. We also obtain sharp Gaussian gauge and volume-radius asymptotics for the real stabilizer polytope. No general statement for nonsymmetric entries, heavy tails, triangular arrays with τ→1, or an exact finite-size critical window is claimed.

## 1. Main theorem

For positive integers n,k put d=2^n. Let z be a fixed complex-valued random variable such that
$$
 z\stackrel{d}=-z,\qquad \mathbb E|z|^2=1,\qquad
 \mathbb E e^{c|z|^2}<\infty\quad\text{for some }c>0.
                                                                    \tag{1}
$$
Let Z have independent entries of this law, and define W=ZZ*, T=Tr W, and ρ=W/T when T>0. On the event T=0 assign ρ=I/d; this event has probability tending to zero uniformly for k≥1 (as follows also from the concentration of T below). A phase rotation of the entire array does not change W, so we assume without loss that Ez²=τ∈[0,1] is nonnegative real. Write
$$
 v_R=1+\tau^2,\qquad v_I=1-\tau^2,\qquad b_*=\sqrt{\ln2},
 \qquad K_\tau(n)=\frac{d^2(\sqrt{v_R}+\sqrt{v_I})^2}{4b_*^2n^2}.
                                                                    \tag{2}
$$
The symbols v_R,v_I here are scalar variances, not stabilizer centered projector vectors.

**Theorem 1 (universal threshold).** For every fixed 0<η<1 and every sequence of positive integers k, as n→∞,
$$
 \begin{aligned}
  k\le(1-\eta)K_\tau(n)
     &\Longrightarrow \Pr(\rho\notin\operatorname{STAB}_n)\longrightarrow1,\\
  k\ge(1+\eta)K_\tau(n)
     &\Longrightarrow \Pr(\rho\in\operatorname{STAB}_n)\longrightarrow1.
 \end{aligned}                                                       \tag{3}
$$
Above the threshold a decomposition of ρ into one or two explicitly weighted stabilizer ensembles plus a residual in the known stabilizer inradius ball exists with probability tending to one, as specified in Section 7. This applies uniformly over each stated k-range for the fixed entry law. For τ=0 the constant is 1/ln2; for τ=1 it is 1/(2 ln2). Intermediate values depend continuously on τ and are strictly between the endpoints; the multiplying symmetry factor is equivalently (1+√(1−τ⁴))/2 relative to the proper complex constant.

Condition (1) includes, for example, proper complex Gaussian, real Gaussian, elliptic complex Gaussian, real Rademacher, uniform four-phase entries, and general centrally symmetric subgaussian entries including dependent real and imaginary components. The proper complex Haar-induced threshold was obtained in our preceding Gaussian geometry theorem [2], and a direct Wishart membership proof in [3]. The present theorem addresses a broader random-matrix ensemble and its real/complex symmetry dependence. It uses the inradius bound of Liu–Liu [1, Theorem 1], but no approximation of these matrices by Haar-induced or Gaussian states.

## 2. Complex and real stabilizer geometries

Let S_C denote all n-qubit stabilizer projectors, K_C=conv{s−I/d:s∈S_C}. Let S_R consist of the real stabilizer projectors and K_R their centered convex hull in the real symmetric traceless matrices. Use the Hilbert–Schmidt inner product, and for either family set v_s=s−I/d and r²=||v_s||₂²=1−1/d. For the ambient dimension m_J and frame coefficient a_J, J=C,R, we will use
$$
 m_C=d^2-1,\quad a_C=\frac1{d(d+1)},\qquad
 m_R=\frac{(d-1)(d+2)}2,\quad a_R=\frac2{d(d+2)}.
                                                                    \tag{4}
$$

### 2.1 Real stabilizers are the real projection of the full polytope

Label n-qubit Paulis modulo phase by the symplectic binary space F₂^{2n}, with label (x,z) and commutation form [u,v]. The quadratic form Q(x,z)=x·z has polar form [u,v]. In the computational basis, Hermitian Pauli label (x,z) is real symmetric if Q=0, and entrywise conjugate reverses its sign if Q=1 (odd number of Y factors). The form Q is hyperbolic, a sum of n coordinate-pair products.

A stabilizer projector s determined by Lagrangian L and consistent signs has its conjugate \bar s determined by the same L with sign ratio (−1)^{Q|L}. The restriction Q|L is linear, since the polar form vanishes on L. Hence s=\bar s exactly when L is totally singular (Q vanishes there). Otherwise the sign ratio is a nontrivial character, implying Tr(s\bar s)=0 by Pauli orthogonality. Put U=ker(Q|L), a totally singular subspace of dimension n−1. The average (s+\bar s)/2 retains in the signed Pauli expansion exactly the labels in U. The subspace U extends to a maximal totally singular Lagrangian L' of dimension n. The two sign extensions to L' that agree with the prescribed signs on U give real stabilizer projectors whose average has the identical expansion. Thus (s+\bar s)/2 is a mixture of two real stabilizer projectors.

For completeness, the extension assertion follows from elementary hyperbolic reduction. For a nonzero singular u, choose v with [u,v]=1 and replace v by v+Q(v)u, making v singular. Their span is a hyperbolic plane. Its perpendicular is again of hyperbolic type: the Gauss sum Σ_x (−1)^{Q(x)} is d in the original space, factorizes over the perpendicular direct sum, and is two on a hyperbolic plane, so the perpendicular has positive Gauss sum. Any nondegenerate even-dimensional binary quadratic space with positive Gauss sum can similarly split off a hyperbolic plane, by choosing a nonzero singular vector (it exists because the number of zeros is greater than half). Induction yields a hyperbolic basis. If a totally singular subspace contains u, adjusting its other basis vectors by u puts them in the perpendicular; induction there extends that subspace. This proves the needed assertion without a choice of signs.

Real projection is the orthogonal map s↦(s+\bar s)/2. Since every real stabilizer is fixed by it, the preceding argument proves
$$
 \operatorname{Re}(K_C)=K_R=K_C\cap\{\text{real symmetric matrices}\}.
                                                                    \tag{5}
$$
In particular Liu–Liu's c₀/d inradius bound for K_C ([1, Theorem 1]) yields the same bound for K_R in its own ambient subspace. The support function of K_C on any real symmetric matrix equals that of K_R.

### 2.2 Counts, overlaps and frame identities

For J=C,R, a stabilizer projector corresponds to a Lagrangian (arbitrary or totally singular, respectively) and one of d compatible sign systems. The exact counts are
$$
 N_C=d\prod_{i=1}^n(2^i+1),\qquad
 N_R=d\prod_{i=0}^{n-1}(2^i+1).
                                                                    \tag{6}
$$
The complex count is proved in [2]. For the real count, the number of nonzero singular vectors in a hyperbolic 2n-space equals (d−1)(d+2)/2: for x=0 all z give Q=0, and for x≠0 exactly d/2 choices do, then subtract zero. Double counting a singular Lagrangian and a nonzero vector in it, with the hyperbolic quotient after reduction by that vector, gives a multiplier (d+2)/2=2^{n-1}+1 at the nth step. This proves the second count. In both cases ln N_J=(ln2)n²/2+O(n).

Fix s in one family, and t uniform in the same family. Write p=Tr(st), c=p−1/d. The possible nonzero values are p=2^{-k}, 0≤k≤n, with exact probabilities
$$
 \Pr_C(p=2^{-k})=\frac{{n\brack k}_2\,2^{k(k+1)/2+k}}{N_C},\qquad
 \Pr_R(p=2^{-k})=\frac{{n\brack k}_2\,2^{k(k-1)/2+k}}{N_R}.    \tag{7}
$$
For either family choose the intersection W of the two Lagrangians with dimension n−k, giving {n\brack k}_2 choices. In W^\perp/W, a complementary Lagrangian is the graph of a symmetric k×k binary matrix, and for the real family it must have vanishing diagonal: in hyperbolic coordinates Q(x,z)=x·z, the graph is singular precisely when the quadratic x^t Mx vanishes identically. The real count is therefore 2^{k(k−1)/2}. On the intersection the sign systems must agree for a nonzero overlap, leaving 2^k possible extensions, as proved by the signed Pauli trace formula in [2]. This proves (7); the remaining mass is at p=0.

Using {n\brack k}_2≤C 2^{k(n-k)} and writing j=n−k, the probabilities in (7) are bounded by C2^{-j(j+3)/2} in the complex case and C2^{-j(j+1)/2} in the real case. Exactly as in [2], for both families and fixed q≥1 we obtain
$$
 \mathbb E|c|^q=O_q(d^{-q}),\qquad
 \Pr(|c|>d^{-\delta})\le
   \exp[-\tfrac12(\ln2)(1-\delta)^2 n^2+O(n)]                  \tag{8}
$$
for any fixed 0<δ<1. The bounds are uniform in the first projector.

Each family is a tight frame in its real ambient space:
$$
 \mathbb E_s v_s=0,\quad
 \mathbb E_s v_s\langle v_s,A\rangle=a_J A,\quad m_J a_J=r^2.
                                                                    \tag{9}
$$
For the complex family this is [2, Lemma 4]. For the real family, the normalized nonidentity real Hermitian Paulis are an orthonormal basis of real symmetric traceless matrices (their count is (d−1)(d+2)/2). Each nonzero singular label belongs to the proportion (d−1)/m_R=2/(d+2) of the singular Lagrangians, by the quotient count above. Uniform sign systems average the Pauli coefficients to zero and kill cross terms for distinct labels. This gives the real coefficient 2/[d(d+2)] and proves (9). In particular mean c=0 and E c²=a_Jr². Since E_s s=I/d, E_{s,t}p=1/d. Also for p'=Tr(s\bar t), E p'=1/d, since conjugation permutes either family.

### 2.3 Diagonal overlap control

Let D denote the orthogonal projection onto the real diagonal traceless subspace, and let q_{st}=〈D v_s,D v_t〉. Define q^+_{st}=Σ_i s_{ii}t_{ii}=q_{st}+1/d≥0. For a stabilizer s with underlying Lagrangian L, if its intersection with the computational Z Lagrangian has dimension j, the diagonal Pauli expansion gives
$$
 \|Dv_s\|_2^2=(2^j-1)/d.                                      \tag{10}
$$
The number of Lagrangians with this intersection is counted as in (7) but without the compatible-sign factor 2^k/d, as all sign systems are allowed. Consequently the intersection-dimension probability is bounded by C2^{-j(j+1)/2} in the complex family and C2^{-j(j-1)/2} in the real family. Thus
$$
 \mathbb E\|Dv_s\|_2^{2q}=O_q(d^{-q}),\quad
 \mathbb E|q_{st}|^q=O_q(d^{-q}),\quad
 \Pr(\|Dv_s\|_2^2>d^{-\delta})
 \le \exp[-\tfrac12(\ln2)(1-\delta)^2 n^2+O(n)].                \tag{11}
$$
The second assertion follows also from Cauchy–Schwarz and independent choices s,t. In particular E q^+_{st}=1/d by the frame mean. These exact rare-diagonal estimates will allow us to discard a superexponentially small proportion of stabilizers without altering leading constants.

## 3. Random matrix covariance and whitening

Put
$$
 H=\frac{W-(T/d)I}{\sqrt k},
$$
a random traceless Hermitian matrix. Write H_R=Re H, H_I=H−H_R, the orthogonal real symmetric and purely imaginary antisymmetric-entry components (both parts are Hermitian matrices). For a single entry define κ=E|z|⁴−2−τ². Independence, Ez=0 and Ez²=τ give the quadratic-form covariance identity, for Hermitian A,B,
$$
 \operatorname{Cov}(z_{\rm col}^*Az_{\rm col},z_{\rm col}^*Bz_{\rm col})
 =\operatorname{Tr}AB+\tau^2\operatorname{Tr}(AB^t)
       +\kappa\sum_i A_{ii}B_{ii}.                            \tag{12}
$$
Indeed in the four-coordinate expansion the two pairings of one z with one conjugate give the trace-product and Tr AB, while the z–z and conjugate–conjugate pairing gives τ²Tr(AB^t). On a repeated index the fourth moment replaces the sum 2+τ² by E|z|⁴. The trace-product cancels under centering. Terms with a singleton independent entry vanish.

On the real traceless Hermitian space the covariance of H is thus v_R I_R⊕v_I I_I+κD, with v_R,v_I as in (2). If τ<1 define
$$
 G_C=H_R/\sqrt{v_R}+H_I/\sqrt{v_I},\qquad G_R=H_R/\sqrt{v_R}.
                                                                    \tag{13}
$$
If τ=1, Im z=0 almost surely after the phase rotation, since E|z|²=Re Ez²; hence H=H_R, and define only G_R. These symbols G_J denote whitened random covariance fluctuations, not Gaussian vectors. In their respective ambient spaces their covariance operator is exactly
$$
 C_J=I+\kappa' D,\qquad \kappa'=\kappa/v_R.                     \tag{14}
$$
Indeed the transpose involution acts as +1 and −1 on the two components, and D acts in the real part. Their mean is zero, and
$$
 \mathbb E\|G_J\|_2^2=\operatorname{Tr}_{\mathcal H_J} C_J=m_J+O(d).
                                                                    \tag{15}
$$
The covariance is allowed to be singular on diagonal directions (e.g. fixed-modulus entries). None of our estimates requires a lower bound there.

For each family define X_s=〈G_J,v_s〉. Its covariance with X_t is
$$
 B_{st}=c_{st}+\kappa' q_{st},\qquad
 \sigma_s^2=B_{ss}=r^2+\kappa'\|Dv_s\|_2^2.                   \tag{16}
$$
These are exact for every k. In particular on the good stabilizers ||Dv_s||²≤d^{-δ}, their variances are uniformly 1+O(d^{-δ}+1/d).

## 4. Uniform non-Gaussian moment lemma

We prove the needed cumulant bound for the whitened linear forms. Each X_s is k^{-1/2}Σ_{\ell=1}^k ξ_{\ell,s}, where ξ_{\ell,s} is a centered quadratic form in one random column. The forms may be represented on independent real blocks of dimension two for τ<1, or dimension one when τ=1. We use fixed-law constants throughout; all can deteriorate as a law approaches the real endpoint.

For τ<1 write z_j=r_0 x_j+i s_0 y_j, r_0=√((1+τ)/2), s_0=√((1−τ)/2). Each real block χ_j=(x_j,y_j) has covariance I_2: real/imaginary parts have the displayed variances and are uncorrelated because Ez² is real. Blocks are independent, centered and symmetric under sign reversal, even if x_j,y_j are dependent inside a block. Each has a finite exponential-square moment. For τ=1 use independent real blocks χ_j=z_j of variance one.

For a fixed unit vector u with s=uu*, the complex rank-one quadratic form z^*sz=|〈u,z〉|² is the sum of squares of two real linear forms whose coefficient vectors, in the two-dimensional blocks, are
$$
 A_u=(r_0\Re u_j,\ s_0\Im u_j)_{j=1}^d,\quad
 B_u=(-r_0\Im u_j,\ s_0\Re u_j)_{j=1}^d.                      \tag{17}
$$
They have bounded total Euclidean norm, and their jth block norms are ≤|u_j|. Pairwise inner products of these real coefficient vectors for u,w are bounded in absolute value by |\langle u,w\rangle|+|\langle u,\bar w\rangle|: expanding real and imaginary parts in (17) gives linear combinations of the real or imaginary parts of these two complex inner products, with coefficients bounded by one. When τ=1 and u,w real the one-dimensional representation has the same bound.

The whitening transform of a centered rank-one projector in the complex ambient space is a fixed real linear combination of v_s and \bar v_s, because the real and imaginary components are respectively (v_s+\bar v_s)/2 and (v_s−\bar v_s)/2. In the real ambient space it is simply a fixed scalar multiple of v_s. Thus in either family the quadratic form ξ_s in the standardized blocks is χ^t M_s χ−Tr M_s for a real symmetric matrix M_s composed of a bounded linear combination of at most four rank-one outer products from (17) for u,\bar u, plus a block-diagonal correction of operator norm O(1/d) and bounded trace norm. (In fact the original test matrices are traceless and Tr M_s=0; the centered form is convenient.) For fixed law, uniformly in s,d,
$$
 \|M_s\|_\infty,\|M_s\|_2=O(1),\quad
 \|(M_s)_{ij}\|_2\le C|u_i||u_j|\ (i\ne j),\quad
 \|(M_s)_{ii}\|_2\le C(|u_i|^2+1/d).                           \tag{18}
$$
The norm on finite blocks can equivalently be operator or Hilbert–Schmidt norm, with absolute factors no larger than √2.

**Lemma 2 (mixed cumulant and analyticity).** For either family, one-column forms ξ_s,ξ_t are centered and have uniformly bounded exponential moments E exp(c₁(|ξ_s|+|ξ_t|))≤C₁ for fixed positive c₁,C₁. Their mixed third moments satisfy
$$
 |\mathbb E\xi_s^2\xi_t|+|\mathbb E\xi_s\xi_t^2|
 \le C\left(\sqrt p+\sqrt{p'}+\sqrt{q^+}+1/d\right)=:C M_{st},
                                                                    \tag{19}
$$
where p=Tr st, p'=Tr(s\bar t), q^+=Σ_i s_{ii}t_{ii}. Consequently with M_s(x)=E exp(xX_s) and β=bn, for k≥d and fixed b,
$$
 \begin{aligned}
 \ln M_s(x)&=x^2\sigma_s^2/2+O(|x|^3/\sqrt k)
                   &&(|x|\le C_2 n),\\
 \ln\frac{\mathbb E e^{\beta(X_s+X_t)}}{M_s(\beta)M_t(\beta)}
   &=\beta^2 B_{st}+\Delta_{st},\\
 |\Delta_{st}|&\le C\left(\frac{\beta^3}{\sqrt k}M_{st}
                          +\frac{\beta^4}{k}\right).
 \end{aligned}                                                       \tag{20}
$$
The constants are uniform in s,t,d,k for the fixed law.

Proof. First consider a real linear form of the standardized blocks with total squared coefficient norm bounded. Each symmetric scalar block projection Y satisfies E exp(cY²/||w||²)≤C by the exponential-square assumption. Expanding its exponential in even powers, E Y^{2j}≤C j! ||w||^{2j}/c^j, implies E exp(tY)≤exp(C' t²||w||²) for all real t: use (2j)!≥(j!)² and 1+C(e^x−1)≤e^{Cx} for C≥1. Multiplying across independent blocks gives a uniform subgaussian linear form, hence a uniform exponential moment of its square for sufficiently small positive parameter. The block-diagonal correction quadratic form is bounded in modulus by C d^{-1}Σ ||χ_i||², which has a uniform small exponential moment by Jensen. A fixed sum of such squares and correction, as in (17)–(18), has a uniform exponential moment by Hölder. This proves the exponential-moment assertion for a pair.

For the third moment, write each centered quadratic form ξ_s as D_s+O_s, where D_s=Σ_i(χ_i^t (M_s)_{ii}χ_i−Tr (M_s)_{ii}) and O_s=Σ_{i≠j}χ_i^t(M_s)_{ij}χ_j. Here D_s,O_s in this proof denote scalar random variables; their matrix counterparts are diagonal-block and off-diagonal-block parts of M_s. Expand E ξ_s² ξ_t. Terms with two D's and one O vanish under independent block sign reversals. Terms with three D's vanish unless the three block indices agree, by independence and centering. Using bounded sixth moments of a block and (18), their absolute total is bounded by
$$
 C\sum_i (|u_i|^2+1/d)^2 (|w_i|^2+1/d)
 \le C(q^++1/d).                                             \tag{21}
$$

For a term with one D and two O's, sign reversal implies that the two off-diagonal unordered edges coincide; the centered diagonal block must be at one of their endpoints. Cauchy–Schwarz or the bounded sixth moments then bound a D_t O_s² term by
$$
 C\sum_{i\ne j} (|w_i|^2+|w_j|^2+2/d)|u_i|^2|u_j|^2
 \le C(q^++1/d).
$$
A D_s O_s O_t term is bounded by
$$
 C\sum_{i\ne j} (|u_i|^2+|u_j|^2+2/d)|u_iw_i|\,|u_jw_j|
 \le C(\sqrt{q^+}+1/d),                                      \tag{22}
$$
using Σ_i |u_iw_i|≤1 and
Σ_i |u_i|² |u_iw_i|≤(Σ_i |u_i|⁴)^{1/2}(Σ_i |u_iw_i|²)^{1/2}≤√{q^+}.

For three O's, independent sign symmetry permits only triangles of three distinct block indices: each index must have even degree among three edges, with no loops. Each block then occurs exactly twice, and covariance I computes its moment. If \widetilde M_s denotes M_s with diagonal blocks set to zero, the resulting expectation of O_s²O_t is exactly 8 Tr(\widetilde M_s²\widetilde M_t). One can see the factor by taking an unordered triangle: there are two assignments of its two s edges, and each off-diagonal form contributes a factor two when unordered edges are used, for total 16 per chosen t edge. The trace sums the two orientations per chosen t edge, giving the factor eight. No higher block moments are used for this term.

To bound this trace, first expand Tr(M_s²M_t) into the fixed number of rank-one matrices and the block-diagonal correction. The trace of three rank-one outer products equals the product of their three scalar inner products. With two from s and one from t at least two are cross terms of size O(√p+√{p'}), by (17) and the corresponding conjugates. All other factors are bounded. Terms with one or more correction matrices have absolute trace O(1/d), because each has operator norm O(1/d), the rank-one parts have uniformly bounded trace norm, and the all-correction term is O(d/d³). Thus
$$
 |\operatorname{Tr}(M_s^2M_t)|\le C(p+p'+1/d).
$$
Deleting diagonal blocks changes this trace by terms with one or more diagonal factors. For example, Tr[(diag M_s)M_s M_t] is bounded by (22) plus (21), by summing block indices i,j separately for i≠j and i=j. Tr[M_s²(diag M_t)] is bounded by the preceding D_t O_s² bound plus (21). Terms with at least two diagonal-block factors in a triple trace force all three blocks to share the same index and are bounded by (21). Thus
$$
 |\operatorname{Tr}(\widetilde M_s^2\widetilde M_t)|
 \le C(p+p'+\sqrt{q^+}+1/d).
$$
Together these bounds give (19), also with s,t interchanged. They use central symmetry of the blocks, not independence of coordinates inside a block.

Finally the joint moment-generating function of (ξ_s,ξ_t) is analytic in a fixed complex polydisc about zero by the uniform exponential moments. On a smaller fixed polydisc it differs from one by ≤1/2 uniformly (bound the exponential difference by |uξ_s+vξ_t| times its exponential), so its analytic logarithm exists and has uniformly bounded Taylor coefficients by Cauchy's estimate. Its linear term vanishes; the quadratic coefficients are covariances and the cubic coefficients are the centered third moments. The terms of total degree at least four have remainder O((|u|+|v|)^4), with corresponding differentiated bounds on a smaller polydisc. Evaluating k times this logarithm at u,v of size O(n/√k) gives (20): in the mixed log difference, pure cubic terms cancel, mixed cubic terms are bounded by (19), and the fourth-order remainder is O(β⁴/k). The same reasoning gives the derivative estimates needed for exponential tilts below. ∎

Useful pair averages of the error coefficient are
$$
 \mathbb E M_{st}=O(d^{-1/2}),\qquad
 \mathbb E |c_{st}|M_{st}=O(d^{-3/2}).                          \tag{23}
$$
Indeed E p=E p'=E q^+=1/d, and Cauchy–Schwarz with E c²=O(d^-2) yields the weighted estimate for each square root. Further, (8), (11) and (16) yield
$$
 \mathbb E B_{st}^2=O(d^{-2}),\qquad
 \mathbb E |c_{st}|B_{st}^2=O(d^{-3}),                         \tag{24}
$$
the latter using Hölder on |c| |q|² with third moments. Finally (9), (14) give the exact frame cancellation
$$
 \mathbb E c_{st}B_{st}=a_J^2\operatorname{Tr}C_J,\qquad
 \mathbb E_s\sigma_s^2=a_J\operatorname{Tr}C_J,\qquad
 \mathbb E B_{st}=0.                                         \tag{25}
$$
For the first identity, average 〈v_s,v_t〉〈v_s,C_J v_t〉 first over t using (9), then over s. The second is the trace of (9) multiplied by C_J, and the third uses the mean-zero frame.

## 5. Truncated mixture for the whitened matrices

We prove the following uniform bound for each available whitened family.

**Lemma 3.** Fix b<b_* with b>0 and put β=bn. For k≥c_1 d²/n² with fixed c₁>0, there exist explicitly specified nonnegative weights f_s(X_s) such that
$$
 Z_J=\mathbb E_s f_s(X_s)\longrightarrow1\text{ in }L^2,
 \quad F_J=\mathbb E_s v_s f_s(X_s),\quad
 d\|F_J-\beta a_JG_J\|_2\longrightarrow0
 \quad\text{in probability}.                                  \tag{26}
$$
Convergence is uniform across this k-range for the fixed law. If Z_J>0, I/d+F_J/Z_J is a mixture of the respective stabilizer projectors.

Proof. Choose fixed δ,ε>0 with δ<1, ε<b/4 and
$$
 b^2/2+b\varepsilon<\tfrac12(\ln2)(1-\delta)^2.                \tag{27}
$$
Call s good if ||Dv_s||²≤d^{-δ}. On bad stabilizers set f_s=0, and on good stabilizers use
$$
 f_s(x)=e^{\beta x}M_s(\beta)^{-1}
           \mathbf 1_{\{x\le\beta\sigma_s^2+\varepsilon n\}}.  \tag{28}
$$
By (11), the bad fraction is exponentially small in n², and on good stabilizers σ_s²=1+O(d^{-δ}+1/d).

To bound tilted tails, apply the derivative form of the analytic log MGF argument in Lemma 2. Under the scalar tilt at β, the mean of X_s is βσ_s²+O(β²/√k) and its variance is bounded uniformly. Under the pair tilt e^{β(X_s+X_t)} normalized, the mean of X_s is β(σ_s²+B_{st})+O(β²/√k). In either tilt, the log MGF of the centered X_s is ≤C x² for |x|≤C'n: the Hessian of the one-column analytic logarithm is uniformly bounded on the relevant fixed polydisc, and the real parameters after normalization lie there for large n. More explicitly the total log MGF is k times the one-column logarithm at args of size O(n/√k); Taylor about the tilt, subtract the first derivative, and bound the second derivative by the uniform constant to give the claim. Chernoff at x proportional to n implies probability ≤2e^{-C_\gamma n²} for deviations beyond γn for each fixed γ>0. These bounds are uniform in good or bad, in s,t and k.

On good s the scalar cutoff is at least εn/2 above the tilted mean for large n. The single expectation is 1−O(e^{-Cn²}) and the truncated first moment satisfies
$$
 \mathbb E[X_s f_s(X_s)]=\beta\sigma_s^2+
                O(\beta^2/\sqrt k)+O(ne^{-Cn^2})               \tag{29}
$$
by the tail bound and bounded tilted variance. The omitted bad labels contribute superexponentially small errors to averages of the constant and βσ_s².

For pairs of good s,t with |c|≤d^{-δ}, we have |q_{st}|≤d^{-δ} by Cauchy–Schwarz of their diagonal parts, hence |B_{st}|=O(d^{-δ}). In the pair tilted law both cutoffs are at least εn/2 above the marginal means. Its untruncated weight expectation is R_{st}=exp(β² B_{st}+Δ_{st}) from (20). The omitted pair probability under the tilt is O(e^{-Cn²}) by a union of marginal tails. The cumulant errors in (20) tend uniformly to zero here (in fact for all pairs under our k-range), because M_{st}=O(1) and β³/√k=O(n⁴/d). Taylor expansion therefore gives
$$
 |\mathbb E[f_s(X_s)f_t(X_t)]-1-\beta^2 B_{st}|
 \le C\left(\beta^4 B_{st}^2+\frac{\beta^3}{\sqrt k}M_{st}
                   +\frac{\beta^4}{k}+e^{-Cn^2}\right).        \tag{30}
$$

For good labels, the high-pair bound uses a scalar Chernoff step. Set h_s=βσ_s²+εn and θ_s=h_s/σ_s²<2β for large n. On X_s≤h_s bound e^{(2β−θ_s)X_s} by e^{(2β−θ_s)h_s}. Then
$$
 \begin{aligned}
 \mathbb E f_s(X_s)^2
 &\le e^{(2\beta-\theta_s)h_s} M_s(\theta_s)/M_s(\beta)^2\\
 &\le \exp[(b^2/2+b\varepsilon+o(1))n^2].
 \end{aligned}                                                   \tag{31}
$$
The exact quadratic exponent from (20) is β²σ_s²/2+βεn−ε²n²/(2σ_s²). The scalar cubic remainder is O(n³/√k), and σ_s²=1+o(1) uniformly on good labels. On bad labels the weight is zero. Cauchy–Schwarz with (31) bounds every good pair. The union of the high |c| region and the bad-label events has probability at most exp[−(ln2)(1−δ)²n²/2+O(n)] by (8), (11). Condition (27) thus makes its contribution exponentially small in n², for either unweighted averages of the error or averages multiplied by |c|≤1. This includes the subtraction terms 1+β² B_{st}, which have at most polynomial size. No Gaussian approximation or independence between different X_s is used.

Average (30), plus the high-pair bounds. By (23)–(24), the unweighted error is at most
$$
 O(\beta^4/d^2+\beta^3/(\sqrt k\sqrt d)+\beta^4/k)+O(e^{-Cn^2})
 =o(1).
$$
Since E B=0, E Z_J²=1+o(1), and E Z_J→1 by the single expectation. This proves L² convergence. With weight |c|, use (23)–(24) again; the average error is bounded by
$$
 O(\beta^4/d^3+\beta^3/(\sqrt k\,d^{3/2})+\beta^4/(kd))
 =O(n^4/d^{5/2}+n^6/d^3).
                                                                    \tag{32}
$$
Consequently the exact signed moment of F_J is
$$
 \mathbb E\|F_J\|_2^2
 =\mathbb E_{s,t}c_{st}\mathbb E[f_s(X_s)f_t(X_t)]
 =\beta^2a_J^2\operatorname{Tr} C_J
                 +O(n^4/d^{5/2}+n^6/d^3),                     \tag{33}
$$
by (25). Moreover
$$
 \mathbb E\langle G_J,F_J\rangle
 =\mathbb E_s\mathbb E X_s f_s(X_s)
 =\beta a_J\operatorname{Tr}C_J+O(\beta^2/\sqrt k)+O(ne^{-Cn^2})
$$
by (29), (25) and the bad-label proportion. Using E||G_J||²=Tr C_J in the squared residual, the leading β²a_J² Tr C_J terms cancel exactly. The remaining error is
$$
 \mathbb E\|F_J-\beta a_JG_J\|_2^2=O(n^4/d^{5/2}+n^6/d^3),
                                                                    \tag{34}
$$
because the additional cross error is O(β³/(√k d²)), smaller than the displayed bound. Multiplying by d² gives o(1). Markov yields the second assertion of (26). ∎

## 6. Support lower and norm concentration for all k

Here we give the upper bound on the support of the whitened matrices for k≥d. Fix ζ>0. For good stabilizers the scalar log MGF (20) and variance 1+o(1) imply by Chernoff with x=(b_*+ζ)n that
$$
 \Pr(X_s>(b_*+\zeta)n)
 \le\exp[-\tfrac12(b_*+\zeta)^2 n^2+o(n^2)].
$$
The error O(n³/√k) is uniform over k≥d. Using the count ln N_J=(ln2)n²/2+O(n), a union bound over all good labels tends to zero exponentially in n². The bad fraction in (11) has exponent −(ln2)(1−δ)²n²/2; hence the number of bad stabilizers is at most
$$
 \exp[\tfrac12(\ln2)(2\delta-\delta^2)n^2+O(n)].
$$
Their variances are bounded by V=max(1,1+κ') because C_J=I+κ'D is positive and ||v_s||²≤1. This V≥1 is a fixed finite constant. Choose the good-set cutoff δ smaller if necessary so that (ln2)(2δ−δ²)<(b_*+ζ)²/V. Then Chernoff with x=(b_*+ζ)n/V gives for each bad s the bound exp[−(b_*+ζ)²n²/(2V)+o(n²)]. A union bound over the bad set also tends to zero exponentially. Consequently
$$
 h_{K_J}(G_J)\le(b_*+\zeta)n
 \quad\text{with probability tending to one, uniformly }k\ge d.
                                                                    \tag{35}
$$
This proof deals separately with possible atypically large diagonal variances; replacing all stabilizer variances by one without this step would not be valid.

For the required norms, write G_J=k^{-1/2}Σ U_{\ell,J}, independent centered real Hilbert-space vectors with covariance C_J, obtained by applying the fixed whitening and projection to each traceless column projector. As in [3], direct expansion and independent centering give
$$
 \operatorname{Var}(\|G_J\|_2^2)
 =k^{-1}\operatorname{Var}(\|U_{1,J}\|_2^2)
     +2(k-1)k^{-1}\operatorname{Tr}(C_J^2).                    \tag{36}
$$
Distinct mixed pairings have expectation zero by conditioning on a singleton centered independent vector, and E〈U_i,U_j〉²=Tr C_J² for i≠j. The fourth absolute norm moment is ≤C E||z_col||⁸=O(d⁴), since the whitening operator is fixed and the original column projector has norm ||z_col||². Also Tr C_J²=O(d²). Thus dividing variance by d⁴ gives O(1/k+1/d²), uniformly k≥d. In particular
$$
 \|G_C\|_2^2/d^2\to1,\qquad \|G_R\|_2^2/d^2\to1/2               \tag{37}
$$
in probability where applicable, by (15). For τ<1 the imaginary component G_I=H_I/√v_I has ||G_I||²/d²→1/2 as well (subtracting the orthogonal real component from G_C).

For the small-k case we work directly with H. Its unwhitened covariance operator from (12) is bounded uniformly and has trace d²+O(d) (for the real endpoint use the real symmetric subspace). For the independent one-column traceless projector U, ||U||²=(1−1/d)||z_col||⁴ exactly. Since S=||z_col||² is the sum of d iid squared moduli with mean one and finite fourth moment, Var(S)=O(d) and E(S−d)^4=O(d²) by expanding centered independent scalar sums. Writing S²−d²=2d(S−d)+(S−d)² gives Var(S²)=O(d³). Formula (36) for H now yields Var(||H||²)=O(d³/k+d²), and hence ||H||²/d²→1 uniformly for all k≥1.

We also need a support bound for H valid even at small k and discrete entry laws. The same uniform one-column exponential moment argument in Lemma 2 applies without whitening to all centered rank-one stabilizer test forms, giving log E e^{uξ_s}≤C u² for real |u|≤u₀ fixed. Therefore the sum normalized by √k has tail
$$
 \Pr(\langle H,v_s\rangle>t)\le
   \exp[-c\min(t^2,t\sqrt k)].
$$
This is the elementary Chernoff bound with x=min(t/(2C),u₀√k/2). With t=C'(n+n²/√k) and C' sufficiently large, the exponent dominates ln N_C, so union over all complex stabilizers yields
$$
 h_{K_C}(H)\le C'(n+n^2/\sqrt k)
 \quad\text{with probability tending to one, uniformly }k\ge1.
                                                                    \tag{38}
$$
Finally T is the sum of dk iid squared moduli with mean one and finite variance. Thus T/(dk)→1 in probability uniformly for all k≥1, including the asserted degeneracy event T=0.

## 7. Exact threshold and constructive decomposition

Write t=√k/T when T>0, so ρ−I/d=tH.

### 7.1 Upper side

Fix η>0 and choose b with b_*/√(1+η)<b<b_*. For τ<1 the exact identity
$$
 H=\sqrt{v_I}\,G_C+(\sqrt{v_R}-\sqrt{v_I})G_R                 \tag{39}
$$
holds by (13). Both coefficients are nonnegative. For τ=1 use only the second term, interpreted as √2 G_R. By Lemma 3, let F_J,Z_J be the corresponding explicit mixtures, and R_J=βa_JG_J−F_J. Uniformly for k≥(1+η)K_\tau(n), d||R_J||₂→0 in probability and Z_J→1. Define
$$
 L_C=\frac{t\sqrt{v_I}}{\beta a_C},\qquad
 L_R=\frac{t(\sqrt{v_R}-\sqrt{v_I})}{\beta a_R}
$$
with L_C=0 when τ=1. Since T/(dk)→1 and (4),
$$
 \lambda_C+\lambda_R:=L_C Z_C+L_R Z_R
 =(1+o_{\Pr}(1))\frac{d(\sqrt{v_R}+\sqrt{v_I})}{2bn\sqrt k}.
                                                                    \tag{40}
$$
Here if a coefficient is zero the corresponding mixture is omitted; the displayed asymptotic remains valid. By the k-range and choice of b, the last expression is bounded by a fixed constant strictly smaller than one with probability tending to one. On that event all nonzero mixture normalizers are positive, and let σ_J=I/d+F_J/Z_J, explicitly a mixture of the corresponding stabilizer projectors. Define E=L_C R_C+L_R R_R (omit missing terms). The coefficients L_J are bounded in probability by (40) and Z_J→1, hence d||E||₂→0 in probability. The exact decomposition from (39) is
$$
 \rho=\lambda_C\sigma_C+\lambda_R\sigma_R+
       (1-\lambda_C-\lambda_R)
       \left(I/d+\frac{E}{1-\lambda_C-\lambda_R}\right).
                                                                    \tag{41}
$$
The last normalized residual is in the c₀/d inradius ball with probability tending to one, by the fixed gap in (40) and d||E||₂→0. The ball belongs to the full stabilizer polytope [1]. This gives (3) on the upper side, with the explicit mixture claimed. If τ=0 then L_R=0; if τ=1 then L_C=0. The construction describes weights, not computational efficiency.

### 7.2 Lower side, k≥d

For τ<1 use the dual direction G_C. For nonzero H and every Y, the gauge/support inequality
$$
 \langle H,Y\rangle\le\|H\|_{K_C} h_{K_C}(Y)
$$
holds because H/||H||_{K_C}∈K_C. By (13) orthogonality,
$$
 \langle H,G_C\rangle=\sqrt{v_R}\|G_R\|_2^2+
                      \sqrt{v_I}\|G_I\|_2^2
 =(1+o_{\Pr}(1))\frac{d^2}2(\sqrt{v_R}+\sqrt{v_I})
$$
using (37). For τ=1 instead use Y=G_R and the equality h_{K_C}(G_R)=h_{K_R}(G_R) from (5); then 〈H,G_R〉=√2||G_R||² has the same displayed asymptotic with v_I=0. Thus in either case (35), T/(dk)→1 and homogeneity give with probability tending to one
$$
 \|\rho-I/d\|_{K_C}
 \ge(1-o_{\Pr}(1))
       \frac{d(\sqrt{v_R}+\sqrt{v_I})}{2(b_*+\zeta)n\sqrt k}.
                                                                    \tag{42}
$$
All estimates here are uniform for k≥d. For k≤(1−η)K_\tau(n), choose ζ>0 small enough that b_*/[(b_*+ζ)√(1−η)]>1. Formula (42) then gives gauge strictly greater than one with probability tending to one, so ρ is magical.

### 7.3 Lower side, k<d including discrete laws

No Haar-support argument is needed. The pointwise inequality ||H||₂²≤||H||_{K_C}h_{K_C}(H), the uniform small-k norm concentration after (37), and (38), give
$$
 \|\rho-I/d\|_{K_C}
 \ge c\,\frac{d}{n\sqrt k+n^2}
$$
with probability tending to one for fixed c>0. For k<d the right side diverges, since n√d+n²=o(d). This proves the lower side for all k, even for discrete amplitude arrays. Theorem 1 is complete.

## 8. Real stabilizer Gaussian geometry corollary

The real stabilizer geometry itself admits sharp constants. Let G_R^g be a *standard Gaussian* in the real symmetric traceless Hilbert–Schmidt space of dimension m_R (not the whitened random covariance G_R). Then
$$
 \mathbb E h_{K_R}(G_R^g)\sim b_*n,\qquad
 \mathbb E\|G_R^g\|_{K_R}\sim\frac{d^2}{2b_*n},
$$
$$
 \operatorname{vrad}(K_R)\sim\frac{\sqrt2\,b_*n}{d},\qquad
 \operatorname{vrad}(K_R^\circ)\sim\frac{d}{\sqrt2\,b_*n}.
                                                                    \tag{43}
$$
Indeed the exact Gaussian tilt proof in [2, Sections 3–5] uses only the following inputs: equal vertex norm r²=1−1/d, frame coefficient a with ma=r², bounded centered overlap third moment O(d^-3), high-overlap probability with leading exponent −(ln2)(1−δ)²n²/2, vertex count ln N=(ln2)n²/2+O(n), and inradius c₀/d. Equations (4)–(9) and (5) verify each unchanged for the real family (the new exact overlap count is (7)). Thus for every fixed b<b_* the truncated Gaussian linear-response residual is O(n⁴/d³), and the gauge upper bound is (1+o)/(bn a_R)∼d²/(2bn). The Gaussian maximum lower bound uses ||G_R^g||² of mean m_R∼d²/2 and the same union scale b_*n. Letting b increase to b_* gives the exact gauge constant. The radial Jensen lower and Urysohn upper volume bounds of [2] squeeze the primal and dual volume radii exactly using E||G_R^g||₂∼d/√2. This proves (43) without any new inradius claim or assumption of central symmetry.

## References and scope
[1] Z. Liu and Z.-W. Liu, On the geometry, typicality, and detectability of quantum magic, arXiv:2609.03944v3, 5 November 2026, https://arxiv.org/html/2609.03944v3 . Theorems 1–3, Haar-induced threshold and inradius.
[2] Companion sharp Gaussian gauge/volume radius and magic threshold proof, https://github.com/blakestone-x/math/blob/cc4c817e4bb851d3ce07da497f3b4a9b09bb7e03/Mathematical-Physics/LiuLiu-StabilizerPolytope-SharpGaussianGaugeVolumeRadius-MagicTypicalityExactLeadingThreshold-TruncatedExponentialTilt-20270102/paper.md .
[3] Companion direct complex-Wishart constructive threshold, January 2027. Immutable repository version https://github.com/blakestone-x/math/blob/e2cc47df550a4ad8b80b28cab802c57bcc40c67c/Mathematical-Physics/LiuLiu-StabilizerMagicTypicality-DirectWishartSharpThreshold-ConstructiveTruncatedStabilizerMixture-20270102/paper.md .
The present result treats centrally symmetric fixed entry laws satisfying (1), and establishes the full symmetry-parameter interpolation within that class. It does not infer arbitrary nonsymmetric, correlated-entry, heavy-tailed or n-dependent law universality. The exact inradius itself and the critical window k/K_\tau→1 remain open here.

### Independent verification record
Prior and discovery independently cold-reconstructed all 39,579 bytes of the mathematical core: real projection and singular Lagrangian extension, real overlap and frame counts, whitening covariance, real block cumulants and bounded analytic remainder, good/bad diagonal overlap controls, exact signed trace cancellation, constructive mixture interpolation and matching dual lower, uniform small-k discrete-law argument and real Gaussian radius. Both passed. Fresh direct 09:24 UTC WRS 14,045/AIRR 5,368 full topic screen and targeted current search found only the credited Liu–Liu Haar result, distinct stabilizer inradius improvements and odd-prime geometry; no real/elliptic/non-Gaussian induced threshold with this scope. Director's own complete main tree 1ca91b2d5b2958127dc53cf968b928c54bdd14bc broad stabilizer magic/typicality/polytope/elliptic screen found only our exact Gaussian parent. Two attached diagnostics independently enumerate real Lagrangians for n=1–4 (counts 2,6,30,270; 4,24,240,4320 real stabilizers), verify real overlap/frame and two real extensions of every nonsingular L's kernel, and use exact rational enumeration of 64 dependent two-dimensional symmetric-block configurations to verify the triangle factor eight, odd-edge cancellation and elliptic covariance at τ=7/25, κ=−1. Both passed. These finite diagnostics supplement, not replace, the general analytic proof.
Director independently cold-reconstructed the full final 41,346-byte integrated manuscript and confirmed the exact real projection, counts and frame, mixed block cumulant and covariance whitening, uniform good/bad diagonal support estimates, signed response cancellation, interpolation coefficients and matching lower witness, small-k discrete law argument, and real Gaussian corollary. All three cold reviews HARD; fixed-law scope is final. No further mathematical changes.
