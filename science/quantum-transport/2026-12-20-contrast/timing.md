# Timing a large current pulse with occupation noise

Hold the [high-contrast oscillator](strong.md) at $M=11$ and use the independent occupation model, energy unit $E_*=k_B T_*$, probe capacity $K$, channel count $N$ and scaled time of [the phase calculation](diffusion.md). The lead fluxes are positive out of the reservoirs. Use the scalar reading
$$
       j=(I_R-I_L)/2,\qquad j_{\rm th}=0.0004.
$$
Here $I_L,I_R$ denote instantaneous **conditional mean** particle currents in units of $N E_* / h_{\rm P}$. On the deterministic orbit $j=-I_L$. Averaging the two readings with these signs removes transverse perturbations to first order. This choice permits a timing test without estimating both temperature and potential at each reservoir.

**Proposed computer-assisted theorem.** The deterministic reading crosses the threshold once in each direction per turn. It stays above threshold for between 1.0431% and 1.0464% of the period. In the linear occupation model with periodic steady radial variance, let $\mathcal J/K$ be the variance of the interval between successive rising edges divided by the squared period. In the notation of [the phase calculation](diffusion.md) the following enclosures hold.

| Quantity | Lower | Upper |
|---|---:|---:|
| Period $P_0$ in original flux units | 1142805.4 | 1146170.2 |
| Phase variance coefficient $\mathcal V$ | 1.025453 | 1.177950 |
| Maximum relative radial variance coefficient | 25.219975 | 25.734285 |
| Rise-to-rise timing variance coefficient $\mathcal J$ | 1.012024 | 1.192436 |

Although the deterministic period increases more than 21-fold from $M=6.01$, the phase variance at equal capacity falls by a factor exceeding 250. At equal frequency and channel count, attained by changing capacity, it falls by a factor exceeding 11.5 since $\mathcal V P_0$ controls that comparison. The improvement costs an increase in bias. These are two separate operating points. The proof requires no branch continuation.

At $T_*=1$ K and 1 kHz, require at most 0.01 cycle RMS phase and rise-to-rise timing fluctuations and 10% peak relative radial RMS. In the linear model at least **563 channels** are necessary and **656 channels** are sufficient with the corresponding capacity $K=N E_* /(h_{\rm P}P_0\nu)$. This follows by requiring $K\ge\max(10^4\mathcal V,10^4\mathcal J,100\max V_R)$. The numerical estimate is 604. A timing specification of 0.01 cycle is almost one whole pulse width. Tightening both timing specifications to 0.001 cycle multiplies the unrounded channel estimates by 100. The oscillator consumes electrical work.

## 1. Pulse timing relative to phase

Use $f,d,D,z,q,r,b,Q,B,P$ of [the phase calculation](diffusion.md) with center $C=(0.886298,1.449995)$ from [the large annulus](strong.md). The full-state reading is the arithmetic mean of the left reading $-I_L$ and its exact reflection in the coordinates of the other probe. Let $g$ be the gradient of $j$ restricted to the invariant plane. Thus the total reading perturbation is $g^T\xi$ where $\xi$ is the projected inventory perturbation, even under asymmetric noise.

At the deterministic rising edge define
$$
       \kappa=\frac{g^T d}{g^T f}-q .
$$
The first-order change in arrival time is $-g^T\xi/(g^Tf)$ in scaled time. Indeed for a perturbation of size $u$ the unperturbed reading has nonzero time derivative there. Taylor expansion around the crossing shifts its time by this linear term with error $o(u)$ for continuous perturbations divided by $u$ converging uniformly to a continuous function. This holds for the first crossing in a fixed small window even if the perturbed trace crosses the threshold repeatedly. On either side away from the crossing the deterministic sign is bounded away from zero, every zero nearby lies at distance $O(u)$, and continuity of the limiting perturbation gives the same expansion at all those zeros.

Write $\xi=\alpha f+R d$. The linear time error in cycles equals
$$
       -\phi-\frac{\kappa}{P}R,\qquad \phi=z^T\xi/P .
$$
The dynamic radial variance matters even when each edge is timed exactly. The verifier gives $0.070789\le\kappa\le0.071055$. Put $a=\exp(B(P))$ for the radial multiplier. It lies in $(0,1)$ by the return map calculation, or by direct multiplication in the verifier. At successive rising edges $R$ has covariance $aV_R/K$, where $V_R$ is its periodic variance coefficient at that phase. The difference in two consecutive $R$ values therefore has variance $2(1-a)V_R/K$. By the triangle inequality for RMS,
$$
  |\sqrt{\mathcal J}-\sqrt{\mathcal V}|
        \le |\kappa|\sqrt{2\max V_R}/P <0.00666 .
$$
The verifier evaluates the unrounded bound to obtain the table. This argument permits correlations between phase and radial increments.

For the discrete model in Section 4 of [the phase calculation](diffusion.md), the first-order crossing law is also the fixed-horizon limit after multiplying the errors by $\sqrt K$. To justify that use of continuous paths, interpolate the inventory trajectory linearly between batches. The uniform remainder estimates in that proof reduce convergence to the linear recursion. Its deterministic step products and inverses are uniformly bounded over the fixed horizon for sufficiently small steps and converge to the fundamental matrix and its inverse. Factoring out these products gives partial sums of independent centered innovations with deterministic bounded matrix factors. For a complete step of length $\delta$ the scaled innovation has second moment $O(\delta)$ and fourth moment $O(\delta^2)$ by expanding the sum of independent centered bounded trial contributions. A fraction $u$ of a step under linear interpolation multiplies these moments by $u^2,u^4$. Thus the fourth moment of any increment over length $l$ is at most $C l^2$ by independence and centering. This gives tightness in continuous paths by the Kolmogorov criterion. Multiplying back by the interpolated products changes the linear interpolation by $o(1)$ in probability since their one-step variation is $O(\delta)$ and the partial sums are tight. Together with finite-dimensional convergence this proves the needed path limit. Applying the crossing expansion to the conditional mean reading along those paths gives the assertion. To get periodic radial statistics one then lets the number of startup turns tend to infinity.

## 2. A timing test allowing correlated edges

In the linear model start in periodic radial steady state, with future noise independent of the initial state. Write the normalized timing increments, up to an irrelevant common minus sign, as
$$
 X_i=A_i+c(R_{i+1}-R_i),\qquad
 R_{i+1}=aR_i+U_i,\qquad c=\kappa/P,
$$
where $A_i$ is the phase increment during turn $i$. The pairs $(A_i,U_i)$ are independent centered jointly Gaussian across turns. The stationary radial state is also centered Gaussian by summing the stable geometric recursion over past innovations. Define $V_R=K\operatorname{Var}(R_i)$ and $H=K\operatorname{Cov}(A_i,U_i)$. Direct expansion gives
$$
 \mathcal J-\mathcal V=2cH+2c^2(1-a)V_R,\qquad
 K\operatorname{Cov}(X_i,X_{i+n})
  =-\frac{(1-a)a^{n-1}}2(\mathcal J-\mathcal V)\quad(n\ge1).
$$
In particular the variance coefficient for the accumulated timing error over $n$ turns equals
$$
 n\mathcal V+\frac{1-a^n}{1-a}(\mathcal J-\mathcal V).
$$
The timing test can use consecutive crossings. For $m=1024$, subtract the known reference period from each successive time interval, divide by that period and call the mean of the squared results $S^2$. In the linear model
$$
                       0.84\le KS^2\le1.41
$$
has probability at least $1-2e^{-6}>0.995$. Indeed $|\mathcal J-\mathcal V|<0.015$ by Section 1. The scaled covariance matrix has diagonal $\mathcal J$ and sum of absolute off-diagonal entries in any row at most $|\mathcal J-\mathcal V|$. Its eigenvalues lie between $1.025-0.030$ and $1.178+0.030$. Diagonalizing, $m K S^2$ lies between these same multiples of a common chi-square variable with $m$ degrees of freedom. Use the tail bounds from [Section 5](diffusion.md) and round outward.

This test requires an independently known period, capacity and threshold. Timing a noisy raw count trace can produce spurious edges. A real test would require calibrated smoothing, bandwidth and edge identification, with bounds on systematic delay and jitter. If all detected edge errors are bounded by $b$ cycles and the edge identities are correct, widen the stated interval in RMS units for $S$ by $2b$ on both ends. This is a conditional model prediction. There is no certificate here for detector noise, bias drift, recrossing rejection or finite-capacity escape from the cycle.

## 3. Interval replay

Use the [large-excursion guide](strong.py) and a compiler supporting signed 128-bit integers and arithmetic right shift.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B strong.py
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
    timing.cpp -o timing
./timing < strong.dat
OPENBLAS_NUM_THREADS=1 python3 -B checktiming.py
~~~

Compare [the integer log](timing.txt) and [the numerical log](checktiming.txt). The [verifier](timing.cpp) repeats the trapping, winding, sign and full stability checks of [the large annulus](strong.md) with radius bound $10^{-7}$ and 16 slices on each of 32,768 panels. It uses the same integer guide and verifies the smaller trapping annulus independently. All interval arithmetic and Fermi integral rules are as in that proof. Different numerical installations might propose different guide data, so check the printed bounds on replay.

For the edge certificate every slice whose $j$ enclosure contains the threshold is tested. In the first group of panels, before index $\lfloor 32768/3\rfloor$, the computed slope $g^Tf$ at all such candidates is strictly positive. In the remaining panels it is strictly negative. The first panel lies strictly below the threshold and the panel at the split strictly above. These facts give existence and uniqueness of both edges. Accumulate durations for all slices definitely above the threshold and include a range from zero to the duration for any ambiguous slice. Divide by the period to enclose the duty fraction. All candidate rising slices contribute to the enclosure of $\kappa$.

The full-turn integrated divergence is less than $-155$. Rather than divide by an extremely small forward multiplier, propagate the scalar adjoint **backward** and the radial variance **forward**. On one slice with enclosed duration $\Delta$, let $I$ enclose $b\Delta$ using the slice range of $b$, and $G=\exp I$. Let $[1,G]_{\rm hull}$ mean the interval hull of 1 and $G$. The adjoint equation $q'=1-a_0-bq$ uses $a_0=[d,Jd]/D$ here, distinct from the return multiplier. Variation of constants gives enclosures
$$
 \begin{aligned}
 q_{\rm left}&\in G q_{\rm right}
     -\Delta (1-a_0)[1,G]_{\rm hull},\\
 V_{R,\rm right}&\in (\exp(2 I))V_{R,\rm left}
     +\Delta (r^T Qr)[1,\exp(2 I)]_{\rm hull}.
 \end{aligned}
$$
All coefficients use their whole-slice ranges. A partial integral of $b$ lies in the hull of $0$ and $I$, which justifies both forcing bounds. Each check of an exponential uses a degree-16 Taylor polynomial with argument magnitude below $1/2$ and padding $2^{-53}$.

For each scalar equation start at zero, propagate its value once and divide the result by one minus the product of the corresponding homogeneous factors. This encloses the unique periodic initial value. Repeat with those initial enclosures. For partial slices replace the homogeneous factors by their hull with one and the forcing intervals by their hull with zero. This yields whole-slice bounds for $q$ and $V_R$. They enclose $z$ via Section 2 of [the phase calculation](diffusion.md), enabling interval rectangle integration of $z^TQz$ and calculation of $\kappa$. The implementation stores $q/16$ and uses $z/32$ in the integrals to stay inside the fixed-point range.

The separate [numerical check](checktiming.py) uses [the field and band quadrature](linewidth.py), the arclength guide solver, root finding at each crossing and midpoint-refined scalar propagation. It additionally computes $H$ by integrating $C'=bC+z^T Qr$ to periodic steady state, then taking $H=(1-a)C/P$ at the rising edge. The forcing over one period gives this identity directly. The reported values are floating-point checks and play no role in the interval proof.
