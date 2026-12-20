# Finite coherence with exact periodic Clausius inequality

## 1. Changing the preparation and current law

The [packet entropy test](../2026-12-20-pulse-circuit/packet_entropy.md) finds an obstruction even with static nominal reservoirs when identical laboratory windows broaden all incoming occupations. This note gives a different causal preparation and uses local particle and energy fluxes. It proves a period-integrated entropy inequality under arbitrary smooth periodic driving of temperatures and chemical potentials.
**Dynamical limitation.** The same prescription has a growing real exponential mode of the linearized instantaneous flat-inventory feedback equation at every coupled single-channel one-probe equilibrium, for every finite density. Sections 5 and 6 give a single-pole example and the general proof. The instability test concerns the model, with no claim about the microscopic dynamics of a physical thermometer.


Use $h=1$, with energy generator $D=i\partial_t/(2\pi)$ and positive frequencies represented by $e^{-2\pi i E t}$ for $E>0$. Let $\mathcal S$ be any finite-channel time-independent rational scattering matrix, analytic and contractive in the upper half-plane and unitary on the real line. Its time operator is unitary and causal. The result does not require reciprocity. Let each channel $j$ have smooth real periodic histories $\mu_j(t),T_j(t)$ with common period $P>0$ and strictly positive temperatures.

Define the thermal time and phase in turns by
$$
         u_j(t)=\int_0^t T_j(s)\,ds,\qquad
         m_j(t)=\int_0^t \mu_j(s)\,ds .
$$
Each channel has a unitary change of variable on the full time line,
$$
        (U_j f)(t)=\sqrt{T_j(t)}e^{-2\pi i m_j(t)} f(u_j(t)).
$$
Write $U$ for their direct sum. Take one common decreasing profile $G$ with values in $[0,1]$ on the thermal frequency axis. We use either

* $G=F$, the Fermi function at unit temperature and zero potential, or
* $G=\kappa_\ell*F$ with $\kappa_\ell=|\widehat w|^2$ from the [sine packet model](../2026-12-20-pulse-circuit/packets.md) for a fixed duration $\ell>0$ in thermal time.

Set
$$
      A=UDU^*,\qquad
      C=UG(D)U^*=G(A),\qquad C_{\rm out}=\mathcal S C\mathcal S^* .
$$
Both covariances lie between zero and the identity. Use the kernel of
$\mathcal R=C-C_{\rm out}$ to define the mean **outgoing** currents by
$$
        J^n_j(t)=\mathcal R_{jj}(t,t),\qquad
        J^e_j(t)=\left.\frac{i}{4\pi}(\partial_t-\partial_s)
                          \mathcal R_{jj}(t,s)\right|_{s=t}.    \tag{1}
$$
These are point-split fluxes with the diagonal limit taken after subtraction. They differ from the delayed measurement of the previous packet model.

**Proposed theorem.** The differences in (1) have continuously differentiable kernels, and these currents depend only on the present and past of the specified histories. They satisfy
$$
   \sum_j\int_0^P J^n_j\,dt=\sum_j\int_0^P J^e_j\,dt=0,\qquad
   -\sum_j\int_0^P\frac{J^e_j(t)-\mu_j(t)J^n_j(t)}{T_j(t)}\,dt
                          \ge0.                                \tag{2}
$$
Only period-integrated statements are asserted. In the packet version the incoming covariance between $s,t$ vanishes for $|u_j(t)-u_j(s)|>\ell$, so coherence has finite extent in laboratory time as well.

At fixed states the incident frequency occupation is $G((E-\mu_j)/T_j)$. Thus $G=F$ gives the static Fermi law exactly and the compact-window version has effective static duration $\ell/T_j$. These are alternative source models. Finite coherence does not give an exact Fermi spectrum. The theorem concerns the nominal Clausius expression for these fluxes. It does not identify all microscopic costs of imposing the sources.

## 2. Causality and diagonal regularity

The coordinate unitary follows by $du=T_j(t)\,dt$. Direct differentiation gives on each channel
$$
       A_j=\tfrac12\left[T_j^{-1}(D-\mu_j)
                           +(D-\mu_j)T_j^{-1}\right].             \tag{3}
$$
Suppress the channel index. The incident kernel on that channel is the distribution
$$
 \sqrt{T(t)T(s)}\, e^{-2\pi i(m(t)-m(s))}
               K_G(u(t)-u(s)),\qquad
 K_G(r)=\int_{\mathbb R}G(\xi)e^{-2\pi i \xi r}\,d\xi .
$$
Thus only the histories between the two times enter. For the compact-window profile $K_G$ is $K_F$ multiplied by the window autocorrelation, which vanishes outside $[-\ell,\ell]$. Equivalently this covariance is formed by launching the original packets in thermal time, then applying the same unitary $U$ to each, preserving the resolution of the identity. In laboratory time the packet shape and phase are updated causally as it passes.

Put $\Pi=\mathbf 1_{D<0}$, the fixed filled sea in laboratory time. To see regularity subtract its kernel channelwise. First, $G(\xi)-\mathbf 1_{\xi<0}$ has a finite first absolute moment and is integrable. This follows from exponential Fermi tails, since shifting the step by $a$ costs $|a|+a^2/2$ in weighted integral norm and the packet spectrum has finite second moment. The transformed difference has bounded continuous first derivatives. For the remaining comparison use
$$
                 K_{\rm step}(r)=\tfrac12\delta(r)
                          +\frac{i}{2\pi}\operatorname{pv}\frac1r .
$$
The delta terms cancel exactly. The principal-value difference has kernel
$$
       \frac{i}{2\pi}
          \left[\frac{\sqrt{T(t)T(s)}e^{-2\pi i(m(t)-m(s))}}
                            {u(t)-u(s)}
                          -\frac1{t-s}\right].                   \tag{4}
$$
The ratio $(u(t)-u(s))/(t-s)$ is the positive average of $T$ on the segment, extending smoothly to the diagonal. Thus the numerator after factoring out $1/(t-s)$ vanishes there and the singularity is removable. Changing the principal-value cutoff from $|u(t)-u(s)|$ to $|t-s|$ adds no delta term, since the two excluded half-lengths have ratio tending to one. Smooth periodic data with $T$ bounded below make (4) and its first derivatives bounded globally.

Hence $C-\Pi$ has a bounded continuously differentiable kernel. Since $\mathcal S$ commutes with $\Pi$ and is unitary, $\mathcal R=(C-\Pi)-\mathcal S(C-\Pi)\mathcal S^*$. The causal rational convolution has a constant feedthrough and an exponentially decaying kernel on positive lags. Convolution in the two time variables therefore preserves these bounds, and uses only earlier arguments in each. Diagonal limits and derivatives can be taken from the past. This proves the first assertions.

## 3. A trace estimate in one period

Decompose under simultaneous translation by $P$. For phase $\eta\in[0,1)$ use functions with $f(t+P)=e^{-2\pi i\eta}f(t)$, with norm measured on $[0,P]$. Equivalently apply the unitary Fourier series transform in the integer shift index, $\sum_n e^{2\pi i n\eta} f(t+nP)$. The operators $D,A,\mathcal S$ preserve this decomposition, as do the covariances. Write subscripts $\eta$ for their restrictions, and suppress those subscripts in calculations in one block.

The usual orthonormal basis for $D$ on each channel has functions $e^{-2\pi i(n+\eta)t/P}/\sqrt P$. The eigenfunctions and eigenvalues of $A$ are
$$
 \psi_{jn}(t)=
 \sqrt{\frac{T_j(t)}{L_j}}
         e^{-2\pi i(m_j(t)+\lambda_{jn}u_j(t))},
 \qquad
 \lambda_{jn}=\frac{n+\eta-m_j(P)}{L_j},
 \qquad L_j=u_j(P).
$$
Use component $j$ alone for each eigenfunction. The formula follows from (3) or directly by transforming the Fourier basis on $[0,L_j]$, with the endpoint phase adjusted by $m_j(P)$. In particular these are complete orthonormal systems and the restricted covariances use $G(\lambda_{jn})$.

Let $P_a=\mathbf1_{A<a}$. We claim that $P_a-\Pi$ is trace class, with
$$
     \|P_a-\Pi\|_1+\|D(P_a-\Pi)\|_1
                           \le C(1+a^2),                       \tag{5}
$$
uniformly in $\eta$. Here $\|\cdot\|_1$ denotes trace norm. First take $a=0$. The overlaps of the two bases across opposite signs of frequency have arbitrarily fast joint decay. In fact, for $A$ index $n$ and $D$ index $l$ with $\lambda_{jn}$ and $(l+\eta)/P$ on opposite sides of zero, the difference of the phase derivatives in turns is
$$
            \mu_j(t)+\lambda_{jn}T_j(t)-(l+\eta)/P .
$$
Its modulus is bounded below by $c(1+|n|+|l|)$ outside a fixed finite index range since $T_j$ is bounded away from zero. All its positive order derivatives are $O(1+|n|+|l|)$. Repeated integration by parts therefore gives overlap $O_q((1+|n|+|l|)^{-q})$ for every $q$. Boundary terms vanish by the matching endpoint phases and periodic amplitudes. The same estimate holds if one frequency is zero and the other negative.

Use $P_0-\Pi=P_0(I-\Pi)-(I-P_0)\Pi$. Each product expands as a sum of rank-one maps from the $D$ basis to the $A$ basis with these overlaps as coefficients. Absolute summability persists after applying $D$ on the left, since $\|D\psi_{jn}\|_2\le C(1+|n|)$. This proves (5) at zero. Moving the threshold adds at most $C(1+|a|)$ normalized rank-one projections of indices $O(1+|a|)$, proving (5).

The scattering operator in this block is unitary, acts by the given matrix on each laboratory frequency and commutes with $D,\Pi$. Therefore
$$
           R_a=\mathcal S P_a\mathcal S^*-P_a
              =\mathcal S(P_a-\Pi)\mathcal S^*-(P_a-\Pi)
$$
and its first derivative satisfy (5) up to a constant. In particular
$$
               \operatorname{Tr} R_a=0,\qquad
               \operatorname{Tr}(D R_a)=0 .
$$
The second equality follows by commuting $D$ with $\mathcal S$ before using the trace identity for the trace-class operator $D(P_a-\Pi)$. Formula (3) also gives $\|A R_a\|_1\le C(1+a^2)$.

## 4. Passivity in the thermal coordinates

Evaluating in the $A$ basis gives
$$
       \operatorname{Tr}(A R_a)=\operatorname{Tr}((A-a)R_a)
         =\sum_{j,n}(\lambda_{jn}-a)
                 \langle\psi_{jn},R_a\psi_{jn}\rangle\ge0.        \tag{6}
$$
Below the threshold the diagonal difference is nonpositive because the original projection acts as one. At and above the threshold it is nonnegative because the projection acts as zero. The trace bounds justify the sum.

The derivative $-G'$ is a probability density with finite second moment, either $g=F(1-F)$ or $\kappa_\ell*g$. Thus $G(A)=\int P_a(-G'(a))\,da$. By (5) we can integrate (6) and both trace identities absolutely for the differences and their derivatives. For $\mathcal R=C-\mathcal S C\mathcal S^*$ this gives in each block
$$
           \operatorname{Tr}\mathcal R
       =   \operatorname{Tr}(D\mathcal R)=0,\qquad
           -\operatorname{Tr}(A\mathcal R)\ge0.
$$

To identify the traces with (2), compress each full-line operator to one period. A vector supported on that period has constant transform in $\eta$, so the compression equals the integral of the corresponding block operators on $[0,P]$. The trace bounds are uniform. Taking traces thus gives the integral of block traces, for instance by summing in a fixed basis and using the uniform trace norms. The compressed kernels are continuous by Section 2, including after differentiation on the first argument. Their traces equal the integrals of the diagonals. This follows by approximating the identity with orthogonal projections onto constants on successively finer equal subintervals and using continuity on the compact square.

The particle trace is immediate. In the energy trace, replacing $i\partial_t/(2\pi)$ on the first kernel argument by $i(\partial_t-\partial_s)/(4\pi)$ changes the diagonal by $i/(4\pi)$ times the total time derivative on the diagonal, integrating to zero by periodicity. For $A$ the same calculation with (3) changes it by the derivative of $i\mathcal R_{jj}(t,t)/(4\pi T_j(t))$, again integrating to zero. These are exactly the three expressions in (2).

For any periodic probe motion whose particle and energy inventories obey the negative currents (1), each floating probe with the flat inventory law contributes zero to the last period integral by its entropy differential. Thus the lead entropy inequality holds on every such orbit. This statement is conditional on periodic operation and does not supply an existence theorem for probe motion.


### Equality

Equality in (2) forces every measured current to vanish identically. Indeed $-G'$ is strictly positive. Equality implies (6) vanishes for almost every $(\eta,a)$. Exclude the countably many eigenvalues at a fixed such $\eta$. Then every diagonal element of $\mathcal S P_a\mathcal S^*$ in the $A$ basis must equal the corresponding zero or one of $P_a$. A projection with diagonal entry zero kills that basis vector, and with diagonal entry one fixes it. Hence the projections coincide almost everywhere. Integration gives $\mathcal R=0$, proving the claim.

## 5. A dynamical obstruction even with one pole

The period inequality does **not** guarantee a stable thermometer. Under instantaneous flat inventory feedback, this preparation and the local flux law have a growing real exponential mode of the linearized equation already at a common equilibrium. This is a high-frequency test, distinct from the sign of a cycle mean.

Use one probe and one lead at common $\mu=0$ and $T=1$. Take the reciprocal passive two-port
$$
      S(z)=\frac{z I+i\epsilon X}{z+i\epsilon},
      \qquad X=\begin{pmatrix}0&1\\1&0\end{pmatrix},
      \qquad \gamma=2\pi\epsilon>0 .
$$
The eigenvalues are one and $(z-i\epsilon)/(z+i\epsilon)$. Its probe reflection operator is $I-\gamma H$ with
$$
                       (Hf)(t)=\int_0^\infty e^{-\gamma r}f(t-r)\,dr .
$$
All impulse responses are real. For zero chemical potentials, a change of probe temperature changes its covariance by a purely imaginary antisymmetric kernel, since $G(-z)=1-G(z)$. Thus the particle flux variation vanishes on the diagonal. It suffices to examine the energy equation, using a probe inventory density $N>0$.

Write $K_G(r)=\delta(r)/2+i k(r)$. For $r>0$,
$$
       k(r)=\frac{\pi}{\sinh(2\pi^2r)}\,W(r),
$$
where $W=1$ for $G=F$. For the packet profile $W$ is the sine window autocorrelation,
$$
 W(r)=(1-r/\ell)\cos(\pi r/\ell)+\sin(\pi r/\ell)/\pi
$$
for $0\le r\le\ell$, zero above $\ell$. This transform follows by differentiating $F$ and using the [Fourier identity](../2026-12-20-pulse-circuit/packet_entropy.md), Section 6. In either case $k(r)=1/(2\pi r)+O(r)$ near zero with derivative $-1/(2\pi r^2)+O(1)$.

### Temperature response at real growth rates

Perturb the probe temperature by $\delta T(t)=e^{s t}$ with $s>0$. All differentiations here are at the constant equilibrium. The perturbation and its derivatives are bounded on the past of any fixed evaluation time, which suffices by causality. Differentiating the incident kernel at $(t-r,t)$ gives
$$
 \begin{split}
     \delta C(t-r,t)&=-i e^{s t} b_s(r),\\
     b_s(r)&=k(r)\frac{1+e^{-sr}}2
                +k'(r)\frac{1-e^{-sr}}s,\qquad
     I_s=\int_0^\infty e^{-\gamma r} b_s(r)\,dr .
 \end{split}
$$
Only the probe channel varies. The singular terms combine into $O_s(r)$ at zero by Taylor expansion. The derivatives and the integral are justified by the removable singularity argument in Section 2, or by expanding the explicit kernel above. These expressions extend continuously to $s=0$ with $b_0=k+r k'$.

Set $p=H\delta C$ and $q=H\delta C H^*$. The probe block of $\delta\mathcal R$ equals $\gamma(p+p^*)-\gamma^2 q$. On the diagonal
$$
 p(t,t)=-i e^{s t} I_s,\qquad
          \partial_1 p=-\gamma p,\qquad \partial_2 p=(s+\gamma)p .
$$
Indeed $(\partial_1+\gamma)p=\delta C$, whose diagonal vanishes. The other derivative follows by differentiating $p(t,t)$. Also $(\partial_1-\partial_2)q=p^*-p$. Thus (1) gives
$$
                \delta J^e(t)=
               -\frac{\gamma(s+\gamma)}{2\pi} I_s e^{s t} .
$$
The linearized inventory equation is $N(\pi^2/3)\delta\dot T=-\delta J^e$. Its real characteristic function is
$$
             B(s)=N(\pi^2/3)s-\frac{\gamma(s+\gamma)}{2\pi} I_s .
$$

Now $I_0<0$, since $b_0=(rk(r))'$ is negative where $W>0$ by the decreasing factors $r/\sinh(2\pi^2r)$ and $W(r)$. But
$$
                        I_s=\frac1{4\pi}\log s+O(1)
                         \qquad(s\to+\infty).
$$
Indeed on a small fixed interval $(0,r_0)$ substitute the two small-$r$ expansions. The error contributes $O(1)$ since $(1-e^{-sr})/s\le r$. The singular term is
$$
     \frac1{2\pi r}\left[\frac{1+e^{-sr}}2-\frac{1-e^{-sr}}{sr}\right].
$$
The bracket is $O((sr)^2)$ for $sr\le1$ and $1/2+O(1/(sr))$ for $sr\ge1$. The factor $e^{-\gamma r}$ changes this integral by $O(1)$. The remaining tail from $r_0$ is bounded uniformly for $s\ge1$.

Therefore $B(0)>0$ and $B(s)<0$ for sufficiently large $s$. A positive real root exists for **every** finite density $N$, for either profile. The corresponding mode grows in the linearized feedback equation. Only a linearized obstruction is asserted. Proving existence of a nonlinear semiflow for this derivative-dependent feedback or interpreting it as a microscopic dynamics would require separate work. In particular convergence of the response at small temporal frequencies would not justify transferring attraction of an instantaneous orbit to this model.

## 6. A growing mode at every coupled one-probe equilibrium

The real growth obstruction is universal for this one-probe law. Let a single one-channel floating probe have any finite positive density and couple to any number of fixed leads through a rational scattering matrix as in Section 1. Assume its total transmission to the leads is positive on a set of positive measure. At **every** finite positive-temperature equilibrium there is a positive real exponential mode of the linearized feedback equations. This holds for either profile, arbitrary unitary feedthrough and directional scattering, including when the fixed leads are out of mutual equilibrium.

Only variations from the probe itself enter the linearized probe equations. We can normalize its equilibrium parameters to $(0,1)$. Indeed for original probe equilibrium $(\mu_0,T_0)$ use time $T_0 t$, energy $(E-\mu_0)/T_0$ and the scattering matrix $S(\mu_0+T_0 E)$. Subtract $\mu_0$ times particle flux from energy flux before dividing the two fluxes by $T_0,T_0^2$, respectively. These rules follow by changing time variable and removing the common phase in the incident kernels and (1). The inventory equations then have density $NT_0$. Write $N$ for the normalized density.

### The two incident variations

Use inputs $\delta\mu=e^{st}$ and $\delta T=e^{st}$ in separate columns, $s\ge0$. For $r>0$ the entries $\delta C(t-r,t)/e^{st}$ are
$$
        2\pi k(r)\frac{1-e^{-sr}}{s},
                       \qquad -i b_s(r).
$$
The first follows by differentiating the phase, the second from Section 5. Opposite time order uses conjugation. For $v=\int \xi^2(-G'(\xi))\,d\xi$ we have
$$
       k(r)=\frac1{2\pi r}-\pi v r+o(r),\qquad
       k'(r)=-\frac1{2\pi r^2}-\pi v+o(1).
$$
Indeed $2\pi r k(r)$ is the Fourier transform of the even probability density $-G'$ with finite second moment. Thus
$b_s(r)=r(s^2/(24\pi)-2\pi v)+o(r)$ at fixed $s$. The first kernel is real symmetric and the second imaginary antisymmetric. Their incident flux columns after removing $e^{st}$ are therefore
$$
                       (1,0),\qquad (0,v-s^2/(48\pi^2)).
$$

### Reflection and the characteristic determinant

Write the probe reflection operator as $dI+H$ with scalar feedthrough $d$ and regular impulse $h(r)$. The regular impulses of all entries, and their derivatives, decay exponentially. For either column write $p=H\delta C$, $q=H\delta C H^*$. Then
$$
   \delta\mathcal R_{ii}=(1-|d|^2)\delta C-\bar d p-dp^*-q
$$
at the probe $i$. Evaluate diagonal quantities at $t=0$ without loss of the exponential factor.

In the temperature column the estimate of Section 5 with $h(r)=h(0)+O(r)$ near zero gives
$$
       p(0,0)=-\frac{i h(0)}{4\pi}\log s+O(1).
$$
Indeed the same computation bounds the integral of $|b_s|$ with any fixed exponentially decreasing weight by $O(1+\log s)$ for $s\ge1$. In the potential column $p(0,0)=O(1)$ since the incident kernel on the past is bounded. Also $\partial_1p$ on the diagonal uses $h(0)\delta C$ and convolution with $h'$, so it satisfies the respective $O(1+\log s)$ and $O(1)$ bounds. The same bounds hold for $q$ and both first derivatives on the diagonal by differentiating the two delay convolutions in this way. For the double integrals use the absolute difference of the two delays and their minimum as variables. The later time contributes an exponential factor at most one, and the impulse bounds allow integration in the minimum. These arguments also give continuity for $s\ge0$ by domination on bounded $s$ intervals using the cancellation at zero in $b_s$.

On the diagonal $(\partial_1-\partial_2)p=2\partial_1p-sp$ since $p(t,t)=e^{st}p(0,0)$. Thus the energy contribution of $-\bar d p-dp^*$ at zero is
$$
                \frac1{2\pi}\Im\big[\bar d(2\partial_1p-sp)\big].
$$

Let $B(s)$ be the real $2\times2$ matrix of measured flux variations plus $Ns\,\mathrm{diag}(1,\pi^2/3)$ from the inventories. We have shown
$$
 \begin{aligned}
 B_{11}&=Ns+O(1), & B_{12}&=O(1+\log s),\\
 B_{21}&=O(s),&
 B_{22}&=-\frac{1-|d|^2}{48\pi^2}s^2+
              \frac{\Re(\bar d h(0))}{8\pi^2}s\log s+O(s).
 \end{aligned}
$$
For $|d|<1$ this gives negative determinant at large $s$. For $|d|=1$ all other entries in the probe column have zero feedthrough by unitarity. Denote the regular impulses of that column by $h_{ji}$. At positive lag $r$, the probe diagonal of the convolution identity $\mathcal S^*\mathcal S=I$ gives
$$
               \bar d h(r)+\sum_j\int_0^\infty
                      \overline{h_{ji}(u)}h_{ji}(u+r)\,du=0 .
$$
Sending $r$ to zero from above shows $\bar d h(0)<0$ by the nontrivial coupling. Hence the determinant is eventually negative in this case too.

At $s=0$ the matrix is the static derivative
$$
          B(0)=\int_{\mathbb R}
                   (1-|S_{ii}(E)|^2)(-G'(E))
                     \begin{pmatrix}1&E\\E&E^2\end{pmatrix}\,dE .
$$
It is positive definite by coupling, strict positivity of $-G'$ and the fact that a nonzero affine polynomial cannot vanish on a set of positive measure. Thus continuity forces the determinant to vanish at some $s>0$. A real null vector gives the asserted mode. As in Section 5 this is a linearized result only.

This is an AI-assisted mathematical derivation for independent review.
