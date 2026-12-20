# Occupation noise and the speed of a Fermi oscillator

Use the [six finite intervals](../2026-12-20-oscillation/hopf.md) at $M=6.01$ and the [certified periodic orbit](../2026-12-20-oscillation/annulus.md). Two identical floating reservoirs share $N$ independent parallel copies of the routing. Write $E_*=k_B T_*$ for the energy unit, $D_*$ for the flat particle density of states per joule in **each entire reservoir**, and $K=D_* E_*$. Time in the planar equation is
$$
 t=\epsilon s\,\frac{N E_*}{h_{\rm P} K}t_{\rm lab},\qquad
 \epsilon=1/5,\quad s=F(8)(1-F(8)),\quad F(u)=(1+e^u)^{-1},
$$
where $h_{\rm P}$ is Planck's constant. If $P$ is the period in $t$ and $P_0=P/(\epsilon s)$, the predicted oscillation frequency is $\nu=N E_* /(h_{\rm P} K P_0)$.

**Proposed theorem under an additional statistical model.** For the linear occupation noise of Section 1, the zero-mean phase increment over each period has variance $\mathcal V/K$ in cycles squared. Write $V_R(t)/K$ for the periodic steady variance of the relative radial perturbation defined in Section 2. An integer interval computation gives

| Quantity | Lower | Upper |
|---|---:|---:|
| $P_0$ | 52383.4 | 52387.7 |
| External contribution to $\mathcal V$ | 197.98 | 208.03 |
| Internal contribution to $\mathcal V$ | 98.93 | 102.88 |
| Total $\mathcal V$ | 296.92 | 310.90 |
| $\max_t V_R(t)$ | 123284 | 125796 |

The joint speed and precision constraint is
$$
 \frac{\operatorname{Var}(\Delta\phi)}{\nu}
 =\frac{h_{\rm P} P_0\mathcal V}{N E_*}.
$$
Lowering reservoir capacity increases speed and timing variance in the same proportion. In the model, even a perfect readout of the state has to follow a fluctuating phase. More than 31% of the variance comes from internal particle exchange. The theorem concerns the specified oscillator. It does not bound all possible designs or timing estimators.

At $T_*=1$ K, one channel, and one-percent-of-a-turn RMS phase noise per turn, the model allows at most 0.135 Hz. Also requiring at most 10% peak relative radial RMS lowers this to 0.0324 Hz. At 1 kHz the two requirements together imply at least **30,994** parallel channels, while **31,628** permit a suitable $K$ in the model. Indeed $K\ge\max(10^4\mathcal V,100\max V_R)$ and $K=N E_* /(h_{\rm P}P_0\nu)$. Independent numerical estimates are 0.131 Hz, 0.0319 Hz and 31,308 channels. The bias is about 1.036 mV and the deterministic peak-to-peak left current about 108 fA per channel. The device consumes electrical work. These are model calculations, with no data from a physical device.

## 1. Noise assumption and projection

Use the inventories $\mu_i$ and $W_i=(\mu_i^2+cT_i^2)/2$, $c=\pi^2/3$, normalized by $K$ particles and $K E_*$ joules. Let $f_i(E)=F((E-\mu_i)/T_i)$ in dimensionless units and $g_i=f_i(1-f_i)$. At the deterministic state, take each incoming occupation trial to be Bernoulli with mean $f_i$. Trials at different ports, modes and energies are independent. A unit swap $i,j$ therefore transfers a net count with variance $g_i+g_j$. The number of trials per port in $dE\,dt$ is $K\,dE\,dt/(\epsilon s)$. This is the usual one-channel flux convention $E_* /h_{\rm P}$, with all degeneracy counted in $N$. We use integrated count variance, with no extra one-sided spectral factor of two.

For the fluctuation model take independent centered white Gaussian increments with this covariance, evaluated on the orbit. Propagate them through the linearized inventory equations. Section 4 also derives this Gaussian limit on fixed time intervals from a specific discrete occupation model.

The planar variables of [the path](../2026-12-20-oscillation/hopf.md) have perturbations
$$
 \xi=\frac12\binom{-\delta\mu_A+\delta\mu_B}{\delta W_A+\delta W_B}.
$$
The two derivative blocks decouple along the orbit. The antisymmetric block contracts and its perturbations have zero projection onto the periodic neutral adjoint. Thus the noise of interest is governed by
$$
 d\xi=J\xi\,dt+K^{-1/2}\Sigma\,dW,\qquad
 J=D\mathcal F,\qquad \Sigma\Sigma^T=Q_{\rm ext}+Q_{\rm int}=Q,
$$
where $W$ is a vector of standard Brownian motions and $\mathcal F$ is (1) of the path calculation.

Write $\langle\cdot\rangle_j$ for uniform averaging on the actual full band centered at $j$, and put $v(E)=(1,-E)^T$, $e_1=(1,0)^T$. With $w_0=0.00917,w_2=0.00342$,
$$
 \begin{aligned}
 Q_{\rm ext}
 &=\frac1{2s}\sum_{j=0,2} w_j
     \left\langle(g_A+g_L)v v^T\right\rangle_j,\\
 Q_{\rm int}
 &=\frac2s\sum_{j=-10,10}\langle g_A\rangle_j\, e_1 e_1^T .
 \end{aligned}
$$
Indeed a transfer from $L$ to $A$ gives $-v/(2K)$ and its reflected counterpart gives the opposite increment. They are independent, including where both zero-centered swaps act. A transfer $A$ to $B$ gives $e_1/K$ with exact cancellation of the projected energy increment. On the orbit $g_B(E)=g_A(-E)$, so integration over the two internal bands doubles the $g_A$ term.

## 2. Two scalar equations

Write $y(t)$ for the planar orbit, $f=y'$, $C=(0.00197,0.00146)$, $d=y-C$, and $D=[d,f]>0$ using the determinant of two columns. Define
$$
 Jd=af+bd,\qquad
 1-a=-[d,Jd-f]/D,\qquad b=[Jd-f,f]/D.
$$
The time adjoint satisfies $z'=-J^T z$, $z^T f=1$. Writing $q=z^T d$ gives $q'=1-a-bq$. Conversely these two scalar constraints imply the adjoint equation since $f,d$ span the plane. Put
$$
 B(t)=\int_0^t b(u)\,du,\qquad
 H(t)=\int_0^t (1-a(u))e^{B(u)}\,du.
$$
Since $-0.041<B(P)<-0.039$, the unique periodic solution is
$$
 q_0=\frac{H(P)}{e^{B(P)}-1},\qquad
 q(t)=e^{-B(t)}(q_0+H(t)),\qquad
 z=\frac1D\binom{qf_2-d_2}{d_1-qf_1}.
$$
The linear phase perturbation in cycles $\phi=z^T\xi/P$ has differential $K^{-1/2}z^T\Sigma\,dW/P$. Thus disjoint complete turns have independent Gaussian phase increments and
$$
 \mathcal V=P^{-2}\int_0^P z^T Qz\,dt.
$$
The phase coherence after $n$ periods, defined by the modulus of the expected complex phase factor, is $\exp(-2\pi^2 n\mathcal V/K)$. An equivalent quality factor from this decay time is $\mathcal Q=K/(2\pi\mathcal V)$, so $\mathcal Q\nu$ is independent of $K$. At $T_*=1$ K it lies between 203 and 214 Hz per channel. This concerns linear phase coherence sampled once per period. A measured current spectrum can have other broadening and harmonics.

Define a relative radial coordinate $R=[\xi,f]/D=r^T\xi$, $r=(f_2,-f_1)^T/D$. It measures the coefficient of $d$ after subtracting a tangent displacement. Differentiating $\xi=\alpha f+Rd$ and using $f'=Jf$, $d'=f$ gives
$$
 dR=bR\,dt+K^{-1/2}r^T\Sigma\,dW.
$$
In particular the radial multiplier is $e^{B(P)}<1$. For the unique periodic steady variance set
$$
 L(t)=\int_0^t e^{-2B(u)}r^TQr\,du,\quad
 V_R(0)=\frac{L(P)}{e^{-2B(P)}-1},\quad
 V_R(t)=e^{2B(t)}(V_R(0)+L(t)).
$$
The quoted RMS is the square root of the largest **pointwise** variance. It does not bound excursions over a turn or the probability of losing the cycle.

## 3. Interval certificate

Replay from this directory using the neighboring [annulus.py](../2026-12-20-oscillation/annulus.py), using NumPy, SciPy and a compiler supporting signed 128-bit integers and arithmetic right shift.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B ../2026-12-20-oscillation/annulus.py
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
    diffusion.cpp -o diffusion
./diffusion < annulus.dat
OPENBLAS_NUM_THREADS=1 python3 -B linewidth.py
~~~

The [verifier](diffusion.cpp) repeats Sections 2–5 of [the annulus proof](../2026-12-20-oscillation/annulus.md), reducing the radius bound to $2\cdot10^{-6}$ and using 64 slices of each of 4,096 panels. This gives an inward annulus inside the old one with the same guide, and therefore the same unique orbit. The integer guide is only a proposal. As in the earlier proof no numerical solver errors enter the bounds. The [interval log](diffusion.txt) gives the accepted ranges. A different guide must pass the interval checks anew. In particular, compare all printed endpoints before using the numerical table.

All three moments of $g_i$ needed in $Q$ use precisely the band-series bounds of the annulus proof, now also for the left lead. The mean-value enclosure of the field uses a box containing the whole slice and its guide midpoint $y_0$. To reduce cancellation we use
$$
 J(y)d-f(y)=J(y)(y_0-C)-f(y_0)
             +(J(y)-\bar J)(y-y_0),
$$
where $\bar J$ is the mean derivative along the segment. Both derivatives lie in the same box enclosure. The interval code subtracts two copies of this enclosure.

In the annulus coordinate $\theta$ write $y=C+\lambda d_0$, with $d_0$ the guide minus $C$. The time density $dt/d\theta=\lambda[d_0,d_0']/[d_0,f]$ is enclosed on each complete slice for all radii. Integrate $B$ by interval rectangles. If $I$ encloses the slice integrand times the full slice length, the partial increment throughout the slice is enclosed by the hull of $0$ and $I$. Apply this first to $B$, then to $H$ with that range for $B$. Exponentials here and in the formula for $V_R(0)$ have checked argument magnitude below $1/2$. The Taylor series through degree 16 with padding $2^{-53}$ suffices by $e^{1/2}2^{-17}/17!<2^{-53}$.

The endpoint enclosures bound $q_0$. A second pass through the stored whole-slice bounds for $H,e^{-B},d,f,D,Q$ now encloses $z,r$, the phase integral and $L$ including partial slices. The code uses $z/16$ and $r/64$ for fixed-point range and restores the squared scaling factors on output. The maximum of the per-slice lower bounds for $V_R$ is a lower bound on the maximum since the orbit traverses every slice. The maximum of the upper bounds gives the other endpoint.

The independent [numerical check](linewidth.py) shoots the orbit with Gauss–Legendre quadrature and integrates the full planar fundamental matrix. It obtains the adjoint from the neutral left eigenvector of the monodromy and the radial multiplier function by propagation of $d(0)$. Its [output](linewidth.txt) uses floating point, with sampled extrema. None of these estimates enters the proof.

## 4. A discrete occupation limit

Here is a concrete interpretation of the statistical assumption that permits a proof without positing Gaussian incoming electrons. The asymptotic statement applies to a fixed finite number of periods as $K\to\infty$. Take a sequence of batches with the following rules.

* Start at a specified phase of the exact orbit. At the beginning of each batch evaluate the Fermi functions at the **current** inventories. Take independent occupations at each incoming port of each swap trial, conditional on that state.
* Put $m=\lceil K^{1/3}\rceil$. For a band of full width $\epsilon w$, take $n_w=10^5 w m$ equally spaced trial midpoints in the band. All counts are integers, including for $w=1$. Sum the corresponding exact transfers at both endpoints, then update both inventories. Treat $n_w$ as the combined trial count over the parallel modes. The batch duration $\delta=10^5 m s/K$ in scaled time gives the stated trial density since $n_w=K\delta w/s$.
* Stop upon leaving a fixed small compact neighborhood of the orbit in the positive-temperature region. Its interior contains the orbit. Evaluate observations at the preceding batch end, with the corresponding deterministic reference, or interpolate between batches.

The scaled difference between inventories and the deterministic trajectory, multiplied by $\sqrt K$, converges at any finite set of times to the linear Gaussian response with the $K^{-1/2}$ prefactor removed. The projection to equal perturbations gives Section 1. This is a model of independent occupation sampling and instantaneous re-equilibration in batches. No derivation of those assumptions from a microscopic many-body evolution is intended.

**Proof.** Denote the four-component orbit by $x$, the inventory field by $G$, the batches by $X_j$ at $t_j=j\delta$. We may smoothly extend the probabilities to all inventory states with bounded derivatives, agreeing with the physical functions on a larger neighborhood, for example by blending with $1/2$ outside it. Use the corresponding extended drift. Constants below may depend on the fixed horizon. Midpoint quadrature gives conditional mean increment
$$
 \delta G(X_j)+O(\delta m^{-2})
$$
uniformly, since there are finitely many compact bands and the integrands have bounded second energy derivatives. The centered increment $M_j$ has conditional second moment $O(\delta/K)$ by bounded independent trials. The deterministic step error is $O(\delta^2)$. The martingale maximum inequality applied to partial sums of $M_j$ and the discrete Gronwall inequality applied to the drift difference therefore give
$$
 \mathbb E\max_j |X_j-x(t_j)|^2
 \le C\big(K^{-1}+(\delta+m^{-2})^2\big)=O(K^{-1}).
$$
In particular stopping before the horizon has probability tending to zero.

Couple the actual occupations to those evaluated on $x(t_j)$ with the same independent uniform thresholds. Denote the latter centered increments by $M_j^0$. The difference is a martingale difference with conditional second moment bounded by $C(\delta/K)|X_j-x(t_j)|$, since the probability of a changed threshold decision is bounded by a Lipschitz constant times that distance. Thus the maximum partial sum of $\sqrt K(M_j-M_j^0)$ tends to zero in mean square. The drift Taylor remainder summed after scaling is $O(K^{-1/2})$ in expectation by the preceding estimate. The other scaled deterministic errors vanish since $\sqrt K(\delta+m^{-2})\to0$.

A second discrete Gronwall estimate now reduces the scaled error to the deterministic linear recursion with step matrices $I+\delta DG(x(t_j))$ and independent innovations $\sqrt K M_j^0$. Its propagators converge uniformly to the fundamental solution by Euler convergence. At any finite set of times the resulting vector is a sum of independent centered trial vectors of size $O(K^{-1/2})$. Their covariance sums converge by the time and energy Riemann sums to the propagated occupation covariances. The triangular-array central limit theorem applies in every linear projection, with the Lindeberg condition immediate from the size bound. This proves the claim. A fraction of one batch changes even the worst-case scaled increment by at most $O(\sqrt K\delta)=o(1)$.

In particular the timing law holds asymptotically for any fixed number of complete turns. For the periodic radial variance one first takes the linear fluctuation limit and then lets the number of turns grow. Neither the finite-$K$ accuracy in the numerical hardware example nor a long-time nonlinear stationary distribution follows from this limit.

## 5. A readout and a test

At a known reference phase, the two mean terminal **particle and energy** currents on each side suffice for the linear phase estimate. For clarity take their units to be $NE_* / h_{\rm P}$ and $NE_*^2/h_{\rm P}$. Transform the right pair by reversing the particle sign and keeping the energy sign. On the symmetric orbit the two pairs then agree. For the left pair the dependence on probe $A$ is the known lead term minus
$$
 \sum_{j=0,2}\int_{\text{band }j}\binom{1}{E}F(\alpha+\beta E)\,dE,\qquad
 \alpha=-\mu_A/T_A,\quad\beta=1/T_A .
$$
The derivative of the readings in $(\alpha,\beta)$ is a positive definite Gram matrix of $1,E$ with weight $g_A$. Integrating along the straight segment between logits proves injectivity. The reflected right pair works identically for $B$. A single scalar instantaneous current cannot determine phase continuously and uniquely around the closed orbit.

Let $U$ be the derivative of the left readings with respect to its inventory coordinates $(-\mu_A-2,W_A-(4+c)/2)$. The transformed right readings have the same derivative in their reflected coordinates. If $\delta I$ is the average of the two pairs of reading perturbations, then
$$
 \phi=\frac{z^T U^{-1}}P\,\delta I .
$$
The verifier forms the columns of $U/(\epsilon s)$ directly from the external band derivatives. It checks a strictly negative determinant and bounds the row 1-norm of $z^T U^{-1}/P$ by $1.935\cdot10^6$ everywhere using two-by-two determinants. This is a **linear** bound, in cycles per unit current. A per-component mean-reading error of $10^{-10}$ in those units would contribute at most $1.935\cdot10^{-4}$ cycles at a single reference point in the linear calculation. This requirement can be severe. The conditional mean currents are distinct from the raw fluctuating terminal counts. A real measurement would need a calibrated bandwidth, an estimator and a separate error budget. Measuring inventories directly is another option.

For a statistical check take 1,024 independent one-period increments at a calibrated reference phase. For example repeat a reset-and-measure protocol, subtracting the known deterministic advance and measuring the two endpoint projections. Use unwrapped phase in cycles. Put $S^2=\sum(\Delta\phi)^2/1024$, with no fitted mean. Then in the Gaussian model $1024 K S^2/\mathcal V$ is chi-squared with 1,024 degrees of freedom. A conservative screen is
$$
                    250\le K S^2\le363.
$$
Indeed for $n$ degrees of freedom the probability outside $[n-2\sqrt{nt},n+2\sqrt{nt}+2t]$ is at most $2e^{-t}$. This follows by the exponential Markov inequality using $(1-2u)^{-n/2}$, optimizing separately on either side. Take $t=6$, use $296<\mathcal V<311$ and round outward. The nominal false rejection probability is below $0.005$. With a known absolute endpoint error bound $b$ cycles enlarge the interval for $S$ by $2b$ on both sides by the triangle inequality. Uncertainty in $K$, phase unwrapping and any fitted parameters also need accounting.

A failed screen can indicate a failure of the assumed statistics, storage law or readout. A passed screen does not establish exact swap intervals, instantaneous thermalization, independence, nor sufficiently weak phonon coupling, amplifier noise or other parasitics. The model also omits the cost of generating the bias and fabricating the required parallel modes and filters.
