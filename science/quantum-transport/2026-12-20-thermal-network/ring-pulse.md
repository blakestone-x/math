# Reversed and oscillating temperature signals before a voltage pulse

Keep the [constant-scattering probe network](network.md), its notation and its continuum assumptions. Begin at a common equilibrium with lead temperature one and all potentials zero, then apply smooth bounded voltages on the leads. We show how the [single-probe pulse result](../2026-12-20-anticipation/nonlinear.md) changes with the network.

**Proposed results.**

* Small bounded drives on the whole line have a unique confined response for every grounded network. The same holds forward with prescribed initial states close to equilibrium.
* Starting in equilibrium with zero temperature derivatives before a compact voltage pulse, each affected probe cools to zero. Its temperature decays as a positive constant times $e^{-2\sqrt B t}$. Every other probe stays at equilibrium.
* For **every $n\ge2$** a constant unitary network with $n$ probes and a pulse at just one lead has the following property, for every sufficiently small nonzero pulse amplitude. For even $n$, the unique confined whole-line response has alternating hot and cold deviations around the ring at all sufficiently early times before the pulse. In particular the two-probe example is reciprocal. For odd $n\ge3$, **each probe switches between hotter and colder than equilibrium infinitely many times before the pulse**.

These are exact signs in the nonlinear model. The signals become exponentially small in the distant past. Selecting a solution by whole-line confinement can introduce dependence on the future, whereas evolution from specified state and velocity data is causal. Neither result predicts anticipation in an actual thermometer.

## 1. Confinement near equilibrium

We first give an identity at arbitrary constant lead voltages when $\mu=\mu_*$ is the stationary particle solution. Use
$$
 F_*=\operatorname{diag}(f_*),\qquad r_i=\sqrt{u_i/f_{*,i}},\qquad
 W_i=z_i^2 (K m')_i+2\Lambda_{ii}\sqrt{u_i},\qquad
 L=K^{-1}\sqrt{F_*}\,W-H .
$$
Then componentwise
$$
           L_i'\ge B f_{*,i}(r_i-1)^2+(m_i')^2 .                 \tag{1}
$$
In fact the integration by parts in Section 5 of the network proof gives pointwise
$$
 W_i'=B z_i^2\big[g_{*,i}-(K u)_i\big]
       + z_i^2\left[(1-\sum_j P_{ij})(m_i')^2
                    +\sum_jP_{ij}(m_i'-m_j')^2\right].
$$
After multiplication by $\sqrt{f_{*,i}}$ the first term is bounded below by $-2B[K F_*(r-\mathbf1)]_i$. Use the same substochastic matrix $\widetilde P=F_*^{-1}P F_*$ as there and $(r_i^2-r_j^2)/r_i\le2(r_i-r_j)$, with $r_j=1$ for the row deficit. Applying $K^{-1}$ and subtracting $H'$ proves (1).

At $u=f_*$ the vector $L$ equals $A f_*$ **independently of the velocities**. Every confined future converges to equilibrium by the network result. Hence any confined future starting with equilibrium potentials and temperatures at fixed voltages is the equilibrium itself, by (1). This conclusion does not require the initial velocities to be close to zero.

### Uniform bounds on all confined solutions

The estimates in Sections 2–3 of the network proof apply to all confined future and whole-line solutions with bounded data, uniformly when the future initial states range over a fixed compact positive-temperature set. Here are the endpoint changes. The lower Riccati bound on $H_i$ follows from future existence. The upper bound on $\sum_i H_i$ from time $\epsilon$ on, or everywhere on the whole line, follows by starting the short-interval argument at the initial time or by integrating the summed inequality from the infinite past. For the latter, each individual confined solution has bounded $H$ by the scalar Riccati estimates with its own bounded $u$. Now if $u_i$ were sufficiently large anywhere after the upper bound on $H$ takes effect, then
$$
                   u_i'=4u_i[(A u)_i-H_i]\ge 2 A_{ii}u_i^2
$$
would force finite-time blowup.
The short initial estimate still applies. In the proof bounding $z$ above, use the supremum $M$ and a point with $z_i\ge 3M/4$, with the same derivative and cutoff bounds. There is no right endpoint. This proves the uniform estimates.

Consequently every confined solution approaches equilibrium uniformly in time, including in first derivatives, as the voltage supremum and any prescribed initial state displacements tend to zero. Otherwise shift a sequence to times of fixed positive displacement. The uniform bounds, compactness on bounded intervals and uniform vanishing of the forces relative to equilibrium give a confined limiting solution with constant equilibrium data. When the evaluation times stay a bounded distance from the initial time one can simply keep that initial time fixed. The limit then starts at equilibrium and is constant by (1). In the other cases the limit lives on the whole line and is constant by the network theorem. Both alternatives contradict the displacement.

The thermal linearization on states and velocities at common equilibrium is hyperbolic. On the line, the inhomogeneous linear system with bounded continuous source has a bounded inverse on bounded solutions by integrating the stable projection from the past and the unstable projection from the future. On the half-line with zero prescribed initial $m$ use the same integral with the source extended by zero to the past, then add a homogeneous decaying solution to correct the initial $m$. This correction is unique and bounded by a constant times the source norm by the stable graph in Section 6 of the network proof. For any two confined solutions with the same particle data and any prescribed initial temperatures equal, the nonlinear remainder difference is bounded by $o(1)$ times their state and velocity difference in supremum norm. Applying the bounded inverse gives equality for sufficiently small data. Existence is already in the network theorem.

## 2. The response from equilibrium initial data

Suppose the pulse is supported in $[0,t_1]$ and the probes are unperturbed to the left of zero. Use the notation
$$
    g=D\mathbf1+b,\qquad b_i\ge0,\qquad f=\mathbf1+K^{-1}b,
$$
where $b_i$ is the sum of the voltage-square terms of the network proof. Then $b$ is integrable and decays exponentially after the pulse by particle stability.
Call probe $i$ affected if $(K^{-1} b)_i$ is not identically zero. Equation (2) of that proof reads
$$
        z_i''=B(f_i z_i-z_i^{-3})
                 +4 z_i \sum_j A_{ij} z_j^{-5} z_j'.              \tag{2}
$$
The region $z_i\ge1,\ z_i'\ge0$ is forward invariant by the inward or tangent derivatives on every face. Affected probes leave $z_i=1$ since $f_i>1$ on a nonempty interval. Unaffected rows form a closed subsystem, since $(K^{-1})_{ij}>0$ means a path in the row direction and such paths concatenate. They stay constant. Their potentials are also constant because $b_i=0$ implies zero particle derivative.

Set $\omega=\sqrt B$. For each probe the nonnegative coefficient
$$
           q_i=B(f_i-1)+4\sum_j A_{ij}z_j^{-5}z_j'
$$
has bounded integral on its whole existence interval, by monotonicity and $z_j\ge1$. The equation $z_i''-\omega^2 z_i=q_i z_i-Bz_i^{-3}$ and variation of constants bound $e^{-\omega t}z_i$ uniformly by Grönwall. The same holds for its scaled velocity by the differentiated integral, so all solutions continue forward. The weighted source is now integrable. Thus
$$
          e^{-\omega t}z_i(t)\longrightarrow
           \frac12+\frac{1}{2\omega}
                \int_0^\infty e^{-\omega s}(q_i z_i-Bz_i^{-3})(s)\,ds .
$$
For each affected probe the limit is strictly positive since $z_i''\ge B(z_i-1)+B(f_i-1)$. This proves the cooling assertion for every amplitude.

## 3. An explicit ring

Use one channel per lead and two channels per probe, with one lead attached to each probe. Swap a mode of each probe with its own lead. Permute the remaining probe modes around a directed cycle of length $n$. This is constant unitary and symmetric for $n=2$.
Label sites modulo $n$ starting at zero. Thus $P=S/2$ where $(S x)_j=x_{j-1}$, and $D=I/2$. Choose all densities equal so $\Lambda=\alpha I$ with $\alpha>0$ sufficiently small and fixed. Then $A=\alpha K^{-1}$. Apply voltage $\epsilon U(t)$ to lead zero alone, for a fixed nonzero smooth pulse chosen below. Let the probe potential vector be $\epsilon p(t)$ from the unique bounded particle solution. In the confined whole-line response,
$$
 f=\mathbf1+\epsilon^2 h,\qquad
 h=K^{-1}b^{(1)},\quad
 b_j^{(1)}=\frac{(p_j-p_{j-1})^2+(p_j-\mathbf1_{j=0} U)^2}{2v}.
$$
All components of $h$ vanish before zero, and are nonzero somewhere by positivity of $K^{-1}$ and nontriviality of the pulse.

Use the Fourier basis $(e^{2\pi i k j/n})_j$, with coefficients denoted by hats, using division by $n$ in the forward transform. The eigenvalues of $K^{-1}$ and the two thermal exponents in mode $k$ are
$$
  \nu_k=(1-e^{-2\pi i k/n}/2)^{-1},\qquad
  \lambda_k,\eta_k=2\alpha\nu_k\ \pm\ 2\sqrt{B+\alpha^2\nu_k^2},
$$
where $\lambda_k$ uses the plus sign and the square root has positive real part. At small $\alpha$ we have $\Re\eta_k<0<\Re\lambda_k$. Also
$$
 \Re\nu_k=\frac{1-\cos(2\pi k/n)/2}{5/4-\cos(2\pi k/n)}
$$
is strictly increasing as a function of the cosine. Thus for small enough fixed $\alpha$, $\min_k\Re\lambda_k$ occurs exactly at $k=n/2$ for even $n$, and at the conjugate pair $k=(n\pm1)/2$ for odd $n$, by expansion through first order in $\alpha$. The latter exponents are nonreal.
Choose $\gamma>0$ with
$$
            \gamma<\min_k\Re\lambda_k\le\max_k\Re\lambda_k<2\gamma .
$$

### Excitation by one pulse

Take $U(t)=U_0(t/d)$ with a fixed smooth nonzero real function supported in $(0,1)$ and $d>0$ small. For fixed network the particle equation gives $\|p\|_\infty=O(d)$ with exponential decay after the pulse, hence $\int |p|^2=O(d^2)$. In particular
$$
 \int_0^\infty e^{-\lambda_k s}\widehat h_k(s)\,ds
       =\frac{\nu_k d}{2nv}\int_0^1 U_0(s)^2\,ds+O(d^2).           \tag{3}
$$
Fix $d$ so every such integral is nonzero. For even $n$ the one at $k=n/2$ is real positive.

### Persistence in the nonlinear equations

From (2) the equation in logarithmic coordinates is
$$
       m''-4 A m'-4B m = B\epsilon^2 h+\mathcal R(m,m'),
$$
where $\mathcal R$ is smooth, independent of the drive and vanishes to second order at zero. The bounded inverse in mode $k$ uses the kernel
$$
  G_k(t,s)=\frac{-1}{\lambda_k-\eta_k}
      \begin{cases}
         e^{\lambda_k(t-s)},&t\le s,\\
         e^{\eta_k(t-s)},&t>s .
      \end{cases}
$$
It and its first time derivative give bounded integral maps in the norm
$$
          \sup_{t\in\mathbb R} e^{-\gamma\min(t,0)}|x(t)|
$$
since $\Re\lambda_k>\gamma$ and $\Re\eta_k<0$. Iteration in this norm for the pair $(m,m')$ is a contraction on a ball of radius $C\epsilon^2$ by the quadratic bound, for large fixed $C$ and then small $\epsilon$. Its solution is confined and therefore the unique one by Section 1.

For $t<0$ we have $|\mathcal R(t)|=O(\epsilon^4 e^{2\gamma t})$. Thus as $t\to-\infty$,
$$
 \begin{aligned}
     \widehat m_k(t)&=a_k e^{\lambda_k t}+O(\epsilon^4 e^{2\gamma t}),\\
     a_k&=\frac{-B\epsilon^2}{\lambda_k-\eta_k}
                 \int_0^\infty e^{-\lambda_k s}\widehat h_k(s)\,ds
                  +O(\epsilon^4).
 \end{aligned}
$$
Indeed define $a_k$ by the future part of the Green integral after extending its lower limit to $-\infty$, including the remainder. The extension and the past part at $s<t$ cost $O(\epsilon^4 e^{2\gamma t})$ in $\widehat m_k(t)$ by $2\gamma>\Re\lambda_k$. Formula (3) keeps all leading coefficients nonzero at small nonzero amplitude.

Since $T_j=e^{-2m_j}$, in the even case the earliest leading temperature difference is $-2(-1)^j a_{n/2} e^{\lambda_{n/2} t}$, with $a_{n/2}<0$. In the odd case, taking $k=(n-1)/2$, it is
$$
                 -4\Re\left(a_k e^{2\pi i k j/n} e^{\lambda_k t}\right).
$$
In both cases the error is little-oh of $e^{(\min_k\Re\lambda_k)t}$ as $t\to-\infty$ for fixed sufficiently small nonzero $\epsilon$. The latter formula has opposite signs along two interlaced sequences tending to the infinite past, proving the asserted switches.
