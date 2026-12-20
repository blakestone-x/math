# Counting all growing modes at common equilibrium

The [one-probe argument](thermal_clock.md) finds a positive real root. At common equilibrium a winding calculation gives the entire count in the open right half-plane, even with direct mixing and perfect reflection at infinity in the same network.

**Proposed theorem.** Use independent incident thermal clocks with a common profile, either exact Fermi or the common finite sine-window profile, and local currents. Take any finite rational inner scattering matrix, with any finite positive channel counts. All channels of a reservoir have the same state. Join two different reservoirs by an undirected edge whenever a scattering amplitude in either direction is nonzero as a function of energy. Assume each of the $n$ floating reservoirs has a path to a fixed lead. At common equilibrium and arbitrary positive finite storage densities the linearized balance has
$$
    \boxed{n\text{ characteristic roots in }\Re s>0,\text{ counted with multiplicity}.}
$$
It has none on the imaginary axis. Complex roots occur in conjugate pairs. Thus for odd $n$ at least one root is positive real. For $n=1$ the unique growing root is real and simple. In this single-probe case the fixed leads can be at different states, provided the linearization is at a probe equilibrium. The probe derivative only involves its incident source and reflection block.

Normalize to temperature one and potential zero, shifting the energy flux along with the energy origin as in Section 6 of [the thermal-clock proof](thermal_clock.md). Write $J(s)$ for the outgoing particle and energy flux derivative, ordering the variations as all potentials and then all temperatures. The flat inventory derivative contributes $s\,\mathrm{diag}(N,cN)$ with $N$ positive diagonal and $c=\pi^2/3$. More generally the count holds for
$$
     B(s)=J(s)+Y(s),
$$
where $Y$ is real under conjugation, analytic on the open right half-plane, continuous on its finite boundary, with nonnegative Hermitian part there and inside. Assume uniformly on the closed half-plane at infinity
$$
       Y(s)=sL+O(1),\qquad L=L^T\succeq0,\qquad L_{11}>0 ,
$$
where the last condition is positive definiteness in the particle block. For example one may add to ordinary storage a bounded passive transfer function with these continuity properties. The separate [passive storage theorem](passive.md) uses weaker hypotheses for existence of one real mode with one channel.

## 1. No marginal modes

At $s=-2\pi i q$ the harmonic incident covariance connecting energies $y-q/2$ and $y+q/2$ is diagonal in the channel basis, with diagonal entries
$$
        u_j(y)w_q(y),\qquad
        u_j(y)=m_j+y b_j,\qquad
        w_q(y)=\frac{G(y-q/2)-G(y+q/2)}q ,
$$
using the amplitudes of potential and temperature at each source. Use zero amplitudes at fixed leads and $w_0=-G'$. This follows by differentiation of the clock change of variable as in [the moment calculation](source_obstruction.md). For either profile $w_q>0$ and its first two absolute moments are finite. Write $U=\mathrm{diag}(u_j)$ and $S_\pm=S(y\pm q/2)$. Summing the local fluxes over each reservoir and pairing with the conjugate amplitudes gives the real part
$$
 \begin{aligned}
     \Re \left\langle (m,b),J(s)(m,b)\right\rangle
       &=\Re\int w_q\,\mathrm{tr}\big[U^*(U-S_+ U S_-^*)\big]\,dy\\
       &=\frac12\int w_q\,\|U S_- -S_+ U\|_F^2\,dy .
 \end{aligned}
$$
The norm is Frobenius. Unitarity gives the second equality. If this vanishes, a zero amplitude polynomial propagates to every neighbor by the entrywise equality, since a nonzero rational entry vanishes only on a null set. Grounding gives all zero. Thus the Hermitian part of $B$ is positive definite at every point of the imaginary axis.

For the real matrix $B(0)$ the determinant is positive. On the axis use its continuous phase given by the sum of principal arguments of the eigenvalues of $B$. All are in the open right half-plane. This branch is zero at zero by conjugation. For any orthogonal block splitting, phases in this convention add for the first block and its Schur complement. Both are strictly accretive, the latter by evaluation on vectors eliminating the first row. The phase identity holds modulo $2\pi$ by determinants and exactly by continuous interpolation within strictly accretive matrices from the identity.

## 2. The leading two energy terms on the closed half-plane

Write the scattering impulse as $D\delta_0+h(t)\,dt$, $t\ge0$. The constant matrix $D$ is unitary by the real-axis limit, and the regular impulse and its derivatives decay exponentially. With $a,b$ now channel indices, let $a\in i$ denote membership in reservoir $i$, with $n_i$ channels. For floating $i,j$ put
$$
  K_{ij}=n_i\delta_{ij}-\sum_{a\in i,b\in j}|D_{ab}|^2,\qquad
  A_{ij}=\frac{1}{8\pi^2}\sum_{a\in i,b\in j}
                                      \Re(\bar D_{ab}h_{ab}(0)).
$$
In the closed right half-plane, uniformly as $R=|s|\to\infty$, the response has blocks
$$
 \begin{aligned}
    B_{11}&=sL_{11}+O(1),& B_{12}&=sL_{12}+O(\log R),\\
    B_{21}&=O(R),&
    B_{22}&=-\frac{s^2}{48\pi^2}K+s\log R\,A+O(R).
 \end{aligned}                                                    \tag{1}
$$
The response is analytic in the open half-plane, continuous up to the axis, and real under conjugation. We give details of uniformity since a bound in a smaller sector could miss growing roots.

Use the lag kernel of [the several-probe calculation](multigrowth.md), with the same complex continuation. For a temperature variation at channel $b$, the incident covariance at $(-r,0)$, $r>0$, per unit amplitude, is
$$
    -i b_s(r),\qquad b_s(r)=k(r)(1+e^{-sr})/2+k'(r)(1-e^{-sr})/s.
$$
For a potential variation it is $2\pi k(r)(1-e^{-sr})/s$. Reversing time order replaces $-i$ by $i$ with $s$ unchanged. Delaying both times by $t$ multiplies by $e^{-st}$. Near zero,
$k(r)=1/(2\pi r)+O(r)$ and $k'(r)=-1/(2\pi r^2)+O(1)$. Thus for $0<r<1$
$$
      b_s(r)=\frac{f(sr)}{2\pi r}+O(r),\qquad
      f(z)=(1+e^{-z})/2-(1-e^{-z})/z .
$$
Here $f(z)=O(\min(|z|^2,1))$ on $\Re z\ge0$. The absolute integral against an exponentially decreasing weight is $O(1+\log R)$ for $R\ge1$, and the potential kernel stays bounded. On bounded sets of $s$ the cancellation at zero gives local integrable domination. These formulas also justify analyticity and continuity through all regular convolutions by integration, with time derivatives on regular impulses as below.

For $\rho=s/R$,
$$
        \int_0^1 f(sr)\,\frac{dr}{r}=\tfrac12\log R+O(1).
$$
Indeed the part below $1/R$ is bounded. Above it only the constant term contributes at logarithmic order. The integral of $e^{-\rho u}/u$ from 1 to $R$ is bounded by three by integration by parts, even for purely imaginary $\rho$. The remaining term is bounded by integrating $2/u^2$.

Consequently the single convolution in the first time variable by $h_{ab}$ gives on the diagonal at zero
$p=-i h_{ab}(0)\log R/(4\pi)+O(1)$
in the thermal column. Its first time derivative is $O(1+\log R)$, by moving differentiation to the impulse including the boundary value. By the diagonal exponential factor the difference of the two partial derivatives is then $-sp+O(1+\log R)$. A convolution in the second variable by $\bar h_{ab}$ gives the coefficient-conjugated expression $p^\sharp$ and opposite derivative sign. Since the outgoing covariance is subtracted, the single convolutions contribute
$$
    \frac{i s}{4\pi}(\bar D_{ab}p-D_{ab}p^\sharp)+O(1+\log R)
       =\frac{s\log R}{8\pi^2}\Re(\bar D_{ab} h_{ab}(0))+O(R)
$$
to the energy derivative. For the potential column the single-convolution energy contribution is $O(R)$. Double convolutions and both derivatives are at most $O(1+\log R)$ in either case by differentiation on the two impulses and integration first in the smaller delay. Finally the direct incident flux derivative has columns $(1,0)$ and $(0,v-s^2/(48\pi^2))$ for $v=\int y^2(-G'(y))\,dy$ by Section 6 of the thermal-clock proof. Combining these terms gives (1).

## 3. What the direct matrix misses

For any complex vector $z$ on reservoirs, zero at the leads, write $z_a$ also for its value on channel $a$. Unitarity gives
$$
     \Re\,z^*K z=\tfrac12\sum_{a,b}|D_{ab}|^2|z_a-z_b|^2 .
$$
Thus $K$ and $K^T$ have the same kernel $Z$, spanned by the indicators of the connected components of the graph for $D$ alone that contain no lead. Indeed the quadratic form forces constancy and each such indicator is annihilated by both matrices by the row and column identities. On $Z^\perp$, $K$ restricts to a strictly accretive real matrix $K_1$ of size $k=\mathrm{rank}\,K$ and positive determinant.

In the orthonormal basis of normalized indicators, the compression $A_0$ of $A$ to $Z$ is diagonal. Its entries are strictly negative. For each such component $I$ of reservoirs the entry is
$$
     -\frac1{8\pi^2 |I|}
          \sum_{b\in I}\sum_a\int_0^\infty |h_{ab}(u)|^2\,du .
$$
The sum over $b$ includes all its channels. To see this, the column identity for the unitary convolution at positive lag $r$ gives
$$
    \sum_a\bar D_{ab}h_{ab}(r)
      =-\sum_a\int_0^\infty\overline{h_{ab}(u)}h_{ab}(u+r)\,du .
$$
Pass to $r=0$ from above. If all these regular columns vanished, all channels of $I$ would already scatter solely within $I$ by $D$. Unitarity at each energy would also prevent scattering into $I$ from outside, contradicting the path hypothesis for $S$.

## 4. Winding

Eliminate the particle block at large $R$. This changes the thermal block by $O(R)$. In the thermal split $Z^\perp\oplus Z$, eliminate the first block, whose inverse is $O(R^{-2})$. The off-diagonal blocks are $O(R\log R)$, so this second elimination costs only $O(\log^2 R)$. The three successive diagonal blocks in this factorization have uniform leading terms
$$
        sL_{11},\qquad -s^2 K_1/(48\pi^2),\qquad s\log R\, A_0 ,
$$
meaning convergence after division by the indicated scalar factors. Omit blocks of size zero. Hence for a real constant $a>0$
$$
     \det B(s)=(-1)^n a\,s^{2n+k}(\log R)^{n-k}(1+o(1)).
$$
In particular the determinant stays nonzero near infinity throughout the closed right half-plane. From $-iR$ around the right semicircle to $iR$ the phase change is $(2n+k)\pi+o(1)$.

At $iR$ the three phase sums of Section 1 tend respectively to
$n\pi/2$, $0$, $-(n-k)\pi/2$. Indeed after positive scalar rescalings the limits are $iL_{11}$, $K_1$ and $iA_0$, whose spectra avoid the closed negative real axis. Reality and strict accretivity give zero sum for $K_1$. Thus the downward return along the axis has phase change $-k\pi+o(1)$ by conjugation. The total winding tends to $n$ and is an integer. The argument principle applies also for continuous boundary values by shifting the compact contour a little to the right, using nonvanishing and uniform continuity near the boundary. This proves the count.

This calculation concerns a linear characteristic determinant. It gives no nonlinear existence theorem or experimental prediction beyond the continuum assumptions. The growth rates need not fall in the bandwidth where a physical feedback law is applicable.
