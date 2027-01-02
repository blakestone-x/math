# The exact Wigner-positivity transition of Haar-induced states: Poisson window and compound-Poisson mana

## Abstract
For Haar-induced density matrices of odd system dimension d, we determine the sharp threshold for all discrete Wigner coordinates to be nonnegative, the limiting law in its critical window, and the resulting distribution of the extremely small mana there. More generally, the theorem applies to any orthogonal basis of d² Hermitian involutions with trace one. If k is the environment dimension, the positivity threshold is 4d ln d. In the window
$$
 k/d=4\ln d-\ln\ln d-\ln(8\pi)+2x+o(1),
$$
the number of negative phase-space coordinates converges to Poisson(e^{-x}), and the positivity probability tends to exp(−e^{-x}). The negative coordinate overshoots have an exponential marked Poisson limit. Thus the natural-log mana multiplied by dk/2 converges to a compound Poisson sum of independent mean-one exponentials and has limiting expectation e^{-x}. The proof controls fixed-order joint moderate deviations uniformly over distinct noncommuting phase-point operators by exact complex-Wishart determinant transforms and a fixed-dimensional Berry–Esseen theorem under exponential tilt. Combined with the separate odd-prime stabilizer threshold, it yields a broad regime of typical Wigner-positive nonstabilizer states. Prior average mana calculations do not determine these zero-negativity and marked-extreme laws.

## 1. Setting and main theorem

Let d→∞ through odd integers, and suppose \{A_u:u\in\mathcal U_d\} is a complete family of d² d×d Hermitian matrices satisfying
$$
 A_u^2=I,\qquad \operatorname{Tr}A_u=1,\qquad
 \operatorname{Tr}(A_u A_v)=d\,\mathbf1_{\{u=v\}}.              \tag{1}
$$
No assumption that different A_u commute is made. Trace-one orthogonal completeness implies Σ A_u=dI, by expansion of the identity in this basis. The physical example is the standard odd-dimensional discrete Wigner phase-point family (in particular the Gross Wigner function on n qudits of fixed odd-prime local dimension p, d=p^n).

Let Z be a d×k matrix of independent standard complex Gaussian entries (both real and imaginary variances 1/2), W=ZZ*, T=Tr W, and ρ=W/T. This is exactly the Haar-induced state from dimension d and environment k. Define the normalized Wigner/phase coordinates
$$
 w_\rho(u)=d^{-1}\operatorname{Tr}(A_u\rho),\quad
 N_d=\#\{u:w_\rho(u)<0\},\quad
 M_d=\ln\left(\sum_u |w_\rho(u)|\right).                       \tag{2}
$$
Their sum is one; in the physical Wigner setting M_d is the natural-log mana. All logarithms throughout are natural.

**Theorem 1.** For every fixed ε∈(0,1), uniformly over positive integer sequences k=k(d),
$$
 \begin{aligned}
 k\le(1-\varepsilon)4d\ln d&\Longrightarrow \Pr(N_d=0)\to0,\\
 k\ge(1+\varepsilon)4d\ln d&\Longrightarrow \Pr(N_d=0)\to1.
 \end{aligned}                                                   \tag{3}
$$

**Theorem 2 (critical window).** Suppose for a fixed x∈R,
$$
 k/d=4\ln d-\ln\ln d-\ln(8\pi)+2x+o(1).
                                                                    \tag{4}
$$
Put λ=e^{-x}. Then
$$
 N_d\xrightarrow{\mathcal D}\operatorname{Poisson}(\lambda),\qquad
 \Pr(N_d=0)\longrightarrow e^{-\lambda}.                        \tag{5}
$$
For each negative coordinate attach the mark E_u=−Tr(A_u W)/d>0. The finite point process of these positive marks converges to a Poisson random measure on (0,∞) of intensity λe^{-y}dy (in particular, finite interval counts and total count jointly converge). Hence
$$
 \frac{dk}{2}M_d\xrightarrow{\mathcal D}
     \sum_{j=1}^{\operatorname{Poisson}(\lambda)} E_j,\qquad
 \mathbb E\left[\frac{dk}{2}M_d\right]\longrightarrow\lambda,   \tag{6}
$$
where E_j in the limit are independent Exp(1) variables and the empty sum is zero. The Poisson count is independent of the limiting marks. These statements concern the exact width-d extreme transition and its vanishing mana, not the average mana in general entropy regimes.

White–Wilson [1, Sections III–IV] already computed average Wigner norm/mana of Haar-random pure and mixed states, including exact finite-dimensional one-component calculations. Their definition, phase-point spectrum and orthogonality are precisely our physical normalization. A statement about an average sum of absolute coordinates does not specify the probability all coordinates are positive, or their joint extreme-count law. Our arguments explicitly treat joint noncommuting phase-point extremes. The separate odd-prime stabilizer membership theorem [2] has threshold d²/(n² ln p); this is distinct from Wigner positivity.

### 1.1 Standard odd-dimensional Wigner frames

For clarity, (1) holds in the standard parity-Weyl convention. On an odd finite-dimensional computational basis indexed by an abelian group of odd order d, parity sends |x〉 to |−x〉 and has one fixed vector label, hence trace one and squares to I. Weyl translations D_u indexed by the phase space give A_u=D_u A_0 D_u*. Each A_u is a Hermitian involution. Since parity reverses Weyl translations, A_u A_v is a phase times D_{2(u−v)}. A nonidentity Weyl has zero trace, and multiplication by two is invertible on the odd phase space, yielding (1). This includes the standard cyclic odd-dimensional convention and tensor-p finite symplectic convention of [1] and Gross [3]. The mathematical theorem is stated for (1), not for an arbitrary altered quasiprobability representation.

## 2. Exact scalar and joint Wishart transforms

Let S_u=Tr(A_u W). Since T>0 almost surely, the sign of w_\rho(u) is the sign of S_u. Diagonalizing A_u, the trace-one involution spectrum contains (d+1)/2 plus ones and (d−1)/2 minus ones. For a complex standard Gaussian scalar the squared modulus is Exp(1). Thus
$$
 S_u\stackrel{\mathcal D}=
 \operatorname{Gamma}(k(d+1)/2,1)-\operatorname{Gamma}(k(d-1)/2,1),
                                                                    \tag{7}
$$
with independent gamma terms, in the shape,scale convention. In particular S_u has a continuous density for d>1 and k≥1. Equation (7) also yields E S_u=k and Var(S_u)=kd.

Introduce standardized centered forms
$$
 Y_u=\frac{S_u-k}{\sqrt{kd}},\qquad z=\sqrt{k/d}.
                                                                    \tag{8}
$$
Then S_u<0 iff Y_u<−z. By (1), for distinct u,v, Cov(Y_u,Y_v)=0 exactly: covariance of two centered complex Gaussian quadratic forms is the trace inner product of their matrices. We do not infer independence from this equality.

Fix a positive integer r (the number of distinct phase points in a joint comparison). For arbitrary distinct u_1,…,u_r write Y=(Y_{u_1},…,Y_{u_r}) and let λ∈R^r. Define
$$
 B(\lambda)=\frac{\sum_{i=1}^r\lambda_i A_{u_i}}{\sqrt{kd}},
 \qquad L(\lambda)=\ln\mathbb E e^{\lambda\cdot Y}.
$$
For ||B||∞<1 the complex Gaussian integral gives exactly
$$
 L(\lambda)=k\left[-\ln\det(I-B(\lambda))
                          -\operatorname{Tr} B(\lambda)\right].
                                                                    \tag{9}
$$
Indeed each column contributes det(I−B)^{-1}; its mean correction is Tr B, since Tr A_i=1. By orthogonality,
$$
 \operatorname{Tr}B^2=\|\lambda\|^2/k,\qquad
 \|B\|_\infty\le\sqrt r\|\lambda\|/\sqrt{kd}.
$$
The trace-log series therefore implies uniformly for fixed r and ||λ||≤C_r√ln d, with all k≥1 and d sufficiently large,
$$
 L(\lambda)=\frac{\|\lambda\|^2}{2}
                  +O_r(\|\lambda\|^3/\sqrt{kd}).              \tag{10}
$$
For each higher trace term use |Tr B^j|≤Tr B² ||B||∞^{j−2} and sum the geometric series. This also applies to imaginary λ=iθ with fixed real θ when proving a characteristic-function limit: B(iθ) is imaginary times a Hermitian matrix, and its Gaussian integral is the analytic determinant identity, continued from small real arguments or directly checked by diagonalization of Σ θ_iA_i.

### 2.1 Exponential tilting and uniform Gaussian comparison

Under the tilted probability law with density exp(λ·Y−L(λ)), the k columns of Z remain independent centered complex Gaussians with covariance Q=(I−B)^{-1}, by completing the Gaussian quadratic form. For λ in the range above, Q differs from I by O_r(||λ||/√{kd}) in operator norm, and both Q and its inverse are uniformly bounded. Let μ and C be the mean and covariance of Y under this law. Direct calculation gives
$$
 \mu_i=\sqrt{k/d}\operatorname{Tr}[(Q-I)A_{u_i}],\qquad
 C_{ij}=\frac1d\operatorname{Tr}(Q A_{u_i}Q A_{u_j}).
$$
Expanding Q=I+B+B²+… and using ||A_i||∞=1, trace orthogonality for the first term, and |Tr M|≤d||M||∞ for higher terms, we obtain
$$
 \mu=\lambda+O_r(\|\lambda\|^2/\sqrt{kd}),\qquad
 C=I_r+O_r(\|\lambda\|/\sqrt{kd}).                             \tag{11}
$$
Matrix norms here are equivalent in fixed dimension r. In particular C is uniformly positive definite in the large-d regime.

Under the tilt, Y−μ is the normalized sum k^{-1/2}Σ_{j=1}^k V_j of iid centered real r-vectors with covariance C, where
$$
 (V_j)_i=d^{-1/2}
  [g_j^*Q^{1/2}A_{u_i} Q^{1/2} g_j
       -\operatorname{Tr}(Q^{1/2}A_{u_i}Q^{1/2})]
$$
and g_j are independent standard complex Gaussian columns. Uniformly in all u_i, the third absolute moment E||V_j||³ is bounded by a constant depending only on r. Indeed each Hermitian matrix Q^{1/2} A_i Q^{1/2} has operator norm O(1) and squared Hilbert–Schmidt norm O(d). Its centered scalar Gaussian quadratic form diagonalizes into Σ b_l(E_l−1) with independent Exp(1) variables E_l. The fourth moment is 3(Σ b_l²)^2+6Σ b_l⁴=O(d²); the standardization by √d gives bounded fourth and thus third moment. Summing over fixed r coordinates proves the claim.

Bentkus's fixed-dimensional multivariate Berry–Esseen estimate for convex sets [4], applied after C^{-1/2} normalization, therefore shows that every tilted law of Y is within O_r(k^{-1/2}) of N(μ,C) in convex-set probability, uniformly in the specified phase-point tuple and tilt. We will use only axis-parallel boxes. By (11), comparing N(μ−λ,C) to N(0,I_r) in total variation incurs at most O_r((||λ||²+||λ||)/√{kd}); this follows, for example, from the exact Gaussian relative entropy expression and Pinsker because the eigenvalues of C tend to one. Thus
$$
 \sup_{\text{axis-parallel boxes }D}
 \left|\Pr_\lambda(Y-\lambda\in D)-\Pr(G_r\in D)\right|
 \le C_r\left(k^{-1/2}
        +\frac{\|\lambda\|^2+\|\lambda\|}{\sqrt{kd}}\right),
                                                                    \tag{12}
$$
where G_r has independent standard Gaussian coordinates. This uniform comparison is under the tilted law, not an approximation of the untilted joint far tails by an absolute-error CLT.

## 3. Uniform joint moderate lower tails

**Lemma 3.** Fix r≥1 and C>0. Let u_1,…,u_r be any distinct phase points. For k≥d/ln d and thresholds 0≤z_i≤C√ln d, uniformly in the tuple, k and thresholds,
$$
 \Pr(Y_{u_i}<-z_i,\ 1\le i\le r)
   =(1+o(1))\prod_{i=1}^r\Phi(-z_i).                          \tag{13}
$$
Here Φ is the N(0,1) distribution function. For the special common threshold z_i=√{k/d}, (13) also holds uniformly for 1≤k<d/ln d, where z_i→0.

Proof. In the first range choose λ=−(z_1,…,z_r), denote \mathbf z=(z_i), and put U=Y+\mathbf z=Y−λ. The exact tilt identity is
$$
 \begin{aligned}
 \Pr(Y_i<-z_i\ \forall i)
 &=e^{L(\lambda)-\sum_i z_i^2}
      \mathbb E_\lambda\left[
      \prod_i e^{z_i U_i}\mathbf1_{\{U_i<0\}}\right]\\
 &=\exp[-\tfrac12\sum_i z_i^2+o(1)]\,J_{\mathrm{tilt}}.
 \end{aligned}                                                   \tag{14}
$$
The second line uses (10) and ||λ||³/√{kd}=o(1) uniformly (here kd≥d²/ln d). We now estimate the weighted integral J_{\mathrm{tilt}} in relative, rather than merely absolute, error.

For z>0 and a real u,
$$
 e^{zu}\mathbf1_{\{u\le0\}}
     =\int_0^\infty z e^{-zt}\mathbf1_{\{-t\le u\le0\}}\,dt.
                                                                    \tag{15}
$$
For z=0 use directly the indicator of the negative halfline. The probability weights on t on the right integrate to one. Products of these expressions are mixtures of indicators of axis-parallel boxes, including half-infinite boxes for zero z_i. The strict and weak endpoint conventions agree here because every component has continuous distribution under the tilt (the underlying quadratic form has a continuous density; the same is true for the Gaussian comparison). Formula (12) consequently bounds the absolute difference between J_{\mathrm{tilt}} and the independent Gaussian integral by
$$
 O_r\left(k^{-1/2}+(\|\mathbf z\|^2+\|\mathbf z\|)/\sqrt{kd}\right).
$$
The independent integral is the product of
$$
 J(z)=\mathbb E[e^{zG_1}\mathbf1_{\{G_1\le0\}}]
      =e^{z^2/2}\Phi(-z)
      \ge c/(1+z),\quad z\ge0.                               \tag{16}
$$
The lower bound follows by integrating the normal density on [−1/(1+z),0], on which e^{zG_1}≥e^{-1}. Thus the product is ≥c_r(1+C√ln d)^{-r}. The preceding absolute error multiplied by (1+C√ln d)^r is o(1) for every fixed r, uniformly in k≥d/ln d. This proves the relative comparison. Substituting (16) into (14) cancels the prefactor and gives (13).

In the smaller range 1≤k<d/ln d the common threshold z=√{k/d} tends uniformly to zero. By (9)–(10) at purely imaginary fixed λ, the joint characteristic function of Y converges to exp(−||θ||²/2) for every fixed θ, uniformly in the tuples and k (since kd→∞). The joint Gaussian CLT therefore holds along every sequence of such tuples and k. This gives uniform convergence of the negative-orthant probability to 2^{-r}, even with the common threshold z→0, by the continuity of the limiting distribution. More explicitly, any contrary sequence would itself have the characteristic-function convergence and the same orthant limit, a contradiction. Since Φ(−z)^r→2^{-r}, the desired relative comparison holds here too. ∎

The lemma treats fixed-order dependence among arbitrary distinct phase points, including all possible noncommuting and algebraic configurations; no independence approximation is asserted for the entire d²-dimensional vector.

## 4. The two sides of the threshold

For the upper side of (3) a direct exact Chernoff bound is convenient because k might be arbitrarily large. From (7), for 0<t<1,
$$
 \Pr(S_u<0)\le\mathbb E e^{-tS_u}
  =(1+t)^{-k(d+1)/2}(1-t)^{-k(d-1)/2}.
$$
Choose t=1/d. The negative logarithm per column is
$$
 I_d=\tfrac12[(d+1)\ln(1+1/d)+(d-1)\ln(1-1/d)]
     =1/(2d)+O(d^{-3}).
$$
The expansion follows from d ln(1−d^-2)/2+ln((1+1/d)/(1−1/d))/2. Thus
$$
 \Pr(N_d>0)\le d^2 e^{-k I_d}\to0
 \quad\text{if }k\ge(1+\varepsilon)4d\ln d,
$$
using the positive asymptotic I_d∼1/(2d). This argument is uniform over all such k.

For k≤(1−ε)4d ln d put z=√{k/d}; then z≤2√ln d. Lemma 3 for r=1,2, including the small-k case, gives
$$
 \mathbb E N_d=d^2\Phi(-z)(1+o(1)),\qquad
 \mathbb E[N_d(N_d-1)]=d^2(d^2-1)\Phi(-z)^2(1+o(1)).
                                                                    \tag{17}
$$
The mean diverges, uniformly in the stipulated range: at its largest z the Gaussian Mills estimate yields d²Φ(−z)≥c d^{2ε}/(1+√ln d), and all smaller z have at least that tail probability. Equation (17) implies Var(N_d)/(E N_d)²→0. Chebyshev yields P(N_d=0)→0. This establishes Theorem 1 for all positive integer k in both ranges.

## 5. Exact Poisson critical window and overshoot marks

Assume (4); then z²=k/d and standard Gaussian tail asymptotics give
$$
 d^2\Phi(-z)\sim d^2\frac{e^{-z^2/2}}{z\sqrt{2\pi}}
   \longrightarrow e^{-x}=\lambda.                           \tag{18}
$$
Indeed z∼2√ln d and the −ln ln d−ln(8π) terms in z² are precisely those canceling the prefactor. All k here satisfy k≥d/ln d for large d. For every fixed integer r≥1,
$$
 \mathbb E[(N_d)_r]
 =(d^2)_r\Phi(-z)^r(1+o(1))\longrightarrow\lambda^r,
$$
where (n)_r=n(n−1)…(n−r+1), by summing Lemma 3 over ordered distinct phase-point tuples. This proves convergence to Poisson(λ), by the factorial-moment method (ordinary moments follow from the factorial ones and the Poisson law is moment-determinate, for example by its finite exponential moments). In particular the event of no negative coordinate has probability tending to exp(−λ), since these are integer-valued counts.

For a negative coordinate define its overshoot mark E_u=−S_u/d. In terms of (8), E_u=z(−Y_u−z). For fixed numbers y_i≥0 and distinct phase points,
$$
 \{E_{u_i}>y_i\text{ for all }i,\ S_{u_i}<0\}
 =\{Y_{u_i}<-z-y_i/z\text{ for all }i\}.
$$
At y_i=0 the sign condition is the same event. Lemma 3 allows unequal thresholds z_i=z+y_i/z. Since for each fixed y,
$$
 \frac{\Phi(-z-y/z)}{\Phi(-z)}\to e^{-y},
$$
by the Mills estimate, we obtain uniformly in distinct tuples
$$
 d^{2r}\Pr(E_{u_i}>y_i,\ S_{u_i}<0\ \forall i)
 \longrightarrow\lambda^r e^{-\sum_i y_i}.                   \tag{19}
$$

This establishes the claimed marked Poisson process as follows. For any fixed family of disjoint finite intervals (a_j,b_j]⊂(0,∞), possibly including a first interval with a_j=0, inclusion-exclusion using exceedances (19) gives joint probabilities for distinct labeled marks in the prescribed intervals. The corresponding mixed factorial moments of their counts therefore converge to the products of the values [λ(e^{-a_j}−e^{-b_j})] raised to their respective orders. This is the mixed factorial-moment characterization of independent Poisson interval counts; convergence follows from the ordinary joint moments and the moment-determinacy of the corresponding independent Poisson vector (or its finite neighborhood moment-generating function). Including an interval (M,∞) is also permitted directly by (19). Thus these finite count vectors converge to those of the Poisson random measure with intensity λe^{-y}dy.

To make explicit the total mark sum, put V_d=Σ_{u:S_u<0}E_u. The total negative count is tight by its Poisson limit. For each fixed M>0, Markov and (19) at r=1 show
$$
 \limsup_d\Pr(\text{some negative mark exceeds }M)\le\lambda e^{-M}.
$$
For marks in [0,M], approximate their sum by step functions on finitely many disjoint intervals. The resulting error is bounded by step mesh times N_d; this tends to zero in probability as the mesh decreases because N_d is tight, and the count vectors converge as just proved. Let M→∞ after the limits, using the displayed large-mark bound. We obtain
$$
 V_d\xrightarrow{\mathcal D}
       \sum_{j=1}^{\operatorname{Poisson}(\lambda)} E_j,       \tag{20}
$$
where the E_j are iid Exp(1). The characterization by independent interval counts is equivalent to drawing the Poisson total and then iid marks of density e^{-y} on y>0. This also proves the specified independence of limiting marks and count.

## 6. Moment control and the mana limit

The convergence of mark sums in (20) alone would not imply convergence of their expectations, so we provide direct tail bounds. Under (4), z∼2√ln d. Uniformly for any fixed r and all 0≤y_i≤ln d, the thresholds z+y_i/z remain O(√ln d), so Lemma 3 gives for large d
$$
 d^{2r}\Pr(E_{u_i}>y_i,\ S_{u_i}<0\ \forall i)
 \le C_r e^{-\sum_i y_i}.                                    \tag{21}
$$
Indeed d²Φ(−z) is bounded and for y≥0 the ratio Φ(−z−y/z)/Φ(−z) is at most e^{-y}. This elementary inequality follows by shifting the Gaussian tail integral: for t=y/z,
$$
 \Phi(-z-t)=\int_z^\infty\phi(v+t)\,dv
 \le e^{-zt}\int_z^\infty\phi(v)\,dv=e^{-y}\Phi(-z).
$$

For any nonnegative y_i, irrespective of their size, use the joint Chernoff bound with λ_i=−z in (9). On the mark event, λ·Y≥rz²+Σy_i. Markov and (10) give
$$
 d^{2r}\Pr(E_{u_i}>y_i,\ S_{u_i}<0\ \forall i)
 \le d^{2r}e^{L(-z\mathbf1)-rz^2-\sum_i y_i}
 \le C_r(\ln d)^{r/2}e^{-\sum_i y_i}.                          \tag{22}
$$
The final bound uses (4): \(d^{2r}e^{-rz²/2}=O_r((\ln d)^{r/2})\), and the cumulant remainder is o(1). If at least one y_i exceeds ln d, integrating (22) over that region has an exponentially small factor in ln d, even after any fixed polynomial-in-y weights. More explicitly for fixed nonnegative integer exponents j_i, the integral over max y_i>ln d of \(\prod_i(1+y_i)^{j_i} e^{-\sum_i y_i}\) is bounded by C_{r,j}(1+ln d)^{Σ j_i}d^{-1}, by factoring the exponential integrals and a union bound over the exceeding coordinate. This tends to zero even when multiplied by (ln d)^{r/2}.

Define E_u^+=max(−S_u/d,0), so V_d=Σ E_u^+. By the layer-cake formula,
$$
 \mathbb E V_d=d^2\int_0^\infty\Pr(E_u^+>y)\,dy
 \longrightarrow\lambda\int_0^\infty e^{-y}\,dy=\lambda,
                                                                    \tag{23}
$$
using pointwise (19), domination (21) on the growing window, and (22) beyond it. The same bounds for r=1 with weight 2y and for r=2 with no weights give
$$
 \mathbb E V_d^2
 =\sum_u \mathbb E(E_u^+)^2+
    \sum_{u\ne v}\mathbb E E_u^+E_v^+=O(1).                    \tag{24}
$$
In fact the limits of the two sums are 2λ and λ², respectively, although boundedness alone suffices below. Uniformity over distinct u,v in (19) permits summing all ordered pairs.

Because the Wigner coordinates sum to one, their absolute sum is one plus twice their total negative part. With S_u=Tr(A_u W) and T=Tr W, that total negative part is
$$
 B_d=\sum_u(-w_\rho(u))_+=V_d/T.
$$
Thus M_d=ln(1+2B_d). Since T/(dk)→1 in probability and V_d is tight by (20),
$$
 \frac{dk}{2}M_d = \frac{dk}{T}V_d+o_{\Pr}(1)
 \xrightarrow{\mathcal D}
    \sum_{j=1}^{\operatorname{Poisson}(\lambda)} E_j.
$$
The error follows from the scalar logarithm remainder, since V_d/T→0 and dk(V_d/T)^2→0 in probability. This gives the distributional statement (6).

For the expectation, T is independent of ρ: vectorizing Z as a complex standard Gaussian in C^{dk}, its Euclidean direction is independent of its norm and gives the Haar pure state producing ρ. Hence T is independent of B_d and is Gamma(dk,1), so
$$
 \mathbb E B_d=\mathbb E V_d/(dk),\qquad
 \mathbb E B_d^2=\mathbb E V_d^2/[dk(dk+1)].
$$
The elementary bound 0≤b−(1/2)\ln(1+2b)≤b² for b≥0, with (23)–(24), now gives
$$
 \mathbb E[(dk/2)M_d]
 =dk\,\mathbb E B_d+o(1)\longrightarrow\lambda.
$$
This completes Theorem 2. If mana is expressed in bits, divide the natural-log mana by ln 2; equivalently multiply the bit-valued mana by dk ln2/2 in (6).

## 7. Consequence for the Wigner-positive nonstabilizer regime

For the standard Gross phase-space frame of fixed odd-prime local p and n→∞, d=p^n, every stabilizer projector and mixture is Wigner-positive. The converse fails for mixed states, as known in the discrete Wigner resource theory [3,1]. Combining Theorem 1 with the exact odd-prime stabilizer threshold from the distinct geometric result [2], we find that for every fixed ε∈(0,1), whenever
$$
 (1+\varepsilon)4d\ln d\ \le k\ \le
 (1-\varepsilon)\frac{d^2}{n^2\ln p},
$$
the random induced state is Wigner-positive but nonstabilizer with probability tending to one. This interval has diverging ratio of its endpoints because p is fixed and d grows exponentially in n. At the Wigner critical window (4) the state remains nonstabilizer with probability tending to one, so the probability of a positive-Wigner nonstabilizer state tends to exp(−e^{-x}). This is a statement about these two resource sets and their typicality, not a new claim about a particular distillation or universal-computation protocol.

## References and scope

[1] Christopher David White and Justin H. Wilson, Mana in Haar-random states, arXiv:2011.13937v1, https://arxiv.org/abs/2011.13937 . Actual Sections II–IV give the phase-point orthogonality, ±1 spectrum, normalized Wigner function, and mean mana/one-component calculations for Haar-induced mixtures; the joint sign-extreme laws proved here are separate.
[2] Zurel–Davis–Liu–Liu, companion odd-prime multiqudit exact Gaussian gauge/volume radius and magic threshold, January 2027, immutable repository commit daf6836e229d28f5a90136993c4e0e85cda068bd, Mathematical-Physics/ZurelDavis-LiuLiu-OddPrimeMultiquditStabilizerPolytope-ExactGaussianVolumeAndMagicThreshold-SecondChaosCorrection-20270102/proof.md. The Wigner positivity proof in Sections 1–6 does not depend on that theorem; only the nonstabilizer consequence uses it.
[3] D. Gross, Hudson's theorem for finite-dimensional quantum systems, Journal of Mathematical Physics 47, 122107 (2006), https://arxiv.org/abs/quant-ph/0602001 . Standard odd-prime-power discrete Wigner formalism and stabilizer positivity.
[4] V. Bentkus, A Lyapunov-type bound in R^d, Theory of Probability and Its Applications 49 (2005), 311–323, https://doi.org/10.1137/S0040585X97981123 . Fixed-dimensional convex-set Berry–Esseen bound (after covariance normalization) of order k^-1/2 for iid vectors of bounded third absolute moment; original Russian DOI 10.4213/tvp230. Also V. Bentkus, On the dependence of the Berry–Esseen bound on dimension, J. Stat. Planning Inference 113 (2003), 385–402, https://doi.org/10.1016/S0378-3758(02)00094-0.

We make no claim for arbitrary even-dimensional Wigner representations, non-Haar amplitude ensembles in this manuscript, or joint control of a number of coordinates growing with d beyond the exact count/marked-extreme implications of fixed-order factorial moments. In particular the joint moderate lemma is fixed-order and its use of multivariate Berry–Esseen is under real exponential tilt with a relative-error reconstruction, not an independence assumption for phase-space values.

## Verification and priority receipt

Three independent cold mathematical reconstructions (director, prior-art reviewer, discovery reviewer) passed the complete 25,458-byte mathematical manuscript. The primary White–Wilson paper and Bentkus estimate were checked directly. Fresh 09:40 UTC January 2, 2027 WRS (14,045 records) and AIRR (5,369 records) full title/abstract broad Wigner positivity, negativity, mana, and random/induced aliases found no matching Haar threshold or joint critical extremes. Current direct searches found adjacent White–Wilson mean mana but no matching exact result. The director's broad current canonical repository check found no Wigner positivity/critical/Haar/WhiteWilson/Gross-Wigner alias. This is a scoped literature check, not a claim of exhaustive priority or external peer review.
