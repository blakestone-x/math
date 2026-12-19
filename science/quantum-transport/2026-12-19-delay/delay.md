# Delay and resonance count favor different switches

**Proposed analytic result.** How much phase delay is forced by a prescribed transmission window? We give a simultaneous pointwise minimum for every proper delay of the optimal fixed-order switch. As the scalar order increases, the peak grows exponentially in the square root of that order. The best loss at a fixed delay ceiling with free rational order instead scales as the inverse square of the ceiling. A constructive proof shows a logarithmic penalty in loss for insisting on the optimal fixed-order profiles as delay grows.

## 1. Class and conventions

Use a lossless rational four-port, analytic and contractive on the upper half-plane and unitary on the real axis. The two-pair switch in mode order $(H,B)\mid(C,A)$ has
$$
 S=\begin{pmatrix}0&T\\ T^{\mathsf T}&0\end{pmatrix},\qquad
 |T|^{\circ 2}=\begin{pmatrix}W&1-W\\1-W&W\end{pmatrix}
$$
where the squared moduli are entrywise. All phases and rational orders are allowed. Center the energy coordinate $x$ and scale it so that the positive integrable transmission $W$ has mean zero and standard deviation $1/\sqrt3$ when divided by its mass. Thus $R=\int W/2$ is the [fraction of the ideal switch coefficient](../2026-12-19-resonances/exact-switch.md) optimized over the location and width in the limit. The [earlier order analysis](../2026-12-19-elliptic/README.md) takes the relative Carnot deficit to zero at each fixed order. Power itself vanishes. The delay result is also a statement about normalized scattering matrices, independent of that transfer.

Use the Wigner–Smith convention
$$
 \mathcal Q_S(x)=-i S(x)^\dagger S'(x),\qquad
 D(S)=\sup_{x\in\mathbb R}\lambda_{\max}(\mathcal Q_S(x)).
$$
For physical energy $E=E_c+hx$ with scale $h>0$ the corresponding times are multiplied by $\hbar/h$. Here $h$ denotes an energy width. See F. T. Smith, [Phys. Rev. 118, 349 (1960)](https://doi.org/10.1103/PhysRev.118.349) and the explicit convention on page 1 of [Brouwer, Frahm and Beenakker](https://arxiv.org/abs/chao-dyn/9705015). We use fixed reference planes. The proper delays are scattering observables. They need not equal equilibration times of floating probes. The matrix is Hermitian by unitarity and positive semidefinite since
$$
 I-S(x+iy)^\dagger S(x+iy)=2y\mathcal Q_S(x)+O(y^2),\qquad y\downarrow0.
$$
Thus adding passive all-pass delays costs a nonnegative amount in this convention.

## 2. A pointwise minimum over all phases and all rational orders

For the unique [fixed-order optimizer](../2026-12-19-cubic/README.md) write $W=Q^2/(P^2+Q^2)$ with $P$ monic, $Q(0)>0$ and real polynomials $P,Q$ of simple real roots and no common root. Let $\Delta$ be the monic lower spectral factor of $P^2+Q^2$. Take the switch $S_0$ with
$$
 T_0=\frac1{\Delta}\begin{pmatrix}iQ&P\\P&iQ\end{pmatrix}.
$$
It is analytic and contractive above the real axis by the [commuting construction](../2026-12-19-cubic/structure.md).

**Claim.** Every switch with exactly this $W$ has $S=D_0 S_0 D_0$ for a diagonal matrix $D_0$ of scalar rational inner functions. Consequently every ordered proper delay at every real $x$ is at least the corresponding delay for $S_0$. Equality of traces even at a single finite energy forces $D_0$ to be constant.

To prove this, divide each entry of $T$ by the corresponding entry of $T_0$. The ratios $a,b,c,d$ in row-major order have unit modulus on the line. They are analytic above it since the only numerator zeros of $T_0$ are real. Singularities on the real line and at infinity are removable by unit modulus. Each ratio is a unimodular constant times a finite product of factors $(x-z)/(x-\bar z)$ for $\operatorname{Im}z>0$, by reflection. Orthogonality gives $ad=bc$ on the line away from polynomial roots and hence identically.

For each possible upper zero, the nonnegative integer multiplicities in this two-by-two array have equal diagonal and off-diagonal sums. Subtract each row minimum from that row. The two remaining rows coincide because the column differences were equal. This decomposes all multiplicities into nonnegative row and column contributions. The constant phases factor by the same product identity. Hence $T=D_L T_0 D_R$ for diagonal inner matrices and $D_0=\operatorname{diag}(D_L,D_R)$. Conversely all such choices work.

The rule $\mathcal Q_{AB}=B^\dagger\mathcal Q_A B+\mathcal Q_B$ on the real axis shows that $\mathcal Q_S$ dominates a unitary conjugate of $\mathcal Q_{S_0}$. Apply the eigenvalue min-max principle. Each nonconstant factor contributes a strictly positive derivative of phase at every finite real point, proving the assertion on traces. The argument requires only a real-root pair and so holds beyond this particular optimizer.

Write $t$ for the phase of $\lambda\Delta^\#/\Delta$ as in the [height calculation](../2026-12-19-elliptic/height.md), and put
$$
 A_\pm=(P\pm iQ)/\Delta,\qquad
 d_\pm=\frac{t'}2\ \pm\frac{P Q'-Q P'}{P^2+Q^2}.
$$
The two scalar phases have derivatives $d_\pm$ by differentiation and $A_+A_-=\Delta^\#/\Delta$. Constant simultaneous diagonalization gives the four minimum delays as $d_+,d_+,d_-,d_-$ before sorting. In particular the minimum trace is $2t'$ and the minimum largest eigenvalue is
$$
 \frac{t'(x)}{2}+\frac{|W'(x)|}{2\sqrt{W(x)(1-W(x))}},
$$
where at perfect transmission or rejection the absolute quotient has its continuous limiting value.

## 3. The full cost of the power-optimal window

Let $s=\pi\sqrt{n/2}$, $\kappa=2\tau_n\sim16e^{-s}$ as in the [geometry study](../2026-12-19-geometry/README.md). Write $D_n=D(S_0)$ at order $n$. Then
$$
 \boxed{\kappa D_n\to 1+2/\pi,\qquad
 \kappa\sup_x \operatorname{tr}\mathcal Q_{S_0}(x)\to4.}
$$
Moreover any maximizing sequence up to relative error $o(1)$ in either supremum has $\min(|x-1|,|x+1|)=o(\kappa)$.

At $x=1$ the exact identity
$$
 \kappa\sin t=(x^2-1)\frac{2PQ}{P^2+Q^2},\qquad t(1)=0
$$
gives $\kappa t'(1)\to2$ since $W(1)\to1/2$ and $P(1),Q(1)>0$. The [edge derivative](../2026-12-19-geometry/roots.md) gives $\kappa W'(1)\to-2/\pi$. This proves the lower bounds and shows that the two scaled proper delays tend there to $1\pm2/\pi$.

For the matching upper bounds, the [complex pole estimates](../2026-12-19-geometry/poles.md) are essential. Each upper root $z=u+ih$ of $\Delta^\#$ contributes the positive kernel $2h/((x-u)^2+h^2)$ to $t'$. Each goes to exactly one of $d_+,d_-$ since $P,Q$ are coprime and the upper roots are simple. For fixed index $j$ near the positive edge,
$$
 (u_j-1)/\kappa\to0,\qquad h_j/\kappa\to Y_j/2>0 .
$$
The opposite roots are reflections. For all sufficiently large indices the bound $h_j/\kappa\ge c e^{\pi\sqrt{j}}$ is uniform in the order, including the odd central root. Thus after multiplying by $\kappa$, the large-index tail tends to zero uniformly in both $x$ and $n$ as the index cutoff increases.

Restrict to $x\ge0$ by parity of the unordered pair. For each fixed finite set of indices the reflected kernels vanish uniformly there after scaling. Every remaining fixed-index term has maximum differing from its value at one by $o(1)$ on that scale, since its center shift is $o(h_j)$. Positivity gives the same upper bound for either subset regardless of its membership. This proves the limits. Outside a fixed multiple $\eta\kappa$ of the edge, the first kernel loses a strictly positive scaled amount for every fixed $\eta>0$. For the largest proper delay, any subset approaching the positive limiting maximum must contain at least one index from a fixed finite list by the uniform tail bound. All such indices incur a strictly positive scaled loss away from the edge.

The power loss $(1-R_n)\sim3\kappa^2s/16$ from the [power formula](../2026-12-19-elliptic/optimum.md) therefore gives
$$
 \lim_{n\to\infty}\frac{D_n^2(1-R_n)}{\log D_n}
  =\frac3{16}(1+2/\pi)^2.
$$
The same limit describes the best loss among these optimal profiles under a delay ceiling $D\to\infty$, with $D$ replacing $D_n$. Indeed $D_n\to\infty$, $D_{n+1}/D_n\to1$ and $R_n$ increases. For the last admissible $n$, $D_n\le D<D_{n+1}$, irrespective of any finite-order irregularities. This restriction is to the exact maximizing shape at each order. Alternative shapes will remove the logarithm.

## 4. Two exact sums for the limiting resonances

The positive numbers $Y_j$ are specified without using any phase derivatives by
$$
 \frac2\pi\int_0^1\frac{uK(1-u^2)}{u^2+Y_j^{-2}}du
  =(2j-1)K(-Y_j^{-2}).
$$
With $x=1+\kappa z/2$ and $z$ real, the preceding kernel bounds give
$$
 \frac{d}{dz} t(1+\kappa z/2)\longrightarrow
 2\sum_{j\ge1}\frac{Y_j}{z^2+Y_j^2}.
$$
The convergence is uniform on compact real intervals. Integrate from zero. The limiting phase is $\phi(z)=2\sum_{j\ge1}\arctan(z/Y_j)$. Near zero its power series can be summed term by term by the exponential index bound. The derivative at zero equals one, giving the first sum.

The signed profile $1-2W(1+\kappa z/2)$ converges near zero to $C(z)=\operatorname{cn}(J(z)\mid z^2)$ in the [edge notation](../2026-12-19-geometry/roots.md), with $C(z)=2z/\pi+O(z^2)$. Indeed $(x^2-1)/\kappa\to z$, and $J(z)=\pi/2-2z/\pi+O(z^2)$ there. Pass to the limit in the sine identity using positivity of $PQ$ near the edge in this scale. Then
$$
 \sin\phi(z)=z\sqrt{1-C(z)^2}
 =z-2z^3/\pi^2+O(z^4).
$$
Matching the linear and cubic terms yields
$$
 \boxed{\sum_{j\ge1}\frac1{Y_j}=\frac12,\qquad
 \sum_{j\ge1}\frac1{Y_j^3}=\frac3{\pi^2}-\frac14.}
$$
Further odd inverse moments follow by expanding the same identity.
