# A connected one-dimensionally periodic quantum graph with finitely many nonzero spectral gaps

Blake Stone — 1 January 2027

## Abstract

In 2018 Turek explicitly left open the existence of a $\mathbb Z$-periodic quantum graph whose free-edge Hamiltonian has a finite, nonzero number of open spectral gaps, after constructing such Bethe–Sommerfeld graphs in higher periodic dimension. We give an explicit connected periodic chain with three parallel edge lengths and a genuinely cross-coupling real positive Robin matrix at each vertex. Its Floquet condition reduces to a real cubic in the cosine of the single Bloch phase. Away from endpoint resonances, an odd-degree Gershgorin argument supplies an allowed Bloch phase. If an endpoint resonance occurs, simultaneous Diophantine separation keeps the other two characteristic roots real and inside the allowed interval. A quadratic irrational with a very good initial rational approximation but a fixed golden-ratio continued-fraction tail gives a low-energy common gap without obstructing the high-energy separation. Thus the spectrum contains a complete half-line at high energies and has at least one bounded open gap. The graph is not a disconnected union of chains: its six-channel vertex scattering matrix has nonzero transmission between every pair of edge species at every positive wavenumber.

## 1. The source question and the graph

Turek's *Gaps in the spectrum of a cuboidal periodic lattice graph* [1, arXiv:1801.02572v3, §6, pp.18–19] constructs periodic quantum graphs with a prescribed finite nonzero number of spectral gaps in periodic dimension $d\ge2$, and explicitly asks whether any such graph exists in periodic dimension one. Earlier Exner–Turek [2,3] give structural restrictions and higher-dimensional examples: in particular a finite nonzero gap count is impossible if all vertex couplings are scale-invariant, while suitably chosen non-scale-invariant couplings produce examples in the higher-dimensional lattice. We give a connected free-edge $\mathbb Z$-periodic example with local energy-independent self-adjoint couplings, so it is within the general quantum-graph class under discussion, not a scalar Schrödinger operator with a periodic edge potential.

Let each vertex $n\in\mathbb Z$ be linked to $n+1$ by three parallel edges of respective lengths
$$
 a_1=1,\qquad a_2=\gamma,\qquad a_3=2+3\gamma.                \tag{1}
$$
The metric graph is connected, has degree six at every vertex, and translation by one in the integer label acts freely with compact fundamental graph of three edges. In particular the periodicity rank is one; if simple graph notation is preferred, inserting a Kirchhoff degree-two midpoint in each parallel edge changes neither the operator nor its spectrum and gives a simple graph.

Use the following explicit constants:
$$
 \tau=(\sqrt5-1)/2,\quad A=10^{11},\quad
 \gamma=1+\frac1{A+\tau},\quad
 \alpha=10^{-6},\quad \beta=\alpha/4.                        \tag{2}
$$
Here $\gamma$ is a positive quadratic irrational very close to one, with continued fraction $[1;A,1,1,\ldots]$. Set the real symmetric three-by-three matrix
$$
 C_{ii}=\alpha,\qquad C_{ij}=\beta \ \ (i\ne j).
                                                                    \tag{3}
$$
At vertex $n$ impose continuity **within each edge species**, i.e. the two endpoint values of species $i$ agree with $\xi_i(n)$. No equality between different species' values is required. Their outward derivative sums satisfy
$$
  \partial_{\mathrm{out},i}^- f(n)+\partial_{\mathrm{out},i}^+ f(n)
              =\sum_{j=1}^3 C_{ij}\xi_j(n),\qquad i=1,2,3 .          \tag{4}
$$
All three species are coupled because every off-diagonal $C_{ij}$ is positive. The conditions are a valid general vertex Robin matching, not the single scalar delta condition on all six channels. Each edge Hamiltonian is exactly $-d^2/dx^2$, with no potential on the edges.

**Theorem 1.** The self-adjoint quantum-graph Hamiltonian defined by (1)–(4) has a nonempty finite set of bounded open spectral gaps. More explicitly, setting $H=A+\tau$ and $K=20H+10$, its spectrum contains
$$
 [K^2,\infty).
$$
The interval between its spectral bottom and $K^2$ contains at least one bounded open gap, and only finitely many. All vertex scattering amplitudes between different species are nonzero for each $k>0$. Thus the graph has the one-dimensional Bethe–Sommerfeld property asked for in [1].

Our numerical constants are deliberately generous to give a transparent proof; the high-energy cutoff is not optimized. We make no claim to prescribe the exact number of gaps or to settle the restricted scalar-delta-only coupling problem on one-dimensional chains. The source question is the existence of a $\mathbb Z$-periodic quantum graph with general couplings and finite nonzero gaps; the associated scale-invariant vertex coupling in our example is obtained by setting $C=0$, and has no gaps, as required by the earlier structural restrictions.

## 2. Self-adjointness and genuine cross-species propagation

On the direct sum of the edge $L^2$ spaces consider the quadratic form
$$
 \mathfrak q[f]=\sum_{n,i}\int_0^{a_i}|f_{n,i}'(x)|^2\,dx
                    +\sum_n \xi(n)^* C\xi(n).                    \tag{5}
$$
Its domain is the square-summable direct sum of $H^1$ edge functions with the species-wise continuity at all vertices. Since the three fixed edge lengths are positive, the usual one-dimensional endpoint estimates control the sum of squared vertex values by a uniform constant times the edge $H^1$ norms. The continuity constraints are closed, and $C$ is positive definite with eigenvalues $\alpha-\beta,\alpha-\beta,\alpha+2\beta$. Thus the form plus the squared $L^2$ norm is equivalent to the direct-sum $H^1$ norm on this closed subspace. The form is densely defined (compactly supported interior smooth edge functions suffice), closed, nonnegative, and determines a self-adjoint operator. Integration by parts against the arbitrary common vertex value of each species gives precisely (4), with the outward derivative from the vertex into the adjacent edges. The operator is the free Laplacian on each edge and is periodic under shifts of $n$. This is the standard local form construction of self-adjoint metric-graph Hamiltonians [4].

For completeness we also calculate the local scattering between distinct species. At a single vertex, use a coordinate $r\ge0$ measuring distance into each of the six incident half-edges. Write the incoming and outgoing amplitudes as $A_i^\pm e^{-ikr}+B_i^\pm e^{ikr}$. The common species value is $\xi_i=A_i^\pm+B_i^\pm$. The sum of outward derivatives is $2ik[\xi_i-(A_i^++A_i^-)]$, so (4) becomes
$$
 (2ikI-C)\xi=2ik A_{\mathrm{sum}},
 \qquad (A_{\mathrm{sum}})_i=A_i^++A_i^- .                     \tag{6}
$$
For $k>0$ put $z=2ik-\alpha+\beta$. The matrix inverse is
$$
 (2ikI-C)^{-1}=(zI-\beta J)^{-1}
         =z^{-1}I+\frac{\beta}{z(z-3\beta)}J ,
$$
where $J$ is the all-ones matrix. Its every off-diagonal entry is nonzero since $\beta>0$ and $z,z-3\beta$ have nonzero imaginary part. A single incoming wave on species $i$ therefore produces nonzero outgoing amplitudes on each other species $j$, since there $B_j^\pm=\xi_j$. This is not a block-diagonal vertex that artificially glues disconnected quantum channels at a topological vertex. Distinct lengths also mean the constant channel rotation that diagonalizes $C$ is not a rotation between coincident edge intervals. The associated scale-invariant case $C=0$ gives the three freely propagating lines, with spectrum $[0,\infty)$, in accordance with the necessary condition described in [1,2].

## 3. Exact Floquet reduction to a cubic

Use the ordinary Fourier transform in the cell index $n$ to decompose the operator into Bloch fibers of phase $\theta\in[-\pi,\pi]$. A fiber edge function of species $i$, on $[0,a_i]$, has values $f_i(0)=\xi_i$, $f_i(a_i)=e^{i\theta}\xi_i$. Its two contributions to the outward derivative sum at $n=0$ are $f_i'(0)$ and $-e^{-i\theta} f_i'(a_i)$. If $k>0$ and $\sin(k a_i)\ne0$ for all $i$, the equation $-f_i''=k^2 f_i$ gives the unique edge solution with these endpoint values:
$$
 f_i(x)=\frac{\sin(k(a_i-x))}{\sin(k a_i)}\xi_i
           +\frac{\sin(kx)}{\sin(k a_i)}e^{i\theta}\xi_i .
$$
Consequently
$$
 f_i'(0)-e^{-i\theta}f_i'(a_i)
       =\frac{2k(\cos\theta-\cos(k a_i))}{\sin(k a_i)}\xi_i .
$$
A nonzero fiber eigenfunction must have $\xi\ne0$, because zero endpoints would imply zero on all edges away from these exceptional wavenumbers. Setting $t=\cos\theta$, the exact matrix condition is therefore
$$
 M(k)\xi=t\xi,\qquad
 M(k)=\operatorname{diag}(\cos(k a_i))
            + \frac1{2k}\operatorname{diag}(\sin(k a_i)) C .          \tag{7}
$$
This is a real matrix, not generally symmetric. Its characteristic polynomial is real of odd degree, so at least one eigenvalue is real. The energy $k^2$ is in the graph spectrum if and only if at least one eigenvalue is real and belongs to $[-1,1]$. We prove this for every sufficiently large nonexceptional $k$; the full spectral half-line then follows by closedness at the discrete exceptional wavenumbers.

Here are useful bounds for its Gershgorin disks in the complex plane. The disk $D_i(k)$ has center
$$
 m_i=\cos(k a_i)+\frac{\alpha}{2k}\sin(k a_i)
$$
and radius $r_i=\beta|\sin(k a_i)|/k=\frac{\alpha}{4k}|\sin(k a_i)|$. In particular every point in that disk differs from $\cos(k a_i)$ in modulus by at most
$$
 \frac{\alpha}{k}|\sin(k a_i)|.                               \tag{8}
$$
We deliberately use this slightly larger bound. Every matrix eigenvalue lies in the union of the three disks, and an isolated disk contains exactly one eigenvalue counting multiplicity, by the standard separated-component form of Gershgorin's theorem (or by a continuous interpolation multiplying the off-diagonal entries by a parameter). Because the centers are real and the characteristic polynomial is real, the eigenvalue in an isolated disk is real: its complex conjugate would otherwise be a second eigenvalue in that disk.

## 4. A uniform finite-tail Diophantine separation lemma

The large initial continued-fraction entry in (2) will create a low gap, but only the infinite tail matters for high-energy approximations. We give an elementary explicit bound so that the irrationality requirement is not heuristic.

Put $H=A+\tau$. For every integer $q\ge2H$ and every integer $p$,
$$
       q|q\gamma-p|\ge\frac14 .                               \tag{9}
$$
Indeed suppose the opposite. Let $r=p-q$ and $s=q-Ar$, integers. Since $\gamma=1+H^{-1}$, $q\gamma-p=q/H-r$. Thus $r\ge1$ and
$$
 |r\tau-s|=|rH-q| = H|q\gamma-p| < \frac{H}{4q}\le\frac18 .
$$
The algebraic conjugate of $\tau$ is $\tau'=(-1-\sqrt5)/2$. The product
$(r\tau-s)(r\tau'-s)=s^2+rs-r^2$
is a nonzero integer for $r\ne0$; hence
$$
 r |r\tau-s|
   \ge\frac{r}{\sqrt5\,r+|r\tau-s|}
   \ge\frac1{\sqrt5+1/8}.
$$
Also $q/H\ge r-1/(4q)\ge (7/8)r$ as $q\ge2H>2$. Therefore
$q|q\gamma-p|=(q/H)|r\tau-s|\ge (7/8)/(\sqrt5+1/8)>1/4$,
a contradiction. The same estimate holds for negative $q$ with $|q|$, replacing $p,q$ by their negatives. This proof is also transparent for any fixed sufficiently large integer $A$; the lower coefficient $1/4$ does not deteriorate as the initial rational approximation is improved, only the starting denominator grows.

We need only finitely many pairs of lengths and length combinations. Let $L=a+b\gamma$, $M=c+d\gamma$ for integers $a,b,c,d$ with absolute values at most five, and determinant $\Delta=ad-bc\ne0$. Put
$$
 c_0=10^{-4},\qquad K=20H+10.
$$
For $k\ge K$ there cannot be integers $m,n$ with
$$
        |kL-\pi m|\le c_0/k,\qquad |kM-\pi n|\le c_0/k .       \tag{10}
$$
To prove it let $e=kL-\pi m,\ f=kM-\pi n$ and $Q=dm-bn,\ P=an-cm$. Then
$$
 \pi Q=k\Delta-de+bf,\qquad
 \pi(Q\gamma-P)=L f-M e .
$$
Since $1<\gamma<2$, $|L|,|M|\le15$ and $|\Delta|\le50$. The assumption implies
$$
 \frac{k-10c_0/k}{\pi}\le |Q|\le
       \frac{50k+10c_0/k}{\pi}<20k,\qquad
 |Q\gamma-P|\le\frac{30c_0}{\pi k}<\frac{10c_0}{k}.
$$
For $k\ge K$ the lower bound gives $|Q|\ge2H$, and the upper bounds give
$|Q||Q\gamma-P|<200c_0=1/50<1/4$,
contradicting (9). Negative $L,M,Q$ cause no difficulty; all statements use absolute values. This proves (10).

The pairs $a_i,a_j$ for distinct $i,j$ all have nonzero determinants in their coefficient vectors over $1,\gamma$. So do $a_i,a_j+a_\ell$ and $a_i,a_j-a_\ell$ when $i,j,\ell$ are all distinct: the three coefficient vectors of the lengths are $(1,0),(0,1),(2,3)$. For $i=1$ the compared $d$-coefficient is $1\pm3\ne0$; for $i=2$ the compared constant coefficient is $1\pm2\ne0$; and for $i=3$ the determinant against $(1,\pm1)$ is $2(\pm1)-3\ne0$. All coefficients are within the stated bound of five. Hence (10) applies to every requested pair. Notice $16\alpha=16\cdot10^{-6}<c_0$.

## 5. Every sufficiently large energy is allowed

Let $k\ge K$ be nonexceptional, and put
$$
        \rho_i=\operatorname{dist}(k a_i,\pi\mathbb Z)
                     \in[0,\pi/2].
$$
We distinguish two cases.

**Case I: no endpoint resonance.** If each $\rho_i>4\alpha/k$, then
$$
 1-|\cos(k a_i)|
       =|\sin(k a_i)|\tan(\rho_i/2)
       >|\sin(k a_i)|\alpha/k .
$$
By (8) all disks lie strictly within the strip $-1<\operatorname{Re}t<1$. The real cubic characteristic polynomial has at least one real root, necessarily in that strip. Thus (7) has an allowed Bloch phase.

**Case II: an endpoint resonance.** Suppose $\rho_i\le4\alpha/k$. For each $j\ne i$, (10) with lengths $a_i,a_j$ implies
$$
       \rho_j>16\alpha/k                                      \tag{11}
$$
since otherwise both phase distances would be at most $c_0/k$. In particular there is at most one bad index. For the bad disk let $s_i=\pm1$ be the sign of the nearest endpoint cosine. The bound (8) and the inequalities $1-\cos \rho\le\rho^2/2,\ \sin\rho\le\rho$ yield
$$
       |t-s_i|\le (8+4)\alpha^2/k^2=12\alpha^2/k^2
                    \quad(t\in D_i(k)).                     \tag{12}
$$
For either good index $j\ne i$ and any point in its disk, the distance from either endpoint $\pm1$ is at least
$$
  1-|\cos(k a_j)|-\frac{\alpha}{k}|\sin(k a_j)|
   \ge \frac{\rho_j^2}{3}-\frac{\alpha}{k}\rho_j
   > (1/3-1/16)256\alpha^2/k^2>12\alpha^2/k^2.                \tag{13}
$$
Here $1-\cos \rho\ge\rho^2/3$ for $0\le\rho\le\pi/2$, by the elementary Taylor bound, and (11) was used. The good disks also lie strictly within the vertical allowed strip by the same argument as in Case I. In particular (12),(13) separate each good disk from the bad disk.

It remains to separate the two good disks indexed $j,\ell$. If they intersect, (8) implies
$$
 |\cos(k a_j)-\cos(k a_\ell)|
       \le\frac{\alpha}{k}(|\sin(k a_j)|+|\sin(k a_\ell)|).
$$
Set $X=k(a_j+a_\ell)/2,\ Y=k(a_j-a_\ell)/2$. The cosine difference has magnitude $2|\sin X\sin Y|$, and the sine sum is at most $2(|\sin X|+|\sin Y|)$, hence
$$
     |\sin X\sin Y|
           \le \frac{\alpha}{k}(|\sin X|+|\sin Y|).
$$
It follows that $\min(|\sin X|,|\sin Y|)\le2\alpha/k$ (if both positive, divide by their maximum; the zero case is immediate). Since $\operatorname{dist}(x,\pi\mathbb Z)\le(\pi/2)|\sin x|$, one of $k(a_j+a_\ell), k(a_j-a_\ell)$ is within $2\pi\alpha/k$ of a multiple of $2\pi$. In particular it is within $c_0/k$ of a multiple of $\pi$. The bad index has $k a_i$ within $4\alpha/k<c_0/k$ of a multiple of $\pi$. Applying (10) to the corresponding pair $a_i,a_j\pm a_\ell$ is a contradiction. Thus the two good disks are disjoint from each other as well as the bad disk.

Each good disk is now an isolated Gershgorin component, so it contains one real eigenvalue of the real matrix (7). By its strict location in the permitted strip that eigenvalue lies in $(-1,1)$. Again an allowed Bloch phase exists. This proves $k^2$ belongs to the spectrum for every nonexceptional $k\ge K$. The exceptional set $\bigcup_i\{n\pi/a_i:n\in\mathbb N\}$ is discrete and all its points above the cutoff are limits of these allowed energies. The spectrum of a self-adjoint operator is closed, so $[K^2,\infty)$ is contained in it.

The argument is the mechanism behind the example. Odd degree ensures the existence of a real Bloch cosine when no endpoint is at risk. At an endpoint resonance, the two remaining channels could in principle annihilate their real roots through a non-Hermitian avoided crossing in (7); the simultaneous approximation obstruction (10) prevents precisely that event. Merely taking a union of uncoupled band spectra would not have justified the same conclusion under genuine coupling.

## 6. A bounded gap really occurs

Let
$$
      \eta=\alpha/(1000\pi),\qquad k_*=\pi+\eta,\qquad
      \varepsilon=\gamma-1.
$$
By (2), $0<\varepsilon<1/A<\alpha/(1000\pi^2)$ (the latter follows, for example, from $\pi^2<10$ and the explicit parameters). The three phases at $k_*$ are respectively
$$
 k_* a_1=\pi+\eta,\qquad
 k_* a_2=\pi+\bigl[\pi\varepsilon+(1+\varepsilon)\eta\bigr],
 \qquad
 k_* a_3=5\pi+\bigl[3\pi\varepsilon+(5+3\varepsilon)\eta\bigr].
$$
Write the three bracketed positive displacements from their odd multiples of $\pi$ as $\omega_i$, including $\omega_1=\eta$. Since $a_3<6$, all satisfy
$$
       0<\omega_i<\frac{9\alpha}{1000\pi}
                 <\frac{\alpha}{16\pi}
                 <\frac{\alpha}{8k_*} ,
$$
where $k_*<2\pi$. In particular all sines are nonzero. In the actual disk $D_i(k_*)$, the center is
$-\cos\omega_i-\alpha\sin\omega_i/(2k_*)$ and the radius is $\alpha\sin\omega_i/(4k_*)$. Its rightmost real part is
$$
 -\cos\omega_i-\frac{\alpha}{4k_*}\sin\omega_i<-1 ,
$$
because $(1-\cos\omega_i)/\sin\omega_i=\tan(\omega_i/2)<\alpha/(4k_*)$, by the displayed small-angle bound (indeed $\tan(\omega/2)<\omega$ for these small positive $\omega$). All three disks lie strictly to the left of $-1$. Thus no eigenvalue of (7) is an admissible real Bloch cosine and $k_*^2$ is outside the spectrum. This exclusion is strict and remains true in a nonempty open neighborhood of $k_*$.

On the other hand $k_0=\pi/2$ yields phases close to $\pi/2,\pi/2,5\pi/2$. Their cosines have absolute value at most $3\pi\varepsilon/2$ and the disk enlargement (8) at most $2\alpha/\pi$. All three disks therefore lie strictly inside the allowed vertical strip, and the odd real cubic again has a real admissible eigenvalue. No sine vanishes at $k_0$. Thus $k_0^2$ is a spectral point below the excluded energy $k_*^2$. The already proved high-energy half-line provides spectral points above. The connected component of the spectral complement containing $k_*^2$ is consequently a bounded nonempty open gap between spectral points, not just an interval below the bottom.

## 7. There are only finitely many gaps

We include the elementary Floquet finiteness argument so that a half-line at infinity is not mistaken for a proof that infinitely many gaps cannot accumulate at a finite point. Each fiber with phase $\theta$ acts on the compact union of its three edge intervals. Its form is the sum of the derivative energies and the same positive $C$-term at the cell vertex, on the domain $f_i(a_i)=e^{i\theta}f_i(0)$. The form has compact resolvent for every $\theta$. The gauge $f_i(x)=e^{i\theta x/a_i}h_i(x)$ identifies its domain with the fixed periodic-value domain $h_i(a_i)=h_i(0)$; its energy becomes the fixed-domain expression with $\partial_x+i\theta/a_i$ in place of $\partial_x$ and unchanged vertex term. Thus each ordered eigenvalue $\lambda_r(\theta)$, counted with multiplicity, is continuous in $\theta$, by the minmax principle and the continuous uniformly equivalent form norms on the compact phase interval. More explicitly the difference of gauged forms for two phases is bounded by $C|\theta-\theta'|$ times the fixed-domain squared $H^1$ norm, and the latter is bounded by a uniform multiple of the shifted form, which gives continuity of minmax levels.

There are uniformly only finitely many fiber eigenvalues below any fixed finite energy: the domain is a subspace of the direct sum of the three unconstrained $H^1$ interval domains, and the positive vertex term only increases energy, so the minmax lower bound is the ordered direct-sum Neumann interval spectrum, independent of phase. That comparator tends to infinity. As the phase interval is connected, the range of each continuous $\lambda_r$ is a compact interval. The full periodic spectrum is the union of these intervals, with no finite accumulation from infinitely many bands because of the uniform minmax comparator. In any finite energy range it is thus the union of finitely many compact intervals (some may be singletons), and has only finitely many complementary gaps there. Since the whole half-line $[K^2,\infty)$ is in the spectrum and the form is nonnegative, the total number of bounded gaps is finite. Section 6 shows it is nonzero. This proves Theorem 1.

## 8. Arbitrarily many gaps, with a finite total number

The same connected graph family has no universal finite upper bound on the number of its gaps. More precisely:

**Corollary 2.** For every integer $M\ge1$, keep $\alpha=10^{-6}$, $\beta=\alpha/4$, $\tau=(\sqrt5-1)/2$ and take any integer $A\ge10^{11}M^2$ in (2). Then the Hamiltonian is a connected $\mathbb Z$-periodic Bethe–Sommerfeld graph with at least $M$ distinct bounded open gaps, and only finitely many in total.

Indeed the Diophantine and high-energy arguments in §§4–5 hold unchanged for this larger $A$; the cutoff is $K=20(A+\tau)+10$. Since $\varepsilon=\gamma-1<1/A<\alpha/(1000\pi^2 M^2)$, for every $1\le n\le M$ use
$$
       \eta_n=\alpha/(1000n\pi),\qquad k_n=n\pi+\eta_n .
$$
The three phases are close to $n\pi,n\pi,5n\pi$, all of the same parity. Their positive displacements from these multiples are
$$
 \eta_n,\quad n\pi\varepsilon+(1+\varepsilon)\eta_n,\quad
 3n\pi\varepsilon+(5+3\varepsilon)\eta_n ,
$$
each less than $9\eta_n$ because $n\pi\varepsilon<\eta_n$ and $a_3<6$. They are therefore less than $\alpha/(8k_n)$ since $k_n<2n\pi$, and the exact disk argument of §6, with common sign $(-1)^n$, places all three disks strictly past the same endpoint of the allowed interval. Each $k_n^2$ is excluded, with an open neighborhood. For separating allowed points take $q_n=(n+1/2)\pi$ for $0\le n\le M$. Their phases are close to half-integer multiples of $\pi$: the three cosine magnitudes are bounded by $3(n+1/2)\pi\varepsilon$, and the disk enlargement is at most $2\alpha/\pi$ by (8). Their sum is strictly less than one for the displayed constants and $M\ge1$, so all three disks lie inside the allowed vertical strip and the real cubic has an admissible eigenvalue. No exceptional sine vanishes there. The ordering $q_{n-1}<k_n<q_n$ then shows that the excluded energies for $1\le n\le M$ lie in distinct bounded gaps. Finiteness follows from §7. This is an unbounded lower count within the explicit family, not a claim of exactly $M$ gaps.

## 9. Scope and reproducibility

The construction uses no edge potentials, no energy-dependent matching condition and no higher-dimensional periodicity. It permits the standard general self-adjoint vertex matching conditions, as in the source question, rather than requiring equality of all six incident values at a vertex. The cross-species Robin matrix is crucial and its scattering transmission was computed exactly. The graph after deletion of the Robin matrix has no spectral gaps, in agreement with the necessary prior criterion. The conclusion is existence of one-dimensionally periodic Bethe–Sommerfeld quantum graphs with finite nonzero and arbitrarily large lower gap count, not a universal property of periodic chains and not a prescribed exact number of gaps. Our constants provide an explicit finite cutoff but are not intended for numerical optimization.

## References

[1] O. Turek, Gaps in the spectrum of a cuboidal periodic lattice graph, Reports on Mathematical Physics 83 (2019), 107–127, DOI:10.1016/S0034-4877(19)30027-8, arXiv:1801.02572v3, https://arxiv.org/abs/1801.02572. The exact open question is in §6, final paragraph spanning arXiv pp.18–19; the higher-dimensional existence and prescribed-size constructions are prior.

[2] P. Exner and O. Turek, Periodic quantum graphs from the Bethe–Sommerfeld perspective, Journal of Physics A: Mathematical and Theoretical 50 (2017), 455201. The obstruction for scale-invariant couplings and its associated-coupling criterion, and higher-dimensional constructions, are prior.

[3] P. Exner and O. Turek, Quantum graphs with the Bethe–Sommerfeld property, Nanosystems: Physics, Chemistry, Mathematics 8 (2017), 305–309. Prior two-dimensional examples and the general question of finite nonzero gap counts.

[4] G. Berkolaiko and P. Kuchment, Introduction to Quantum Graphs, Mathematical Surveys and Monographs 186, AMS, 2013, particularly §§4.6–4.7 for periodic graphs. The metric-graph form and Floquet decomposition are classical.

The novelty claim is restricted to the explicit connected one-dimensional periodic existence example with the general vertex couplings stated above.

## Independent review and diagnostic

The closed form, exact vertex scattering, real Floquet cubic, arithmetic separation, isolated-disk argument, strict low gap and compact-fibre finite-band proof were independently reconstructed in two mathematical reviews. The direct source question and current scope checks found the credited higher-dimensional examples and explicit possibility left open for $\mathbb Z$-periodic chains; no exact matching one-dimensional connected example was identified. The supplemental script TurekZPeriodicGraphDiagnostic-20270101.py evaluates the explicit three-by-three matrix at the low allowed and excluded points with 65-digit arithmetic. Its output TurekZPeriodicGraphDiagnostic-20270101.txt gives low excluded disk margin about $2.53\cdot10^{-17}$ past $-1$, and allowed maximum disk magnitude about $4.77\cdot10^{-7}$. The numerical check is illustrative only: the strict inequalities and all high-energy assertions are proved exactly above. Source SHA-256 1473f11bec6ea1286ec95e6d039461df60c419402c3a0c91bb648f4de4efab04; output SHA-256 3c51cc09954d95c0a630e2c0507908fab355c1c7928cbc7ade8f4a1c80b5f1d7.
