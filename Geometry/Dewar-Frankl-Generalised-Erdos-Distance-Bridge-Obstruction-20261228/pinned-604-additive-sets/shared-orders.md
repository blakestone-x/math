# When the length identifies the orders at shared step primes

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Thin grids](thin-grids.md) · [Step recovery](thin-steps.md) · [Checks](check_shared_orders.py) · [Output](shared-orders-results.txt)

## 1. Squares with origins on one side direction

Fix $A,C\ge1$ and $0<\epsilon<1$. With $[M]=\{0,\ldots,M-1\}$, let $P$ be a set of $n\ge2$ distinct sites in the plane. Suppose, up to one similarity,
$$
 P\subseteq\bigcup_{i=1}^m\big((a_i,0)+g_i[M]^2\big),\qquad
               n\ge m M^2(\log(2M))^{-A},\qquad a_i,g_i\in\mathbb R,\quad g_i\ne0 .
$$
Write $L=\log(2M)$. Use either range.

* $\log m\le C L^{1-\epsilon}$, with **arbitrary real spacings**.
* $m\le M^{1-\epsilon}$, with all ratios $g_i/g_1$ rational of multiplicative height at most $\exp(C L^{1-\epsilon})$ (maximum of absolute numerator and positive denominator in lowest terms).

We propose for the number $D_x$ of distinct positive distances at each site
$$
                          \sum_{x\in P}D_x\gg_{A,C,\epsilon}
                                    n^2/\sqrt{\log(2n)}.                     \tag{1}
$$
Shifts are arbitrary along the indicated line. More generally the origins can lie on a line of **any fixed direction relative to the square axes**, allowing dependence on the direction. The choice of origin in a covering grid matters for the hypothesis. There is no divisibility assumption relating a shift to its spacing, or bound on the overlap of the spacings' prime supports.

Here and below we use [Thin grids](thin-grids.md) (TG), [Recovering steps](thin-steps.md) (RS) and their dependencies as proposed proofs. In particular use [Thin masks](../pin-couplings/thin-masks.md) (TM), [Middle avoidance](middle-avoidance.md) (MA), [Thin rectangles](../pin-couplings/thin-squares.md) (TR), [Affine translates](affine-translates.md) (AT) and [Popular powers](popular-powers.md) (PP). The new range can exceed [Choosing the tied digit](low-prime-tests.md) by a power of $L$ in the exponent. That argument treats arbitrary matrices and translations.

The difficulty is that if both inputs have step divisible by $p$, then a rotation expanding by $p$ need not cost even one digit. We show that a shared prime cannot change in a comparison in the same group. This requires predicting orders **before tiling**. Dividing by the common step of the tiles can turn an originally integral displacement into one with negative orders on one or both sides.

## 2. A criterion for affine grids

Here is a more general arithmetic statement. Use the density and count hypotheses above with $m\le M^{1-\epsilon}$, and assign the points uniquely to pieces
$$
                            a_i+B_0 C_i [M]^2.
$$
Here $B_0$ has two real-linearly independent columns in an imaginary quadratic field $K$ of absolute discriminant $\Delta\le M^C$. Use field coordinates in the basis $1,\sqrt{-d}$ for squarefree $d>0$, with heights as in AT. The columns have height at most $M^C$. After a common translation assume $a_i\in K$ of log height at most $C L^3$. The rational matrices $C_i$ and their inverses have log height at most $C L^{1-\epsilon}$. Choose integers $l_i\ge1$ with $l_i C_i^{-1}$ integral and $\log l_i\le C L^{1-\epsilon}$. One can increase $C$.

For every split prime $p$ and side $h=1,2$, subtract the minimum $c_h$ of the orders of the two columns of $B_0$ on that side. Use $s_{ih}$ for the minimum order of the two columns of $B_0 C_i$ after this subtraction. Then
$$
                             s_{ih}\le v_p(l_i)
$$
by the lattice inclusion. Assume equality on both sides whenever $p\mid l_i$. In fact we will only need this at $p\in E_i$ below. For each pair of pieces set
$$
             t_{ij,h}=\min(s_{ih},s_{jh},v_h(a_j-a_i)-c_h),                 \tag{2}
$$
with $v_h(0)=+\infty$. The sum of the two **actual** displacement orders after the subtraction is determined by the squared length.

Here is a condition using only the original piece data. For fixed $i,p\mid l_i$ and integer $w$, consider all vectors
$$
    \mathcal A_{i,p}(w)=
     \{(t_{ij,1},t_{ij,2}):j\text{ any piece},\
                                      t_{ij,1}+t_{ij,2}=w\}.
$$
Require for a fixed $K_0\ge1$ that
$$
       \prod_{\substack{p\mid l_i\\p\ {\rm split}}}
              \max(1,\max_w |\mathcal A_{i,p}(w)|)\le K_0
                         \qquad\text{for every }i .                        \tag{3}
$$
One can omit primes outside $E_i$ and omit sums $w$ not attained by any $j$ with $p\in E_j$. In particular (3) may be checked after the clearing choice of §3. Under these hypotheses we propose (1), also allowing dependence on $K_0$.

**Deduction of §1.** On a failure sequence use RS §5 on the original grids, with a smaller fixed exponent margin if needed. Keep whole pieces carrying at least half the sites. The similarity normalizing the first column of a reference square to 1 leaves all relative spacings real, hence rational, and all shift differences real, hence rational too. Allow reflection to put the common basis at $1,i$ in $\mathbb Q(i)$. Translate a retained origin to zero. The shift heights meet the bound of this section. In the first range the relative log heights are $O_A(\log(mL))$ by RS. In the second range they are $O_C(L^{1-\epsilon})$ by taking quotients. Use $C_i$ equal to the signed relative spacing times the identity, and $l_i$ its absolute numerator. At a prime dividing $l_i$ the two minima are both $v_p(l_i)$. Since the shift differences are rational the two values in (2) coincide. Thus $K_0=1$. For the fixed-direction variant the normalized origins still become Gaussian rational, since the reference square determines $\mathbb Q(i)$. If the direction has irrational slope they must all coincide. Otherwise the differences are rational multiples of one fixed primitive integer vector $(a,b)$. At all $p\nmid a^2+b^2$ this vector is a unit on both sides. The finitely many exceptional primes are outside every $E_i$ for large $M$ by §3. Again $K_0=1$ in the version restricted to $E_i$. This also allows varying such rational directions if every split prime divisor of $a^2+b^2$ is $\le 2L^{\epsilon/4}$.

The retained population still has the required density after increasing $A$, and the pin sum is monotone under inclusion.

## 3. Clearing and tiling

Set
$$
          H_0=L^{1-\epsilon},\qquad \alpha=\epsilon/4,\qquad
                    \xi=\epsilon/8,\qquad \tau_0=\epsilon/32 .
$$
Form the integer $D$ of TG §2, taking the maximum exponent from the following prescriptions.

1. At primes $p\le 2L^\alpha$ take the largest order in the $l_i$.
2. At each prime use the largest layer attained by a fraction at least $C_1 H_0/L$ of pieces by **assigned site mass**, taking zero if there is no such layer.
3. Through $L^{1-\epsilon/4}$ take at least $\lceil L^{1-\epsilon/2}/p^{1-\xi}\rceil$ layers.

Then $\log D\le \tau_0\log M$ for large $M$ and sufficiently large fixed $C_1$. The first cost is $O(H_0 L^\alpha)=o(L)$. The second is at most $CL/C_1$ by averaging. The third is
$$
        O_\epsilon\big((L^{1-\epsilon/4}+L^{1-\epsilon/2+\xi})\log L\big)=o(L)
$$
even by summing over integers. Put $b_p=v_p(D)$, $r_i=l_i/\gcd(l_i,D)$ and $E_i=\{p\ {\rm split}:p\mid r_i\}$. Then for some $\nu>0$,
$$
 \begin{gathered}
 |E_i|\ll H_0,\qquad p\in E_i\ \Longrightarrow\
             2L^\alpha<p\le\exp(CH_0),\qquad
 \Pr_i(p\in E_i)\ll L^{-\epsilon},\\
                   \sum_{p\in E_i}p^{-1+\xi}\ll L^{-\nu}.                 \tag{4}
 \end{gathered}
$$
For the last bound the lower primes cost $O(H_0/L^{1-\epsilon/2})$ by the third prescription and the rest $O(H_0 L^{-(1-\epsilon/4)(1-\xi)})$.

Tile each original piece as in PP §2 with step $D r_i B_0$ and side $N=\lfloor M^{1-2\tau_0}\rfloor$. Keep all tiles meeting its assigned sites. The step is contained in the old lattice and the pullback index range extends by at most $O(D r_i \|C_i^{-1}\| N)=o(M)$ on each side, so the total volume per original piece is $O(M^2)$. The new number of pieces $m'$ is $O(m M^{4\tau_0})\le N^{1-\epsilon/2}$ eventually. Index the residual supports by their original pieces, preserving (4). Use $L'=\log(2N)\asymp L$, $W=\log L'$ and $\delta=n/(m'N^2)\ge (L')^{-A_1}$ for a fixed $A_1$. Use TG §2 with common columns $D B_0$, so the new baseline is $c_h+b_p$. In particular TG's **unscaled** orders are the original orders of §2 less $b_p$.

## 4. Predicting orders at every residual prime

On a pair of sites $x,y$ of original pieces $i,j$ require
$$
    v_h(y-x)-c_h=t_{ij,h}\quad (h=1,2,\ p\in E_i\cup E_j).                  \tag{5}
$$
First we bound the failure event under two independent uniform sites, without any sieve. Write $Z=(L')^b$ with $b$ a sufficiently large constant. At $p>Z$, where the constant term alone attains (2), there is no failure on that side. Otherwise after dividing by the minimum one has an affine equality modulo $p$ with at least one primitive input block in the original indices. Thus the total cost there as a fraction of $n^2$ is
$$
                  O(L^{2A}H_0(1/Z+1/M)).
$$
We may delete this even without a sieve, at cost $o(L^{-3})$.

At $p\le Z$ in these supports the sum of failure probabilities over primes and sides on the pieces retained in this paragraph is $O(L^{-\zeta})$ in total for some fixed $\zeta>0$. Ignore original pieces of assigned density below $L^{-A-2}$, at loss $O(L^{-2})$. Take a side on which the minimum is attained by variable coefficients. Choose an input where that happens. **The opposite input has this prime in its residual support.** Indeed if just one input is residual then its step order is strictly above $b_p$, while the other order is at most $b_p$. If both are residual, either choice has the asserted property.

On each original piece call an observed original index vector modulo $p$ heavy if its atom exceeds $L^\tau/p^2$, for a fixed $0<\tau<\min(\xi,1/10)$. The expected number of heavy observations through $Z$ is bounded by TM §2 for singleton records, using all relevant primes. Its proof uses only fixed-length products of polylogarithmic moduli and applies for the present $\alpha>0$. Heavy events at chosen inputs with an opposite residual mark cost $O(L^{-\epsilon})$ by independence and (4). On the light part, a prescribed primitive scalar costs at most $L^\tau/p$ by counting index vectors. Sum over the opposite support using (4) and $p>L^\alpha$. This costs $O(L^{-\nu})$, proving the assertion.

### Passing to the tested pairs

Use TG §3 with $B=(L')^\alpha$ and all its entropy refinements. Here are the parameter adjustments, also used below.

* The initial depth and the end of the doubling range can remain as in TG, since $\alpha<1/4$. The $O(W^{20})$ added primes have negligible total incidence $O(W^{20} L^{-\epsilon})$ by (4). Delete sites whose support meets these additions. No remaining site has a residual prime in $\mathcal B$.
* Take $\Delta^a<B$ or $\Delta^a\ge Z$ by TG §8, using $a C_*<\alpha/2$ in the smaller-discriminant case. For MA with this $\alpha$, replace four in the reciprocal-sum bound by a fixed $K>4+\log(3/\alpha)$, by Mertens through $(L')^3$. Replace $e^{-8}$ by $e^{-2K}$, choose the odd order with $K^{j_0+1}/(j_0+1)!< e^{-2K}/2$, and use the moment gain $(\alpha-\tau)l$ there. The prime count bound $(L')^4$ is unchanged. Increase $b$ accordingly.
* In the ordinary middle-prime estimate TM §5 increase the order cap $j_0'$ to have $\alpha(j_0'-1)>A_1+10$. The mean bound from TR (3) divided by $\log B=\alpha W$ is still constant. Choose $\tau$ also below $\alpha/2$.

The failure event for (5) through $Z$ can have strongly correlated incidence with the interval selections of TG. Omit the original pieces of density below $L^{-A-2}$ as above. Work on the retained fine classes of TG, before choosing $T_0$. Mark a pair of such classes if its sum of conditional failure probabilities over these primes and sides exceeds $L^{-\zeta/2}$, measured on their actual assigned subsets. By the preceding unsieved bound, marked pairs have measure $O(L^{-\zeta/2})$ in the original site product. Discard fine classes of marked row mass above $L^{-\zeta/4}$ at cost $o(1)$ in site measure. These and the support deletions above are in whole fine classes. The original density and likelihood deletions cost at most $1/8+1/16$ of the sites, so the labels $T_0$ retaining at least half their original mass still have mass greater than $1/2$. All transition laws still use the original $\mu$.

Restrict to unmarked class pairs. The row cost in units of the normalized label kernel is $O_a(\sqrt W L^{-\zeta/4})=o(1)$ by TG §3. Thus PP §3 applies to this symmetric restriction, including the rectangle with smaller side of mass $s$ at interval successes, where the loss is $o(s)$. In the fixed case the loss is $o(1)$ on the whole square. There is no requirement of disjoint supports.

On each unmarked pair enforce (5) through $Z$ at negligible cost relative to TM (6). For clarity, if a predicted order is below the minimum of the variable block orders in the **tile** coordinates, its exactness is already determined by the two origins. Otherwise (2) and lattice containment show that the only possible failure test is affine modulo $p$ after dividing at (2), with either one or both input blocks primitive. The fine-class index step is a unit at these residual primes. For two primitive blocks use TM (7) on matched scalar classes, summing square-root errors by Cauchy–Schwarz. With just one primitive block use one rectangle. Thus the summed main cost on unmarked pairs is $O(L^{-\zeta/2})$, and the square-root errors total $O(H_0/(\delta Z))=o(1)$. We have imposed (5) without changing the reserve orders of TG.

## 5. Comparisons and the sharp sum

At a pin $x$ in original piece $i$, the length fixes the sum $w$ of the original orders in §2 at every split prime. For $p\in E_i$, whenever that sum is possible under (2) for a target $j$ with $p\in E_j$, record the ordered pair in (2) for **all** the retained targets of this length. These are their true orders by (5). The number of joint records per length is at most $K_0$ by (3). Refine the groups of TG by this record.

Consider a rotation $z=x+u(y-x)$ within a group. At each split $p$ on which the orders change we now have both of the following.

1. Neither arm has two pieces sharing $p$ in their supports, since even one such arm would force a common record there. Thus the input blocks have a unit on each side in at least one block, in **either** orientation of the comparison. In particular this holds for every divisor prime of the denominator norm $q$ of $u$.
2. On either arm whose pieces have $p$ in just one support, both TG unscaled orders are nonpositive. This follows from (5) and the step bound on the other piece. A positive unscaled order at a prime in the union of the supports is possible only when both pieces are residual there.

We check the remaining uses of disjointness in TG.

* On $\mathcal B$ strict visibility TG (4) is obtained with two primitive inputs after removal of the indicated classes. For free tests and their lower bounds apply exactly TG §3, omitting free exclusions at either step support and retaining the label tests. The upper bounds on fine-class subsets there apply throughout. The selections just proved replace the use of KR.
* In TG §4 apply MA, the total-order cutoff and recording away from the step supports as there when $Y<B$. For the middle-prime order records one can simply omit every prime of $E_i$ for the fixed pin. At a remaining prime a target with the prime in its support has both orders nonpositive. Thus any positive sum there still consists of two nonnegative orders and must be recorded. At $p\in E_i$ the preceding two facts give the required order bounds at changes. Keep the shared-record and opposite-support record deletions of TG §4 when prescribed there. The cost of the latter uses $O(d L^{-\epsilon})$ by (4) for tuple size at most $d$, still sufficient after the pointwise $\sqrt W$ factor.
* In TG (6) replace $L^{0.96}$ by $(L')^{1-\epsilon/4}$. For positive unscaled orders at any primes of the two supports the total log cost is deterministically $O(H_0)$ by (5), since each positive order is at most the corresponding residual order. Elsewhere use the same primitive estimates of TG §4 through $Z$ with unsieved mean $O_b(W)$ after the caps. Markov costs $o((L')^{-1/2})$ since $1-\epsilon/4>1/2$. From $Z$ to $Y$ when $Y\ge Z$, omit step supports as in TG. For AT §6 marking in the fixed case omit primes shared by the arm from the positive-order marks, since they cannot be changes. Thus the uniform marked-log bound of TG still applies.
* Every residual prime is below $X=N^\theta$ eventually by (4). The limits on the high parts and the arguments for both kinds of displacements above $X$ in TG §5 are unchanged. The low rotation count off the fixed negative parts still uses TG (6) since off these parts no change above $\max(Y,Z)$ is possible, by the ordinary tests or facts 1–2 above. The altered exponential is still $N^{o(1)}$ apart from the fixed power of $Y$. The large-$q$ lattice count of TG §5 only needs primitivity at the primes of $q$, provided by fact 1.
* For TG §§6–7 first keep the restriction that no prime of $q$ is shared by the two input pieces. Apply the two input averages and then drop this restriction as in TG. The only residue conditions needing extra digits are at changes, where fact 1 gives exactly the primitive difference required, also in the low Fourier support argument. No extra record needs to be enforced on a hypothetical output after passing to the integral. The moment of $Q_i$ in TG §7 uses exponent $\xi$ of (4) in place of $1/8$. Choose the cutoff $F$ there with $\xi F>C_7+2C_9+10$. The squared Fourier remainder estimate has saving $(L')^{-\alpha(d+1)}$ in place of $(L')^{-(4/5)(d+1)}$, by the same denominator bound. This suffices on choosing $d$ large. Use $\alpha$ also for the exponent tail on primes above $B$, taking $J$ sufficiently large.
* Finally in TG §8 take $3d\tau<\alpha\gamma_0/4$ and retain the restrictions on $\tau$ of §4 above. The choice $Y\gets Z$ when $B\le Y<Z$ still costs a fixed factor at most $b/\alpha$ on the exponential branch in the log estimate there. All other small- and large-variation bounds use the original conditional laws and the indicated consequences at changes, which have been verified in both orientations.

This gives the same bounds for the total squared group weights in the fixed case and the expected retained success sum in the interval case as TG §8. The factor $K_0$ in the number of groups is fixed. Thus TG's final Cauchy–Schwarz and counting arguments give (1).

## 6. Examples, limitations and checks

For a family in §1 in which the arithmetic distinction matters, take an unbounded integer $t$, put $s=\lceil\log t\rceil$, and give each unordered pair of distinct colors among $t$ colors its own $s$ different split primes between $t^4$ and $t^5$. There are enough by the prime number theorem in the progression $1\bmod 4$. Use the product of all incident primes as the positive integer spacing of its color, so each spacing has log size $O(t\log^2 t)$. Take $M=\lceil\exp(t^{3/2})\rceil$ and $m=\lfloor\exp(t\log^2 t)\rfloor$ pieces equally distributed among colors up to rounding. Give the origins distinct successive integer multiples of $Q=2^{\lceil 10\log_2 M\rceil}$ on the horizontal axis. The squares are disjoint for large $t$, and (1) applies for instance with $\epsilon=1/4$ and any occupancies satisfying the indicated density.

All original spacings share $s$ primes across each pair of colors. At each such prime the two sides of a shift difference have the same order. A common translation making the shifts divisible by their own spacings is impossible if two consecutive origins have different colors, since their difference is a power of two. In fact index the pieces cyclically by color. For every cross-color pair with index difference not divisible by any of their $s$ primes the loss in [Branching shifts (1)](branching-shifts.md) is at least $2s$ for any centers. This follows from the unit difference at each prime. The fraction of exceptions tends to zero by the union bound on index differences in two residue classes modulo $t$, since these primes are coprime to $t$. Thus a bounded total defect condition would fail. In this example use $l_i$ equal to the original spacings. For full occupancy and $\epsilon=1/4$ the primes exceed the precharged ranges and have frequency $(2+o(1))/t$ below the popular threshold $C_1 L^{-1/4}\asymp t^{-3/8}$. They survive the clearing rule of §3. Nearly every pair shares a growing number of residual primes.

The argument does not bound the number of possible orders for arbitrary two-dimensional shift patterns. For example, at a shared split prime two targets could agree with the pin modulo $p$ on opposite sides, while both have the same total order. Repeating such a choice independently could make the product in (3) unbounded. Can one instead use the prescribed **output coset at a change** to pay for allocation ambiguity, even when the two input steps are both divisible by $p$? Arbitrary step matrices without an allocation condition and the unrestricted [Erdős problem 604](https://www.erdosproblems.com/604) remain open here.

Run [the diagnostic](check_shared_orders.py) against [its output](shared-orders-results.txt). It checks prediction before tiling, the two kinds of shared comparison, and the need to distinguish opposite allocations. These finite checks do not verify the limiting estimates or the input proofs.
