# An autonomous hyperbolic attractor visible in one lead current

## 1. Statement and scope

Fix **any pair of distinct positive-temperature Fermi leads**, with $T_H\ge T_C$. Use the instantaneous unit-density inventory model of [the fixed-lead realization](arbitrary.md) and choose an integer $k\ge2$. There exists a time-independent reciprocal scatterer with finitely many floating probes and one mode per terminal having a compact hyperbolic flow attractor with these properties.

* On a transverse section the first return is conjugate to the natural extension of $\theta\mapsto k\theta\bmod 2\pi$. Its topological entropy is $\log k$ per return. It is topologically mixing and has exactly $k^n-1$ fixed points of its $n$th iterate for every $n\ge1$, counting points of smaller period.
* The **complete scalar record of the particle current at $H$** determines the point on the attractor, including the time phase. Even five generic noiseless current samples in any positive time window identify a point. The flow on this set is conjugate to time translation on its current records and has positive topological entropy. A fixed threshold and crossing direction in the same current specify the section.
* One can keep the probe temperatures arbitrarily close to any chosen temperature strictly between the lead temperatures, or their common value when equal. Probe chemical potentials can be kept arbitrarily close to the midpoint of the lead potentials.

The heat, power and routing options of [the simultaneous realization](observer.md) apply. In particular, a pure temperature gradient at zero voltage suffices. At unequal temperatures heat is drawn from $H$ throughout. When both lead parameters differ one can choose either sign of mean electrical output at the fixed leads. At equal temperatures the device consumes electrical power. One can use either finitely many swap intervals with no direct lead exchange or a symmetric rational inner device with arbitrarily small uniform port leakage and simple determinant poles.

The classical dynamical model is an expanding solenoid, as in R. F. Williams, [*Expanding attractors*](https://www.numdam.org/item/PMIHES_1974__43__169_0/), Publ. Math. IHÉS **43** (1974), 169–203, Section 3 and Theorems B and D. We give the field, hyperbolicity estimates and symbolic identification directly.
The entropy is dynamical. It is unrelated to a thermodynamic entropy production rate. The result concerns exact noiseless records and supplies no lower bound on usable bandwidth or resolution.

## 2. A six-dimensional autonomous field

Use three complex coordinates $X,Y,C$, with $C=r e^{2\pi i\varphi}$ and $\varphi$ taken modulo one. In the clock annulus $3/4\le r\le5/4$ take
$$
                  \dot r=4(\log k)(1-r),\qquad \dot\varphi=1 .
$$
Define a smooth bounded $f$ on the complex plane equal to $(X/|X|)^k$ on $|X|\ge 1/2$, using a cutoff vanishing on $|X|\le1/4$. Choose smooth nonnegative integral-one bumps $b_1,b_2,b_3$ of phase, supported respectively in $(2/5,1/2),(3/5,7/10),(4/5,9/10)$. For example normalize $\exp(-1/[(x-a)(b-x)])$ inside each interval $(a,b)$ and use zero outside. Smooth steps in all cutoffs can be made by integrating such normalized bumps. For a small fixed $0<\lambda<1/4$ use
$$
 \begin{aligned}
 \dot X&=-(\pi/2)b_1 Y+(\log\lambda)b_2 X+b_3 f(Y/\lambda),\\
 \dot Y&= (\pi/2)b_1 X+(\log\lambda)b_2 Y .
 \end{aligned}                                                   \tag{1}
$$
Multiply the field in Cartesian coordinates by a smooth cutoff in $r$ equal to one on a neighborhood of the clock annulus and zero near $r=0$, to extend smoothly. The phase is a state variable with its own evolution. No coefficients of the physical device are modulated.

On the section $\varphi=0$ take the compact region
$$
 \mathcal N=\{1/2\le |X|\le3/2,\ |Y|\le1,\ 3/4\le r\le5/4\}.
$$
The three pulses successively rotate $(X,Y)$ to $(-Y,X)$, multiply both by $\lambda$, and add $f(Y/\lambda)$ to the first coordinate using the updated $Y$. The time-one return is
$$
      (X,Y,r)\longmapsto
       \big(f(X)-\lambda Y,\ \lambda X,\ 1+k^{-4}(r-1)\big).       \tag{2}
$$
It is a smooth embedding mapping $\mathcal N$ strictly into its interior. Choose a compact Cartesian box containing a neighborhood of these trajectories from just before the section to just after one return. All subsequent approximations use this box.

### The scalar signal

Use a smooth periodic marker $m(\varphi)$ supported on $(-1/20,1/20)$ modulo one. Let it rise from zero to four on $(-1/40,1/40)$, with $m(0)=2$, $m'(0)>0$, and fall to zero on $(1/40,1/20)$, crossing two transversely. Integrated symmetric normalized bumps suffice. Take smooth cutoffs $0\le c_j\le1$ equal to one near $d_1=1/8,d_2=1/4$ respectively, supported within $1/40$ of these phases. Define
$$
              R=m+c_1\Re u(X)+c_2\Im u(X),
              \qquad u(X)=X/|X|\quad (|X|\ge1/2),
$$
extending $u$ by a cutoff as for $f$, keeping $|u|\le1$. Extend $R$ smoothly in the clock coordinate as for the field. The signal crosses two upwards once per clock period at zero phase. In the next two reading windows $(X,Y)$ are stationary, so at delays $d_1,d_2$ it reports the cosine and sine of the starting angle.

## 3. The actual return and its hyperbolicity

Apply [the simultaneous realization](observer.md) to the field and $R$. On the resulting normally attracting graph, in its constant scaled time, both the field and the calibrated particle current $aJ_H+b$ can be arbitrarily close in $C^1$ to their targets. At fixed $\lambda$ the transverse upward crossing of two in the calibrated current defines a nearby section, a $C^1$ phase graph over $\mathcal N$. In its coordinates $(X,Y,r)$ the return $P$ is $C^1$ close to (2), with return time uniformly close to one. Indeed the flow on the one-return compact neighborhood varies continuously in $C^1$, the phase speed stays positive and the only two crossings of that threshold are transverse with opposite signs. This also ensures the next first return is the one obtained by continuation. The two calibrated samples at the same scaled delays are uniformly close to $\cos\arg X,\sin\arg X$. We can make the angular error in reconstructing $\arg X$ from their pair less than $1/(100k)$.

The return is an injective local diffeomorphism extending past $\mathcal N$ and still maps $\mathcal N$ strictly inside itself. Write
$$
 \theta=\arg X,\quad w=(|X|-1,\Re Y,\Im Y,r-1),\qquad
 P(\theta,w)=(k\theta+\eta(\theta,w),g(\theta,w)).
$$
The angles here use radians. The domain of $w$ is a convex product of two intervals and a disk. The error $\eta$ has a periodic real lift. In these coordinates (2) tends in $C^1$ as $\lambda\to0$ to $(k\theta,0,0,0,k^{-4}w_4)$. Thus, choosing $\lambda$ small and then the realization accurate, we have with $\nu=1/40$
$$
 \|\eta\|_\infty,\ \|\partial_\theta\eta\|_\infty,\
 \|\partial_w\eta\|_\infty,\ \|\partial_\theta g\|_\infty<\nu,
          \qquad \|\partial_w g\|_\infty<1/2 .                  \tag{3}
$$

Set $\mathcal A=\bigcap_{n\ge0}P^n(\mathcal N)$. Each point of this compact set has a unique complete orbit in $\mathcal N$. In the max norm on $(d\theta,dw)$ the cone $\|dw\|\le |d\theta|$ maps strictly inside itself and expands by at least $k-2\nu$. If the image lies in the complementary closed cone $|d\theta'|\le\|dw'\|$, then
$$
     (k-2\nu)|d\theta|\le(1/2+\nu)\|dw\|,\qquad
               \|dw'\|\le(1/2+\nu)\|dw\|.
$$
This gives invariant expanding and contracting subspaces. For detail, write the derivative in blocks $(a_1,B;C_1,D_1)$ with first block scalar. Slopes of unstable lines $dw=L\,d\theta$ propagate forward by
$$
                    L'=(C_1+D_1L)/(a_1+BL),
$$
and slopes of stable planes $d\theta=K\,dw$ propagate backward by
$$
                    K=(K'D_1-B)/(a_1-K'C_1).
$$
Both maps preserve the unit slope ball strictly and have Lipschitz constant at most $(1/2+\nu)/(k-2\nu)$ there by subtraction. Iterating along the unique past and future gives continuous invariant subspaces in the interiors of the respective cones. They are complementary and have the uniform rates above.

Consequently the flow saturation of $\mathcal A$ is a hyperbolic attractor on the graph. The flow adds the neutral flow direction, with return times bounded above and below by positive constants. The full system adds only normally contracting directions by the graph theorem. More explicitly, a sufficiently thin tube over the section region in the transverse stable fibers returns strictly inside itself, using an iterate if necessary. Uniform normal contraction forces every complete orbit in that tube to lie on the graph. The inner return region is trapping by strict inclusion. All these arguments take place inside the coordinate neighborhood where the realized equations hold.

## 4. Identifying every history

For $p=(\theta,w)\in\mathcal N$ define
$$
    \pi_0(p)=\theta+\sum_{j\ge0}k^{-j-1}\eta(P^j p)\pmod{2\pi}.
$$
The uniform series gives a continuous angle within $\nu/(k-1)$ of $\theta$, satisfying $\pi_0(Pp)=k\pi_0(p)$. At fixed $w$ it winds once around the circle and is surjective. Define
$$
  \Sigma_k=\{(\Theta_j)_{j\in\mathbb Z}:
         \Theta_j\in\mathbb R/(2\pi\mathbb Z),\
         \Theta_{j+1}=k\Theta_j\}.
$$
The map sending an orbit in $\mathcal A$ to the sequence of its $\pi_0$ angles takes the return to the left shift. It realizes every such sequence. For each $n$ choose a starting point with angle under $\pi_0$ equal to $\Theta_{-n}$, run forward, and label its starting index $-n$. A diagonal compactness limit realizes the complete history in $\mathcal N$, necessarily in $\mathcal A$.

There is a useful stronger form of injectivity. Suppose the raw $\theta$ angles of two complete trajectories differ by at most $1/(5k)$ in circular distance at **all** indices. With shortest signed differences $a_j$, the updated difference $k a_j+\Delta\eta_j$ agrees with $a_{j+1}$ as real numbers since its magnitude is less than $\pi$. Put $A=\sup_j |a_j|$, $B_0=\sup_j\|\Delta w_j\|$. By (3) and convexity,
$$
                  kA\le A+\nu(A+B_0),\qquad B_0\le\nu A+B_0/2 .
$$
Both suprema vanish. Equal $\pi_0$ histories satisfy the hypothesis since $2\nu/(k-1)\le1/(5k)$. The map to $\Sigma_k$ is therefore a continuous bijection between compact Hausdorff spaces, hence a conjugacy.

A basic open cylinder can be reduced to an open condition at its earliest index. Multiplication by $k$ eventually maps any open arc onto the whole circle, proving mixing. The fixed histories for the $n$th shift are in bijection with solutions of $(k^n-1)\Theta=0$ modulo $2\pi$, so their number is $k^n-1$ and periodic points are dense. Two distinct such histories differ in circular distance by at least $\pi/k$ at some index in $0,\ldots,n-1$. Otherwise their nonzero distances would expand exactly by $k$ forever, contradicting periodicity. This proves the lower entropy bound. For the upper bound use a metric on histories summing the angular distances with weights $2^{-|j|}$. At fixed accuracy discard indices $|j|>M$ in this metric with error smaller than half the accuracy. For $n$ iterates, specifying the angle at $-M$ to a small constant times $k^{-n-2M}$ controls all retained angles by the Lipschitz bound $k$. Thus only $O_M(k^{n+2M})$ sets of the required dynamical diameter are needed, proving entropy $\log k$.

## 5. The full current record

Consider the map from a point of the flow attractor to its complete calibrated particle current, with uniform convergence on compact time intervals as the signal topology. This map is continuous and intertwines the flow with translation. Identical records have the same marker crossings at all times. At each such crossing the two subsequent samples determine the raw angle to within $1/(100k)$. Thus the two histories agree by the stronger injectivity criterion of Section 4. Equality at one crossing implies equality of the initial states by flow uniqueness. This proves a topological conjugacy onto the compact signal space. Invertible affine recalibration does not alter the conclusion.

For an explicit entropy bound let $\tau_+$ be the maximum return time in scaled time. Start the $k^n-1$ section points fixed by $P^n$ at their marker crossings. Uniform closeness of two calibrated signals on $[0,(n+1)\tau_+]$, to sufficiently small fixed tolerance independent of $n$, forces their first $n$ upward crossings including the starting one to align within a small fixed time. Indeed each marker has a fixed small window with derivative bounded below, the downward crossings have derivative bounded above by a negative constant, and away from these windows the threshold has a uniform gap. The starting crossings coincide. Bracketing each subsequent crossing by nearby values on either side of threshold forces a matching crossing in the same direction, with no additional crossing between matched windows, by the same argument with the records interchanged. The tolerance may be decreased to make this time mismatch arbitrarily small. By uniform continuity the paired samples then give angular distances below $1/(5k)$ at all $n$ markers. This is impossible for two distinct such points by periodicity and Section 4.

Thus these signals are uniformly separated on that time interval by a positive amount. The entropy per unit of scaled time is at least $(\log k)/\tau_+$, also for the time-one map since uniform continuity on one unit of time turns continuous-time separation into separation at integer times with a possibly smaller tolerance. A positive constant conversion back to physical time preserves strict positivity. No direct observation of the clock coordinates is required.

## 6. Five generic samples suffice

Fix any time window of positive length. For almost every choice of **five times** in that window, the five particle-current samples identify every point of the attractor, including its phase. Here almost every refers to five-dimensional Lebesgue measure. The times are chosen once for the device. No bound on conditioning or practical reconstruction is implied.

First, we can strengthen (3) to
$$
       \|\partial_\theta g\|_\infty+\|\partial_w g\|_\infty<k^{-3}
$$
since the limiting sum is $k^{-4}$. Fix this choice. Divide the histories of Section 4 according to the angle $\Theta_{-n}$ in at most $O_k(k^n)$ arcs of length at most $k^{-n-1}/10$. For any two histories in one piece all their $\Theta_j$ for $-n\le j\le0$ have circular differences at most $1/(10k)$. Their raw angles therefore differ by at most $1/(10k)+2\nu/(k-1)$, so the update of the shortest signed differences is exact without wrapping, as in Section 4.

Subdivide each piece by the final raw angle into $O(s_n^{-1})$ arcs of length $s_n=k^{-3n}$. If at any index the raw angular distance dominates the $w$ distance, it continues to do so up to the last index, by the forward cone estimate with finite differences. Otherwise at every step the $w$ distance contracts by at least the factor $k^{-3}$ in the sense of an upper bound. The final diameter in either case is $O(s_n)$. Thus $\mathcal A$ is covered by $O_k(s_n^{-4/3})$ sets of diameter $O(s_n)$. Flow over one bounded return adds at most a factor $O(s_n^{-1})$ since the map of initial point and time to the physical state is Lipschitz here. The set of ordered pairs of points of the flow attractor thus has Hausdorff dimension at most $14/3<5$.

The physical field and current are real analytic in the positive-temperature inventory states. Indeed the Fermi integrals extend locally to holomorphic functions of the affine logits. In complex neighborhoods of real positive slopes, the denominators stay nonzero on compact energy ranges and the occupation differences have uniformly exponential tails at both ends. The fixed measurable transmission probabilities are bounded. The conversion between inventories and affine logits is locally analytic. Hence the flow and the measured currents are real analytic for all finite times on the attractor and locally near each such solution segment.

For distinct points $x,y$ let $H(x,y,t)$ denote the difference between their current records at time $t$. It is not identically zero by Section 5, so every real zero has finite order. Consider coincidences at times $t_1,\ldots,t_5$, sorted into countably many strata by the five positive multiplicities $m_i$. Near any point of such a stratum the equations
$$
       \partial_t^{m_i-1} H(x,y,t_i)=0,\qquad i=1,\ldots,5,
$$
have an invertible diagonal derivative in the five times. By the implicit function theorem these times are locally smooth functions of $(x,y)$ on the stratum, extending to a neighborhood in ambient inventory space.
Countably many neighborhoods suffice by second countability. Their locally Lipschitz images of the pair set have Hausdorff dimension at most $14/3$. Taking the countable union leaves a Lebesgue null set of time tuples. Outside that set the sample map is continuous and injective on a compact set, giving a homeomorphism onto its image.


## 7. An explicit margin on the target

For [the arithmetic replay](return_check.py) choose $\lambda=1/(128 k^5)$ in (2). Use the maximum of the absolute radial displacement, Euclidean $Y$ norm and absolute clock-radius displacement for $w$. At the target, $|X'|\in[1-\lambda,1+\lambda]$ where the prime here denotes the new position, and $|Y'|\le3\lambda/2$. Write the angular error as the argument of $1-\lambda Y e^{-ik\theta}$. Its size and both derivative norms in (3) are at most $L=k\lambda/(1-\lambda)$, by the complex logarithm and its derivative. The radial derivative in $\theta$ is at most $L$ by factoring out the same rotation. The other nonconstant part of $g$ in $\theta$ is $\lambda X$. Thus
$$
 \|\partial_\theta g\|_\infty+\|\partial_w g\|_\infty
 \le \max(L,3\lambda/2)+\max(\lambda,k^{-4}) < k^{-3}.
$$
All inequalities needed in (3) and Section 6 have strict margins for every $k\ge2$. The [log](return_check.txt) checks 4,097 choices by rational arithmetic and verifies the periodic separation test on every nonzero modular difference for $2\le k\le7$, $1\le n\le7$. These are tests on the reference map. The physical realization uses persistence at sufficiently small error.
