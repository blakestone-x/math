# Full finite-fourth-moment isotropic random-walk hull area expansion

Candidate rigorous treatment of Grebenkov–Lanoiselée–Majumdar Eq. (24), with dependent coordinates and non-Schwartz radial laws. No priority assertion pending independent expert checks.

## Exact source and scope

D. S. Grebenkov, Y. Lanoiselée and S. N. Majumdar, *Mean perimeter and mean area of the convex hull over planar random walks*, J. Stat. Mech. (2017) 103203, https://arxiv.org/abs/1706.08052 . The discussion immediately after Eq. (26), PDF page 8, explicitly marks extending all terms of Eq. (24) beyond independent Gaussian coordinates as conjectural on the basis of numerical evidence. Equation (12) defines gamma, (15) defines K, (24) gives the candidate area formula, and (25) provides the Gaussian gamma value. Their Eq. (48) is the scalar maximum second-moment expansion derived in Appendix A by singularity expansion. The direct coefficient proof below does not assume any Tauberian implication for the lower-order terms.

The repository already has a related December 25 intrinsic-volume paper at Geometry/Grebenkov-Lanoiselee-Majumdar-Random-Walk-Hull-All-Intrinsic-Volumes-Asymptotics-20261225: its square-root term holds more broadly, constant-order expansion is scoped to Schwartz laws. A separate marked argmax law in the same research program uses prior fluctuation/cycle machinery. We claim neither that law nor the exact finite area identity as new. The specific improvement here is a direct full constant-order finite-fourth-moment isotropic theorem with no coordinate independence, smoothness or rapid decay of a density. Prior determinant identity is credited below. Direct conventional author/source/title searches and a repeat live repository exact arXiv ID gate on December 26 found only the aforementioned repository family, not this all-finite-fourth-moment constant proof; this is not a certification of priority.

## Theorem

Let Z_i be iid rotationally invariant random vectors in R² with P(Z_i=0)=0 and E||Z_i||⁴<∞. Set S_n=Σ_{i≤n}Z_i, S_0=0, A_n=area(conv(S_0,...,S_n)). Write X_i for the first coordinate of S_i, sigma²=E X_1²>0, K=E X_1⁴/sigma⁴, and phi(t)=E exp(itX_1). With the source normalization

gamma = (1/(pi sqrt(2))) integral_0^infty log[(1-phi(sqrt(2)u/sigma))/u²] du/u²,

we have

E A_n = sigma² [ pi n/2 + sqrt(8 pi) gamma sqrt(n) + pi(K/12+gamma²) ] + o(1).

Thus for every isotropic continuous joint density of finite fourth moment, Eq. (24) holds without independence of the two coordinates. In fact continuous joint density is unnecessary; uniform angle at each positive radius suffices, including a fixed-radius circle distribution. The origin atom is excluded from the statement to use the exact cited general-position theorem directly. No nonisotropic expansion is asserted.

## Proof

### 1. Exact previously known area formula

Use Vysotsky–Zaporozhets, *Convex hulls of multidimensional random walks*, https://arxiv.org/abs/1506.07827 , Corollary 3 (PDF page 12). Its k=d=2 specialization gives

E A_n = (1/2) Σ_{i,j≥1, i+j≤n} E|det(S_i,S'_j)|/(ij),

where the prime denotes an independent copy. Their hypothesis (H), no mass on hyperplanes, holds because conditional on a positive radius the angle of Z is uniform. Therefore it assigns zero probability to each affine line.

By independent uniform angles of S_i and S'_j conditional on their radii, E|det(S_i,S'_j)|=(2/pi) E||S_i|| E||S_j||. Likewise E|X_i|=(2/pi)E||S_i||. These equations also hold if a walk sum vanishes, since the corresponding radial product is then zero. Put a_0=0 and a_i=E|X_i|/(2i), i≥1. Consequently

(1) E A_n = pi Σ_{i,j≥0, i+j≤n} a_i a_j.

This identity is merely a specialization of credited prior, not a newly claimed finite formula. It avoids any need to prove a joint argmax law or use its conditional transverse-coordinate moment.

### 2. Absolute first moment at order 1/n under exactly finite fourth moment

The projection of a positive-radius uniform angle has an absolutely continuous arcsine law. Mixtures of those laws remain absolutely continuous. Thus phi is real and even and by Riemann–Lebesgue tends to zero at infinity. For any delta>0, sup_{|t|≥delta}|phi(t)|<1: equality at a nonzero t would force the absolutely continuous law onto a countable lattice. The standardized characteristic function psi(t)=phi(t/sigma) has

psi(t)=1-t²/2+Kt⁴/24+o(t⁴),
log psi(t)=-t²/2+(K-3)t⁴/24+o(t⁴)

as t→0, the latter in a neighborhood where psi>0. These are elementary characteristic-function Taylor expansions by dominated convergence using the finite fourth moment and symmetry. The log expansion follows from log(1+x)=x-x²/2+o(x²). Choose delta>0 small enough that log psi(s)≤-s²/4 and |log psi(s)+s²/2|≤C s⁴ for |s|≤delta.

The absolute-moment identity follows from integral_0^infty(1-cos tx)dt/t²=pi|x|/2 and Tonelli. Consequently, with G standard Gaussian,

n [ E|X_n|/(sigma sqrt(n)) - E|G| ]
= -(2/pi) integral_0^infty n[psi(t/sqrt(n))^n - exp(-t²/2)] dt/t².

On 0<t≤delta sqrt(n), the mean-value inequality for exp, applied between n log psi(t/sqrt(n)) and -t²/2, gives

n|psi(t/sqrt(n))^n-exp(-t²/2)| ≤ C t⁴ exp(-t²/4).

Pointwise, the signed left side without absolute values tends to (K-3)t⁴ exp(-t²/2)/24. After division by t² the displayed majorant is integrable. On t>delta sqrt(n), use sup_{s≥delta}|psi(s)|=rho<1; the contribution from psi is bounded in magnitude by sqrt(n)rho^n/delta, and the Gaussian tail similarly vanishes. Dominated convergence now gives, using integral_0^infty t² exp(-t²/2)dt=sqrt(pi/2),

E|X_n|/(sigma sqrt(n)) = sqrt(2/pi) [1-(K-3)/(24n)] + o(1/n).

Hence

(2) a_n = sigma/sqrt(2pi) n^(-1/2) [1-(K-3)/(24n)+o(1/n)].

No Edgeworth density expansion, higher moment or regularity of a density is required.

### 3. Convenient binomial reference and its residual constant

Let q_n=4^(-n) binom(2n,n), n≥0, b_n=(sigma/sqrt(2))q_n, r_n=a_n-b_n, and B_n=Σ_{j=0}^n b_j. Stirling gives q_n=(pi n)^(-1/2)[1-1/(8n)+O(n^-2)]. From (2),

(3) r_n = c n^(-3/2)+o(n^(-3/2)), c = sigma(6-K)/(24 sqrt(2pi)).

In particular R=Σ_{n≥0}r_n exists absolutely, including r_0=-sigma/sqrt(2). The exact generating function B(z) for the sequence b_n is (sigma/sqrt(2))(1-z)^(-1/2). The sum B_n=(sigma/sqrt(2))(2n+1)q_n follows by coefficient comparison or induction. Therefore with C=sigma sqrt(2/pi),

(4) B_n=C sqrt(n)+O((n+1)^(-1/2)),

where this bound includes n=0 after enlarging the constant.

Identify R directly from its integral, to avoid any lower-order Tauberian assumption. The absolute-moment identity and Tonelli (1-phi(t)^j≥0) give for 0<z<1

A(z):=Σ a_j z^j=(1/pi) integral_0^infty log[(1-z phi(t))/(1-z)] dt/t².

Set H_z(t)=1-z+z sigma²t²/2. Integration by parts or the elementary integral integral_0^infty log(1+a²t²)dt/t²=pi a gives

(1/pi) integral_0^infty log[H_z(t)/(1-z)] dt/t² = (sigma/sqrt(2))sqrt(z/(1-z)).

Its difference from B(z) tends to zero as z↑1. Thus

R=lim_{z↑1}[A(z)-B(z)]
=(1/pi) integral_0^infty log[(1-phi(t))/(sigma²t²/2)] dt/t²
=sigma gamma.

For rigor in the integral limit, restrict z≥1/2. Near zero the ratio (1-z phi(t))/H_z(t) differs from one by O(t⁴/H_z(t))=O(t²), uniformly in z, so the log divided by t² is bounded. On t≥delta, the uniform Cramér bound gives 1-z phi(t) between 1-rho and 2, while H_z(t) lies between sigma²t²/4 and 1+sigma²t²/2. Its log ratio is bounded by O(1+log(1+t²)) there; division by t² is integrable. The final equality uses t=sqrt(2)u/sigma and is exactly the source Eq. (12) normalization. Abelian convergence on the left is immediate from absolute summability of r.

### 4. Discrete convolution asymptotics without a subleading Tauberian step

Expand (1) using a_i=b_i+r_i. Since B(z)²=(sigma²/2)(1-z)^(-1),

Σ_{i+j≤n}b_i b_j=sigma²(n+1)/2.

The pure residual convolution converges absolutely to R². For the mixed term (one ordering), put M_n=Σ_{i=0}^n r_i B_{n-i}. Equation (4) shows

M_n = C sqrt(n) R
 + C [Σ_{i≤n}r_i(sqrt(n-i)-sqrt(n)) - sqrt(n)Σ_{i>n}r_i] + o(1).

Indeed Σ_{i≤n}|r_i| O((n-i+1)^(-1/2))→0 by dominated convergence over counting measure. The bracket tends to cJ with

J= integral_0^1 x^(-3/2)(sqrt(1-x)-1) dx - integral_1^infty x^(-3/2) dx = -pi.

Here are the coefficient-limit details. The i=0 summand is zero. For i≥1, replacing r_i by c i^(-3/2) changes the bracket by o(1): for any fixed cutoff, finitely many terms vanish as n→∞, while the residual tail coefficient can be bounded by arbitrarily small epsilon times i^(-3/2). Uniform bounds are

Σ_{i=1}^n i^(-3/2)|sqrt(n-i)-sqrt(n)| ≤ n^(-1/2)Σ_{i=1}^n i^(-1/2) ≤ 2,

sqrt(n) Σ_{i>n} i^(-3/2) ≤ 2.

The first main sum is now a Riemann sum with integrand x^(-3/2)(sqrt(1-x)-1). Near zero its absolute value is bounded by x^(-1/2), and the contribution of i≤epsilon n is bounded by 2 sqrt(epsilon); away from zero it is continuous through x=1. The second main sum converges to 2 by elementary integral comparison. Integrating the first improper integral by parts, with antiderivative -2x^(-1/2) for x^(-3/2), yields 2-integral_0^1 [x(1-x)]^(-1/2) dx=2-pi, using the elementary beta integral. Thus J=-pi.

Consequently

Σ_{i+j≤n}a_i a_j = sigma²(n+1)/2 + 2 C R sqrt(n) - 2 pi C c + R² + o(1).

Substituting C=sigma sqrt(2/pi), R=sigma gamma, c=sigma(6-K)/(24 sqrt(2pi)), the constant arising from the mixed term is -sigma²(6-K)/12. After adding the base sigma²/2, it is sigma² K/12. Multiplying by pi in (1) gives the claimed theorem. QED.

## Checks, scope and possible corollary

For Gaussian projections K=3, gamma=zeta(1/2)/sqrt(2pi) (source Eq. (25)); (1) then becomes precisely source Eq. (26), not a new Gaussian result.

The source's exponential radial length example has K=9, finite fourth moment, and dependent coordinates. It is directly covered without any differentiability assumption on its radial density. For uniform fixed-radius jumps, K=3/2; the projected law is an arcsine density and the characteristic function satisfies the assumptions above as well.

The same sequence argument also recovers the scalar first maximum moment via the classical Spitzer identity E M_n=Σ_{i≤n}a_i. One obtains E M_n = sigma sqrt(2n/pi)+sigma gamma+sigma(K+3)/(12 sqrt(2pi n))+o(n^-1/2): indeed Σ_{i>n}r_i=2c/sqrt(n)+o(n^-1/2), while the next B_n coefficient is 3sigma/(4sqrt(2pi n)). That matches the already published Eq. (47), and is not a new claim. The constant-order mean area theorem uses isotropy in (1), and does not imply any joint marked law, anisotropic constant expansion, theorem for infinite fourth moment, or variance expansion.
