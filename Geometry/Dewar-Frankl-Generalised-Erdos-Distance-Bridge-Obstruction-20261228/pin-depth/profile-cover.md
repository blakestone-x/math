# Comparing projection sizes without a common projection assumption

**27 December 2026 · Proposed extension for independent review**

## 1. Result and argument

Use [conditional laws](one-sided-chain.md), abbreviated OC, with all the notation there. Assume OC (1) and **its marginal condition only**. Thus at each split level
$$
                       V_p W_p\le C p^\eta,\qquad \eta=10^{-5},
$$
where $V_p$ is the largest conditional atom and $W_p$ the largest conditional support size across histories. Neither hypothesis A nor hypothesis B is needed. In the second marginal alternative choose any fixed first side separately at each prime. Then we propose
$$
                       \sum_{x\in P} D_x(P)\gg n^2/\sqrt{\log(2n)}.           \tag{1}
$$
For example, if the split factors have exponent one and every conditional law has maximum atom at most $1/2$, the marginal condition is automatic. No condition is imposed on the initial joint nonsplit law.

The new point is an estimate in the case of OC variant B when $y,z$ are unmarked but their near cosets have different first projection sizes. In that case the fixed-pin bound can fail. We show that all such disagreements can be charged to small sets of prime positions assigned to $y$ and $z$ **individually**. Three ingredients are needed.

1. On most weighted comparisons the two projection profiles have small Hamming distance.
2. Nearby profiles lie near a set of moderately many centers. For this step the usual measure on the two endpoints must replace the measure on the pin and one endpoint. We give the change of variables including the sieve factors.
3. A partition argument for the finite metric on the centers allocates all disagreements to the individual points. The estimates of OC then apply with polynomially many extra marked primes per path.

All inputs are as in OC. We use no further general distance estimate.

## 2. Profiles and exceptional comparisons

Keep the sieve tests of OC §2. In the case of the exponent-one active side, that choice for the sieve can still depend on the pin history. Independently fix a projection side for the following profile at each split prime. Work at a dyadic largest denominator prime $R\le p_{\max}(q)<2R$ with $R$ large. Let $H\ge 1+\log(2R)$ and $\log q\le H-1$, as in each range of OC §5. The profile of a path at these scales is a vector indexed by
$$
                   H_0<p<2R,\qquad p\mid Q,\quad p\text{ split}.
$$
Choose a small fixed $\rho>0$, say $1/20$. If the conditional law given the path history is within $\rho$ in $\ell^1$ of a uniform coset, record the cardinality of its projection on the chosen side. Otherwise record a special symbol. The coset is unique since uniform laws of distinct cosets have $\ell^1$ distance at least one. By increasing $H_0$, all near laws in OC are included.

At a split level where $u$ and $1-u$ are units, use the untested deficit $\zeta$ of the symmetric weights in OC §4. We take the deficit before multiplying by any test factors. If the $y,z$ profile symbols differ then $\zeta\ge c_4$ for an absolute constant $c_4>0$. Indeed if the deficit were sufficiently small, stability in OC §4 would put both laws within $\rho$ of matched cosets. Unit multipliers preserve both projection sizes. This argument uses the fixed tolerance $\rho$ even though the tests use a tolerance tending to zero.

Discard comparisons with profile distance above $s=\lceil C_4 H\rceil$, for large enough $C_4$. Their normalized cost per rotation is $\ll e^{-10H}$. There are $O(H)$ exceptional primes where a multiplier fails to be a unit, with total cost $O(q^4)$ by OC §4. At all other mismatched profile positions the tilted conditional integral including the test is at most $1-c_4/2$ for sufficiently large $H_0$. Multiply at these positions by $(1-c_4/2)^{-1}$ before summing and undo on the indicated event. This proves the estimate, using that the profiles are determined by earlier coordinates.

For later use, among the high tested split prime divisors of $Q$ beyond $U=\exp(H^4)$, call a position bad if $\zeta\ge c_5 p^{-2a}$, where $a=1/8$ as in OC and $c_5$ is small enough to force matched near cosets otherwise. At these primes both multipliers are units since $U>4q$. Discard also paths with
$$
                        \sum_{p\ {\rm bad}}p^{-2a}> C_5 H .                   \tag{2}
$$
This costs $\ll e^{-10H}$ per rotation by the same predictable multiplier argument with $\exp(c_5p^{-2a}/2)$ at bad primes and $C_5$ large. We use this extra discard only in the estimate of §3.

## 3. Switching from the inputs to the two endpoints

Fix $u$ and use the model of OC §2. On the primes of $Q$ make the change
$$
                     (x,y)\longmapsto(y,z),\qquad z=x+u(y-x).
$$
The reverse map on the local fields always exists since $u\ne1$. With respect to Haar measure, the inverse determinant over all these primes is bounded by $4q$. Indeed the expanding sides of changed primes give inverse factors $p^{-r}$. The remaining singular factors divide the norm of the difference of the reduced Gaussian terms, at most $4q$, as in OC §4. Since each of the three paths is required to be in the same lift of $S$, the original normalization is exactly the one for independent endpoint paths, apart from this determinant. Ignore the integrality cost outside $Q$.

For tested primes $\le U$ in $Q$ the lost weight on dropping the normalized tests is at most $\prod_{p\le U}(1-1/p)^{-1}\ll H^4$. For the higher primes, on the part where (2) does not occur, dropping all bad tests costs at most $\exp(2 C_5 H)$. We describe the remaining majorant $K^*_{>U}$ on endpoint paths. For each point independently sample the uniform law of $S$. At each tested $p\mid Q$ above $U$, the earlier endpoint histories determine the history of $x$ by the reverse map wherever this is needed. This includes the joint nonsplit coordinate, where earlier **additional lift digits** may be needed at singular primes. Include these independent uniform digits for $y,z$ in the initial histories, to sufficient precision for the fixed rotation. If the recovered history of $x$ is infeasible, set the current kernel to one. The same applies at bad primes. On the portion of actual comparisons being bounded there is no infeasible history.

At the remaining levels denote $A=1-u,B=u$ locally. The cosets of $x,y,z$ have equal sizes and obey $A H_x=B H_y=H_z$ for their underlying subgroups, with the affine translates matched. This follows from OC §4 and uniqueness. If the normalized first-arm test is constant after averaging free digits, take the kernel to be one. Otherwise the first-side projected cosets of $x,y$ coincide at a depth $t<k$. The projected coset of $z$ is then the same one, since $A+B=1$. Use the kernel
$$
 K_p^*(y,z)=\frac{1-
   1_{\{\text{all three in their cores}\}}
   1_{\{z\equiv y\text{ on the first side through }t+1\}}}{1-1/p}.
$$
Here $x=A^{-1}(z-By)$. This majorizes the normalized first-arm weight, since $z-y=A(x-y)$ with $A$ a unit. The side in the kernel is the one chosen in the original sieve.

The forbidden row and column probabilities under the two endpoint laws are at most $(1+p^{-\tau})/p$ since both must be in their cores, with $\tau=1/16$. The forbidden mean is $1/p+O(p^{-1-\tau})$. On the two uniform cosets, equality has probability $1/p$ even after fixing any one of $x,y,z$ by the same fiber argument as in [symmetric weights §4](../pin-couplings/balanced.md). Trimming any one of the three therefore loses only $O(p^{-1-\tau})$ of the original measure. On the remaining pairs the actual input probabilities for $y,z$ differ from uniform by relative $O(p^{-\tau})$.

This proves the two conditional bounds for the martingale comparison of [equal branching §3](../pin-couplings/global-mask.md). Consequently for functions $F,G$ of the respective endpoint paths,
$$
       |\mathbb E K^*_{>U} F(y)G(z)-\mathbb E F\,\mathbb E G|
                           \ll U^{-\tau}\|F\|_2\|G\|_2.                       \tag{3}
$$
The optional extra digits at the initial joint coordinate do not affect the estimate. The two paths are independent, the first joint coordinate is untested, and all nonconstant kernels satisfy the two bounds conditionally on the histories. Functions can also use later low digits by taking conditional expectations.

In particular on any endpoint event $\mathcal A$, after the exceptional losses of §2, its cost in normalized units is bounded by
$$
                        e^{O(H)} \mathbb E K^*_{>U}1_{\mathcal A}.            \tag{4}
$$
The constant in this exponent is absolute once the fixed sieve constants have been chosen. When $U$ exceeds the upper cutoff the product is empty and the statement holds with $K^*_{>U}=1$.

## 4. Covering the typical profiles

Let $\mu$ be the distribution of a single profile. Call a profile $w$ light when $\mu(B(w,s))<e^{-H^3}$ in Hamming distance. We can discard comparisons on which $y$ is light and $d(y,z)\le s$, using the path notation for the corresponding profiles. Indeed the event is contained in the union over at most
$$
        \sum_{j\le s}\binom{\lfloor 2R\rfloor}{j}\le \exp(O(H^2))
$$
possible deletion sets $I$ of the event of agreement off $I$ with $y$ light. Use the sum only through the number of available coordinates. For fixed $I$ this event is a disjoint union of products indexed by the common restriction off $I$. Its ordinary product probability is at most $e^{-H^3}$, by fixing a light $y$. The sum of the errors of (3) is $O(U^{-\tau})$ by Cauchy–Schwarz since the classes on each side are disjoint. Equations (3)–(4) and the union bound give cost $\ll e^{-10H}$ for large $H$. Discard light $z$ in the same way. All discards in §§2–4 are summable over ranges and rotations since there are $O(e^{2H})$ possible rotations and OC §5 uses dyadic $R$ with $H=1+\log^2(2R)$ or the dyadic tails above it.

Choose a maximal family of nonlight profiles at mutual distance $>2s$. Their radius-$s$ balls are disjoint, so the family has size $N_*\le e^{H^3}$. Assign each nonlight profile to one such representative within $2s$. For two profiles at distance $\le s$ their representatives are at distance at most $5s$.

We use the following elementary partition argument. In a finite metric of $N_*$ points, any two points within distance $r>0$ can be placed together in at least one of $O(\log(2N_*))$ partitions whose cluster diameters are $O(r\log(2N_*))$. To see this, choose a random permutation of all points and choose $j$ uniformly from $1,\dots,k$ with $k=\lceil4\log(2N_*)\rceil$. Assign each point to the earliest point within $2jr$. For a fixed close pair with first point $v$, they are together whenever the earliest point in the ball $B(v,(2j+1)r)$ belongs to $B(v,(2j-1)r)$. Thus the failure probability is at most
$$
  k^{-1}\sum_{j=1}^k
     \log\frac{|B(v,(2j+1)r)|}{|B(v,(2j-1)r)|}
                         \le k^{-1}\log N_* \le 1/4 ,
$$
using $1-1/t\le\log t$ for $t\ge1$. Independent repetitions and a union bound prove the assertion. The case of no representatives is vacuous.

Apply this with $r=5s$ to the representative space. For each nonlight profile mark the coordinates where it differs from its representative and those where that representative differs from one chosen center in each of its clusters in all partitions. Denote this set of positions by $B_*(w)$, empty on light profiles. We have
$$
 |B_*(w)|\ll s(1+\log(2N_*))^2\ll H^7,\qquad
 \{p:w_p\ne w'_p\}\subseteq B_*(w)\cup B_*(w')
$$
for every two nonlight profiles within $s$, since some partition supplies them a common center. Use fixed choices at each $R,H$. These marks depend just on a single path. They need not be predictable.

## 5. The remaining sums

Use the proof of OC variant B, adding to the two targets' individual marks the positions $B_*$ of their own profiles. No extra marks are needed on the pin. Include a prime in $D$ when any of the three is marked at a changed prime above $H_0$. The extra marks enter only in the single-path event. In the conditional bounds at a fixed $D$ ignore all their defining tests after extracting the following necessary restrictions.

* On any changed prime outside $D$ all three labels are in near cores. The fixed-second-endpoint bound there is therefore $O(p^{-r})$ as in OC §3.
* Whenever the two targets are unmarked at a changed prime above the threshold they are in their near cores and their two profile symbols agree. The projected sizes on the profile side are equal. This is exactly the hypothesis used for the fixed-pin bound there, with no relation to the choice of sieve side needed. In the pin-witness case specify the subset of $D$ with at least one marked target as in OC, then use this consequence on its complement and drop all other extra mark requirements except those on the witness.

In particular the fixed-point estimates OC (5) and (7) are unchanged with the augmented witness event. The Euler estimate OC (8) also holds. The only additional cost in its proof is bounded by
$$
           \exp\left(C\sum_{p\in B_*(w)}p^{-1+0.05}\right)
                             \le \exp(O(H^{7/20})).
$$
Order the at most $O(H^7)$ distinct integers and compare with the sum from 1 through $O(H^7)$. This changes $H^{1/10}$ in OC (8) to $H^{7/20}$. Since $7/20<1/2$, this remains $o(\log R)$ at the shorter range, and $o(U'/\log(2R))$ uniformly in tails $U'\ge\log^2(2R)$ with $H=1+2U'$.

Finally the largest-prime savings in OC §6 use the original mismatch, near-core and marginal arguments. They remain applicable since enlarged $D$ still contains every change involving any original mark, and all conditional upper bounds can ignore extra membership restrictions. The interpolation of OC §5 proves summability and gives (1).

The point of the argument is that the list of profile disagreements can be recovered up to a small enlargement from the two targets separately. It does not remove the upper bound (1) of OC on conditional atom times support, nor its marginal condition at deep or singleton projections. The unrestricted strong pinned problem therefore remains open here.

[Finite checks](check_profile_cover.py) · [Output](profile-cover-results.txt)
