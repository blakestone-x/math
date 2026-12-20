# Exact growing root count under arbitrary passive loading

Keep the flux derivative $J$, normalization, source profiles, grounding and channel conventions of [the equilibrium count](count.md). Let $\mathcal H=\{s:\Re s>0\}$ and write $\operatorname{Herm} M=(M+M^*)/2$.

**Proposed theorem.** For every $2n$ by $2n$ matrix function $Y$ analytic in $\mathcal H$ with $\operatorname{Herm}Y(s)\succeq0$ there, the determinant
$$
                   \det B(s)=\det(J(s)+Y(s))
$$
has **exactly $n$ zeros in $\mathcal H$, counted with multiplicity**. There are no assumptions on boundary values, behavior at infinity, rationality, strict positivity or rank of $Y$. The result includes zero loading. Zeros stay away from each compact segment of the imaginary axis. For a real response $Y(\bar s)=\overline{Y(s)}$, conjugate symmetry gives at least one positive real zero for odd $n$, and a unique simple growing root, real and positive, for $n=1$. The single-probe conclusion also applies with unequal fixed leads at a probe equilibrium, since only the probe's reflected response enters $J$.

The count concerns the whole network. Modes can mix probes. Interpreting them as exponential responses requires the stated linearized flux and admittance laws to apply on the corresponding histories. In particular the continuum high-frequency assumptions matter.

## 1. The thermal part of the inverse at large positive real frequency

Use particle and thermal block indices $1,2$. Retain $K,A,Z$ from [the equilibrium count](count.md), let $P$ be the orthogonal projection onto $Z$ and $Q=I-P$. Define
$$
           H_{ij}=\sum_{a\in i,b\in j}\Im(\bar D_{ab}h_{ab}(0)).
$$
On the real line $s\to+\infty$ the sharper block estimates are
$$
 \begin{aligned}
   J_{11}&=K-16\pi^2 A(\log s)/s+O(1/s),\\
   J_{12}&=-H(\log s)/(2\pi)+O(1),\\
   J_{21}&=-H(\log s)/(2\pi)+O(1),\\
   J_{22}&=-s^2 K/(48\pi^2)+s\log s\, A+O(s).
 \end{aligned}                                                    \tag{1}
$$
The last estimate is already in the equilibrium count. For the others apply Section 2 of [the single-channel passive bound](passive.md) separately to each impulse entry. The single regular convolution columns are $h_{ab}(0)(\log s)/s+O(1/s)$ and $-i h_{ab}(0)(\log s)/(4\pi)+O(1)$. The particle row subtracts twice the real part after multiplication by $\bar D_{ab}$. The energy row in the potential column takes the imaginary part after multiplication by $-s\bar D_{ab}/(2\pi)$, up to $O(1)$. The double regular convolution is $O((\log s)/s^2)$ in the potential column with bounded first derivatives and $O((\log s)/s)$ in the temperature column. This gives (1) upon summing channels.

Both $P H=0$ and $H P=0$. Indeed the column and row unitarity identities give
$$
 \sum_a\bar D_{ab}h_{ab}(0)=-\sum_a\int_0^\infty |h_{ab}(t)|^2dt,\qquad
 \sum_b\bar D_{ab}h_{ab}(0)=-\sum_b\int_0^\infty |h_{ab}(t)|^2dt .
$$
The row version follows also by applying the column version to the transposed scatterer. A component indicator spanning $Z$ sums either all nonzero terms of a row or column, or none. Thus
$P J_{12}=O(1)$ and $J_{21}P=O(1)$.
Since $\operatorname{Herm}K$ is strictly positive on the $Q$ subspace and $PAP$ strictly negative on the $P$ subspace, (1) gives, for some $c>0$ and large $s$,
$$
 \operatorname{Herm}J_{11}\succeq c(Q+\ell P),\qquad
 \operatorname{Herm}J_{22}\preceq -c s\log s\, I,\qquad
 \ell=(\log s)/s .
$$
Indeed after dividing the second bound's matrix by $s^2$, both estimates use the same absorption of $O(\ell)$ off-diagonal blocks into the positive order-one bound on the $Q$ subspace at an $O(\ell^2)$ cost on $P$.

For $y=\operatorname{Herm}Y_{11}(s)$ we have
$$
 \|Y_{22}(s)\|=O(s),\qquad
 \|Y_{12}(s)^*u\|+\|Y_{21}(s)u\|
       \le C\big(\|u\|+\sqrt{s\,u^*yu}\big).                       \tag{2}
$$
In fact the positive kernel in Section 1 of [the passive bound](passive.md) gives
$$
 |v^*(Y(s)+Y(1)^*)w|^2
   \le (s+1)^2 (v^*\operatorname{Herm}Y(s)v)
                (w^*\operatorname{Herm}Y(1)w)/s .
$$
Taking $v=w$ unit and using the real part on the left gives
$\|\operatorname{Herm}Y(s)\|\le4s\|\operatorname{Herm}Y(1)\|$ for $s\ge1$. Taking arbitrary unit vectors now yields $\|Y(s)\|=O(s)$. Use a particle vector $v=(u,0)$ and unit thermal $w$ for the first mixed term, and repeat with the analytic passive function $Y(\bar z)^*$ for the other.

Set $M=Q+\ell P+y$. Then $M^{-1/2}B_{11}M^{-1/2}$ has Hermitian part bounded below by a positive constant times the identity, hence bounded inverse. Moreover
$$
      \|M^{-1/2} B_{12}\|+\|B_{21}M^{-1/2}\|=O(\sqrt s).
$$
For $Y$ this follows from (2) with $u=M^{-1/2}v$, $\|u\|\le\ell^{-1/2}\|v\|$ and $u^*yu\le\|v\|^2$. For $J$ use $P H=H P=0$ and $\|Q u\|\le\|v\|$. Eliminating $B_{11}$ therefore changes $B_{22}$ by $O(s)$. The thermal Schur complement has Hermitian part at most $-c' s\log s\,I$ for some $c'>0$. Its inverse is the thermal block of $B^{-1}$, so at large positive real $s$
$$
 \operatorname{Herm}(B^{-1})_{22}\prec0,\qquad
                   \|(B^{-1})_{22}\|=O(1/(s\log s)).              \tag{3}
$$
Here inversion preserves strict negativity of the Hermitian part by congruence. In particular $\det B$ does not vanish identically.

## 2. Approximation and an upper bound

For $0<r<1$ set
$$
 u=\frac{s-1}{s+1},\qquad
 Y_r(s)=(1-r)s I+Y\left(\frac{1+r u}{1-r u}\right),\qquad B_r=J+Y_r .
$$
The last term of $Y_r$ is bounded and passive throughout the closed right half-plane, analytic near every finite point there. The matrices converge to $Y,B$ locally uniformly in $\mathcal H$. For every complex vector $d$, both $\det B_r$ and $\det(B_r+dd^*)$ have exactly $n$ zeros there. To include complex coefficients, start with $J+(1-r)s I$ and use [the equilibrium count](count.md). Turn on the bounded passive perturbations linearly. Strict accretivity on the finite axis holds throughout, and the uniform determinant expansion at infinity in Section 4 of that proof has unchanged leading term, uniformly along the deformation for fixed $r$. This preserves the winding. The same leading term at infinity holds also for $B_r-dd^*$ by boundedness, without asserting any count for that subtraction.

Counting on compact subdomains with zero-free boundaries and using local uniform convergence gives **at most $n$** zeros for $\det B$. Also, near any compact imaginary-axis segment the Hermitian part of $J$ remains positive definite by continuity and strict positivity on the axis. The same holds there inside $\mathcal H$ for $B$ and $B^{-1}$, irrespective of the boundary behavior of $Y$.

## 3. A hypothetical missing zero would give a holomorphic scalar response

Suppose $\det B$ has fewer than $n$ zeros with multiplicity. There is then a nonzero constant thermal vector $d=(0,v)$ such that $B^{-1}d$ is holomorphic in $\mathcal H$ after removal of singularities. Indeed a zero of order $m$ costs at most $m$ complex linear conditions on $v$. Near that point $p$, use locally invertible analytic row and column operations to reduce $B$ to a diagonal matrix with entries $(s-p)^{m_j}$. Pivot on an entry of least vanishing order, divide out its analytic unit and clear its row and column using analytic multiples, then recurse. The exponents sum to $m$. The corresponding entries of the row-transformed $d$ need only vanish to these orders. Since $v$ has $n$ coordinates, all conditions can be met simultaneously by a nonzero vector.

Define
$$
         f=d^*B^{-1}d,\qquad g=\frac{1-f}{1+f}.
$$
The function $f$ is holomorphic. It has positive real part near each compact axis segment inside $\mathcal H$, but negative real part at large positive real $x$ and $f(x)\to0$ there by (3). Thus $g$ is meromorphic, has modulus less than one near every finite axis segment, **omits $-1$**, and satisfies
$$
                   |g(x)|>1,\qquad g(x)\longrightarrow1
                        \quad(x\to+\infty).
$$

We claim there is a finite Blaschke product $D_0$ on $\mathcal H$, normalized by $D_0(\infty)=1$, such that $G=D_0 g$ extends holomorphically with $|G|\le1$. In fact set
$$
 g_r=\frac{\det(B_r-dd^*)}{\det(B_r+dd^*)},\qquad
 D_r(s)=\prod_p\frac{s-p}{s+\bar p},
$$
where $p$ runs through the $n$ zeros of the denominator with multiplicity. By the rank-one determinant identity, $g_r$ is the corresponding quotient formed from $d^*B_r^{-1}d$. Hence $|g_r|<1$ on the axis by strict accretivity and $g_r\to1$ uniformly at infinity in the closed half-plane for fixed $r$, by Section 2. The product $D_r g_r$ is holomorphic and has modulus at most one by the maximum principle on expanding half-disks.

As $r\uparrow1$ take a subsequence along which each factor converges locally uniformly to a Blaschke factor or a unimodular constant. This follows by taking limits of its zero in the closed half-plane with infinity adjoined and a further phase subsequence at infinity. Away from the discrete exceptional set of zeros of $\det B$ and poles of $g$, the ratios $g_r$ converge locally uniformly to $g$. The limiting product times $g$ is therefore bounded by one and its singularities are removable. Multiplication by a unimodular constant gives the claimed normalization.

## 4. Escape to infinity is impossible

Now $g$ has only finitely many poles and
$\limsup_{|z|\to\infty,\,z\in\mathcal H}|g(z)|\le1$ since $D_0(\infty)=1$. If it has no poles, the maximum principle gives $|g|\le1$, contradicting the positive-real-ray behavior. Indeed on any sufficiently large semicircle the bound is $1+o(1)$, and the diameter may be shifted a little into $\mathcal H$ where $|g|<1$.

If there is at least one pole, for every $0<a<1$ there exists $z\in\mathcal H$ satisfying $g(z)=-1/a$. To see this take a large half-disk with its left edge slightly inside $\mathcal H$, containing all poles and with $|ag|<1$ on the boundary. The argument principle applied to $1+ag$ gives as many zeros as poles there. Choose such $z_j$ for $a_j\uparrow1$. They must escape to infinity, since $g$ omits $-1$, finite poles cannot be accumulation points of these bounded values, and $|g|<1$ near every compact axis segment.

It follows that $G(z_j)=-D_0(z_j)/a_j\to-1$, with
$$
    1-|G(z_j)|^2\le1-|D_0(z_j)|^2
             \le C\frac{\Re z_j}{|z_j|^2}.
$$
The second inequality follows by telescoping the finite product and using
$1-|(z-p)/(z+\bar p)|^2=4\Re z\,\Re p/|z+\bar p|^2$.
For each fixed $x>0$, Schwarz–Pick gives
$$
  |1-G(z_j)\overline{G(x)}|^2
      \le (1-|G(z_j)|^2)(1-|G(x)|^2)
                       \frac{|z_j+x|^2}{4x\Re z_j}.
$$
Letting $j\to\infty$ yields
$$
           |1+\overline{G(x)}|^2\le \frac{C}{4x}(1-|G(x)|^2).
$$
Yet $G(x)\to1$ as $x\to+\infty$. This contradiction proves the lower bound of $n$, completing the count.


## 5. Can an input miss all growing poles?

For every fixed complex thermal direction $d=(0,v)$, $v\ne0$, **the scalar response $d^* B^{-1}d$ itself has at least one pole in $\mathcal H$**. Indeed Sections 3 and 4 give a contradiction starting with holomorphy of this scalar alone, regardless of other entries. This is an input and output in the same thermal direction. There is no claim about observing a given pole from every channel.

More generally the map taking a constant thermal input to the list of principal parts of $B^{-1}d$ at all growing roots is an isomorphism onto the available principal parts for arbitrary holomorphic inputs. It is injective by the scalar result. At a zero of multiplicity $m$ the diagonal reduction of Section 3 leaves at most $m$ independent negative Laurent coefficients before multiplication by an invertible holomorphic matrix. The total dimension is therefore at most $n$, and injectivity from dimension $n$ proves the assertion.
