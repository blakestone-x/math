# An explicit free-beam law for the small eigenvalues of planar bubble chains

An isolated interior bubble in each cell gives many equilibria of one pressure topology. Here we ask a different question: how soft are the compatible motions which preserve the individual areas? The lowest levels of the marked chains have an Euler–Bernoulli limit with **free ends**. Its bending modulus comes from one exact cell calculation, not a fit to finite chains. We prove a uniform error estimate for a growing range of indices.

## 1. Setting and statement

Use the bare and terminally decorated chains in [1843, Theorems A and B](https://github.com/blakestone-x/math/tree/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843), with $r$ fans and $5r+2+t$ bounded faces, $t=0,1,2,3,4$. We work at their straight **marked limit**, at unit pressures and unit tensions. Coincident tips at a shrinking contact remain distinct vertices. The second variation acts on compatible normal fields fixing each bounded area to first order, modulo a single global rigid motion.

Specifically, for right normal $\nu=-J\tau$ and signed curvature $\kappa$, write $u$ for the normal field on an edge, $V$ for a junction velocity, $w=V\cdot\tau$ at each end, and impose $u=V\cdot\nu$ there. The squared norm and quadratic form are
$$
 N=\sum_v |V_v|^2+\sum_e\int_e (u^2+|u'|^2),\qquad
 Q=\sum_e\left(\int_e(|u'|^2-\kappa^2u^2)-\kappa[uw]_{\rm start}^{\rm end}\right).
$$
At a collapsed exterior arc impose equality of its limiting normal projections and zero integral; retain the endpoint product at curvature one in bounded-face orientation. Count no artificial midpoints in the vertex sum. Require zero directed sum of normal integrals around each bounded face. Write $N_\perp$ for $N$ minimized over addition of an infinitesimal translation and rotation, and $g^0_{r,t,k}$ for the infimum over $k$-dimensional linear trial spaces of the maximum of $Q/N_\perp$ on their nonzero vectors (subspaces of the admissible fields modulo rigids).

Define
$$
 \lambda=\pi/\sqrt3,\qquad \Gamma=\frac{1510+620\lambda}{227+64\lambda},
 \qquad M=10+2\sqrt3+4\pi/3,\qquad \mathcal B=\frac{\Gamma}{9\sqrt3\,M}.
$$
Let $\tau_k$ be the $k$-th strictly positive root in increasing order of
$\cos\tau\cosh\tau=1$.

**Theorem.** There exist absolute $c,C>0$ such that, for every $t$ above, $k\ge1$ and $r\ge3$ with $\tau_k^2/r\le c$,
$$
 \left|\frac{r^4 g^0_{r,t,k}}{\mathcal B\,\tau_k^4}-1\right|
             \le C\,\frac{\tau_k^2}{r}.                          \tag{1}
$$
In particular the relative error tends to zero uniformly up to any $k=o(\sqrt r)$, and the first constant satisfies
$$
 13.96845 < \lim_{r\to\infty} r^4 g^0_{r,t,1} <13.96846 .
$$
For each fixed $r$ the actual levels converge to the marked levels by 1843. Hence (1) also holds with a larger absolute $C$ for actual equilibria in a sufficiently small marked neighborhood chosen **after** $r,t$ (use the finitely many allowed $k$ simultaneously). All $5^r$ common-pressure realizations constructed in [1831](https://github.com/blakestone-x/math/tree/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831) and [1833](https://github.com/blakestone-x/math/tree/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833) can be taken there. We do **not** assume that a fixed pressure window controls such a neighborhood uniformly in chain length.

## 2. The bulk cell and its exact bending modulus

Use $n=r-2$ bulk cells between two terminal cells. Index bulk cells by $j=1,\ldots,n$ and the cuts by $i=0,\ldots,n$, so cell $j$ has cuts $j-1,j$. The centers are $(\sqrt3 j,0)$ in physical coordinates, including the terminal centers $j=0,n+1$. Write local positions as $(\sqrt3 x,y)$ relative to a center and velocities as $(\sqrt3 a,b)$. The primitive $q$ satisfies $\int_{v\to w}u=\sqrt3(q_w-q_v)$. Its existence, with one arbitrary constant, is equivalent to the area conditions by the plane cycle space. At each cut the upper tip, midpoint and lower tip have $x=\sigma/2$ in the local cell, $\sigma=+1$ on the right or $-1$ on the left, and heights $3/2,0,-3/2$, respectively. Write these sites $T,M_0,B$ to distinguish the midpoint from the mass $M$. Both $b$ and $q$ are shared at these three sites. Use the following six cut coordinates:
$$
 \begin{aligned}
 A_i&=(q_T-q_B)/3,\qquad W_i=-4(q_T+q_B-2q_{M_0})/9,\\
 B_i&=b_{M_0},\qquad P_i=q_{M_0},\qquad
 d_i=(b_T-b_{M_0}, b_B-b_{M_0}).
 \end{aligned}                                                  \tag{2}
$$
This is an invertible change of the shared coordinates, not a constraint on the two distinct tangential tip velocities.

Recall the [corrected cell form of 1831](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/stability.md). Split the horizontal bridge at its midpoint; its horizontal velocity is not used. Fix the $(a,b,q)$ data $Y$ and minimize each interval integral energy at prescribed endpoints and integral. Include the true endpoint terms and at each cut the share $3\sigma(b_T a_T-b_B a_B)$, subtracting
$$
 \sigma\left[2(q_T-q_B)(b_T-b_B)
     +\tfrac43(q_T+q_B-2q_{M_0})(b_T+b_B-2b_{M_0})\right].
$$
This gives the reduced local contribution $Y^\top H Y$ to $\sqrt3\,Q$, using the **true** $\lambda$, not a rational weakening. Corrections telescope. We use 1843 §2 with one clarification about the earlier finite positivity tests. For a straight interval of length $\sqrt3 h$ the exact scaled penalty on the integral residual is **12**, not **4**, in units of $h^{-3}$, as derived below. The matrices from 1831 and 1833 use 4, hence are valid lower matrices even before the rational weakening of the arc costs. The difference from those matrices to the exact ones includes the nonnegative extra $8(\mu-h(U+V)/2)^2/h^3$ on each straight interval, zero on a rigid (affine) trace, in addition to the nonnegative arc corrections identified in 1843. Thus the local matrices, including terminal ones, are positive semidefinite with kernel
$$
 a=\alpha-\omega y,\quad b=\beta+3\omega x,\quad
 q=\xi+\alpha y-\beta x-\tfrac12\omega(3x^2+y^2).                \tag{3}
$$
The exact decomposition adds nonnegative interval remainders. If $e_j^2$ is the squared Euclidean distance of $Y_j$ from (3) plus the squared $H^1$ errors from the minimizing intervals, then
$$
 \sum_{j=0}^{n+1}e_j^2\le C Q .
 \tag{4}
$$
The physical local field is within $C e_j$ in the square-root norm of its closest local rigid data. All constants are for a finite list of cell types.

For the bulk let $L(Y)=W_{\rm right}-W_{\rm left}$. We claim
$$
                Y^\top H Y\ge \Gamma L(Y)^2.                    \tag{5}
$$
Moreover equality is possible with $L=1$, with **identical** $d$ on both cuts. Here is a full stationarity certificate.

Use scaled coordinates $z_k$ for physical unit vectors at angles $k\pi/3-\pi/6$. The sites are $I_k=(z_k+z_{k+1})/3$, $X_k=z_k+z_{k+1}$ except that $X_0,X_3$ are halved. Thus $X_0,X_3$ are the two cut midpoints. Put $D=227+64\lambda$. Define $Y_*$ by the following entries, all divided by $144D$. Under either coordinate reflection $a$ changes sign, $b$ is unchanged, and $q$ changes sign only under $x\mapsto-x$.
$$
\begin{array}{c|rrr}
 &a & b & q\\\hline
 I_0 &0& -6444-1728\lambda &192-496\lambda\\
 I_1 &-10412-3424\lambda &12840+6240\lambda&-2070-1040\lambda\\
 X_0 &\text{unused}&0&777-336\lambda\\
 X_1 &-6948+2304\lambda&25824+14208\lambda&-17610-5520\lambda
\end{array}
$$
The traces on cut $\sigma$ are
$$
 (A,W,B_i,P_i,d_i)=\left(0,\sigma/2,0,\sigma p_*,(b_*,b_*)\right),\qquad
 p_*=\frac{777-336\lambda}{144D},\qquad
 b_*=\frac{25824+14208\lambda}{144D}.
$$
Direct multiplication gives, for all 34 coordinates,
$$
                        H Y_*=\Gamma L^\top .                   \tag{6}
$$
The [exact arithmetic](verify.py) below certifies the identity by polynomial interpolation. Since $L(Y_*)=1$, subtracting $L(Y)Y_*$ and using positivity proves (5) and sharpness. No multiplier for matching $d$ is needed.

For clarity, the matrix operations for (6) are as follows. Join $I_k$ to $I_{k-1}$ and $X_k$ by straight intervals, and $X_{k-1}$ to $X_k$ counterclockwise about $z_k$ for $k=2,5$. Use $U,V$ for the two directed normal projections, $\mu$ for the primitive difference (end minus start). A straight interval of length $\sqrt3 h$ contributes
$$
 (U-V)^2/h+12\big(\mu-h(U+V)/2\big)^2/h^3 .
$$
Indeed, write $s=\sqrt3 z$ in the physical arclength, so the scaled energy is $\int_0^h u_z^2\,dz$ and $\int_0^h u\,dz=\mu$. The minimizing trace is the linear interpolant plus $6(\mu-h(U+V)/2)z(h-z)/h^3$. Its second derivative is constant, so the cross term with any zero-endpoint, zero-integral residual vanishes. Integration gives precisely the stated factor 12.

A unit arc through $2\pi/3$ contributes
$$
 -U^2-V^2-4UV+\frac{3(\mu-U-V)^2}{2-2\lambda/3}
                  +\sqrt3(Uw_{\rm start}-Vw_{\rm end}).
$$
For the arc, the harmonic interpolant $u''+u=0$ with values $U,V$ has integral $\sqrt3(U+V)$ and scaled integral energy $-U^2-V^2-4UV$. The zero-endpoint function $2\cos(s-\pi/3)-1$ has $-u''-u=1$ and integral $2\sqrt3-2\pi/3$; a multiple corrects the integral with the displayed square penalty. Positivity on zero-endpoint, zero-mean errors follows by the periodic inequality since the turn is less than $2\pi$.

These are the constrained minima with endpoint terms, in the scale $\sqrt3\,Q$. Include the cut terms above. In scaled coordinates a unit normal $(\sqrt3 g,h)$ gives $U=3ga+hb$ and $w/\sqrt3=-ha+gb$. Symmetrize the resulting quadratic matrix. After multiplication of (6) by $(3-\lambda)D$ each entry is polynomial of degree at most two. The code checks all entries at $0,1,2$ by rational arithmetic; **no** positivity assertion at those nodes is used.

The physical squared norm of a unit vertical translation of one bulk cell is exactly $M$. There are ten physical vertices. The six central segments contribute $\sqrt3$, the four ordinary spokes and two half bridges contribute $2/\sqrt3+1/\sqrt3$, and the two outer arcs contribute $4\pi/3$ since $u^2+(u')^2=1$ there. For unit horizontal translation the norm is $10+3\sqrt3+4\pi/3$; its inner product with vertical translation is zero by reflection.

## 3. The continuum comparison and a norm estimate

On $[0,1]$ let $\mathcal L=\operatorname{span}\{1,x\}$. The positive variational levels of
$$
              \frac{\|f''\|_2^2}{\operatorname{dist}_{L^2}(f,\mathcal L)^2},
              \qquad f\in H^2(0,1)\pmod{\mathcal L},
 \tag{7}
$$
are $\tau_k^4$. Indeed on $\mathcal L^\perp$ the squared numerator controls the $H^2$ norm by integrating twice and determining the two affine constants from the moments. Compact embedding into $L^2$ and the variational principle give discrete positive eigenvalues. The weak equation extends to affine test functions and hence to all of $H^2$, giving $f''''=\tau^4 f$, $f''=f'''=0$ at each free end by integration by parts. The left conditions give the two modes $\cosh(\tau x)+\cos(\tau x)$ and $\sinh(\tau x)+\sin(\tau x)$. The right determinant, after removing powers of $\tau$, is $2(1-\cosh\tau\cos\tau)$, of matrix rank one at each positive root. Conversely these modes at a positive root satisfy the two orthogonality conditions by integrating the equation. On each positive cosine lobe beyond the first there are two crossings (on the ascending half the product increases, on the descending half $\tan\tau-\tanh\tau$ increases from negative to positive). There is none on $(0,\pi/2)$ since $\tan\tau>\tanh\tau$. Thus $\tau_k\asymp k$.

Hereafter $K=\tau_k\ge1$ and $\delta=K^2/n$ is sufficiently small. A difference $\Delta W_j$ means $W_j-W_{j-1}$, and likewise for other cut entries. All physical norms below include the original junctions. We use $C$ for absolute bounds, allowed to change between displays.

We record a simple sampling fact. For $f\in H^1(0,1)$ with
$\|f\|_2\le C,\ \|f'\|_2\le C K^2$, let $T(f)$ denote **comparison data** consisting of constant vertical translation by $f((j-1)/n)$ in each bulk cell $j$, and by $f(0),f(1)$ in the two terminal cells. These data need not satisfy cut constraints; use the direct sum of the physical cell norms. Suppose an admissible field $F$ satisfies
$$
             \big(N(F-T(f))/n\big)^{1/2}\le C\delta .            \tag{8}
$$
Then
$$
      N_\perp(F)/n=M\,\operatorname{dist}_{L^2}(f,\mathcal L)^2+O(\delta).
 \tag{9}
$$
In fact, the left-endpoint Riemann sum errors for $f^2,f,xf$ are bounded by $1/n$ times the $L^1$ norm of their derivatives, thus $O(\delta)$. Also $\|f\|_\infty^2\le \|f\|_2^2+2\|f\|_2\|f'\|_2=O(K^2)$, so terminal masses divided by $n$ are $O(\delta)$. For rigid projections take the horizontal and vertical translations and $JX/(\sqrt3 n)$ at physical point $X$. In each bulk cell the latter differs by $O(1/n)$ in local norm from vertical translation by $(j-1)/n$, since the local sizes and the norms of unit rigid fields are bounded. In the inner product scaled by $1/n$, the rigid Gram matrix therefore equals, up to $O(1/n)$, the positive horizontal mass in one block and $M$ times the $L^2$ Gram matrix of $1,x$ in the other. The pairings with $F$ are, up to $O(\delta)$, zero horizontally and $M$ times the two moments of $f$ vertically. Moreover $N(F)/n=M\|f\|_2^2+O(\delta)$ by the same estimates. Projecting gives (9). This calculation requires no matching of the comparison data: their norm is the sum over cells and the actual rigid fields are matched.

## 4. From a beam to an admissible chain

Take $f\perp\mathcal L$ in the span of the first $k$ beam modes and normalize $\|f\|_2=1$. Orthogonality gives
$$
       \|f''\|_2\le K^2,\qquad \|f''''\|_2\le K^4 .
$$
On a fixed unit interval $\|h'\|_2\le C(\|h\|_2+\|h''\|_2)$, for example by subtracting the twice-integrated second derivative and estimating the affine part. Thus $\|f'\|_2\le C K^2,\ \|f'''\|_2\le C K^4$, and the elementary supremum inequality from §3 gives $\|f'\|_\infty\le C K^2$, $\|f''\|_\infty^2\le C K^6$.

At $x_i=i/n$ prescribe
$$
 \begin{aligned}
 &W_i=f'(x_i)/(3n),\quad A_i=0,\quad B_0=f(0),\quad P_0=0,\\
 &s_j=\Delta W_j,\qquad
 \Delta B_j=\tfrac32(W_{j-1}+W_j),\qquad
 \Delta P_j=-(B_{j-1}+B_j)/2+2p_*s_j .
 \end{aligned}                                                  \tag{10}
$$
Here $B_i$ is the composite trapezoid approximation to $f(x_i)$, within $C\|f''\|_1/n\le C\delta$ by integrating the error on each interval. Also
$$
 \max_i |W_i|\le C\delta,\quad
 \max_j |s_j|^2\le C K^6/n^4,\quad
 \sum_{j=1}^n s_j^2\le \frac{\|f''\|_2^2}{9n^3},\quad
 \sum_{j=1}^{n-1}|s_{j+1}-s_j|^2\le C K^8/n^5 .               \tag{11}
$$
The third estimate is Cauchy–Schwarz on the integrals of $f''$. For the last, write a second difference of $f'$ as an integral of $f'''$ against a tent of height $1/n$ and width $2/n$, then divide by $3n$ and use bounded overlap.

In bulk cell $j$ take data
$$
                     Y_j=Y_{{\rm rigid},j}+s_j Y_* .
$$
Use (3) with $\alpha=0,\ \omega=(W_{j-1}+W_j)/2,\ \beta=(B_{j-1}+B_j)/2$. Choose $\xi$ to match $P_{j-1}$. In rigid data $q_{M_0}=\xi-\sigma\beta/2-3\omega/8$, so (10) matches $P_j$ too. By the two traces of $Y_*$ all four entries $A,W,B_i,P_i$ match at every bulk join. The last entry $d$ is $s_j(b_*,b_*)$ on both sides of cell $j$. At shared bulk joins replace the two proposed $d$ by their arithmetic mean, changing only the $b_T,b_B$ entries. This does not alter $L$, so the cross term with $Y_j$ vanishes by (6) and rigidity. The extra scaled energy is at most $C\sum |s_{j+1}-s_j|^2$. At either terminal cell take rigid data matching the four entries of its sole cut, then match $d$ by changing $b_T,b_B$; this costs at most $C(s_1^2+s_n^2)$ in total. The horizontal tip velocities remain separate throughout.

Use the minimizing intervals for the final data. All areas are now fixed exactly to first order by the shared primitives. Thus
$$
 \begin{aligned}
 n^3 Q(F)
 &\le \frac{\Gamma}{9\sqrt3}\|f''\|_2^2
              +C(K^6/n+K^8/n^2)\\
 &\le \frac{\Gamma}{9\sqrt3}K^4+C K^4\delta .
 \end{aligned}                                                  \tag{12}
$$
The physical fields are $O(\delta)$ in each cell norm from the translations $T(f)$: the local rigid angular parameter is $O(\delta)$, the vertical translation differs by $O(\delta)$, and the nonrigid data and edits are $O(\max|s_j|)\le C\delta$ by (11). A primitive constant has no physical cost. This proves (8), hence $N_\perp/n=M+O(\delta)$. All choices are linear in $f$ before normalization, giving an injective map of the $k$-dimensional trial space into the quotient when $\delta$ is small. We have proved
$$
                  n^4 g^0_{r,t,k}\le\mathcal B K^4+C K^4\delta . \tag{13}
$$

## 5. From any sufficiently soft field to a beam

Take a $k$-dimensional quotient trial space with maximal quotient at most $C_0 K^4/n^4$, where $C_0$ is a fixed sufficiently large absolute constant. By (13) this includes arbitrarily near-optimal choices. For estimates normalize any nonzero member by $N_\perp=n$, so
$$
       Q\le C_0 K^4/n^3,\qquad
       \sum_{j=0}^{n+1} e_j^2\le C K^4/n^3 .                    \tag{14}
$$
Use the global rigid motion to impose $\sum A_i=0,\ \sum B_i=\sum x_i B_i=0$, summing over $i=0,\ldots,n$. Indeed a single global rigid changes the $A_i$ by one constant and $B_i$ by an arbitrary affine function of $x_i$ independently. Moreover $\sum B_i^2\le Cn$: first take the representative of norm squared $n$, and bound the squared midpoint values by the $H^1$ trace inequality on the disjoint horizontal bridges of fixed length. The affine subtraction is an orthogonal projection onto the complement of sampled affine functions, and cannot increase that sum.

Using the nearest data (3) in each bulk cell as in (4), the exact rigid relations across it give
$$
 |\Delta A_j|+|\Delta W_j|+
 |\,\Delta B_j-\tfrac32(W_{j-1}+W_j)\,|\le C e_j .              \tag{15}
$$
In particular $\max |A_i|+\max |W_i-\overline W|\le C K^2/n=C\delta$ by (14) and Cauchy–Schwarz. Thus
$B_i=B_0+3\overline W\,i+O(n\delta)$
uniformly. Since $B$ is orthogonal to sampled affine functions, the displayed affine part has supremum $O(n\delta)$: its root mean square is bounded by that of the error and controls its supremum with an absolute factor. The latter follows from the sample mean and the variance of $i/n$, which is at least $1/12$. Hence $\max |W_i|\le C\delta$. Equation (15) also yields $\max |\Delta B_j|\le C\delta$, since $\max e_j\le C\delta/\sqrt n$.

Interpolate $3nW_i$ linearly on the mesh to obtain $\theta$ and set
$$
               f(x)=B_0+\int_0^x \theta(y)\,dy .
$$
This construction is linear on the quotient, since the cut gauge is linear and the arbitrary additive primitive constant affects neither $B$ nor $W$. We have $\|f'\|_\infty\le C K^2$, and the maximum error $|f(x_i)-B_i|$ is at most $C\sum_{j=1}^n e_j\le C\delta$ by (15). The midpoint-value square bound and the variation on each mesh interval give $\|f\|_2\le C$. In every cell, including both terminals, the closest rigid data have $\alpha,\omega=O(\delta)$ by reading their single incident cut or one of their two cuts. Their vertical translation differs from the prescribed sample of $f$ by $O(\delta)$ since $b_{M_0}=\beta+3\sigma\omega/2$. By (4) this gives (8) also in this direction. Thus
$$
  \operatorname{dist}_{L^2}(f,\mathcal L)^2=\frac{1+O(\delta)}{M}.
 \tag{16}
$$
In particular the trial space maps to dimension $k$ modulo affine functions.

Now use the exact modulus (5), dropping the nonnegative terminal and remainder costs:
$$
 n^3 Q(F)\ \ge\ \frac{\Gamma}{\sqrt3}n^3\sum_{j=1}^n|\Delta W_j|^2
               =\frac{\Gamma}{9\sqrt3}\|f''\|_2^2 .             \tag{17}
$$
Some vector in the image space has beam quotient at least $K^4$ by (7). For the corresponding normalized chain vector, (16)–(17) give $n^3 Q(F)\ge\mathcal B K^4-C K^4\delta$. Taking near-optimal spaces and using $N_\perp=n$ gives the matching lower estimate for $n^4 g^0_{r,t,k}$. Replacing $n$ by $r=n+2$ changes the relative estimate by $O(1/n)$, absorbed by decreasing the allowed absolute $c$ in (1). This completes the proof.

## 6. Reproduction and context

Run **python3 -IB verify.py** and compare with [replay.txt](replay.txt). The program uses only integers and rational numbers. It builds the 34-variable corrected true bulk matrix from coordinates, checks the vector identity (6) as explained in §2, and computes the two translation masses. For the optional decimal enclosure it uses Machin's identity for $\pi$ with alternating bounds, direct squaring for $\sqrt3$, and the degree-60 cosine and hyperbolic cosine polynomials on $(3\pi/2,2\pi)$ at two rational points below 5. The first omitted absolute term times two bounds each tail, by successive ratios below $1/2$. The signs bracket the first positive root by §3. The program uses monotonicity of $\Gamma$ in $\lambda$ and outward bounds on the remaining factors.

Prior context checked 2026-12-13 UTC: [Fortes, Vaz, Cox and Teixeira, §3.2](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) examine periodic chain buckling; [Ye, Audoly and Lestringant](https://arxiv.org/abs/2404.11316) treat continuum models for networks of elastic beams or springs. The free–free beam characteristic equation is classical; compare [Khasawneh and Segalman](https://arxiv.org/pdf/1811.03222#page=11). Here the input is instead an individual-area constrained family with simultaneous short contacts; the output is a variational spectrum in the specified vertex plus edgewise $H^1$ norm, **not** a dynamical vibration frequency. Neither global minimality, priority nor external verification is claimed.
