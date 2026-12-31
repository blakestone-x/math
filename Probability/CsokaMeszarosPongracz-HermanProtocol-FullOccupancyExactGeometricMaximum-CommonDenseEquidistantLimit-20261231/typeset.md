# The full-occupancy law of Herman's protocol: exact geometric maxima and a common dense-circle limit

Blake Stone — 31 December 2026

## Abstract

For Herman's self-stabilization protocol started with one token at every site of an odd ring, we show that the absorption time has exactly the distribution of a maximum of independent geometric random variables whose parameters are the nonconstant even Fourier modes of the two-token gap walk. The analogous fully occupied asynchronous ring gives a maximum of independent exponential variables. These identities follow by diagonalizing the bordered Pfaffian implicit in the known signed pairing formula of Kiefer, Murawski, Ouaknine, Worrell and Zhang; the underlying pairing formula is not new. We then prove the common dense-equidistant-circle limit suggested by Csóka, Mészáros and Pongrácz, including the synchronous, asynchronous and Brownian conventions. The limiting distribution is an explicit infinite product, and all positive moments converge, as do exponential moments throughout their finite domain. The proof also permits an arbitrary odd number of equally spaced tokens tending to infinity on a finer lattice divisible by that number. It does not assert stochastic domination by the three-token configuration for arbitrary initial states.

## 1. Models, statements and normalization

Consider an odd number \(M\ge3\) of tokens in cyclic order on a ring. When two tokens occupy the same location, both are removed. Stop at time \(T\) when one token remains. The three models here are:
* The synchronous oriented ring on \(L\) sites: at each integer step each token independently advances one site with probability \(p\in(0,1)\) and stays with probability \(1-p\). Put \(D=p(1-p)\).
* The asynchronous ring on \(L\) sites: each token has an independent rate-\(D>0\) Poisson clock, and takes a unit nearest-neighbor step at each event, with any fixed directional bias common to all tokens. Common bias does not affect the two-token gap generator.
* Independent Brownian particles on a circle of circumference \(L>0\), each with variance parameter \(D>0\) per physical time unit; annihilate in pairs on meeting.

All models preserve cyclic order up to annihilation (almost surely in continuous time). For the lattice model, assume \(M\) divides \(L\) and place the \(M\) tokens equally spaced, at \(kL/M\) for \(0\le k<M\). Thus \(M=L\) odd means complete occupancy. In the Brownian model take the corresponding equidistant configuration on the circle, with no lattice divisibility requirement.

**Theorem A (exact complete-occupancy lattice law).** Let \(L=M=N\ge3\) be odd. For all integer \(t\ge0\) in the synchronous model,
\[
 \Pr(T_N\le t)
 =\prod_{j=1}^{(N-1)/2}
       \left[1-\left(1-4D\sin^2\frac{\pi j}{N}\right)^t\right].
 \tag{1}
\]
Thus \(T_N\) has the law of the maximum of independent geometric variables \(G_j\) with convention
\[
 \Pr(G_j>t)=r_j^t,\quad t=0,1,\ldots,\qquad
 r_j=1-4D\sin^2(\pi j/N).
\]
In the asynchronous model, for every real \(t\ge0\),
\[
 \Pr(T_N\le t)
 =\prod_{j=1}^{(N-1)/2}
          \left[1-e^{-4D\sin^2(\pi j/N)t}\right].
 \tag{2}
\]
Thus the variables in the maximum are independent exponentials of respective rates \(4D\sin^2(\pi j/N)\). These are distributional identities, not an identification of the physically existing token trajectories with independent clocks.

**Theorem B (common dense-equidistant limit).** In any of the three models, with the above equidistant initial positions and \(M\to\infty\) through odd integers, define
\[
 Y_{L,M}=\frac{D T_{L,M}}{L^2}.
\]
For the lattice model \(L\ge M\), \(M\mid L\); in the synchronous model \(p\) may vary with \(L,M\) within \((0,1)\), and in the asynchronous and Brownian models \(D\) may vary positively. Then
\[
 Y_{L,M}\ \Longrightarrow\ Y,\qquad
 \Pr(Y\le s)=\prod_{j=1}^{\infty}(1-e^{-4\pi^2j^2s})
       \quad(s>0),
 \tag{3}
\]
with value zero at \(s\le0\). Equivalently \(Y\) is the maximum of independent exponentials of rates \(4\pi^2j^2\), \(j=1,2,\ldots\). Every positive moment of \(Y_{L,M}\) converges to the corresponding moment of \(Y\). For every real \(q<4\pi^2\), its exponential moment also converges:
\[
 \mathbb E e^{q Y_{L,M}}\longrightarrow\mathbb E e^{qY}<\infty.
 \tag{4}
\]
For \(q\ge4\pi^2\), the limiting exponential moment is infinite and the expectations tend to infinity in the extended sense. In particular
\[
 \lim \frac{D\,\mathbb E T_{L,M}}{L^2}
   = C_* := \frac1{4\pi^2}\int_0^\infty
           \left[1-\prod_{j\ge1}(1-e^{-j^2 x})\right]\,dx.
 \tag{5}
\]
For the standard fair synchronous complete-occupancy protocol (\(D=1/4\), \(M=L=N\) odd), this gives \(\mathbb E T_N/N^2\to4C_*\). The integral has approximate numerical value \(C_*\approx0.02676808\), so \(4C_*\approx0.10707232\). The exact integral and a finite rational error certificate below, rather than these decimal approximations, define the result.

The relevant source is Endre Csóka, Szabolcs Mészáros and András Pongrácz, *Generalized solution for the Herman Protocol Conjecture*, arXiv:1504.06963v4, §4 (Closing remarks and open problems), after Proposition 4.1, https://arxiv.org/html/1504.06963v4. It suggests convergence in distribution and in mean for the equidistant \(N\)-token state at scale \(N^2\), and a common limiting Brownian-circle picture. Its discrete symmetrization uses a circle of \(2N\) lattice nodes with only alternating sites occupied at each step. This is exactly the synchronous stay-or-advance model on \(N\) nodes after shifting the coordinate frame; the single-token variance in the doubled coordinates is \(4p(1-p)\). Hence our normalized \(DT/N^2\) is the same as its normalization by single-token variance and squared circumference. For the source's asynchronous \(2N\)-node model with unit-rate clocks and \(N\) equally spaced tokens, use \(L=2N\), \(M=N\), \(D=1\) in Theorem B; then its \(T/(4N^2)\) converges to \(Y\). For its Brownian circle of circumference \(2N\) and unit variance use the same normalization. Thus, in fair synchronous, unit-clock asynchronous and unit-variance Brownian conventions, their respective \(T/N^2\) converge to the same \(4Y\), precisely matching the conjectured scaling comparison. No assumption that their finite-size distributions coincide is needed.

This work also relies directly on S. Kiefer, A. S. Murawski, J. Ouaknine, J. Worrell and L. Zhang, *On Stabilization in Herman's Algorithm*, arXiv:1104.3100v1, Proposition 3 and Appendix B, the signed pairing formula for arbitrary odd initial configurations. They explicitly derive it for the synchronous model and credit the earlier asynchronous and Brownian result of Balding (1988), Theorem 2.1. We take that formula as an established input; its Fourier diagonalization for an equidistant state and the resulting dense-limit law are the new steps.

## 2. Pairing formula as a bordered Pfaffian

Orient the ring and index the initial tokens \(0,\ldots,M-1\) in cyclic order. For one pair whose initial clockwise oriented distance is \(x\in(0,L)\), continuously lift the gap into \([0,L]\) until it first hits an endpoint. Denote that hitting time \(\tau\) and the endpoint events by \(A_0,A_L\). Define
\[
 q_t(x)=\Pr_x(\tau\le t,\ A_0)-\Pr_x(\tau\le t,\ A_L).
 \tag{6}
\]
The gap process is a symmetric walk or Brownian motion even when the tokens individually have a common directional bias. In the synchronous case its increments \(-1,0,+1\) have probabilities \(D,1-2D,D\). Until absorption its transition is thus \(P^{\rm kill}\) on interior lattice sites with both endpoints killed. Its gap process in the asynchronous case has nearest-neighbor jump rates \(D\) in each direction, irrespective of the common directional bias of the rate-\(D\) individual clocks: a positive change is made either by the first token stepping in one direction or the second stepping in the opposite direction. In the Brownian case the interior gap generator is \(D\,d^2/dx^2\), because the difference of two independent Brownian motions of variance parameter \(D\) has variance parameter \(2D\).

Reflection of the gap process gives \(q_t(L-x)=-q_t(x)\). Put \(q_t(0)=0\) as a *matrix extension* for diagonal entries, not as the hitting probability of a pair started at zero.

For \(M=2m+1\), form the \(M\)-by-\(M\) skew matrix \(A_t\) with upper entries \(q_t(x_{uv})\), where \(x_{uv}\in(0,L)\) is the oriented distance from token \(u\) to \(v\) for \(u<v\). Complete it by skew symmetry and a zero diagonal. Then the pairing formula of Kiefer et al. Proposition 3 (Balding Theorem 2.1 for the continuous versions) gives
\[
 \Pr(T\le t)=\operatorname{Pf}
   \begin{pmatrix} A_t & \mathbf1 \\ -\mathbf1^{\mathsf T}&0\end{pmatrix}.
 \tag{7}
\]
Indeed the Pfaffian expansion pairs the \(M+1\) indices; the last dummy index must be paired with precisely the one unpaired real token. Its entry is \(1\) in the upper triangle. The sign of the permutation listing the real ordered pairs followed by the lone real token and then the dummy is exactly the sign in the source's signed pairing formula. Every such pairing occurs once under the usual Pfaffian convention (each pair written in increasing order, pairs themselves arbitrarily ordered, no duplicate weighting). This verifies the border sign and eliminates any independent pairing assumption.

For equidistant initial locations,
\[
 A_t(u,v)=q_t\big((v-u\bmod M)L/M\big).
\]
For \(u>v\) this follows from \(q_t(L-x)=-q_t(x)\), so the entire matrix is a skew circulant. Define its Fourier coefficients with positive exponential convention
\[
 Q_t(l)=\sum_{k=0}^{M-1}q_t(kL/M)e^{2\pi i lk/M},
 \qquad 0\le l<M.
\]
The vectors \(M^{-1/2}(e^{2\pi i lu/M})_{u=0}^{M-1}\) are eigenvectors of \(A_t\), with eigenvalues \(Q_t(l)\). The eigenvalue at \(l=0\) is zero by antisymmetry; the others occur in conjugate imaginary pairs \(Q_t(M-l)=\overline{Q_t(l)}=-Q_t(l)\). The border vector \(\mathbf1\) is exactly \(\sqrt M\) times the zero-frequency unit vector, orthogonal to all other Fourier vectors. A unitary similarity of the bordered matrix therefore yields
\[
 \det\begin{pmatrix} A_t & \mathbf1 \\ -\mathbf1^{\mathsf T}&0\end{pmatrix}
 =M\prod_{l=1}^{(M-1)/2}|Q_t(l)|^2.
 \tag{8}
\]
The \(2\)-by-\(2\) block for the zero-frequency vector and dummy has determinant \(M\). By \(\operatorname{Pf}(B)^2=\det B\) for skew matrices and nonnegativity of the probability in (7), it follows that
\[
 \Pr(T\le t)=\sqrt M\prod_{l=1}^{(M-1)/2}|Q_t(l)|.
 \tag{9}
\]
All three models have almost sure eventual absorption from a finite configuration, as in the cited source. At infinite time, the elementary gambler's-ruin hitting probabilities give \(q_\infty(x)=1-2x/L\) for \(0<x<L\), and zero at the artificially assigned diagonal. Thus for \(1\le l\le M-1\),
\[
 Q_\infty(l)=i\cot(\pi l/M).
 \tag{10}
\]
For a direct calculation, let \(z=e^{2\pi i l/M}\ne1\). Then \(\sum_{k=1}^{M-1}z^k=-1\) and \(\sum_{k=1}^{M-1} k z^k=-M/(1-z)\), so the Fourier sum equals \(-1+2/(1-z)=(1+z)/(1-z)=i\cot(\pi l/M)\). Since \(M\) is odd, these coefficients are nonzero. Taking the ratio of (9) to its \(t=\infty\) value \(1\) gives the exact identity
\[
 \Pr(T\le t)=\prod_{l=1}^{(M-1)/2}
       \left|\frac{Q_t(l)}{Q_\infty(l)}\right|.
 \tag{11}
\]
The absolute values avoid any need to guess the sign of the finite-time Fourier factors on a sparsely sampled ring.

## 3. Complete occupancy on a lattice

Let \(M=L=N\) odd. On the full lattice define the skew extension of the harmonic gap function
\[
 h(k)=1-2k/N\quad(1\le k<N),\qquad h(0)=0
\]
on \(\mathbb Z_N\). Until hitting the endpoints the gap can be viewed as an ordinary walk on \(\{1,\ldots,N-1\}\), killed on reaching \(0\) or \(N\). The gambler's-ruin harmonic function on the absorbing interval has boundary values \(1,-1\), respectively. Optional stopping at \(\tau\wedge t\), or the Markov property and eventual absorption, gives on the interior
\[
 q_t(k)=h(k)-P^{\rm kill}_t h(k),
 \tag{12}
\]
where \(P^{\rm kill}_t h(k)=\mathbb E_k[h(X_t)1_{\{\tau>t\}}]\) uses only the interior \(h\)-values. For discrete time this is the killed matrix to the integer power \(t\); for continuous time it is the killed substochastic semigroup.

The skew extension of this killed evolution equals the ordinary circular heat evolution of the skew function \(h\). To see this, any antisymmetric function \(f(N-k)=-f(k)\) with \(f(0)=0\) retains antisymmetry and zero at \(0\) under the circular symmetric nearest-neighbor gap operator. On \(1,\ldots,N-1\) its action agrees exactly with the killed gap operator because the endpoint value used in the transition is zero. This proves the claimed identity by induction for discrete updates and by uniqueness of the linear differential equation for continuous time. Note the distinction between the boundary values of the harmonic *hitting function* before killing and the artificial zero extension used in this killed evolution.

The Fourier multipliers of this circular heat are
\[
 R_t(l)=
 \begin{cases}
 (1-4D\sin^2(\pi l/N))^t,&\text{ synchronous, integer }t,\\
 e^{-4D\sin^2(\pi l/N)t},&\text{ asynchronous}.
 \end{cases}
 \tag{13}
\]
In fact the discrete transition is \((1-2D)f(k)+D[f(k+1)+f(k-1)]\), and the continuous generator is \(D[f(k+1)+f(k-1)-2f(k)]\), giving (13). Hence \(\widehat{P_t^{\rm kill}h}(l)=R_t(l)i\cot(\pi l/N)\) with the skew extension. Equations (10)–(12) give \(Q_t(l)=Q_\infty(l)(1-R_t(l))\). The discrete multipliers are in \([0,1]\), since \(4D\le1\); the continuous ones are in \((0,1]\). Substituting in (11) proves (1)–(2), including at \(t=0\). The independent-maximum representations follow immediately by multiplying the respective marginal distribution functions. This completes Theorem A.

## 4. Fourier aliasing for an equidistant subset of a finer lattice

For Theorem B on a lattice, let \(M\mid L\) with \(M\ge3\) odd. Work on the complete lattice \(\mathbb Z_L\) with the skew extension \(h_L(k)=1-2k/L\) for \(k\ne0\), \(h_L(0)=0\). Equations (12)–(13) hold with \(L\) replacing \(N\); their derivation was independent of parity of the number of lattice sites. If \(L\) is even the middle mode has coefficient zero, which is harmless. The initial equidistant sample restricts the evolved gap function to sites \(kL/M\).

For a function \(f\) on \(\mathbb Z_L\), its Fourier coefficients on this sample satisfy the elementary aliasing identity
\[
 \sum_{k=0}^{M-1}f(kL/M)e^{2\pi i lk/M}
   =\frac ML\sum_{\substack{0\le j<L\\j\equiv l\pmod M}}\widehat f(j).
 \tag{14}
\]
This follows by inserting the finite Fourier inversion formula with the negative exponential and summing the resulting \(M\)th roots of unity; exactly the indicated residues survive.

Put \(j^*=\min(j,L-j)\) for \(1\le j<L\). On the sample,
\[
 Q_t(l)=i\cot(\pi l/M)(1-b_{L,M,l}(s)),\quad
 b_{L,M,l}(s)=
 \frac{M}{L\cot(\pi l/M)}
 \sum_{\substack{1\le j<L\\j\equiv l\pmod M}}
       \cot(\pi j/L) R_t(j),
 \tag{15}
\]
where \(t=\lfloor sL^2/D\rfloor\) for synchronous updates and \(t=sL^2/D\) for asynchronous ones. The division is well-defined since \(1\le l\le(M-1)/2\) and \(M\) is odd. Formula (15) follows from (12), (14), the \(L\)-site version of (10), and the circular multiplier (13). It is real and may be studied without choosing a Pfaffian sign. By (11),
\[
 \Pr(Y_{L,M}\le s)=\prod_{l=1}^{(M-1)/2}|1-b_{L,M,l}(s)|.
 \tag{16}
\]

Fix \(s>0\). The bound \(\sin(\pi j^*/L)\ge 2j^*/L\) and \(1-x\le e^{-x}\) show uniformly in the lattice parameters that
\[
 0\le R_t(j)\le e\,e^{-16s(j^*)^2}.
 \tag{17}
\]
For discrete time the extra factor at most \(e\) accounts for rounding \(t\) down by less than one: \(4D\sin^2\le1\). At \(t=0\) interpret a zero discrete multiplier to the zero power as \(1\), and (17) still holds. The asynchronous case needs no rounding factor. Also
\[
 |\cot(\pi j/L)|\le L/(\pi j^*)
 \tag{18}
\]
from \(\tan u\ge u\) on \(0<u<\pi/2\), including the zero midpoint.

If \(j\equiv l\pmod M\) with \(1\le l\le (M-1)/2\), then its \(j^*\) is congruent either to \(l\) or to \(M-l\) modulo \(M\), because \(M\mid L\). In particular \(j^*\ge l\), and each possible \(j^*\) is attained at most twice. The elementary summation bound
\[
 \sum_{k\ge l}\frac{e^{-a k^2}}{k}
 \le C_a l^{-1} e^{-a l^2}\qquad(a>0)
 \tag{19}
\]
follows by writing \(k=l+h\) and \(k^2-l^2\ge h\). Equations (17)–(19) yield
\[
 |b_{L,M,l}(s)|\le
 C_s\,\frac{M}{l\cot(\pi l/M)}e^{-16s l^2}.
 \tag{20}
\]
When \(l\le M/4\), \(\cot(\pi l/M)\ge c M/l\), since \(u\cot u\) has a positive lower bound on \(0<u\le\pi/4\). When \(M/4<l\le(M-1)/2\), write \(\cot(\pi l/M)=\tan(\pi/2-\pi l/M)\ge\pi/(2M)\), and use \(M<4l\). Thus uniformly over all \(L,M,p,D\),
\[
 |b_{L,M,l}(s)|\le C_s(1+l)e^{-16s l^2},
 \tag{21}
\]
a summable bound in \(l\) for each fixed \(s>0\).

For fixed \(l\) and \(M\to\infty\), the term \(j=l\) in (15) has scalar coefficient
\[
 \frac{(M/L)\cot(\pi l/L)}{\cot(\pi l/M)}\longrightarrow1.
\]
Its multiplier tends to \(e^{-4\pi^2l^2s}\). For the synchronous case this is uniform even when \(p\) varies, because \(x=4D\sin^2(\pi l/L)=O(D/L^2)\), and
\[
 \lfloor sL^2/D\rfloor\,x\to4\pi^2l^2s,\qquad
 \lfloor sL^2/D\rfloor\,x^2=O(D/L^2)\to0,
\]
with \(0<D\le1/4\). The rounding error is \(O(D/L^2)\), so the logarithmic expansion of \((1-x)^t\) proves the convergence. For the asynchronous multiplier it is immediate from \(L^2\sin^2(\pi l/L)\to\pi^2l^2\). Every other alias has \(j^*\ge M-l\); applying (17)–(20) with this lower cutoff shows that their contribution tends to zero. This remains true if \(L/M\) tends to infinity, since the bound sums over all integers \(j^*\) rather than multiplying by the number of aliased modes. Consequently
\[
 b_{L,M,l}(s)\longrightarrow e^{-4\pi^2l^2s}.
 \tag{22}
\]

For each \(s>0\), (21) guarantees that the sum of absolute deviations of all factors in (16) beyond any fixed \(K\) from one tends to zero uniformly as \(K\to\infty\), using \(||1-b|-1|\le |b|\). For sufficiently large \(K\), each such deviation is less than \(1/2\), so the logarithm of the tail product is uniformly bounded in absolute value by twice that sum. For the first finitely many factors, (22) gives convergence to their strictly positive limits. Therefore the entire product (16) converges to (3). This proves the asserted distributional limit on any of the lattices.

## 5. Brownian circle: continuum Fourier aliasing

Normalize the Brownian circle to circumference one and the time to \(s=Dt/L^2\). The relative gap then has generator \(d^2/dx^2\) on \((0,1)\), killed at the endpoints. Its hitting function \(h(x)=1-2x\) has the elementary sine expansion
\[
 h(x)=\frac2\pi\sum_{j\ge1}\frac{\sin(2\pi jx)}j\quad(0<x<1),
\]
obtained by integrating the sine coefficients (or the Fourier series of the sawtooth). The endpoints have midpoint Fourier value zero, the correct artificial skew extension. By the spectral solution of the Dirichlet heat equation,
\[
 q_s(x)=h(x)-\frac2\pi\sum_{j\ge1}
           \frac{e^{-4\pi^2j^2s}}{j}\sin(2\pi jx),
 \qquad0<x<1.
 \tag{23}
\]
The residual series is uniformly absolutely convergent for \(s>0\), so it can be evaluated and summed at the equidistant points \(k/M\). The value of \(q_s(0)\) in the circulant is assigned zero as before.

Taking the \(M\)-point Fourier sum in (23) gives the Brownian analogue of (15):
\[
 b_{M,l}(s)=\frac{M}{\pi\cot(\pi l/M)}
 \sum_{a\ge0}\left[
 \frac{e^{-4\pi^2(l+aM)^2s}}{l+aM}
 -\frac{e^{-4\pi^2((a+1)M-l)^2s}}{(a+1)M-l}
 \right].
 \tag{24}
\]
Indeed \(\sum_{k=0}^{M-1}\sin(2\pi jk/M)e^{2\pi ilk/M}\) equals \(iM/2\) when \(j\equiv l\pmod M\), minus \(iM/2\) when \(j\equiv-l\pmod M\), and zero otherwise. Equation (10) supplies the remaining harmonic coefficient. The same bounds as (19)–(21), with the decay \(e^{-4\pi^2s l^2}\), hold for (24); each absolute summand has index at least \(l\). For fixed \(l\) the first term dominates in the limit, and \(b_{M,l}(s)\to e^{-4\pi^2l^2s}\). The product representation (11) and the identical tail-product argument establish (3) for the Brownian model.

The infinite product in (3) converges uniformly on \(s\ge s_0>0\) to a positive continuous function, since \(\sum_{j\ge1}e^{-4\pi^2j^2s_0}<\infty\). It tends to zero as \(s\downarrow0\) (already its first factor does) and to one as \(s\to\infty\) by the union bound for the exponential maximum. These facts verify convergence to a proper continuous distribution and the claimed independent-exponential representation. They also show that no limiting construction of the full infinite ancestral-particle process is required for this assertion about absorption time.

## 6. Uniform tails and convergence of every positive moment

The same Fourier estimates give an explicit uniform integrable tail for the normalized absorption time. We record a slightly sharper version sufficient for the full exponential-moment assertion (4).

For any fixed \(0<b<4\pi^2\), there is a sufficiently large \(L_0\) such that \(4L^2\sin^2(\pi/L)\ge b\) for every lattice size \(L\ge L_0\). Thus the \(j^*=1\) multiplier in (17) is at most \(e\,e^{-bs}\), using the exact trigonometric exponent before applying \(\sin(\pi j^*/L)\ge2j^*/L\). It can occur only for \(l=1\) in the positive half of the sampled spectrum, and its scalar coefficient in (15) is uniformly bounded for \(L\ge M\ge3\), by (18) and the elementary lower bound on \(\cot(\pi/M)\) (one may increase the constant to handle \(M=3\)). For all other \(j^*\ge2\),
\[
 R_t(j)\le e\,e^{-16s(j^*)^2}
 \le e\,e^{-bs}e^{-(16(j^*)^2-b)}
       \quad(s\ge1),
\]
since \(16(j^*)^2\ge64>4\pi^2>b\). Repeat the argument for (20)–(21) with this factor pulled out. The residual summation is bounded by \(C_b e^{-bs}(1+l)e^{-8l^2}\) after enlarging \(C_b\): use \(j^*\ge\max(l,2)\), multiplicity at most two, and the two cotangent ranges, just as in Section 4. This is summable over \(l\), uniformly over the lattice spacing and the bias; the special \(j^*=1\) term is also bounded by a constant times \(e^{-bs}\). Therefore
\[
 \sum_{l=1}^{(M-1)/2}|b_{L,M,l}(s)|\le C_b e^{-bs}
 \quad(s\ge1,\ L\ge L_0).
 \tag{25}
\]
For Brownian particles the identical argument applied to (24) uses the exact continuum exponent \(4\pi^2j^2\) and gives (25) for all odd \(M\ge3\), without a lattice threshold.

For \(s\) sufficiently large (depending only on \(b\)), the right side of (25) is less than \(1/2\). The finite product (16) is a probability, and
\[
 \Pr(Y_{L,M}>s)
 =1-\prod_l|1-b_{L,M,l}(s)|
 \le 1-\prod_l(1-|b_{L,M,l}(s)|)
 \le \sum_l|b_{L,M,l}(s)|.
\]
The first inequality uses positivity of all \(1-|b_l|\); the last is the elementary union-bound inequality for products of numbers in \([0,1]\). Enlarging the constant to cover all smaller nonnegative \(s\) yields
\[
 \Pr(Y_{L,M}>s)\le C'_b e^{-bs}\qquad(s\ge0)
 \tag{26}
\]
for all sufficiently large sizes in Theorem B, uniformly over the specified lattice parameters, and also in the Brownian model. This argument derives the tail directly and does not require a uniform expected-time bound on arbitrary starting states.

For any real \(r>0\), \(\mathbb EY_{L,M}^r=\int_0^\infty r s^{r-1}\Pr(Y_{L,M}>s)\,ds\); (3) and (26) justify dominated convergence. For \(0<q<4\pi^2\), take \(q<b<4\pi^2\) and apply the same argument to \(1+\int_0^\infty q e^{qs}\Pr(Y_{L,M}>s)\,ds=\mathbb E e^{qY_{L,M}}\). For \(q\le0\), bounded continuous convergence gives (4) directly. The limiting \(Y\) dominates its first constituent exponential of rate \(4\pi^2\); hence \(\mathbb E e^{qY}=\infty\) for \(q\ge4\pi^2\). Portmanteau applied to the nonnegative continuous function \(e^{qy}\), or bounded truncations and monotone convergence, implies that the approximating expectations diverge in the extended sense. This completes Theorem B.

## 7. The mean constant and a reproducible error bound

There is an exact finite rational way of approximating the integral in (5), separately from the Fourier limit. Let
\[
 I_K=\int_0^\infty\left[1-\prod_{j=1}^K(1-e^{-j^2x})\right]dx
 =\sum_{\varnothing\ne A\subseteq[K]}
     \frac{(-1)^{|A|+1}}{\sum_{j\in A}j^2}.
\]
The second equality is just the finite inclusion-exclusion expansion followed by integration. Denote its infinite-limit integral by \(I_\infty=4\pi^2 C_*\). For integers \(1\le m\le K\), the nonnegative integrand difference is
\[
 \left[\prod_{j=1}^K(1-e^{-j^2x})\right]
 \left[1-\prod_{j>K}(1-e^{-j^2x})\right]
 \le (m!)^2 x^m\sum_{j>K}e^{-j^2x}.
\]
Here we retain only the first \(m\) factors of the first product and use \(1-e^{-j^2x}\le j^2x\), and the union bound for the second product. Integrating termwise on the nonnegative right side,
\[
 0\le I_\infty-I_K
 \le (m!)^3\sum_{j>K}j^{-2m-2}
 \le \frac{(m!)^3}{(2m+1)K^{2m+1}}.
 \tag{27}
\]
The integral identity \(\int_0^\infty x^m e^{-j^2x}dx=m!/j^{2m+2}\) follows by an elementary gamma integral; the last inequality is the decreasing-function integral bound. Thus (27) supplies certified rational enclosures of the exact dimensionless integral using only finite sums, and gives reproducible accuracy without a stochastic simulation. For example \(m=3,K=10\) gives an error at most \(216/(7\cdot10^7)\) for \(I_\infty\). The approximate values reported after (5) are illustrative; equations (5) and (27) are the exact statements.

## 8. Scope and antecedents

* D. Balding, *Diffusion-reaction in one dimension*, Journal of Applied Probability 25 (1988), 733–743, DOI 10.1017/S0021900200041528 (JSTOR 10.2307/3214294), Theorem 2.1, is the earlier signed pairing/generating-function antecedent. His publisher abstract expressly considers equally spaced Brownian particles and the fully occupied asynchronous ring, including generating functions and moments. The closed full body was not retrieved; we use the relevant signed pairing formula through Kiefer et al.'s explicit attribution and do not claim first discovery of the continuous-time product formula or related special-case laws.
* S. Kiefer, A. S. Murawski, J. Ouaknine, J. Worrell and L. Zhang, *On Stabilization in Herman's Algorithm*, arXiv:1104.3100v1, https://people.mpi-sws.org/~joel/publications/herman11.pdf, Proposition 3, Appendix B, Theorem 7. The source proves the signed pairing formula for the synchronous model and cites the earlier continuous versions. It already gives exact finite expressions for expectation at arbitrary initial configurations and estimates for complete occupancy; its Theorem 7 bounds the full-occupancy asymptotic expectation by \(0.0285 N^2/D\) and median by \(0.02N^2/D\), not the explicit independent-maximum CDF and constant above.
* E. Csóka, S. Mészáros and A. Pongrácz, *Generalized solution for the Herman Protocol Conjecture*, arXiv:1504.06963v4, https://arxiv.org/html/1504.06963v4, Definitions 2.1–2.3, Theorem 2.5 and §4 following Proposition 4.1. Their sharp mean-time inequality for arbitrary configurations and their related three-variant analysis are established antecedents. The conjectured dense-equidistant scaling limit is the particular question answered here. 
* The Pfaffian square identity, circulant Fourier diagonalization, lattice Fourier aliasing, killed heat modes, and elementary gambler's-ruin harmonic function are standard facts; their applications and relevant normalizations have been made explicit.

The distinct contributions are the complete-occupancy factorization into independent-clock maxima on the synchronous lattice, the alias-controlled common limit simultaneously for dense equidistant lattice and Brownian systems, and full moment/exponential-moment convergence with the explicit mean constant. The asynchronous and Brownian formulas are included as self-contained derivations and may overlap Balding's earlier special cases. They do not claim stochastic domination by three equidistant tokens, arbitrary-configuration exponential-moment maximization, or a full infinite-particle process reconstruction.
