# Pulses with finite coherence and causal transport memory

The [first rational pulse circuit](rational.md) and [product contact circuit](modules.md) use an instantaneous Fermi inventory law. Here is a retarded model using the same two scattering matrices as actual convolution operators. It assigns an occupation to each launched wave packet and reads both currents by a causal packet measurement. Launch duration, measurement width and propagation through the scattering poles all enter the equation. The input and output one-particle covariance operators lie between zero and the identity.

**Proposed theorem.** For either mathematical 26-pole circuit, keep the fixed temperatures $2$, potentials $-11,11$, and the two thermalizing probes. In the model below, take finite packet duration $\ell$ and common probe inventory density $N$ with
$$
             \ell\ge10^9,\qquad N\ge10^{30}\ell .
$$
There is an orbitally exponentially attracting periodic orbit, using exponentially weighted distance for histories in a fixed bounded state range around the orbit. The packet current magnitude at the left lead has a peak-to-trough ratio above **1,109**. Its minimum and maximum, in units of $10^{-6}$, belong respectively to $[0.7484,0.7513]$ and $[833.2694,833.3136]$. The period divided by $N$ lies between 1,129,599 and 1,160,240. More generally, the effective vector field and its derivative converge to those of the instantaneous law at rate $O(\ell^{-2}+\ell/N)$ in the slow time.

The extreme sufficient constants make this an existence result. They are not a proposed laboratory operating point. Packet preparation and the causal current rule are explicit modeling choices. The proof covers mean currents, with no claim about current fluctuations, microscopic reservoir thermalization or electronics. The electrical supply powers the oscillation.

## 1. Packet law

Use $h=1$ and the unitary Fourier convention with kernel $\exp(2\pi i E t)$. Write $\mathcal S$ for multiplication by the mathematical scattering matrix in frequency space. Acting in time, this operator is causal and unitary. Define the real window
$$
 w(t)=\sqrt{2/\ell}\sin(\pi t/\ell)\mathbf 1_{[0,\ell]}(t).
$$
It is continuous with square-integrable weak derivative. Its norm is one and $\|w'\|_2/(2\pi)=1/(2\ell)$. Use launch and readout packets respectively
$$
   u_{a,E}(t)=w(t-a)e^{-2\pi i E(t-a)},\qquad
   v_{b,\omega}(t)=w(b-t)e^{-2\pi i\omega(t-b)}.
$$
Energies run over the whole real line. The launch packet begins at $a$ and the readout packet ends at $b$. Each family resolves the identity with ordinary time-frequency measure by Parseval in frequency followed by integration in time. Consequently
$$
  C_{\rm in}=\bigoplus_j\int f_j(a,E)
               |u_{a,E}\rangle\langle u_{a,E}|\,da\,dE,\qquad
  C_{\rm out}=\mathcal S C_{\rm in}\mathcal S^*
$$
satisfy $0\le C_{\rm in},C_{\rm out}\le I$. The integrals are in the weak sense. Here $f_j(a,E)=F((E-\mu_j(a))/T_j(a))$ with $F(z)=(1+\exp z)^{-1}$. Packets overlap in time. There is one incoming continuum channel per terminal.

For $V=I,\mathcal S$ put
$$
  K^V_{ij}(s,\omega,E)=
       |\langle v_{s,\omega},V_{ij}u_{0,E}\rangle|^2 .
$$
This vanishes for $s<0$. The expectation of the appropriate covariance in the readout packet equals
$$
 p^V_i(t,\omega)=\sum_j\int_0^\infty\!\!\int
           K^V_{ij}(s,\omega,E) f_j(t-s,E)\,dE\,ds .
$$
Use the same causal measurement in both arms. The outward mean currents are
$$
 (J^n_i,J^e_i)(t)=\int (1,\omega)
       [p^I_i(t,\omega)-p^{\mathcal S}_i(t,\omega)]\,d\omega .       \tag{1}
$$
Each floating reservoir has inventories $N(\mu_i,(\mu_i^2+cT_i^2)/2)$, with $c=\pi^2/3$. Their derivatives in physical time are minus (1). This definition charges a reservoir for **measured input flux**, including the source window. Charging instead for the bare launch labels would change the model.

### Cancellation and conservation

By Parseval in the translation variable, for either operator with multiplier $V(z)$,
$$
 \int_0^\infty K^V_{ij}(s,\omega,E)\,ds
  =\int |\widehat w(z-\omega)|^2
           |V_{ij}(z)|^2|\widehat w(z-E)|^2\,dz .                   \tag{2}
$$
Summing on $j$ gives the same expression for both operators by row unitarity. Thus a *fixed* common reference $F(E)$ cancels exactly from (1), even before integration in $\omega$. Subtract it before integrating the separate terms. The estimates below give absolute convergence. Summing on $i$ and integrating (2) against $(1,\omega)$ gives $(1,E)$ by column unitarity and the even spectrum of the window. Hence for a periodic history, including the periodic past, total particle and energy currents both integrate to zero over a period. Instantaneous currents need not sum to zero in a model with propagation memory.

The input covariance has an integral kernel supported on $|t-t'|\le\ell$ in the distributional sense because the launch functions have that support property. No cutoff is imposed on the tails of the output. The circuit obeys $S(-E)=\Pi\overline{S(E)}\Pi^T$, with $\Pi$ interchanging the probes and the leads. Conjugating the packets reverses both energy labels. This gives exact exchange symmetry of the [reflected probe coordinates](../2026-12-20-oscillation/hopf.md) in the dynamics, using $F(-z)=1-F(z)$ and the cancellation above.

## 2. Uniform estimates including the long tails

Use slow time $\tau=t/N$ and the four real reflected coordinates of [the oscillation proof](../2026-12-20-oscillation/hopf.md), two per probe. Use maximum norm and its induced operator norms. To make global bounds possible, extend the Fermi maps away from the region of interest. For a scalar interval $[a,b]$ use the function equal to the identity inside it, with derivative
$\max(0,1-\operatorname{dist}(x,[a,b])/h)$ everywhere. Denote this function by $L_{[a,b],h}$. Put
$$
 m=L_{[-3.2,3.2],0.5}(2+X),\quad
 R=L_{[0.2025,3.0625],0.1}\left(1+(2Y+4-m^2)/c\right),
 \quad T=\sqrt R .
$$
Use $\mu_A=-m_A,\ \mu_B=m_B$. This has no effect in a neighborhood of the verified annulus. We have $|m|<4$, $0.3<T<2$, $\|Dm\|\le1$, $\|D^2m\|\le2$, $\|DR\|\le4$, $\|D^2 R\|\le166$. Second derivative estimates for these continuously differentiable maps mean Lipschitz derivative bounds. For $\chi=1/T$ the corresponding first and second derivative bounds are 75 and 8100. Hence for $z=(E-\mu)\chi$, the probe derivative bounds are $310(1+|E|)$ and $33000(1+|E|)$.

Write $g_j=f_j-F(E)$, and $r=1+|E|$. The following bounds include the leads. They use $|F'|,|F''|,|F'''|\le e^{-|z|}$ and $e^{-|z|}\le8e^{-|E|/2}$ for the probes.

| Quantity | Upper bound after division by $e^{-|E|/2}$ |
|---|---:|
| $|g_j|$ | 300 |
| $\|Dg_j\|$ | $2500 r$ |
| $\|D^2g_j\|$ | $1.2\times10^6 r^2$ |
| $|\partial_E^2 g_j|$ | 300 |
| $\|\partial_E^2 D g_j\|$ | $10^5 r$ |

Here and below $D$ on a state function denotes a state derivative. In the last line, for example, use $\chi^2 F'''(z)Dz+2\chi F''(z)D\chi$.

### Exponential weight for propagation

All scattering poles satisfy $-\Im p>10^{-4}$. For the central ten use the equation $p-100/p=k\xi$ as in the Foster proof. For the product contacts the minimum side distance is $b/\sqrt2$. For the first circuit a side root must satisfy $a^2/z^2+b^2/(z-2)^2=\pm i$ up to reflection. At least one distance from $0,2$ is at least one. Thus one term has modulus below $10^{-6}$, and the other has modulus between $1-10^{-6}$ and $1+10^{-6}$. Its distance from the corresponding center exceeds $0.0003$. If $|\Im z|\le10^{-4}$ the real part of this dominant inverse-square term is greater than half its modulus, a contradiction.

On a lower line of depth $0\le d\le10^{-8}$ the matrix norm is below 1.01. Indeed by reflection it is the inverse smallest singular value at the conjugate point. All upper singular values are at most one by contractivity, so this is bounded by the reciprocal determinant modulus there. Each of the 26 determinant factors contributes at most $(10^{-4}+d)/(10^{-4}-d)$.

For $0\le\lambda\le0.02/\ell$ we claim
$$
 \int_0^\infty\!\!\int e^{\lambda s}(1+|\omega|)K^V_{ij}(s,\omega,E)
       \,d\omega\,ds\le40r.                                          \tag{3}
$$
For $y=V_{ij}u_{0,E}$, weighting by $e^{\lambda t/2}$ shifts the causal convolution multiplier to the lower line of depth $\lambda/(4\pi)$. This follows directly from the exponential-polynomial impulse response and possible constant feedthrough. The derivative commutes with $V$. The weighted $L^2$ norms of $y,y'/(2\pi)$ are therefore at most $2,2r$ respectively, by the compact input window. For fixed $s$ use Parseval on $w(s-t)y(t)$ and its derivative in $t$. Integrating in $s$ and using $s\le t+\ell$ gives weighted $L^2(ds\,d\omega)$ bounds $2e^{0.01}$ and $e^{0.01}(2r+1/\ell)$ for the overlap and $\omega$ times the overlap. Their product bounds the absolute first moment, proving (3).

Set $\beta=2\times10^8$. In particular (3) holds with $\lambda=2\beta/N$ and with an extra $1/(100\ell)$ added. Inserting $s$ under the integral at the first weight costs a factor at most $100\ell$ by the second.

### Constants for the retarded equation

Let $\mathcal F(\phi)$ denote the right-hand side for the reflected probe variables at slow time zero given the history $\phi$ on $(-\infty,0]$. Equation (1) uses $\phi(-s/N)$. No rate rescaling by $\epsilon s$ is used here. The following bounds also apply to the left current functional. For history norms
$$
        \|\phi\|_\gamma=\sup_{u\le0}e^{\gamma u}\|\phi(u)\|
$$
use continuous histories with weighted values vanishing at minus infinity. Direct integration gives the bounds
$$
      M=2\times10^6,\qquad L=5\times10^7,\qquad H=2\times10^{11}.
$$
These bound the value, first derivative and second derivative respectively. For the first derivative a direction may use any weight up to $2\beta$. For the second derivative the two weights must sum to at most $2\beta$. Equivalently these are pointwise Taylor remainder estimates under the integral. They follow from (3), at most eight terms and
$\int r^j e^{-|E|/2}dE=12,52,316$ for $j=1,2,3$. Inserting the slow delay $s/N$ costs at most $100\ell/N$ multiplying the corresponding bounds.

## 3. Exact invariant graph and attraction of histories

We include the reduction to control the extra modes caused by memory. Forward solutions of $x'=\mathcal F(x_\tau)$ exist uniquely by contraction of the integral equation on intervals of length less than $1/L$, keeping the earlier history fixed. Here $x_\tau(u)=x(\tau+u)$ for $u\le0$. Bounded rates allow continuation.

For a present state $p$, define a past $h_p$ by
$$
     h_p(u)=p-\int_u^0\mathcal F((h_p)_v)\,dv,\qquad u\le0.
$$
This equation contracts in the weight $\beta$ with factor $L/\beta=1/4$. Indeed the segment at $v$ of a difference costs at most $e^{-\beta v}$ times its whole norm. Integration costs at most $1/\beta$ in the weighted norm. The image grows at most linearly by bounded rates. Thus $h_p$ exists uniquely and $\|h_p-h_q\|_\beta\le2\|p-q\|$. Continue it forwards. Every translated complete past satisfies the equation for its new endpoint, hence by uniqueness it lies on the same graph. Every bounded complete solution lies on it too.

Linearize the integral equation in $p$ with initial derivative $I$. The same contraction yields the tangent $U_p$ with $\|U_p\|_\beta\le2$. This is the derivative into the weight $2\beta$. Indeed the remainder $h_{p+d}-h_p-U_p d$ satisfies the linear contraction at weight $2\beta$ with forcing bounded by $H(2\|d\|)^2/(4\beta)$ from the quadratic remainder estimate. The tangent depends continuously on $p$ in this weight by subtraction of the linear equations, using the same mixed derivative bound on $(h_p-h_q,U_q)$. Consequently
$$
     b(p)=\mathcal F(h_p),\qquad Db(p)=D\mathcal F(h_p)U_p
$$
give a continuously differentiable reduced field, with Lipschitz constant at most $2L$. The formula follows directly by expanding the integral at $h_p$, using the weight $\beta$ for the quadratic error and $2\beta$ for the linearized remainder. The graph and field inherit the exact probe exchange symmetry by uniqueness.

The graph attracts even histories not lying on it. Put
$D_0(\tau)=\|x_\tau-h_{x(\tau)}\|_\beta$.
The present state follows $b$ with error at most $L D_0(\tau)$. Compare it backwards from $\tau$ to time $r\in[0,\tau]$ with the trajectory ending at the same state on the graph. The mismatch at $r$ is at most
$$
       \int_r^\tau e^{2L(v-r)}L D_0(v)\,dv .
$$
For $r<0$ add the initial history mismatch $e^{-\beta r}D_0(0)$ to the mismatch at zero propagated back by $e^{-2Lr}$. Multiplying by $e^{\beta(r-\tau)}$ and using $\beta>2L$ proves
$$
 D_0(\tau)\le e^{-\beta\tau}D_0(0)+
        \int_0^\tau e^{-\beta(\tau-v)}L D_0(v)\,dv
 \le e^{-(\beta-L)\tau}D_0(0).
$$
Hence an exponentially attracting hyperbolic cycle for $b$ is orbitally exponentially attracting in history space. In detail, use a transverse section with a contracting return in an adapted finite-dimensional norm, which exists by the strict Floquet bounds. In a small neighborhood, each next crossing is perturbed by at most a constant times $D_0$ at the preceding crossing by finite-time continuous dependence and transversality. The crossing intervals stay bounded above and below away from zero. Iterating the contraction with exponentially decreasing errors gives exponential approach and summable phase corrections. Interpolation between crossings and the graph Lipschitz bound give the history-space claim.

## 4. A numerical error budget against the instantaneous law

For a delay $v\ge0$ the graph obeys
$$
 \|h_p(-v)-p\|\le Mv,\qquad
 \|U_p(-v)-I\|\le 2Lv e^{\beta v}.
$$
These follow by integrating the two defining equations. Compared with the field at the constant history $p$, the value and derivative errors are at most
$$
 100\ell LM/N,\qquad
 100\ell (2L^2+HM)/N,                                                \tag{4}
$$
respectively. For the derivative compare the tangent with $I$ first and then compare the two occupation derivatives. The delay in these estimates is in slow units.

At a constant history, (2) shows that the currents are precisely the instantaneous currents evaluated with each occupation convolved in energy by the even probability density $\kappa=|\widehat w|^2$. Its second moment is $1/(4\ell^2)$ by Parseval. To estimate this change write $\|q\|_{1,r}=\int (1+|E|)\|q(E)\|\,dE$. For $q=g_j$ or $Dg_j$,
$$
 \|\kappa*q-q\|_{1,r}\le
 \frac{\|\partial_E^2 q\|_{1,r}+3\|q\|_{1,r}}{4\ell^2}.
$$
For shifts of size at most one use the symmetric Taylor remainder and the fact that translation by such a shift costs at most two in this norm. For larger shifts the difference costs at most $2+|\xi|\le3\xi^2$. This avoids any third-moment assumption. There are at most eight terms and all probability multipliers are bounded by one.

Combining with (4), for both the field and the left particle current, the value error is below $10^{-12}$ and the state derivative error below $10^{-10}$. These estimates are in the original current units before the scaling used by the annulus verifier. They also prove the stated rate.

### Transfer of the finite certificate

On the invariant plane and its transverse space use the equal and opposite variations from [the rational proof](rational.md). Their inclusions preserve maximum norm. By the [original bounds](tails.txt) the particle and energy field truncation errors in the verifier's scaled units are below $1.814\times10^{-6}$ and $0.992\times10^{-6}$, respectively. The derivative entries are padded against errors below $0.000310$, and the current truncation costs less than $1.033\times10^{-10}$ in physical units. The new errors fit inside the existing verifier pads after division by the rate scale, which exceeds $0.000067$. For the readout no division is made. See [the arithmetic checks](packet_bounds.py).

Therefore exactly the same inward signs, phase estimates, divergence, transverse contraction and readout ranges apply to the reduced field. In particular the signed-boundary interpolation still acts only on the original compact field. For the readout the derivative used along the guide is still that of the original compact current, with a separate uniform error at every point. No differentiability of the packet law in complex states is required. The [first log](result.txt) and the [product-contact log](modorbit.txt) prove the claimed bounds. The resulting graph orbit stays inside the unclipped temperature and potential region, so it is a solution of the unextended law. Take physical initial histories whose past states stay in the unclipped range and whose weighted distance to the graph orbit is small. Their forward states stay inside this range by stability and the strict interior margins. Hence the full attraction argument applies to these physical histories. Arbitrary remote pasts outside this range are not covered by the extension argument.

The right current is the negative of the left by symmetry. Together with period-integrated conservation and the two constant lead temperatures, the positive electrical input gives positive total reservoir entropy increase per period. This check concerns the cycle. It is not a general entropy theorem for arbitrary histories.

## Reproduce

Use the two orbit replays linked above and run the following arithmetic check in Python 3.

~~~sh
python3 -B packet_bounds.py
~~~

The code checks constants and the transfer of the error budgets. The packet, invariant graph and stability arguments are analytic.
