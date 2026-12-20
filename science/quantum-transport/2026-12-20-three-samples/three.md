# Three equally spaced samples and a stable inverse

## 1. Result

Fix any two distinct positive-temperature Fermi leads. Use the unit-density [instantaneous inventory model](../2026-12-20-dynamics/arbitrary.md). A single passive reciprocal network, one channel per terminal, admits a compact hyperbolic flow attractor with positive topological entropy and a mixing return map. There exists a spacing $h>0$ in the scaled time such that
$$
 x\longmapsto (J_H(x),J_H(\Phi_h x),J_H(\Phi_{2h} x))
$$
is **bi-Lipschitz** on the attractor. Here $J_H$ is the existing first-lead particle current, $\Phi$ is the physical evolution in the chosen constant time scale, and $x$ is the full probe state including the clock phase. No alignment with a marker is needed. The conclusion persists for sufficiently small errors in the fixed sample times and sufficiently small $C^1$ perturbations of the reduced field and readout. **Two samples cannot suffice** on this attractor, even allowing any continuous pair of scalar measurements.

The proof gives a bound on reconstruction error in calibrated coordinates. The result allows a pure temperature gradient with zero voltage. With different temperatures and potentials one may choose either sign of mean work by design. All circuit and state-range options of the [simultaneous realization theorem](../2026-12-20-dynamics/observer.md) apply. We make no uniform claim about the size of the current signal, the conversion to physical time or the number of probes.

Here the clock is an angular coordinate of the target **autonomous** field. The readout in Section 2 is a smooth function of state. Its rapid variations do not require any external drive. We choose a different chaotic attractor from the [solenoid example](../2026-12-20-dynamics/chaos.md).

## 2. A quantitative three-sample lemma

Consider the smooth autonomous equations on a solid torus
$$
              \dot\phi=1,\qquad \dot z=W(\phi,z),
       \qquad \phi\in\mathbb R/(2\pi\mathbb Z),\quad z\in B_R\subset\mathbb R^2 ,
$$
where $B_R$ is the closed Euclidean disk of radius $R\ge1$. Take $W$ periodic and smooth with support away from the edge of the disk. Write $z(t;\phi,z)$ for its second component from initial condition $(\phi,z)$. Let $C\ge1$ satisfy, for all sufficiently small $h>0$ and $j=0,1,2$,
$$
 \sup\|\Delta_j\|,\ \sup\|D_{\phi,z}\Delta_j\|\le Ch,
 \qquad \Delta_j=z(jh;\phi,z)-z .
$$
Such a $C$ exists by smoothness and compactness, or by integration of the variational equation.

Choose an integer $K\ge2$ sufficiently large that
$$
 h=\frac{2\pi}{3K}\le\frac{1}{128(1+C)}
$$
and the bounds above hold. Fix $0<\epsilon\le1/(2KR)$. Use the scalar
$$
      R_0(\phi,z)=(2+\cos\phi+\epsilon z_1)\cos(K\phi)
                              +\sin\phi+\epsilon z_2 .            \tag{1}
$$
Let $D$ denote the following distance between $(\phi,z)$ and $(\psi,w)$,
$$
 a=|e^{i\phi}-e^{i\psi}|,\quad b=|e^{iK\phi}-e^{iK\psi}|,\qquad
 D=a+b+\epsilon\|z-w\|.
$$
At fixed $K,\epsilon$ this distance is equivalent to the ordinary product distance. We prove that the maximum of the three absolute sample differences is at least $D/16$.

### First freeze the slow coordinates

Write $\theta=K\phi$, $\beta_j=2\pi j/3$. First evaluate the ideal triple
$$
        U_j=(2+\cos\phi+\epsilon z_1)\cos(\theta+\beta_j)
                            +\sin\phi+\epsilon z_2 .
$$
The linear transform
$$
   L(U)=\left(\frac23\sum_j U_j e^{-i\beta_j},\frac13\sum_j U_j\right)
$$
has Euclidean norm at most $\sqrt2\|U\|_\infty$ by Parseval. Its value here is
$$
              \big((2+\cos\phi+\epsilon z_1)e^{i\theta},
                               \sin\phi+\epsilon z_2\big).
$$
The radial factors in the complex component are at least $1/2$. Therefore the squared distance between two such values is at least $S^2+b^2/4$, where
$$
          S=\|(\cos\phi-\cos\psi,\sin\phi-\sin\psi)+\epsilon(z-w)\|.
$$
If the shorter angular distance is at most $\pi/K$, then $a\le \pi b/(2K)$ and $\epsilon\|z-w\|\le S+a$. This gives $D\le S+3b$. Otherwise $a\ge 2/K$ while $\epsilon\|z-w\|\le1/K$. Thus $S\ge a/2$ and $D\le3S+b$. In both cases
$$
             D\le 3S+3b\le\sqrt{45}\sqrt{S^2+b^2/4}.
$$

### Restore the actual flow

At time $jh$ the difference from $U_j$ is
$$
 \left(\cos(\phi+jh)-\cos\phi+\epsilon\Delta_{j,1}\right)
          \cos(\theta+\beta_j)
      +\sin(\phi+jh)-\sin\phi+\epsilon\Delta_{j,2}.
$$
Each trigonometric increment is bounded by $2h$ and its difference between the two starts by $2ha$. Also $\|\Delta_j(\phi,z)-\Delta_j(\psi,w)\|\le Ch(\pi a/2+\|z-w\|)$. Thus the difference of errors at a given sample is bounded by
$$
      h\left((4+\pi C)a+(2+C)b+2C\epsilon\|z-w\|\right)
          \le 4(1+C)hD\le D/32.
$$
Since $1/\sqrt{90}-1/32>1/16$, the three actual samples have the asserted separation. Smoothness on the compact torus gives the upper Lipschitz bound.

### A noise and perturbation margin

Suppose the three sample functions change by at most $\epsilon/128$ in first derivative in the product coordinates. The change in a pairwise sample difference is at most
$$
          (\epsilon/128)(\pi a/2+\|z-w\|)\le\pi D/256 .
$$
A lower bound $D/24$ survives. This applies to sufficiently small changes in sampling times and to small $C^1$ perturbations of the flow field and observation by continuous dependence of the finite-time flow and its derivative. One can use a slightly larger torus for this step.

If each of three readings is within $\eta$ of its calibrated value, any state fitting all three to tolerance $\eta$ has distance $D\le48\eta$ from the true state. This includes taking a minimum-residual fit on the compact attractor. An affine calibration $a_0J_H+b_0$ multiplies the physical error by $|a_0|$. The constant to recover the full physical probe state must also include the Lipschitz constant of the realizing graph in this metric.

## 3. A planar return with a chaotic attractor

For completeness we construct a Plykin-type example. The broad construction is classical. We include details of the trapping, mixing and multiplicity properties used in the sampling theorem.

### A symmetric torus diffeomorphism with four sources

Begin on $\mathbb T^2=\mathbb R^2/\mathbb Z^2$ with
$$
 A=\begin{pmatrix}5&2\\2&1\end{pmatrix}.
$$
Its eigenvalues are $\lambda=3+2\sqrt2$ and $\mu=\lambda^{-1}$. Use orthonormal expanding and contracting coordinates $(u,v)$ in the cover with oriented unit vectors $e_u,e_v$. Both slopes are irrational. Since $A=I$ modulo two, each of the four half-lattice points is fixed modulo the lattice.

Take small disjoint product charts around these points. In each chart change the map to
$$
    (u,v)\longmapsto(\lambda u,\mu v+\chi(u)p(v)),                 \tag{2}
$$
using local input and output coordinates centered on that fixed point. Here $\chi$ is an even smooth cutoff between zero and one, equal to one on $|u|\le U/\lambda$ and zero on $|u|\ge U$. Take $p$ smooth, odd, compactly supported near zero with
$$
 p'(v)=\lambda-\mu\ (|v|\le a_0/2),\quad
 p(a_0)>(1-\mu)a_0,\quad
 p'(v)\ge-\mu/2,\quad p'(v)\le0\ (|v|\ge a_0).
$$
For instance start $p'$ on the positive side with $(\lambda-\mu)$ times a smooth cutoff from one to zero between $a_0/2$ and $a_0$. The accumulated integral is at least $(\lambda-\mu)a_0/2$. Subtract a smooth nonnegative bump after $a_0$ of the same integral with maximum at most $\mu/2$, choosing a sufficiently long support proportional to $a_0$. Extend the derivative evenly and integrate from zero. All modifications fit in the charts with their images by choosing $U,a_0$ small.

The resulting map $F$ has positive Jacobian everywhere and has degree one by homotopy with $A$. Thus it is a diffeomorphism. It commutes with reflection $x\mapsto-x$ and equals the positive scalar dilation by $\lambda$ near each modified center. Let $B$ denote the union of the four open rectangles $|u|<U, |v|<a_0$. Then $F^{-1}\overline B\subset B$. Indeed at a given image $u'$ with $|u'|\le U$, its input $u$ has cutoff one, and the increasing second coordinate maps $[-a_0,a_0]$ strictly across itself. In each rectangle the backward iterates tend to its center. For $0<|v|\le a_0/2$ the forward modulus at cutoff one grows by factor $\lambda$, and for $a_0/2\le|v|\le a_0$ it exceeds $a_0$.

Consequently $N=\mathbb T^2\setminus B$ satisfies $F(N)\subset\operatorname{int}N$. On the compact attractor $K_0=\bigcap_{n\ge0}F^nN$ the tangent matrix has form
$$
 \begin{pmatrix}\lambda&0\\ b(x)&d(x)\end{pmatrix},\qquad
             0<d(x)\le\mu .
$$
The vertical direction contracts. An unstable line written as a slope over the first coordinate is sent to slope $(b(x)+d(x)L)/\lambda$. Iterating from the remote past gives a unique continuous bounded invariant slope by uniform contraction. Forward expansion on this line is at least a fixed positive constant times $\lambda^n$ by projection onto the first coordinate. This proves hyperbolicity.

### Mixing and the fibers of a factor map

The lift $\widetilde F$ fixing zero has the form $Ax+e_v P(x)$ with $P$ lattice-periodic and odd. Put
$$
 \widetilde H(x)=x-e_v\sum_{j\ge1}\mu^{j-1}P(\widetilde F^{-j}x).
$$
The series converges uniformly, is odd and gives a map differing from the identity by a bounded periodic function. It satisfies $\widetilde H\widetilde F=A\widetilde H$. It preserves the $u$ coordinate and is continuous, onto and nondecreasing in $v$ on each such line. For the monotonicity use
$$
   \widetilde H(x)\cdot e_v
      =\lim_{n\to\infty}\mu^n\widetilde F^{-n}(x)\cdot e_v
$$
and order preservation along every vertical line. Thus the descended map $H$ is onto the torus. Lifted fibers are closed intervals on vertical lines with uniformly bounded lengths, possibly singletons.

To describe the complement of the lifted attractor, let $B_c$ be the open rectangle at a half-lattice lift $c$. Its image center is $Ac$. The complement is the union, over such $c$, of
$$
               D_c=\bigcup_{n\ge0}\widetilde F^n B_{A^{-n}c}.
$$
The sets in each union are nested, and each intersects a given vertical line in an open interval or the empty set. This follows from (2) and the lifted form, since every vertical line maps increasingly onto a vertical line. Hence each $D_c$ has the same slice property. For $x\in D_c$, the orbit $\widetilde F^{-n}x-A^{-n}c$ tends to zero, so $\widetilde H(x)\cdot e_v=c\cdot e_v$ by the limit formula. No two half-lattice centers have the same $v$ coordinate.

No nontrivial closed interval in a fiber can lie entirely in the lifted $K_0$. Its successive backward images would grow by at least $\mu^{-n}$ in length, yet lie in bounded-length fibers. It follows that a nontrivial fiber consists of one open slice of $D_c$ and its two endpoints. Indeed at most one $c$ is possible, and any remaining subinterval of positive length would be in the lifted attractor. A singleton fiber lies in the attractor as well. Thus $H(K_0)=\mathbb T^2$. Singleton-fiber points are dense in $K_0$. On each vertical line every target value except a countable set has singleton preimage. Approaching an exceptional target value from below and above along these ordinary values recovers the two endpoints by monotonicity and continuity. These descriptions pass to the torus because $\widetilde H$ commutes with lattice translations.

The toral map $A$ is mixing. For example under Haar measure the integral of one Fourier character times a second composed with $A^n$ vanishes eventually unless both are constant, since every nonzero dual lattice vector escapes to infinity under $(A^\top)^n$. Approximation by trigonometric polynomials and full support give topological mixing. For any relatively open nonempty subset of $K_0$, choose a singleton-fiber point inside it. Compactness produces a nonempty open target neighborhood whose entire preimage in $K_0$ is in that subset. Applying this to two subsets and using the factor identity proves mixing of $F|_{K_0}$.

### A planar map and positive entropy

Pass to the quotient of the torus by $x\sim-x$. This is a smooth sphere when the four branch neighborhoods are given coordinates $\zeta\mapsto\zeta^2$ from complex chart coordinates $\zeta=u+iv$. Indeed the quotient is a connected compact oriented surface, and its Euler characteristic is two by lifting a triangulation with the branch values as vertices. The surface classification gives the sphere. The induced map is a smooth orientation-preserving diffeomorphism, since near the branch values it acts by scalar dilation $\lambda^2$. The attractor and its trapping region avoid the branch values. Thus the quotient attractor is hyperbolic by the local covering and is mixing by the factor property. Delete one fixed branch value and take smooth plane coordinates. Call the resulting map $f$ and its compact planar attractor $K$.

There are at least
$$
              \big(|\det(A^n-I)|-4\big)/2
$$
points of $K$ fixed by $f^n$. Indeed $A^n$ fixes $|\det(A^n-I)|$ torus points by the lattice index. Only the four centers among periodic points can lie on their unstable lines, since backward iterates along one such line converge to its fixed center. All remaining periodic points have singleton $H$ fibers, giving periodic lifts in $K_0$, and the quotient identifies at most two. These points are dense in $K$ by the same open-preimage argument, using that rational points are periodic for $A$.

By expansiveness on a compact hyperbolic set, points fixed by the $n$th iterate are separated by a common positive distance somewhere among those $n$ iterates. This also follows here directly. If two quotient trajectories stay sufficiently close at all integer times, choose their close lifts at time zero. The lifts stay close forward and backward since opposite representatives of the compact lifted attractor have a uniformly positive pairwise distance within each fiber. More explicitly, take the closeness threshold on the lifts small compared with this minimum divided by a Lipschitz bound for $F$ and its inverse. At each step continuity forces the same choice of sign for close representatives. Choose the threshold also so successive differences of nearby torus representatives can be computed in the lift without lattice jumps. The bounded differences have zero $u$ component by forward expansion. Small joining vertical segments remain outside the modified open rectangles since $K_0\subset\operatorname{int}N$. Their $v$ differences must vanish by contraction from the remote past. Consequently the topological entropy of the return on $K$ is at least $\log\lambda>0$.

## 4. Suspension and realization by the probes

The plane diffeomorphism $f$ is smoothly isotopic to the identity. For a direct construction join $I$ to $Df(0)$ in the positive determinant linear group, then use
$$
                 z\longmapsto\frac{f(tz)-f(0)}{t},\quad 0<t\le1 ,
$$
which extends smoothly to $t=0$ with value $Df(0)z$. Finish by translation by $f(0)$. Parametrize each part by smooth monotone steps constant near their ends, giving a family $f_\phi$ on $[0,2\pi]$. Its velocity field $(\partial_\phi f_\phi)\circ f_\phi^{-1}$ extends periodically because it vanishes near the endpoints. Multiply by a smooth disk cutoff equal to one on a neighborhood of the compact trace of the planar trapping region, taking $R$ large. This is a field $W$ for Section 2, with return $f$ on that neighborhood of the section. The clock angle and disk embed into $\mathbb R^3$ by
$$
         (\phi,z)\longmapsto
         ((2R+z_1)\cos\phi,(2R+z_1)\sin\phi,z_2).
$$
The field and (1) extend smoothly to a larger box by using a slightly larger torus and smooth cutoffs. On the original compact torus all coordinate changes have bounded derivatives in both directions.

The return has a compact locally maximal hyperbolic attractor with a strict trapping neighborhood. The suspension has no stationary points. Apply the [simultaneous approximation theorem](../2026-12-20-dynamics/observer.md) to this three-dimensional field and scalar. On its normally attracting graph the return on the same angular section is $C^1$ close to $f$, since phase speed stays positive and the return time is close to $2\pi$. Take all errors small enough to preserve the strict trapping property and to satisfy the sample perturbation estimate in Section 2. The latter uses fixed times in scaled units regardless of the return time.

The hyperbolic continuation theorem gives a conjugate return on the continued maximal invariant set nearby. One can shrink the original trapping neighborhood by a finite number of forward iterates first, so the full continued attractor lies in the continuation neighborhood. Hence the mixing property, periodic counts and positive entropy survive. The compact flow saturation is a hyperbolic attractor. The flow has positive entropy as well, by the bounded positive return time and the suspension entropy formula applied to any positive-entropy invariant measure of the return. Such a measure exists by the variational principle. The remaining physical directions contract by normal attraction of the graph. These continuation and suspension steps are local and only use the field on the chart. The angle section need not be measured.

The lower estimate of Section 2 transfers to the calibrated lead current on the graph and then to the uncalibrated readings because the affine calibration has nonzero slope. Over the chosen compact chart the map into the physical probe state and its coordinate inverse are Lipschitz by the graph theorem and the explicit smooth slope coordinates. Thus the observation map is bi-Lipschitz in physical state as claimed. Any fixed collection of three sample times in a sufficiently small neighborhood of $(0,h,2h)$ has the same property. Unobserved timing jitter may separately be included in the error budget using a derivative bound along the compact flow. Arbitrary fixed small readout noise only bounds the instantaneous state error. Predicting a distant future from that error is a different problem.

## 5. Why two continuous numbers are insufficient

The planar attractor $K$ contains uncountably many disjoint embedded arcs. Here are details that avoid any dimension estimate for the Cantor slices.

First, each point $x\in K_0$ lies on a small arc in $K_0$ all of whose points approach its backward orbit. Indeed take a horizontal segment of half-length $\rho\lambda^{-n}$ about $F^{-n}x$ in the cover. Small uniform $\rho$ puts these segments in the lift of $N$. Their $n$th images are graphs over $[u(x)-\rho,u(x)+\rho]$, all passing through the same chosen lift of $x$. Slopes throughout are bounded by $\sup_N|b|/(\lambda-\mu)$ from the triangular matrix. A uniformly convergent subsequence gives a graph in the lift of $K_0$ by nesting. At backward time $j$ its distance to $F^{-j}x$ is bounded by a fixed multiple of $\rho\lambda^{-j}$ by the same slope bound on the intermediate graphs. Projecting to the quotient still gives an embedded arc for sufficiently small $\rho$.

Next pick uncountably many torus targets on a short vertical segment so that no pair is backward asymptotic under $A$ even up to sign. For a fixed target $y$, convergence of $A^{-j}(y'\mp y)$ to zero modulo the lattice implies that a lift of $y'\mp y$ is on the expanding line plus a lattice vector. Indeed successive sufficiently small representatives of the difference must be related exactly by $A^{-1}$ without lattice jumps and so have no contracting-axis component. These countably many translated lines meet the vertical segment in at most countably many points. Thus there are uncountably many distinct classes. Choose a preimage in $K_0$ of each target under $H$. If two associated arcs intersected after quotient, the lifted backward trajectories of their base points would approach one another, up to a fixed sign. Applying the continuous odd map $H$ contradicts the choice of targets. This proves the disjointness claim.

Return conjugacy carries these arcs to the realized section. Flowing for times in a nonempty interval shorter than the minimum return time gives uncountably many disjoint embedded open rectangles in the attractor. A continuous injection of that attractor into $\mathbb R^2$ would send each rectangle onto an open set by invariance of domain. The plane cannot have uncountably many disjoint nonempty open sets, since each contains a rational point. This proves the lower bound, including for the jointly calibrated samples.

## 6. Context

The attractor construction belongs to the classical theory of hyperbolic surface attractors. See R. V. Plykin, [*Sources and sinks of A-diffeomorphisms of surfaces*](https://doi.org/10.1070/SM1974v023n02ABEH001719), and compare the driven model of S. P. Kuznetsov, [*Plykin-type attractor in nonautonomous coupled oscillators*](https://doi.org/10.1063/1.3072777). For generic delay embedding compare Sauer, Yorke and Casdagli, [*Embedology*](https://doi.org/10.1007/BF01053745). Here the scalar observation is chosen deliberately, and the lower bound applies to all continuous pairs on this particular attractor. The result gives an exact count for that example. It does not characterize all passive networks or all possible chaotic sets.

This is an AI-assisted mathematical derivation for independent review.
