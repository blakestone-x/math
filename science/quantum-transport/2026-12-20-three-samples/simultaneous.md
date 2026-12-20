# One device attaining all the minimum counts

## 1. Simultaneous result

Take **any finite list** of the sampling budgets in [the counting theorem](known.md). Write $m$ for the number of polynomial drift coefficients, $b=1$ for unknown nonzero gain and $b=0$ for known gain, $s$ for arbitrary replacements and $e$ for erasures. For each budget use the minimum number
$$
                       n=3+m+b+2s+e .
$$
There is **one device with one scalar lead current and one fixed chaotic attractor** that attains every count on the list. No physical parameters need changing between the tests. Choose the spacing and number of readings according to the budget. The spacings can all be integer multiples of one clock tick. Every record may begin at an arbitrary state. The reconstruction is stable to sufficiently small bounded errors on the honest readings as in the counting theorem.

The result applies to either allowed finite-device realization, at the same arbitrary pair of distinct leads. All [power and proximity conclusions](../2026-12-20-dynamics/observer.md) persist. The construction may depend on the largest budgets. It imposes no uniform bound on the frequencies or error tolerances in laboratory units.

The lower bounds already hold for the attractor by the disjoint rectangles argument. We prove simultaneous sufficiency. We use the same solid torus with coordinates $\phi,z$ as in [the three-sample theorem](three.md), identifying the disk of radius $R\ge1$ with a subset of the complex plane.

## 2. Three terms in a single observable

Let $M\ge1$ bound all $m$ on the list. Include also the auxiliary known-gain setting with $m=1$ for each unknown-gain budget without drift. Choose $\beta=2\pi/P_0$ with a positive integer $P_0>2(n-1)$ for all the counts, so $(n-1)\beta<\pi$. Use the following order of choices.

1. Fix a sufficiently large integer $L$.
2. Take $0<\rho<1/4$ sufficiently small and put $\lambda=\rho^3$.
3. Choose an integer $K$ sufficiently large at these fixed values and put
$$
                 \epsilon=\frac1{100 K R L^M}.
$$

Set
$$
 w=e^{iL\phi}z,\qquad p=e^{i\phi}+\epsilon w,\qquad
 u=e^{iK\phi},\qquad P=\Re p,\qquad B=\Im(e^{i\pi/4}p).
$$
The scalar target observation is
$$
 U(\phi,z)=(1+\rho P)\Re u+B
                     +\lambda\Re\big((2+p)u^2\big).                 \tag{1}
$$
All three terms are smooth functions of state. This formula defines the target before applying the single simultaneous approximation theorem. It does not require combining multiple measured currents.

Use the distance
$$
        D=a+c+\epsilon|w(x)-w(y)|,\qquad
 a=|e^{i\phi(x)}-e^{i\phi(y)}|,\quad c=|u(x)-u(y)|.
$$
All Lipschitz estimates below use this distance at the fixed parameters. It is equivalent to the ordinary product distance, since $|z(x)-z(y)|\le |w(x)-w(y)|+RLa$.

## 3. Uniform separation for each of the slow derivatives

Write $\mathcal D$ for differentiation along the target flow, which has $\dot\phi=1$. We first claim that for every $0\le m\le M$, the map
$$
         x\longmapsto \left((\rho^{-1}+P)u,\ \mathcal D^m B\right)
                       \in\mathbb C\times\mathbb R                \tag{2}
$$
separates by at least a positive constant times $D$, independently of small $\rho$ and large $K$. The $\pi/4$ rotation in (1) keeps both even and odd derivatives useful.

Write $w=w_1+iw_2$ and let $\alpha_m=\cos(\pi/4+m\pi/2)$ and $\delta_m=\sin(\pi/4+m\pi/2)$. Both have modulus $1/\sqrt2$. The product rule gives
$$
 \begin{aligned}
 P&=\cos\phi+\epsilon w_1,\\
 \mathcal D^m B
   &=\delta_m\cos\phi+\alpha_m\sin\phi
        +\epsilon L^m(\delta_m w_1+\alpha_m w_2)
        +\epsilon E_m .
 \end{aligned}                                                     \tag{3}
$$
Here $E_0=0$. For positive $m$, both the supremum and disk derivative of $E_m$ are $O(L^{m-1})$ and its phase derivative at fixed $z$ is $O(L^m)$. Indeed every such term differentiates $z$ along the flow at least once, leaving at most $m-1$ derivatives on $e^{iL\phi}$. The constants depend only on the fixed smooth target, disk and $M$.

The distance in (2) controls $c$ and the Euclidean difference of $(P,\mathcal D^m B)$ by the complex polar distance identity, since $\rho^{-1}+P>1$. The matrix with rows $(1,0),(\delta_m,\alpha_m)$ has minimum singular value $\sqrt{1-1/\sqrt2}>1/2$.

If the shorter angular separation exceeds $\pi/K$, then $a\ge2/K$. Dropping the disk and error terms in (3) leaves a difference of at least $a/2$. Those omitted terms at each state have joint norm at most $3\epsilon R L^M$ for large enough $L$. Therefore the actual difference exceeds $a/3$. Also $\epsilon|w(x)-w(y)|\le a$, proving separation here.

Otherwise $a\le\pi c/(2K)$. Divide the second real coordinate in (3) by $L^m$. With $q=\epsilon|w(x)-w(y)|$, the disk terms now give difference at least $q/2$ by the same matrix bound. The two phase terms cost $O(a)$. The difference of the two remainder terms after division is
$$
            O(\epsilon a+\epsilon |z(x)-z(y)|/L)=O(a+q/L).
$$
This uses the derivative estimates along the short angular segment and a disk chord. Choose $L$ so large that the contribution from $q/L$ is below $q/4$ when $q>0$. Thus $q$ is controlled by the distance in (2) and a fixed multiple of $a$, proving the claim.

## 4. Known gain

For $1\le m\le M$ put $\tau_m=\rho^{1/(m-1/2)}$. Put $\tau_0=\rho^2$. Choose each spacing $t_m$ nearest to $\tau_m$ subject to
$$
                       Kt_m=\beta\pmod{2\pi}.
$$
Thus $t_m$ is $(1+jP_0)$ times the basic tick $\beta/K$ for some nonnegative integer $j$. Taking $K$ sufficiently large ensures $\tau_m/2\le t_m\le 2\tau_m$. With $t=t_m$ use the [counting theorem's columns](known.md)
$$
             1,j,\ldots,j^{m-1},\cos(\beta j),-\sin(\beta j),j^m/m!
$$
on any subset of $m+3$ indices. For $m=0$ omit the initial polynomial block. The half-turn criterion there gives invertibility. Undo the known gain, apply the affine calibration, invert the columns, combine the cosine pair as a complex coordinate and divide that coordinate by $\rho$. Divide the final real coordinate by $t^m$.

We show that the extracted map is close to (2) in Lipschitz norm. All matrix norms are fixed independently of $K$ and $\rho$. Along each trajectory Taylor expand $B$ to order $m$ as in the counting proof. The remainder is $O_L(t^{m+1})$ in supremum and Lipschitz norm, since its disk-dependent part carries the factor $\epsilon$. Similarly $P(x_{jt})-P(x)=O_L(t)$ in both norms. Products with the sampled carrier $u e^{ij\beta}$ preserve these bounds because $u$ has Lipschitz constant at most one in $D$. The final term of (1) is $O_L(\lambda)$ in both norms. Thus before dividing the extracted coordinates the error is
$$
                       O_L(\rho t+t^{m+1}+\lambda).
$$
The leading terms are exactly $(1+\rho P)u$ and $t^m\mathcal D^m B$, since the first $m$ Taylor terms disappear. For $m\ge1$ the choices ensure
$$
                 \rho t=o(t^m),\quad t^m=o(\rho),\quad
                 \lambda=o(t^m)
$$
as $\rho$ decreases and $K$ is taken sufficiently large for the indicated spacing range. For $m=0$ the error is $O_L(\rho^2)$. In every case the error after both divisions tends to zero. Thus the strict separation of (2) survives on every required subset, including the auxiliary $m=1$ settings.

## 5. Unknown gain with drift

Now take $m\ge1$ and use the much shorter spacing $h=\beta/K$. On any subset of $m+4$ indices use the polynomial columns of degrees $0,\ldots,m-1$ and the two pairs of cosine and negative sine columns at phases $\beta j,2\beta j$ of [the bad-reading proof](outliers.md). Invert them and keep the complex harmonic coordinates, dividing only the second by $\lambda$. For calibrated noiseless data these approximate
$$
                              \big(u,(2+p)u^2\big).               \tag{4}
$$
Indeed $B(x_{jh})-B(x)=O_L(h)$ and the constant column removes $B(x)$. The amplitude change from the first term of (1) relative to a unit carrier is $O_L(\rho)$ on that first harmonic, with leakage from variation bounded by $O_L(\rho h)$ before dividing. Replacing $p(x_{jh})$ in the last term by $p(x)$ costs $O_L(\lambda h)$ before dividing. Consequently the joint error is $O_L(\rho+h/\lambda)$ in supremum and Lipschitz norm. We may make this sufficiently small after Section 4 by taking $\rho$ small and $K$ sufficiently large. The constant central component $2$ of the second harmonic permits identification even when the gain can have either sign.

The [normalization for polynomial drift](drift.md) requires only closeness to (4), the Lipschitz constants of $p,u$ being at most one, and the ideal separation of $(u,p)$ by $D/4$. These hold here with $w$ in place of $z$ since it has the same radius bound and appears in the definition of $D$. Therefore the normalized maps have strictly positive separation per unit $D$ on all subsets. The arbitrary drift and the calibration offset disappear in the polynomial columns, and normalization removes the unknown gain.

## 6. One physical realization, including unknown gain without drift

Freeze all parameters with slack. Take one realization of the target dynamics and (1) sufficiently close in $C^1$ for every extraction above. There are finitely many sample functions on the compact torus, and every matrix and division factor is fixed. Sufficiently close realizations thus preserve all the strict separations.

For unknown gain without drift use the $m=1$ spacing from Section 4. Keep also its constant-column coefficient. As in [the counting theorem](known.md), a sufficiently large calibration offset permits division by that coefficient of the uncalibrated measured data, giving a small Lipschitz perturbation of the separated three-vector after fixed rescaling. This works with the same device by the [calibration lemma](headroom.md), since all required offset thresholds are finite at the fixed frequencies and the other tests already remove or compensate the offset. Importantly, the absolute current and the additive constant can be extremely different in scale.

For each budget any two candidate explanations have a common honest subset of the required size. The comparison under bounded residuals in [the counting theorem](known.md) and [the bad-reading proof](outliers.md) applies with the extraction constants of the chosen test. This proves stable identification on the same realized attractor for every budget on the list. The lower bounds use only that attractor's topology. Limits on frequency, signal strength, calibration accuracy or available clock spacings could change the minimum counts under those further constraints.

### Numerical check

[The joint test](simultaneous.py) uses 500-digit arithmetic on a rotating disk, eight combinations of gain and drift, and three sets of sample positions per combination. Its [output](simultaneous.txt) compares the measured separation with the target after extraction. Every spacing is an integer multiple of one base tick in this test. The same choice is available in the proof by taking $\beta=2\pi/p$ for an integer $p>2\max n$. All the longer spacings then use positive strides congruent to one modulo $p$.

The trial deliberately uses extreme coefficients, including $K=10^{225}$ and $\rho=10^{-55}$. It tests the order of choices and matrix formulas on synthetic states. It supplies no evidence of detector feasibility.
