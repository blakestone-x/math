# Third order is necessary and sufficient for two unknown coefficients

## 1. A finite order experiment

In a known bounded connected smooth Euclidean domain $\Omega\subset\mathbb R^n$, $n\ge2$, consider
$$
          (-\Delta+q)u=\lambda w u,\qquad u|_{\partial\Omega}=0.
$$
The real smooth potential $q$ and smooth density $w>0$ on the closure are both unknown. Extend smoothly past the boundary for shape calculations. Measure the lowest eigenvalue for Euclidean normal graphs $x\mapsto x+f(x)\nu(x)$ with outward normal $\nu$. As usual one can obtain derivatives by polarization using just inward variations.

**Proposed theorem.** The value and the first three shape derivatives at the undeformed domain determine $q$ and $w$ uniquely. In fact, for the third derivative it suffices to know the bilinear form
$$
                       (f,g)\longmapsto D^3\lambda[h,f,g]
$$
for one fixed direction $h$ with $D\lambda[h]\ne0$. For example one can take a constant outward displacement. Only the cases $D\lambda[f]=0$ are needed, with $g$ arbitrary on the observed part.

If $w$ is known, order two suffices for $q$. For both unknown, through order two there are infinite-dimensional families of indistinguishable pairs. They can agree near the entire boundary. We give an exact description of that ambiguity. These are orders of differentiation of a functional on arbitrary smooth boundary displacements. They are not counts of scalar observations.

There is also a partial-data version. Let $\Gamma$ be any nonempty open patch and use only tests supported there. Suppose the two candidate pairs are known to agree off a compact set $K\subset\Omega$ with $\Omega\setminus K$ connected. The same uniqueness holds, with $h$ supported on $\Gamma$. The support assumption is unnecessary for full data.

For a smooth conformal metric $g=c^2 dx^2$, $c>0$, and smooth real potential $U$, set $a=c^{(n-2)/2}$. Multiplication by $a$ carries the equation for $-\Delta_g+U$ to the above pencil with
$$
                      w=c^2,\qquad q=\Delta a/a+wU .
$$
Indeed $\Delta_g=c^{-n}\operatorname{div}(a^2\nabla)$, and $a^2\nabla(u/a)=a\nabla u-u\nabla a$. The change is invertible, in dimension two as well. Thus the same third-order threshold holds for a conformal metric and potential jointly. These deformations are specified in **Euclidean** coordinates. The [general manifold experiment](one-tone.md) uses intrinsic unit normal distances.

## 2. How to read the derivatives at a resonance

Take the positive ground state $\phi$ normalized by $\int_\Omega w\phi^2=1$. Write $\lambda=\lambda(0)$, $b=\partial_\nu\phi<0$, $Q=q-\lambda w$, $L=-\Delta+Q$. The nullspace with zero boundary values is spanned by $\phi$. The fixed-domain form argument of the [manifold proof](one-tone.md) works with the positive mass form as well. In particular fixed-interior derivatives of the ground state have smooth traces. For $u_f$ the first such derivative, Green's formula, the boundary condition and normalization give
$$
 \begin{aligned}
 \lambda_f&=-\int_{\partial\Omega} b^2 f,\qquad
 L u_f=\lambda_f w\phi,\qquad
 u_f|_{\partial\Omega}=-bf,\qquad
 \int_\Omega w\phi u_f=0 .
 \end{aligned}                                                     \tag{1}
$$
Here and below $\lambda_f,\lambda_{fh},\ldots$ are derivatives in the directions indicated by the subscripts. Use Euclidean surface measure on the boundary.

Let $b_\rho$ denote the normal derivative at the moving wall, pulled back to the original labels. The first derivative density there is $-b_\rho^2$ times the known positive factor given by the area Jacobian and the cosine of the angle between the two normals. By strict negativity, shape derivatives through order $j+1$ determine the derivatives of $b_\rho$ through order $j$. In particular we know $b$ and at order two
$$
           (b_\rho)'_0[f]=\partial_\nu u_f+f\,\partial_\nu^2\phi
                           =\partial_\nu u_f-H b f ,
$$
where $H=\operatorname{div}_{\partial\Omega}\nu$. The derivative of the unit normal is tangent, and $\Delta\phi=0$ on the wall. Thus order two gives $\partial_\nu u_f$ for every $f$.

For $\lambda_f=0$, $u_f$ is a homogeneous solution of $L$. Its traces $-bf$ run through exactly the compatible Dirichlet data, those orthogonal to $b$. Solvability for such data follows by any smooth lifting and the Fredholm alternative. Adding arbitrary multiples of $\phi$ supplies all normal traces, including the ambiguity at resonance. This proves that order two determines the full Cauchy relation at energy zero for $L$. In the patch case we recover precisely the pairs with Dirichlet data supported in $\Gamma$ and normal derivative read there, including the available multiple of $b$.

Two potentials with identical relations satisfy
$$
                     \int_\Omega (Q_1-Q_2)v_1 v_2=0                \tag{2}
$$
for all homogeneous solutions $L_i v_i=0$ with the specified supports. To see this replace $v_1$ in the boundary pairing by a solution for $L_2$ with the same measured Cauchy data. Both Dirichlet traces vanish on the inaccessible part. Green's formula gives zero. By the product lemma in Section 5, $Q_1=Q_2=Q$. Ground states now coincide since their measured $b$ fixes the multiplier. Also for each compatible $f$ the two $u_f$ coincide since their difference lies in the Dirichlet nullspace and has zero normal trace on the patch.

## 3. One mixed third variation removes the ambiguity

Write $\delta$ for system one minus system two. Set $d=\delta u_h$ with $\lambda_h\ne0$. Then
$$
                Ld=\lambda_h\,\delta w\,\phi .
$$
Its value on the boundary and its normal derivative on the observed part are zero. Pairing with homogeneous solutions $v$ supported in the stated sense therefore gives
$$
                       \int_\Omega \delta w\,\phi v=0.             \tag{3}
$$
On the observed wall also $\partial_\nu^2d=0$, by the equation, since $\phi=0$ there.

Take any compatible $f$. Write $u_{fh}$ for the mixed Eulerian derivative, and $D=\delta u_{fh}$. Differentiating the interior equation twice gives
$$
             L D=\lambda_{fh}\delta w\,\phi+\lambda_h\,\delta w\,u_f ,
                                                                        \tag{4}
$$
using $\lambda_f=0$. The trace of $D$ is zero. Indeed the mixed trace before subtraction is $-f\partial_\nu u_h-h\partial_\nu u_f-fh\partial_\nu^2\phi$. On the observed patch the normal derivative of $D$ is also zero. To see this differentiate the pulled-back flux twice. All common terms cancel, including terms involving only $\phi$ and $u_f$. The remaining terms are $\partial_\nu D$, $f\partial_\nu^2 d$ and the variation of the unit normal in direction $f$ dotted with $\nabla d$. The latter two vanish by the preceding trace statements. Equality of the third-order data gives equality of this mixed flux derivative because the geometric factors and both first derivatives are already known.

Pair (4) with any allowed homogeneous solution $v$. Green's formula and (3) yield $\int_\Omega\delta w\,u_f v=0$. Since the $u_f$ for compatible $f$, together with $\phi$, span all allowed solutions, (3) gives
$$
                       \int_\Omega\delta w\,u v=0
$$
for every pair of these solutions. The same product lemma now gives $\delta w=0$ and hence $\delta q=0$. Crucially, the term containing $\lambda_{fh}$ drops out by an identity already available at second order.

## 4. The complete second-order ambiguity for full measurements

Fix a reference pair $(q,w)$ and its $\lambda,\phi,L$. For another positive smooth density $\widetilde w$, put $\widetilde q=Q+\lambda\widetilde w$. The pairs have identical shape derivatives through order two, including the value, precisely when there is a smooth real $\eta$ with
$$
 \begin{gathered}
 \eta=\partial_\nu\eta=0\quad\text{on }\partial\Omega,\qquad
       L\eta=(\widetilde w-w)\phi,\\
       2\int_\Omega w\phi\eta+\int_\Omega\eta L\eta=0 .             \tag{5}
 \end{gathered}
$$
Section 2 shows that every indistinguishable pair has the prescribed $Q$. For necessity take $\eta=(\widetilde u_h-u_h)/\lambda_h$. Subtract the two normalizations for the first derivatives in (1). Integration by parts gives $\int(\widetilde w-w)\phi u_h=\int\eta L u_h=\lambda_h\int w\phi\eta$, since both traces of $\eta$ vanish. The other terms give the second line of (5).

Conversely $\int(\widetilde w-w)\phi^2=\int\phi L\eta=0$, so the same positive normalized ground state works. For every $f$ set $\widetilde u_f=u_f+\lambda_f\eta$. These solve (1) for the new pair, with the orthogonality condition following from the second line of (5) by the same integration. Both their boundary traces are unchanged. This proves equality through order two.

Choose $\eta$ compactly supported in any fixed interior open ball with closure in $\Omega$. Then $L\eta/\phi$ is smooth with that support. To enforce the one scalar condition choose any nonnegative nonzero bump $\psi$ there and let $\eta=v+c\psi$ where $v$ varies among small bumps with $\int w\phi v=0$. The derivative of the condition in $c$ at zero equals $2\int w\phi\psi>0$. The small root of this quadratic exists by the implicit function theorem. One may work on arbitrary finite-dimensional subspaces of the bumps in the kernel, of unbounded dimension. Smallness in $C^2$ keeps $\widetilde w$ positive, and different choices give different densities since a compactly supported null solution vanishes. This proves the claimed ambiguity even with a fixed boundary collar.

## 5. The product lemma, including at a Dirichlet pole

We include the argument to specify exactly what is used from complex geometrical optics. The methods are classical. See [Salo's lectures on the Sylvester–Uhlmann construction](https://users.jyu.fi/~salomi/lecturenotes/calderon_lectures.pdf) and [Guillarmou and Tzou's account of the Bukhgeim method](https://library.slmath.org/books/Book60/files/25guil.pdf). All products here are bilinear, with complexification by linearity.

**Lemma.** For smooth real $Q_i$ on the closure, if $F$ is smooth there and $\int_\Omega F v_1v_2=0$ for all smooth solutions $(-\Delta+Q_i)v_i=0$, then $F=0$. No invertibility at zero is required. In the application where the Dirichlet kernel is the simple ground space, we may restrict Dirichlet traces to the patch if $F$ is supported in the above $K$.

**Patch reduction.** For either equation the restrictions to $K$ of allowed solutions are dense in the restrictions of all global solutions in $L^2(K)$. Indeed if $a\in L^2(K)$ annihilates the allowed solutions, it annihilates the ground state in particular. Extend $a$ by zero. Solve $L\xi=a$ with zero Dirichlet trace. On the patch $\partial_\nu\xi$ pairs to zero with all smooth compatible traces, hence equals a multiple of $b$. Subtract the corresponding multiple of the ground state. The resulting $\xi$ vanishes off $K$ by boundary unique continuation and connectedness of $\Omega\setminus K$. Here one can extend by zero across the patch and use ordinary unique continuation for the smooth scalar Schrödinger equation. Green's formula now annihilates all homogeneous solutions. Duality gives the density. Passing to products uses Cauchy–Schwarz and bounded $F$.

**Dimensions three and higher.** Extend the potentials smoothly to a containing cube. For fixed real $k$ choose perpendicular unit vectors $e_1,e_2$ perpendicular also to $k$. For $\tau>|k|/2$ use
$$
        \zeta_\pm=\pm\tau e_1+i(k/2\pm\sqrt{\tau^2-|k|^2/4}\,e_2).
$$
They have bilinear square zero and sum $ik$. On a cube oriented along these axes, $-\Delta-2\zeta_\pm\cdot\nabla$ has a right inverse on $L^2$ of norm $O(1/\tau)$ for the interior equation. Expand in the complete orthonormal exponentials with frequencies $\pi(m+e_1/2)/B$, $m$ in the coordinate integer lattice, on a cube of side $2B$. The imaginary part of each multiplier has modulus at least $\pi\tau/B$. Divide each coefficient by its multiplier. For fixed $\tau$ the high frequencies have quadratic growth, giving a distributional solution in the interior, with no condition required on the faces. A Neumann series solves for $v_\pm=e^{\zeta_\pm\cdot x}(1+r_\pm)$ with $\|r_\pm\|_2=O(1/\tau)$, since the forcing for the conjugated free equation is $-Q_i(1+r_\pm)$. Interior elliptic regularity gives smoothness through $\overline\Omega$. Letting $\tau\to\infty$ in the product identity gives the Fourier transform of $F\mathbf1_\Omega$ equal to zero at every $k$.

**Dimension two.** Use $z=x+iy$ and a fixed interior point $z_0$. Let $\Phi=(z-z_0)^2$ and $\Psi=\Phi+\overline\Phi$. Extend $Q$ smoothly with compact support inside a larger disk $D$. Let $C,\bar C$ denote the Cauchy inverses of $\partial_{\bar z},\partial_z$, with kernels $1/(\pi z)$ and $1/(\pi\bar z)$, respectively. We seek $v=e^{i\tau\Phi}(1+r)$ on a neighborhood of the closure. With $\chi$ smooth compactly supported in $D$ and one near $\overline\Omega$, solve on $D$
$$
      r=\tfrac14 C\left(\chi e^{-i\tau\Psi}
                         \bar C(e^{i\tau\Psi}Q(1+r))\right).          \tag{6}
$$
Applying $4(\partial_z+i\tau\Phi')\partial_{\bar z}$ verifies the equation near $\overline\Omega$. Conjugating the holomorphic phases and interchanging the inverses, with the same sign of $i\tau$, gives the second solution with phase $\overline\Phi$.

Here are elementary estimates justifying the decay needed from (6). Use $X=L^\infty(D)\cap H^1(D)$ with the sum norm. The outer Cauchy inverse on bounded sources supported in $D$ maps boundedly into $X$. Its kernel is locally integrable and its first derivatives have bounded $L^2$ multipliers by the Fourier formula for $\partial_{\bar z}$. For $G\in X$ supported in a fixed compact subset of $D$ we have
$$
       \|\bar C(e^{i\tau\Psi}G)\|_\infty
                         \le C_D\tau^{-1/4}\|G\|_X .
$$
Indeed in the integral cut out disks of radius $\delta$ with smooth transitions to $2\delta$ around the singularity of the kernel and around $z_0$. Their absolute contribution is $O(\delta)\|G\|_\infty$, uniformly in their relative location. On the remainder integrate once by parts using $\nabla\Psi/|\nabla\Psi|^2$. The vector field and kernel are $O(\delta^{-1})$, their first derivatives $O(\delta^{-2})$, and cutoff derivatives $O(\delta^{-1})$. The remainder is $O(\tau^{-1}\delta^{-3})\|G\|_X$. Take $\delta=\tau^{-1/4}$. Hence (6) is contractive for large $\tau$, with $\|r\|_X=O(\tau^{-1/4})$. Local elliptic regularity again applies.

In the product, the error amplitude $A=F(r_1+r_2+r_1r_2)$ has $X$ norm on $\Omega$ of order $O(\tau^{-1/4})$. Its oscillatory integral is $o(\tau^{-1})$. For this bound remove a disk of radius $\tau^{-1/2}$ about $z_0$, costing $O(\tau^{-1}\|A\|_\infty)$. Integrating by parts once outside gives at most $C\tau^{-1}(1+\log\tau)\|A\|_X$, using the $L^2$ norm of the vector field for $\nabla A$, its derivative's $L^1$ norm, and the trace bound for the boundary term. The derivative of the cutoff costs $O(\tau^{-1}\|A\|_\infty)$ in total.

For the main amplitude $F$, stationary phase with a cutoff near $z_0$ gives $\pi F(z_0)/(2\tau)+o(\tau^{-1})$, since $\Psi=2((x-x_0)^2-(y-y_0)^2)$. Outside, two integrations by parts leave an order $\tau^{-1}$ boundary oscillatory integral and $O(\tau^{-2})$ terms. For almost every $z_0$ the tangential derivative of $\Psi$ on the boundary vanishes on a set of arclength zero. Indeed at each boundary point its vanishing imposes a nontrivial affine equation on $z_0$, so Fubini applies. For such $z_0$ the boundary integral before the prefactor tends to zero. Discard an arbitrarily short open neighborhood of the closed critical set and use nonstationary phase on the remaining compact part with smooth cutoffs. Thus the product identity implies $F(z_0)=0$ almost everywhere, and continuity finishes the proof.

## 6. Relation to the general manifold result

The proof here uses Euclidean coordinates to reduce both measurements to products of scalar Schrödinger solutions. There is no claim that order three suffices on every unknown manifold. Full third-order shape data already contain infinitely many directions. The [ordered data theorem](one-tone.md) trades that fixed order for access to arbitrarily high orders through a specially chosen one-parameter experiment.

## 7. A radial check

[The radial test](third_check.py) specializes to a three-dimensional unit ball with baseline $w=1,q=0,\lambda=\pi^2$. Take $\eta=\phi p$ for a polynomial $p$ in the squared radius, with a fourth-order zero at the wall. The scalar constraint becomes $2\mathbb E p+\mathbb E(p')^2=0$ for density $2\sin^2(\pi r)$ on $[0,1]$. The code solves this quadratic and integrates the differential equations for the first three energy coefficients of the regular radial solution. At amplitude $0.04$ the first two radius derivatives agreed with baseline to nine decimals, while the third changed from $-236.870506$ to $-259.231177$. This checks one direction numerically. The equality for all second variations rests on the proof. The polynomial example vanishes to finite order at the wall. The construction with compact support in Section 4 is the separate collar statement.
