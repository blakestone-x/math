# Two low spectral branches in a chain of planar flowers

**Abstract.** For the marked-limit bubble chains of [1843](https://github.com/blakestone-x/math/tree/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843) we find two different mechanisms for small fixed-area second variations. Bending costs order four in wave number; the next branch, axial extension, costs order two. A periodic comparison with bounded **counting** error gives the leading law at every sublinear index and a strict second-order correction above the square-root crossover. We use the actual continuum edge fields with the vertex plus edgewise $H^1$ norm. The periodic calculation is a comparison, not an assertion that the finite chains have periodic ends.

## 1. The two laws

Let $r\ge3$, $t=0,\ldots,4$. Use exactly the bare and terminally decorated marked references of [1850, §§1–2](https://github.com/blakestone-x/math/blob/dbb836b60510c112ab2a2fd2358e9f04c185b77a/Square-Partitions/flower-chain-free-beam-spectrum-1850/theorem.md), with $r$ fans, $5r+2+t$ bounded faces and unit pressures and tensions. A vanishing contact has two distinct marks. A field assigns a velocity $V$ to each junction and a signed right-normal velocity $u$ in $H^1$ to each positive interval, with endpoint projections agreeing. Use oriented tangent $\tau$, signed curvature $\kappa$, right normal $-J\tau$ for positive quarter-turn $J$, and endpoint component $w=V\cdot\tau$. At a vanishing contact retain its two endpoint terms at curvature one in positive bounded-face orientation, impose equal normal projections but not equal tangential projections, and set its integrals to zero. Impose zero directed sum of normal integrals on every bounded face. Let
$$
 Q=\sum_e\left[\int_e(|u'|^2-\kappa^2 u^2)-\kappa[uw]_{\rm start}^{\rm end}\right],
 \qquad
 N=\sum_v|V_v|^2+\sum_e\int_e(u^2+|u'|^2).
$$
Use the physical vertices, including all marks but not artificial subdivisions. Let $N_\perp$ be $N$ minimized over addition of a global infinitesimal translation and rotation. Write $g_k=g^0_{r,t,k}$ for the infimum of the maximal $Q/N_\perp$ over $k$-dimensional subspaces modulo those motions, and
$$
                         C_{r,t}(z)=\#\{k\ge1:g_k<z\}.
$$
All inequalities in the count are **strict**.

Define the following constants, with subscript $b$ for bending and $a$ for axial:
$$
 \begin{array}{ll}
 \lambda=\pi/\sqrt3,& n=r-2,\\
 M_b=10+2\sqrt3+4\pi/3,& M_a=10+3\sqrt3+4\pi/3,\\
 \displaystyle\Gamma_b=\frac{1510+620\lambda}{227+64\lambda},
 &\displaystyle\Gamma_a=\frac{5067+2226\lambda}{7(51+14\lambda)},\\[4pt]
 \displaystyle\mathcal B=\frac{\Gamma_b}{9\sqrt3 M_b},
 &\displaystyle\mathcal A=\frac{\Gamma_a}{3\sqrt3 M_a}.
 \end{array}                                                        \tag{1}
$$

**Theorem 1 (finite-size counting law).** There are two even real analytic branches near $\theta=0$, defined by a single bulk cell in §4, with
$$
 z_b(\theta)=\mathcal B\theta^4+O(\theta^6),\qquad
 z_a(\theta)=\mathcal A\theta^2+O(\theta^4).
                                                                    \tag{2}
$$
Use their positive local inverses $\theta_b(z),\theta_a(z)$ and set
$q_*(z)=(\theta_b(z)+\theta_a(z))/\pi$. For an absolute $z_0>0$, all $0<z\le z_0$, and all these chain lengths and terminal counts,
$$
                 -12\ \le\ C_{r,t}(z)-n q_*(z)\ <\ 10 .           \tag{3}
$$
In particular
$$
 C_{r,t}(z)=\frac r\pi
 \left[(z/\mathcal B)^{1/4}+(z/\mathcal A)^{1/2}+O(z^{3/4})\right]+O(1).
                                                                    \tag{4}
$$
The second term in the count is not a boundary correction.

**Theorem 2 (individual levels).** For $k\to\infty$ with $k/r\to0$ put $x=\pi k/r$. Then
$$
        g^0_{r,t,k}=\mathcal B x^4
          \left[1-4\sqrt{\mathcal B/\mathcal A}\,x
                    +O\big(x^2+1/k\big)\right].                     \tag{5}
$$
The coefficient of $x$ is therefore resolved when $\sqrt r\ll k\ll r$, meaning $k/\sqrt r\to\infty$ and $k/r\to0$. For the $k$-th positive root $\tau_k$ of $\cos\tau\cosh\tau=1$, and any integer $K=K(r)\ge1$ with $K=o(r)$,
$$
      \max_{\substack{1\le k\le K\\0\le t\le4}}
        \left|\frac{r^4 g^0_{r,t,k}}{\mathcal B\tau_k^4}-1\right|
                   =O(r^{-1/3}+K/r).                              \tag{6}
$$
The assertions concern the specified marked reference. At each fixed $r,t$ nearby actual equilibria have convergence of each fixed level by 1843. We make no assertion of uniformity for actual configurations in an $r$-independent neighborhood, or about a dynamics or a perimeter minimum.

## 2. Exact local elimination at a spectral parameter

We record the input from 1843 and 1850, using the [straight-edge correction 1853](https://github.com/blakestone-x/math/blob/1731b0326f87d2b7a8cf1cecf3d8c2fac882e9d4/Square-Partitions/straight-edge-reduction-erratum-1853/README.md). There are $n$ identical bulk cells and two terminal cells from a fixed finite list. Split each horizontal bridge midway; integrals of the squared norms are additive and continuity of the normal component suffices for $H^1$ matching. With positions $(\sqrt3 x,y)$ relative to a cell center, use velocities $(\sqrt3 a,b)$ and a primitive $q$ such that $\int_{v\to w}u=\sqrt3(q_w-q_v)$. The area constraints are equivalent to the existence of this primitive by the cycle space of the marked planar graph. It is unique up to a constant. At a vertical cut $x=\sigma/2$ with $\sigma=+1$ on the right or $-1$ on the left, denote the sites of heights $3/2,0,-3/2$ by $T,M,D$ respectively. The middle site is a subdivision with no $a$ variable. The only matching conditions are equality of the neighboring cells' $b,q$ at these three sites. Use six coordinates for the cut:
$$
 \begin{split}
 A&=(q_T-q_D)/3,\quad W=-4(q_T+q_D-2q_M)/9,\quad B=b_M,\quad P=q_M,\\
 d&=(b_T-b_M,b_D-b_M).
 \end{split}                                                       \tag{7}
$$
In particular the two tip horizontal velocities on **one** side are local variables not imposed on the other. In each cell add to the surviving scaled endpoint and interval terms for $\sqrt3 Q$ the cut share and telescoping correction
$$
             3\sigma(b_T a_T-b_D a_D)
             -\sigma[6 A(b_T-b_D)-3 W(b_T+b_D-2b_M)] .
$$
Here and below the first share is the contribution of the vanishing contacts, not counted again. The second part sums to zero across matches.

For each cell minimize $\sqrt3(Q-zN)$ at fixed local data $Y=(a,b,q)$ using these shares and the local vertex norms. Denote the resulting real symmetric matrix by $H(z)$ for the bulk and by the analogous matrices for the ends. This reduction preserves the **whole negative index**, meaning the maximal dimension of a linear subspace on which the form is negative definite. To see this, on a surviving interval of length $\ell$ the remainder after matching the two projections and integral has zero endpoints and zero mean. Since $\ell\le\pi$ and $|\kappa|\le1$,
$$
 \int\!\big[(1-z)|v'|^2-(\kappa^2+z)v^2\big]
        \ \ge\ \frac{3-5z}{4}\int |v'|^2\quad(0\le z<3/5)
$$
by the mean-zero periodic inequality on that interval. These remainders have a fixed coercive norm. Take any bounded linear lifting of the data by a line plus an interior bump. Completing the square on the remainder Hilbert space gives an exact splitting into a minimized form and a positive form. More explicitly, in the inner product of the remainder energy at $z=0$ the linear equation for the correction has operator $I-zT$ for bounded self-adjoint $T$ and a right side affine in $z$ and linear in the data. The norm-convergent geometric series near zero proves existence, uniqueness and analytic dependence, uniformly for the finite list of intervals. Thus all reduced matrices are analytic near zero; the derivative of a minimized cell cost at $z=0$ is $-\sqrt3$ times its physical squared norm at the zero-parameter minimizer, by stationarity. A negative plane projects injectively onto a negative plane of the reduced form, and conversely the minimizing lift realizes each such plane. These conclusions do not require the continuum spectrum to have compact resolvent.

By 1843 §2 and its [terminal argument](https://github.com/blakestone-x/math/blob/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843/ends.md), with the correction just cited, every local $H(0)$ is nonnegative with precisely this kernel:
$$
 a=\alpha-\omega y,\qquad b=\beta+3\omega x,\qquad
 q=\xi+\alpha y-\beta x-\omega(3x^2+y^2)/2 .                       \tag{8}
$$
The actual minimizing interval traces for (8) are rigid ones. At a cut,
$$
 (A,W,B,P,d)=(\alpha,\omega,\beta+3\sigma\omega/2,
                       \xi-\sigma\beta/2-3\omega/8,0).
                                                                    \tag{9}
$$
In particular imposing all six cut entries zero removes this kernel. Each terminal matrix is strictly positive on that restricted space for small $|z|$.

## 3. A bounded index cost for closing the bulk

Take $0<z\le z_0$ with $z_0$ decreased as needed in the proof. Let $I_o$ denote the negative index of the reduced open chain. The primitive gauge is in the radical at all $z$. Before reduction, split off the three global rigid directions by physical $N$-orthogonality; these directions are in the radical of $Q$ and strictly negative for $Q-zN$. In their complement the negative index is exactly $C_{r,t}(z)$: a finite-dimensional negative plane has strict maximum quotient below $z$ by compactness of its unit sphere, and $g_k<z$ gives such a plane by the infimum definition. Hence
$$
                            I_o=C_{r,t}(z)+3 .
$$
Now form an auxiliary periodic system of just the $n$ bulk cells. Match (7) cyclically including $P$, so the primitive itself is periodic. Write $I_p$ for its negative index. This system is not claimed to model a physical ring. Impose zero on the two endpoint cuts of the bulk in the open system and on a single chosen cut in the periodic one. Both yield the same restricted bulk form; in the open problem the two terminal forms decouple and are positive by (9). The common negative index $I_d$ therefore satisfies
$$
                 I_d\le I_o\le I_d+12,\qquad
                 I_d\le I_p\le I_d+6 .
$$
Indeed intersecting any negative plane with a subspace of codimension at most $h$ loses at most $h$ dimensions. Consequently
$$
                      -9\le C_{r,t}(z)-I_p\le9.                  \tag{10}
$$
The continuum degrees of freedom on the ends have not been discarded by a rank assumption: their positive remainders were eliminated before this comparison.

## 4. The two periodic branches

Use complexified coordinates with Hermitian forms; complexification preserves the negative index of a real symmetric matrix. The unitary discrete Fourier transform in the $n$ cells splits the periodic index into the sum over phases $\eta=e^{i\theta}$, $\theta=2\pi j/n$ taken modulo $2\pi$. In one block use a single bulk cell whose right cut equals $\eta$ times its left cut. Indeed the matching constraints transform into these six equations and the quadratic sum into the sum of the individual cell forms by orthogonality. Conjugate pairs both count, with no additional factor.

There is a necessary distinction at the zero phase. If $\eta\ne1$, subtract the left $P$ from every primitive in the cell and work in the coordinates
$$
 P_L=0,\qquad P_R=p\ \text{free},\qquad
 (A,W,B,d)_R=\eta(A,W,B,d)_L .                                    \tag{11}
$$
This is an invertible change: add $p/(\eta-1)$ to all primitives to undo it. It does not change either form since only primitive differences occur. The resulting matrices in independent coordinates are real analytic in $(\theta,z)$, even through phase zero, since (11) introduces no division there. At $\eta=1$ this extension will be called the **relaxed** block, not the actual periodic zero mode.

At $z=0$ and $\eta\ne1$ there is no kernel: (9) first forces $\alpha=\omega=0$, then $\beta=0$ and the primitive gauge is fixed by (11). Positivity persists on any compact set of phases away from zero for small $z$. At the true periodic $\eta=1$, (9) gives $\omega=0$ from equality of $B$ and $\beta=0$ from equality of $P$. The additive primitive gauge is still null. The remaining zero direction is just horizontal translation, with negative derivative of the cost in $z$. Thus this block contributes exactly **one** negative direction for sufficiently small positive $z$, by positivity on a complement. In the relaxed block at zero, by contrast, $p=-\beta$ is allowed and the two translations survive.

Reflect across the horizontal axis. The operation on reflected sites is $(a,b,q)\mapsto(a,-b,-q)$; the primitive changes sign because a reflection reverses the right normal for a transported orientation. Reversing an edge orientation when necessary changes both signs again in the primitive equation. Both cell forms are invariant, as can also be checked in the cut terms by interchanging $T,D$. In (7), $A$ is even, $W,B,P$ are odd and $d\mapsto(-d_2,-d_1)$. This involution preserves (11) and splits its form into orthogonal even and odd sectors.

In the even sector fix $A_L=1$, in the odd sector fix $B_L=1$. For each, minimize the cell cost in the remaining variables, defining scalar functions $m_a(\theta,z),m_b(\theta,z)$ respectively. This is a positive-complement elimination near $(0,0)$: the two translations span the relaxed kernel there and each normalization picks out one of them. Independent coordinates in (11) can be taken as the left entries other than $P_L$, the right $p$ and the free local variables. Reflection permutes or changes signs of these coordinates independently of the parameters, so the sector dimensions are fixed. Inversion of the positive submatrix gives analytic scalar functions for real $(\theta,z)$. They are even in $\theta$ by conjugation. A sector contributes one negative direction exactly when its scalar is negative.

At $(0,0)$ both functions vanish. By stationarity in all eliminated variables,
$$
          \partial_z m_a(0,0)=-3\sqrt3 M_a,\qquad
          \partial_z m_b(0,0)=-\sqrt3 M_b .                        \tag{12}
$$
Indeed $A=1$ represents horizontal speed $\sqrt3$, and $B=1$ vertical speed one. The unit translation masses in (1) are those of 1850 §2, including all ten physical vertices in a bulk cell. By the implicit function theorem each scalar has a unique local zero $z_\nu(\theta)$, $\nu=a,b$, analytic and even, and is negative exactly for $z>z_\nu(\theta)$ in a small common neighborhood. We next compute these branches at low phase.

## 5. The two exact cell constants

Write $P_0(Y)=Y^*H(0)Y$ for a bulk cell and $\Delta$ for right minus left. Let $L_a=\Delta A$, $L_b=\Delta W$. We use
$$
 H(0)Y_\nu=\Gamma_\nu L_\nu^{\mathsf T},\qquad
                  L_\nu(Y_\nu)=1,\qquad \nu=a,b .                \tag{13}
$$
Here $Y_\nu$ are real data. Subtracting $L_\nu(Y)Y_\nu$ immediately gives $P_0(Y)\ge\Gamma_\nu|L_\nu(Y)|^2$ by positive semidefiniteness. The odd solution $Y_b$ is exactly that certified in 1850 §2. In (7) its traces at cut $\sigma$ are $(0,\sigma/2,0,\sigma p_b,(d_b,d_b))$, with constants $p_b,d_b$ independent of the cut.

For completeness here is the full even solution $Y_a$. Use the scaled coordinates of §2, taking the unit vectors $z_j$ of physical arguments $j\pi/3-\pi/6$ in those coordinates. Put $I_j=(z_j+z_{j+1})/3$, $X_j=z_j+z_{j+1}$ except that $X_0,X_3$ are halved to give the two cut midpoints. All indices are modulo six. Divide the following entries by $252(51+14\lambda)$:
$$
 \begin{array}{c|rrr}
          &a&b&q\\\hline
 I_0 &3090+1148\lambda&0&0\\
 I_1 &5964+2044\lambda&-9054-3192\lambda&1521+546\lambda\\
 X_0 &\text{unused}&0&0\\
 X_1 &3402-1764\lambda&-9828-6552\lambda&9639+2646\lambda
 \end{array}
$$
Upon changing the sign of $x$ negate $a,q$, and upon changing the sign of $y$ negate $b,q$. This specifies all 34 entries. Its two cut traces are $(\sigma/2,0,0,0,(d_a,-d_a))$ where $d_a$ is the $b$ value at $X_1$. Direct multiplication gives (13).

The following spells out the arithmetic for this identity. For velocity $(\sqrt3 a,b)$ and normal $(\sqrt3 g,h)$ use $U=3ga+hb$ and $w/\sqrt3=gb-ha$. Join $I_j$ to $I_{j-1}$ and $X_j$ with lines; for $j=2,5$ join $X_{j-1}$ to $X_j$ by a counterclockwise arc centered at $z_j$. With $\mu$ the end minus start difference of $q$, and $U,V$ the two directed endpoint normal projections, the scaled cost per line of length $\sqrt3 l$ is
$$
                    (U-V)^2/l+12(\mu-l(U+V)/2)^2/l^3.
$$
The scaled cost per surviving arc is
$$
     -U^2-V^2-4UV+\frac{3(\mu-U-V)^2}{2-2\lambda/3}
                  +\sqrt3(Uw_{\rm start}-Vw_{\rm end}).
$$
These are the true minima of 1850 §2. Include the cut shares and corrections of §2 above. For any basis vector $e$, the coordinate of $H(0)Y_\nu$ is
$[P_0(Y_\nu+e)-P_0(Y_\nu-e)]/4$. Clearing $3-\lambda$ and the respective vector denominator gives a polynomial of degree at most two in $\lambda$ in the difference of the two sides of (13), by bilinearity. Checking $\lambda=0,1,2$ suffices; the [rational certificate](verify.py) does this for both vectors on **every** coordinate. Positivity at the three interpolation points is not needed.

## 6. Computing the branch orders

Let $\delta=\eta-1$. In the normalized even sector the lower bound is $\Gamma_a|\delta|^2$ at $z=0$. To attain it to leading order take rigid data (8) with $\alpha=(1+\eta)/2$ and $\beta=\omega=\xi=0$, and add $\delta Y_a$. All constraints of (11) hold except that the right $d$ equals the left $d$ rather than $\eta$ times that value. Correct the right $b_T,b_D$ by precisely this difference, of size $O(|\delta|^2)$. The edit is in the even sector, keeps $L_a$ unchanged, and by (13) and the rigid kernel has zero mixed cost with the provisional data. Its cost is $O(|\delta|^4)$, so
$$
                  m_a(\theta,0)=\Gamma_a\theta^2+O(\theta^4).
                                                                    \tag{14}
$$

In the normalized odd sector write $w=W_L$ (only here $w$ is a cut variable), and put
$$
               w_*=\frac{2\delta}{3(1+\eta)},\qquad s=\delta w_*.
$$
Take rigid data with $\alpha=0$, $\omega=(1+\eta)w_*/2$, $\beta=(1+\eta)/2$ and add $sY_b$. Choose $\xi$ to set $P_L=0$; $P_R$ is free. By (9) these give $B_L=1,B_R=\eta$, $W_L=w_*,W_R=\eta w_*$. Again only the right $d$ needs correction, now of size $O(|\delta|^3)$ since the uncorrected values equal $s(d_b,d_b)$ on each side. The edit to $b_T,b_D$ is odd and preserves $L_b$. Thus the cost is at most $\Gamma_b|s|^2+O(|\delta|^6)$.

For a matching lower bound the shear functional
$$
                R(Y)=\Delta B-\tfrac32(W_R+W_L)
$$
vanishes on both the rigid data (8) and $Y_b$. Consequently
$$
       P_0(Y)\ge\Gamma_b|\Delta W|^2+c_1 |R(Y)|^2
$$
for an absolute $c_1>0$: apply the positive-complement norm bound to $Y-L_b(Y)Y_b$ and use (13). Under (11) in the normalized odd sector, $\Delta W=\delta w$ and $R=\tfrac32(1+\eta)(w_*-w)$. For small $\theta$ this gives a lower bound $\Gamma_b|\delta|^2|w|^2+c_2|w-w_*|^2$ for $c_2>0$. Minimizing explicitly gives
$$
  m_b(\theta,0)\ \ge\
  \frac{\Gamma_b|\delta w_*|^2}{1+\Gamma_b|\delta|^2/c_2}.
$$
Since $|\delta w_*|^2=\theta^4/9+O(\theta^6)$, we obtain
$$
                  m_b(\theta,0)=\Gamma_b\theta^4/9+O(\theta^6).       \tag{15}
$$
Combining (12), (14), (15) and analyticity, the coefficient of $z$ in each scalar differs from its zero-phase value by $O(\theta^2)$ by evenness, and all remaining terms are $O(z^2)$. This proves (2) with exactly the constants (1).

## 7. Counting and inversion

Analyticity and (2) give strict increase of both branches on a small positive phase interval. Shrink $z_0>0$ so that the zeros used are interior to this interval and the other phases have no negative index, as shown in §4. In particular $0<\theta_\nu(z)<\pi$ for $0<z\le z_0$. On the $n$-point phase grid the number of nonzero phases of absolute argument strictly below $\theta_\nu(z)$ is
$$
                   2\left(\left\lceil\frac{n\theta_\nu(z)}{2\pi}\right\rceil-1\right).
$$
This also handles phases exactly at an endpoint and $n=1,2$. Summing the two counts and adding the **one** true zero-phase negative direction gives $-3\le I_p-nq_*(z)<1$. Equation (10) proves (3). The inverse Taylor laws are
$$
 \theta_b(z)=(z/\mathcal B)^{1/4}+O(z^{3/4}),\qquad
 \theta_a(z)=(z/\mathcal A)^{1/2}+O(z^{3/2}),
$$
which imply (4) on replacing $n$ by $r$ at bounded additive cost. In particular for any fixed $0<y<q_*(z_0)$ and $k/r\to y$, one also has $g_k\to q_*^{-1}(y)$ by strict monotonicity and (3).

For $k\to\infty,\ k/r\to0$, (3) gives $g_k\to0$ and $0<g_k<z_0$ eventually, using the positive gap in 1843. At $z=g_k$ the count is at most $k-1$ and just above it the count is at least $k$. Thus $nq_*(g_k)=k+O(1)$ by continuity, regardless of multiplicity. Put $u=(g_k/\mathcal B)^{1/4}$ and $x=\pi k/r$. Then
$$
              u+\sqrt{\mathcal B/\mathcal A}\,u^2+O(u^3)
                       =x+O(1/r).
$$
First $u\sim x$, then $u=x-\sqrt{\mathcal B/\mathcal A}\,x^2+O(x^3+1/r)$. Taking the fourth power proves (5). In particular the negative correction on this scale comes from a positive number of axial levels, not a change of the bending modulus.

Finally $\tau_k=\pi k+O(1)$ from the free-beam root count in 1850 §3. For $k\le r^{1/3}$ the uniform bound (1) of 1850 is $O(r^{-1/3})$ in (6), while for $r^{1/3}<k\le K$ equation (5) and the root comparison give $O(K/r+r^{-1/3})$. All estimates are uniform over the five terminal choices. This proves (6).

## Reproduction and prior context

Run **python3 -IB verify.py** with assertions enabled and compare with [replay.txt](replay.txt). The code needs only the standard library. The proof uses the exact identities (13), not extrapolation from a numerical chain spectrum. The additional discrete-phase checks illustrate the strict counting convention.

Context checked 2026-12-13 UTC. [Fortes, Vaz, Cox and Teixeira, §3.2](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) consider buckling of chains in a periodic box. [Exner, Kuchment and Winn](https://arxiv.org/pdf/1006.3001#page=3) discuss Floquet phases for periodic quantum graphs; we do not assume a general spectral-edge rule. Discrete Fourier decomposition and codimension bracketing are standard tools. The calculation here concerns the area-constrained second variation of a specified marked cluster, including its actual endpoint products and the periodic primitive constraint, not a quantum-graph Laplacian. We make no priority, formal verification or external peer review claim.
