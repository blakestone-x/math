# Szász one-site heavy-tailed random walk: exact uniform local central limit with a nonconstant stationary density

Independently internally audited theorem; two audit receipts accompany this proof. Priority provisional; no external review.

## Source and precise interpretation

Domokos Szász, Random Walks and Lorentz Processes, Entropy 26(11), 908 (2024), DOI 10.3390/e26110908, §5.2 Definition 9, Theorem 7, Conjecture 2(1),(2), directly accessible https://www.mdpi.com/1099-4300/26/11/908 (HTML lines 375–411). Authors' arXiv:2501.01378v1 https://arxiv.org/html/2501.01378v1, §5.2 Definition 12, Theorem 11 and Conjecture 12, lines 265–299, is the same model. At nonzero sites the jump probability of each signed coordinate displacement of integer length m≥1 is C/m³, where C=1/(4ζ(3)); origin instead uses uniform nearest-neighbor q. The global Gaussian scaling sqrt(n log n) is known from Paulin–Szász, J Stat Phys 141 (2010), 1116–1130, arXiv:1009.3223. The conjecture requests the local version and recurrence, without explicitly specifying whether a nonconstant microscopic density factor is allowed. We establish the exact density factor and show the unchanged unweighted Gaussian local law fails at the origin. If the intended local law allows the invariant microscopic density, we establish it affirmatively. We do not infer any Lorentz-gas or extended-perturbation conclusion.

Recurrence of this specific chain also follows just from recurrence of the homogeneous walk and unchanged excursions before hitting the origin. A broad recurrence result is already published by Tamer Oraby and András Telcs, Recurrence of locally perturbed random walks with long jumps, Electron Commun Probab 31 (2026), 1–7, DOI 10.1214/26-ECP754; their institutional repository https://scholarworks.utrgv.edu/mss_fac/792/ (dated Jan 27, 2026) directly states preservation of recurrence under bounded-region perturbations for their setting. Credit this prior, not a new solution of recurrence. The 2010 Paulin–Szász result gives functional weak convergence, not the local pointwise density theorem. Classical rank-one Duhamel identities, Wiener inversion and inverse polynomial decay are explicitly prior mechanisms (cf. S. Jaffard, Propriétés des matrices « bien localisées » près de leur diagonale et quelques applications, Ann Inst H Poincaré Anal Non Linéaire 7 (1990), 461–476, https://www.numdam.org/item/AIHPC_1990__7_5_461_0/). We give the needed elementary weighted convolution inversion. Exact repository source-ID query 2501.01378 returned zero during screening. Conventional source/prior searches did not identify this exact stationary-profile LLT, but indexed and specialist coverage is not a priority certification.

## Theorem

Let p(±m e_i)=C/m³ as above, all other probabilities zero. Let q be any finitely supported probability on Z² other than δ0; no centering or symmetry is required. Let P be homogeneous convolution with p and Q its single-row modification at 0 to jump law q. Write b_n=√(n log n) for n≥2 and g(v)=(2πC)^−1 exp(−|v|²/(2C)).

For k in [−π,π]² put φ(k)=Σ_z p(z)e^{ik·z}, ψ(k)=Σ_z q(z)e^{ik·z}, d=1−φ. All integrals below use probability Haar measure dk/(2π)² on this Fourier torus. Define
I=∫(1−ψ(k))/d(k) dk/(2π)²,
h(y)=∫ e^{−ik·y}(ψ(k)−φ(k))/d(k) dk/(2π)²,
π(y)=1+h(y)/I.

Then I is real and strictly positive, π(0)=1/I, 0<π(y)<∞, and π(y)→1 as |y|→∞. The measure π is invariant for Q. Uniformly over every initial and terminal lattice site,
sup_{x,y∈Z²}|b_n² Q^n(x,y)−π(y)g((y−x)/b_n)|→0.
For the source's particular nearest-neighbor q, 0<I<1, so at origin b_n² Q^n(0,0)→g(0)/I>g(0). Ordinary unweighted LLT fails, even with initial and terminal site fixed.

## 1. Homogeneous comparison and Fourier bounds

The exact characteristic function is φ(k)=2C Σ_{i=1}² Σ_{m≥1}cos(mk_i)/m³. For |t| small, Σ_m(1−cos(mt))/m³=(t²/2)log(1/|t|)+O(t²): split at floor(1/|t|), Taylor remainder O(t⁴ Σ_{m≤1/|t|}m)=O(t²), and bound tail by O(t²). Consequently
d(k)=C|k|² log(1/|k|)+O(|k|²)
uniformly in angle, since Σ k_i² log(|k|/|k_i|)=O(|k|²). Thus n d(v/b_n)→C|v|²/2 for fixed v.

Strict aperiodicity: |φ|=1 forces all increment phases to coincide; ±e_i and +2e_i force the common phase to be 1 and k_i=0 mod 2π. For any fixed small δ>0, |φ|≤ρ<1 off |k|<δ. Near 0, φ>0 and d≥c |k|² log(1/|k|). Change variables v=b_n k; for |v|≤b_n^{1/2}, n d(v/b_n)≥c'|v|². For b_n^{1/2}<|v|≤δb_n, monotonicity of r²log(1/r) on [0,δ] bounds n d≥c n b_n^−1 log b_n, so the area O(b_n²) is harmless against exponential decay. On the remainder of the torus use ρ^n. Dominated convergence in Fourier inversion now gives the uniform homogeneous LLT
sup_y |b_n² p_n(y)−g(y/b_n)|→0,
where p_n=p^{*n}, p_0=δ0. In particular sup_y p_l(y)≤K/[(1+l)log(2+l)] for all l and Σ_{l≤n}sup_y p_l(y)=O(loglog(3+n)). Divergence of Σ_n p_n(0) gives recurrence of P by the return renewal identity. Q is irreducible: nearest-neighbor steps from nonzero sites connect the complement of the origin and permit entering it, while q has a positive exit jump. It is aperiodic because at a sufficiently distant site there are positive loops of lengths 2 and 3 (e1,−e1 and e1,e1,−2e1), avoiding the origin; periods of an irreducible chain agree at every site. Its recurrence follows by excursions as above.

## 2. Perturbation convolution

Set H_l=(q−p)*p_l, l≥0. Its characteristic function is (ψ−φ)φ^l. Since q has finite support, |ψ−φ|≤K(|k|+d(k))≤K'√d near zero; for centered q even |ψ−φ|≤K d. For l≥1, √d |φ|^l≤K l^−1/2 exp(−l d/2) near zero, and the analogous bound with l^−1 in the centered case. The integral of exp(−l d/2) over the local ball is O(1/[(1+l)log(2+l)]), by the same split used above. Off the ball use exponential decay. It follows that ||H_l||∞≤K(1+l)^−3/2 (and exponent 2 for centered q). In particular the series Σ H_l converges uniformly. Moreover its identification with h is justified by absolute Fourier domination: Σ_l |ψ−φ||φ|^l=|ψ−φ|/(1−|φ|), bounded off the ball and at most K/√d near zero, hence integrable in two dimensions. The same bound shows the integral for h is finite; the Riemann–Lebesgue theorem gives h(y)→0. I is real by conjugate symmetry, finite by the same local estimate, and strictly positive because Re(1−ψ)≥0 and is positive on a nonempty open set (q≠δ0). Also h(0)=1−I.

Duhamel's identity obtained by telescoping Q^n−P^n gives
Q^n(x,y)=p_n(y−x)+Σ_{l=0}^{n−1}Q^{n−1−l}(x,0)H_l(y).
This depends only on the modified row; no approximation of excursions is made.

## 3. Inverting the scalar renewal perturbation

Put a_0=1 and a_j=−H_{j−1}(0) for j≥1, and D(z)=Σ_{j≥0}a_j z^j. Then a is absolutely summable, with weighted supremum sup_j (1+j)^{3/2}|a_j| finite. Let U,U_Q be ordinary origin-return generating functions for P,Q. Duhamel at x=y=0 gives D(z)U_Q(z)=U(z) for |z|<1. Write F,F_Q for first positive return generating functions. By renewal U=1/(1−F), U_Q=1/(1−F_Q), so
D=(1−F_Q)/(1−F)
throughout the open disk. The ratio is nonzero there because |F|,|F_Q|<1. On the unit circle away from 1 both first-return series converge absolutely and neither equals 1: equality would require all supported return times to have the same phase 1, contrary to period 1. Taking radial limits thus gives D≠0 there. At z=1, D(1)=1−h(0)=I>0. Therefore D has no zeros on the closed disk. By ordinary Wiener's lemma its reciprocal on the circle has absolutely summable Fourier coefficients c_j, vanishing for negative j by analyticity and continuity up to the circle. Their sum is 1/I.

For completeness these inverse coefficients satisfy |c_j|≤K(1+j)^−3/2. Here is a direct weighted convolution argument. Set s=3/2 and ||v||_w=sup_j (1+j)^s|v_j| for causal sequences. Splitting convolution at j=n/2 gives
||v*w||_w≤2^s(||v||_w||w||_1+||v||_1||w||_w).
Truncate c to a polynomial c^M, so r=δ−a*c^M has ||r||_1<2^−s; also ||r||_w finite, since a and c^M have finite weighted norm. Inductively ||r^{*k}||_w≤k(2^s)^{k−1}||r||_1^{k−1}||r||_w, for k≥1, using the convolution inequality and ||r^{*k}||_1≤||r||_1^k. Thus Σ_k r^{*k} converges both absolutely summably and in weighted supremum, and c=c^M*Σ_{k≥0}r^{*k}. This proves the claimed decay. (The same argument gives exponent 2 when q is centered.)

## 4. Uniform LLT, first target zero then all targets

Duhamel with y=0, inverted by c, gives Q^n(x,0)=Σ_{j=0}^n c_j p_{n−j}(−x). For fixed j, uniform homogeneous LLT and b_{n−j}/b_n→1 imply
sup_x|b_n² p_{n−j}(−x)−g(x/b_n)|→0.
The Gaussian here is even and its dilates converge uniformly when the dilation tends to 1. For j≤n/2, b_n² p_{n−j} is uniformly bounded. Absolute summability allows passage to the limit in the convolution over this range (truncate at fixed J and then let J→∞). For j>n/2, the absolute tail is at most K n^−3/2 Σ_{l≤n/2}sup_x p_l(x)=O(n^−3/2 loglog n)=o(b_n^−2). Therefore
sup_x|b_n² Q^n(x,0)−I^−1 g(x/b_n)|→0.
It follows also that sup_x Q^n(x,0)≤K'/[(1+n)log(2+n)] for all n.

Apply the same convolution argument to the original Duhamel expansion, now uniformly over x,y. For every fixed l, b_n² Q^{n−1−l}(x,0)→I^−1 g(x/b_n) uniformly in x. The range l≤n/2 is dominated by a constant times summable ||H_l||∞. The remaining terms have total absolute size bounded by K n^−3/2 loglog n before multiplication by b_n². Hence uniformly,
b_n² Q^n(x,y)=g((y−x)/b_n)+I^−1 h(y)g(x/b_n)+o(1).
Since h is bounded and tends to zero at infinity, h(y)(g(x/b_n)−g((y−x)/b_n))→0 uniformly over x,y: split |y|≤M (uniform continuity and evenness of g) and its complement (small h and bounded g), then send M→∞. This proves the full result.

Nonnegativity of π follows by taking x=0 and each fixed y in the LLT; π(0)=1/I>0. Since Σ H_l converges uniformly and P contracts the supremum norm, telescoping gives (I−P)h=q−p, using symmetry of p for the action on densities. Here I in (I−P) denotes the identity operator, not the scalar integral. Therefore the incoming density under Q is
(p*π)(y)+π(0)(q(y)−p(y))=π(y).
It follows by irreducibility that π(y)>0 everywhere (iterate invariance and use the strictly positive path probability from 0 to y; all sums nonnegative). Boundedness and limit 1 were already shown.

## 5. Source nearest-neighbor q gives a strict mismatch

Define a(z)=∫(1−cos(k·z))/d(k) dk/(2π)², finite for every fixed z. For symmetric nearest-neighbor q, symmetry under signed coordinate permutations gives I=a(e1). By Tonelli and the definition of φ,
Σ_z p(z)a(z)=1.
We prove a(me1)>a(e1) for every integer m≥2. Consider the continuous-time homogeneous walk generated by P−Id, whose coordinate processes are independent because its generator splits into the two axis generators. The coordinate generator can be uniformized at rate 1 with mark law K(0)=1/2, K(±m)=C/m³. This is a probability since 2C ζ(3)=1/2. K is symmetric unimodal on Z (nonincreasing for x≥0). Convolution preserves this property: decompose symmetric decreasing sequences into nonnegative mixtures of uniform measures on centered integer intervals, and observe directly that convolving two centered uniform interval laws gives symmetric decreasing overlap lengths. Consequently the Poisson mixture of the convolutions is also symmetric unimodal. Denote its time-t probability by u_t. For m≥2, u_t(1)≥u_t(m) all t, and strict for sufficiently small positive t since u_t(1)−u_t(m)=t C(1−m^−3)+O(t²). The two-dimensional probabilities at e1 and me1 are respectively u_t(1)u_t(0) and u_t(m)u_t(0); u_t(0)≥e^−t>0.

By Fourier inversion and ∫_0∞e^−td dt=1/d, the difference of the potential kernels equals the integral over t≥0 of this nonnegative difference of continuous-time probabilities. Exchange of integrals is justified by |cos(k1)−cos(mk1)|/d integrable (numerator O_m(|k|²) locally). Its strict positivity for a time interval proves the claim. The p-weighted average of a(z) equals 1 and is strictly larger than a(e1), since the jump law charges every m≥2, so I<1. We already proved I>0. This establishes the strict corrected local density and failure of the naive homogeneous local theorem at the exceptional site.

No result is claimed for arbitrary multiple-site perturbations, for strong perturbations from §6, or for actual deterministic Lorentz trajectories. Independent audit should focus on exact Fourier constants, boundary of the Wiener inverse, uniformity over all x,y, and whether the primary source's phrasing permits the stationary-profile version. 
