# Exact finite Laguerre–Wishart singular spectrum and Airy relaxation cutoff of coalesced Gaussian lifts

Internally audited companion, checked independently by two mathematical/source reviewers. Not an independent named conjecture count, not a new Airy kernel theorem, and not a sampler speed claim.

## Source and scope
Eberle–Lörler, https://arxiv.org/abs/2402.05041, v3 p.15 Remark 12(ii), contrasts asymptotic relaxation with the non-asymptotic relaxation time of second-order lifts. Their non-asymptotic obstruction is not contradicted. Companion to the rank-one Gaussian strong lift, optimal cotangent rate, all feasible dimension attainment, and serial Gaussian generalized Langevin constructions in this program. The following deterministic identity is for the coalesced rank-one accretive Cayley matrices, including the extremizers of the sharp rate theorem and the serial examples, not every nonnormal OU matrix.

Classical prior: the realization of a translation semigroup by a Laguerre basis and unilateral shift cogenerator is known (P. A. Fuhrmann, Linear Systems and Operators in Hilbert Space, McGraw-Hill 1981, Thm 10-14 and Cor 10-15; see also Abadias–Miana, J Approx Theory 213 (2017), §5.1, https://zaguan.unizar.es/record/109564/files/texto_completo.pdf). The Laguerre unitary ensemble (LUE) projection kernel and gap determinant are classical. For the soft-edge scaling and much stronger random matrix expansions, see Bornemann, https://arxiv.org/abs/2403.07628, and https://arxiv.org/html/2506.18673v2 §2 and Appendix A, especially the explicit fixed-alpha Forrester attribution in footnote 8 and the wavefunction kernel expansion in the proof of Theorem 2.1. Also Forrester, Log-Gases and Random Matrices (2010), §§7.1–7.2, 9.1, 19.1. No claim of rediscovering these results as new. The distinctive connection here is identification of the *entire finite singular spectrum* of the extremal deterministic OU propagator with the LUE tail projection, and its exact nonasymptotic and Airy-window relaxation consequences. Prior searches on the Laguerre translation, finite Toeplitz singular-value, Cayley semigroup norm and OU relaxation combinations produced the classical mechanisms, but no exact prior combining them for these lifts. Current repo query “Eberle Laguerre Airy” returned zero. Priority remains provisional.

## Theorem
Let S be the lower shift on R^n, S e_j=e_{j+1} for j=0,…,n−2 and S e_{n−1}=0. Set C=(S−I)(I+S)^{-1}. For tau≥0 put M_n(tau)=exp(tau C). Write the squared singular values in decreasing order as d_{j,n}(tau), j=1,…,n. Let L_j denote the ordinary (alpha=0) Laguerre polynomial with L_j(0)=1, normalized by int_0^infty e^{-u} L_i(u)L_j(u)du=delta_ij. Let K_n(u,v)=e^{-(u+v)/2} sum_{j=0}^{n−1}L_j(u)L_j(v), the projection kernel of the square complex Wishart ensemble, and let K_{n,b} be its tail compression on L²(b,infty). Then:

(1) The entire nonzero eigenvalue list of K_{n,2tau} equals d_{j,n}(tau). At tau>0 all n are strictly between zero and one. At tau=0 all equal one.

(2) For any complex z,
det(I_n−z M_n(tau)M_n(tau)^T)=E[(1−z)^{N_{>2tau}}].
Here N is the eigenvalue counting measure of XX* for n×n iid standard complex Gaussian X with E|X_ij|²=1. In particular at z=1 the determinant is P(lambda_max(XX*)≤2tau).

(3) Write K_Ai,q for the positive Airy kernel on L²(q,infty), K_Ai(x,y)=int_0^infty Ai(x+r)Ai(y+r)dr. If 2tau_n=4n+2^{4/3} q_n n^{1/3}, q_n→q finite, then the full squared singular value list, padded with zeros, converges in ell¹ to the decreasing eigenvalue list of K_Ai,q. In particular
||M_n(tau_n)||→sqrt(lambda(q)), lambda(q)=||K_Ai,q||.
This is a deterministic spectral limit of the OU propagator, not merely a determinant or Tracy–Widom convergence.

(4) lambda(q) is continuous strictly decreasing with 0<lambda(q)<1, limits one at −infty and zero at +infty. Thus for every 0<epsilon<1 there is unique q_epsilon with lambda(q_epsilon)=epsilon². Defining T_n(epsilon)=inf{tau:||M_n(tau)||≤epsilon}, one has
T_n(epsilon)=2n+2^{1/3}q_epsilon n^{1/3}+o(n^{1/3}).
Consequently a Gaussian OU propagator with drift matrix a_n C (or orthogonally similar) and standard Gaussian invariant law has exact mean-zero L² relaxation time T_n(epsilon)/a_n. In the sharp cotangent-rate scalar lift of this program a_n=cot(pi/(2n)), giving
t_n(epsilon)=pi+pi 2^{-2/3}q_epsilon n^{-2/3}+o(n^{-2/3}).
The mean-zero operator norm tends to one at fixed 0≤t<pi, to zero for t>pi, and to sqrt(lambda(0)) at t=pi. For the unit-first-coupling serial chain, a_n=sqrt(2n−3), the corresponding center is 2n/sqrt(2n−3), asymptotic sqrt(2n), with width n^{1/3}/a_n. These are true non-asymptotic norm relaxation cutoffs, despite the asymptotic gap a_n diverging.

The exact finite formula holds for every n≥1, and all feasible projections of the same Gaussian lifted process inherit this full lifted-space L² relaxation. It does not identify the compressed marginal semigroup on an arbitrary base projection.

## Proof of exact finite identity
Let f_j(x)=(-1)^j sqrt(2)e^{-x}L_j(2x), j=0,…,n−1, an orthonormal basis of E_n=e^{-x} times real polynomials of degree <n on R_+. Left translation R_tau f(x)=f(x+tau) preserves E_n. The elementary identity L_j'=-sum_{i<j}L_i follows by differentiating the generating function sum_j L_j(u)t^j=(1−t)^{-1}exp(-ut/(1−t)) and comparing coefficients. Therefore
f_j'=-f_j-2 sum_{i<j}(-1)^{j−i}f_i.
The matrix of the derivative in this orthonormal basis is exactly C^T because C=-I+2S−2S²+2S³−… . Exponentiation gives R_tau|E_n=M_n(tau)^T in these coordinates; matrix transposition preserves singular values. The Gram matrix of translated f_j is
int_0^infty f_i(x+tau)f_j(x+tau)dx
=(-1)^{i+j}int_{2tau}^infty e^{-u}L_i(u)L_j(u)du.
After conjugating by the sign diagonal, this is V*V, where V maps coefficients in R^n to restricted Laguerre wavefunctions on [2tau,infty). VV* is precisely K_{n,2tau}. V has full column rank because a nonzero polynomial cannot vanish identically on the tail. For tau>0 the same fact on [0,2tau] gives its Gram strictly less than identity. This proves (1).

For clarity the classical determinantal formula in (2) follows directly from the joint LUE density n!^{-1} det[psi_{j−1}(u_i)]², psi_j=e^{-u/2}L_j(u), u_i>0, in labeled eigenvalue order. The density is normalized by orthogonality. Inserting product_i(1−z 1_{u_i>2tau}) and expanding both determinants gives the determinant of the n×n pairwise integrals of (1−z 1_tail)psi_i psi_j (Andreief identity). These integrals form I−z V*V. The standard complex square Gaussian Wishart joint density is precisely this ordinary Laguerre ensemble. This proves (2) irrespective of orientation of M M^T versus M^T M.

## Independent deterministic proof of the Airy spectrum limit
The classical LUE kernel soft-edge limit already identifies this scale and limit; we give a direct coefficient proof to establish the stronger ell¹ statement without requiring any particular formulation of the classical Laguerre convergence. Let a_k=[z^k] exp[-tau(1−z)/(1+z)] for k≥0 and set a_k=0 for k<0. Since S^n=0, M_n=sum_{k=0}^{n−1}a_k S^k. Multiplication on the left by the orthogonal row-reversal J_n makes this matrix Hankel, with (i,j) entry a_{n−1−i−j}, i,j=0,…,n−1. Thus its singular values are unchanged.

Put tau_n/2=n+s_n n^{1/3}, s_n→s=q/4^{1/3}. Write h_n=n^{-1/3}, fix H>0, and use Cauchy's coefficient formula at radius r=e^{-H h_n}. With theta=h_n xi, w=h_n(-H+i xi), and k=n−1−i−j≥0, the exponent is
tau_n tanh(w/2)−kw
=(tau_n/2−k)w−tau_n w³/24+O(tau_n |w|^5).
For i=floor(x/h_n), j=floor(y/h_n), fixed x,y≥0, and fixed xi, this converges to
i[(s+x+y)(xi+iH)+(xi+iH)^3/12].
Here the italic i in the exponent denotes the imaginary unit. In particular if A=4^{1/3}, changing integration variable to (xi+iH)/A gives
h_n^{-1} a_{n−1−i−j}→ A Ai(A(s+x+y)).
The Airy contour is a horizontal line with positive imaginary part; its integral is absolutely convergent.

Uniform domination is essential. For r≥1/2 and |theta|≤pi,
Re[(1−r e^{i theta})/(1+r e^{i theta})]
=(1−r²)/[(1+r)²−2r(1−cos theta)]
≥ tanh(H h_n/2)(1+c theta²)
for an absolute c>0, by 1/(1−v)≥1+v and 1−cos theta≥2 theta²/pi². Since tau_n∼2n and s_n bounded, tau_n tanh(H h_n/2)=H n^{2/3}+O(1). Thus the absolute coefficient integrand is bounded by
C exp[-H h_n(i+j)−c' n^{2/3}theta²].
In theta=h_n xi the Gaussian factor is exp(-c' xi²). This proves the coefficient limit by dominated convergence and the bound
|a_{n−1−i−j}|≤C h_n exp[-H h_n(i+j)].
The bound holds also for k<0 because that entry is zero.

Embed R^n isometrically in L²(R_+) by identifying coordinate i with the normalized indicator of [i h_n,(i+1)h_n). Extend the Hankel matrix by zero on the orthogonal complement. Its kernel is h_n^{-1}a_{n−1−i−j} on the corresponding cell pairs, zero outside them. The bound just obtained is uniformly at most C' exp[-H(x+y)], square integrable. The coefficient limit therefore gives Hilbert–Schmidt convergence of these embedded operators to H_s with kernel A Ai(A(s+x+y)). Under the unitary dilation x→Ax on both copies of L²(R_+), H_s becomes the Hankel operator with kernel Ai(q+x+y). Its square has kernel int_0^infty Ai(q+x+r)Ai(q+y+r)dr, unitarily equivalent by translation to K_Ai,q. Hilbert–Schmidt convergence implies convergence of the positive Gram products in trace norm, by
||B_n*B_n−B*B||_1≤||B_n−B||_2(||B_n||_2+||B||_2).
For positive compact selfadjoint operators the sum of the absolute differences of ordered eigenvalues, padded by zeros, is bounded by their trace norm distance. This proves (3).

## Cutoff profile: strictness and endpoints
On L²(R), the Airy transform R with distribution kernel Ai(x+y) is unitary and involutory: with Fourier transform convention exp(-i xi x), it is reflection followed by multiplication by the unit-modulus cubic phase exp(i xi³/3); the phases cancel on squaring. Let P=R 1_{[0,infty)} R, an orthogonal projection. Its tail compression is K_Ai,q. The Hankel factor Ai(q+x+y) is Hilbert–Schmidt, as follows directly from its upward contour bound, so the compression is compact and trace class. Its norm is positive since the factor is nonzero.

To prove norm strictly <1, suppose a nonzero top eigenvector f on [q,infty), extended by zero to R, attains Rayleigh quotient one. Projection identity implies Pf=f. But Pf=Rg, where g=1_{[0,infty)}Rf∈L²(R_+), has an analytic representative in x, indeed entire: for any compact complex z set, the positive-imaginary-part Airy contour gives |Ai(z+r)|≤C_K e^{-H r} for r≥0 (the cubic creates Gaussian decay in horizontal integration variable, which controls the extra imaginary part of z). Hence integration against g is locally uniformly absolutely convergent and analytic. Since Pf=f vanishes a.e. on an open halfline, it is identically zero, a contradiction. Similarly, for q1<q2, if the positive top eigenvalue were equal at both, a top eigenvector on [q2,infty) extended by zero onto [q1,q2) would attain the top Rayleigh quotient on [q1,infty). Its eigenvector equality Pf=lambda f on the latter forces analytic Pf to vanish on an interval, again contradiction. Thus lambda is strictly decreasing.

Continuity in q follows from the Hilbert–Schmidt continuity of the translated Hankel factor Ai(q+x+y), with locally uniform exponential domination. The norm tends to zero as q→+infty by the same contour bound, which decays exponentially in q. To prove lambda→1 as q→−infty, choose a norm-one f in the nonzero range of P. Then its truncation f_q→f in L² and the Rayleigh quotient <Pf_q,f_q>/||f_q||²→1, giving the lower limit. All cutoff profile assertions follow.

For finite n the norm ||M_n(tau)|| is continuous, strictly decreasing from one to zero, by the polynomial tail Gram formula: for a fixed positive shift increment the difference of the Gram matrices is positive definite. (Equivalently, spectral stability ensures the endpoint zero.) Thus T_n(epsilon) is uniquely defined at equality. For any delta>0, the limits at tau=2n+2^{1/3}(q_epsilon±delta)n^{1/3} strictly straddle epsilon. Monotonicity squeezes T_n accordingly. Sending delta→0 proves the expansion. For physical t, apply tau=a_n t. For the cotangent scaling use 2n/cot(pi/(2n))=pi+O(n^{-2}) and 2^{1/3}n^{1/3}/cot(pi/(2n))∼pi 2^{-2/3}n^{-2/3}; at t=pi the scaled q_n→0. For fixed times off center, first compare monotonically with any fixed q and then send q→±infty.

Finally the standard Gaussian OU identification: on first Wiener chaos the semigroup acts by the transpose drift propagator; on chaos degree k by its symmetric k-th tensor power. The exact norm on that chaos is ||M_n(a_n t)||^k (an extremizing first-chaos vector tensor gives equality). Accretivity gives ||M||≤1, and the direct orthogonal sum over k≥1 consequently has norm exactly ||M||. This justifies the lifted mean-zero L² relaxation identification, not a claim about full OU singular-value lists (higher chaoses carry tensor powers) or about total variation between arbitrary initial distributions.

## Review requests
Independent reviewers checked lower-shift orientation and row reversal, Laguerre derivative signs and factor two in Wishart threshold, Gaussian coefficient domination and Airy scale, and strict Airy compression norm via analytic continuation. The classical LUE soft-edge theorem and classical Laguerre realization must stay explicitly attributed. No external peer review or worldwide priority guarantee.
