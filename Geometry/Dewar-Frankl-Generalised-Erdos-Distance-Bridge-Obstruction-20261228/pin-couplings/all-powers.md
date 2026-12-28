# Arbitrary correlated residue patterns at every prime power

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Cell scores](cell-scores.md) · [Three labels](three-labels.md) · [Checks](check_all_powers.py) · [Output](all-powers-results.txt)

## 1. Statement

Fix $0<\epsilon,\delta<1$. For every integer $1\le Q\le m^{1-\epsilon}$ take **any** nonempty subset $S$ of $\mathbb Z[i]/Q\mathbb Z[i]$. Form
$$
         A=\{x\in\mathbb Z[i]\cap[0,m)^2:x\bmod Q\in S\}.
$$
For $P\subset A$ with $n=|P|\ge\delta |A|$, $n\ge2$, let $D_x(P)$ count the positive distances from $x$ in $P$. We propose
$$
               \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta}
                              n^2/\sqrt{\log(2n)}.                         \tag{1}
$$
The constant is independent of the prime factorization of $Q$, the number of residues, and all conditional laws in the residue pattern.

We use the following earlier arguments and their dependencies as internal proof candidates.

* [Moving cosets](prime-square.md) (MC) sets up the sieve and the rotation integral.
* [Three labels](three-labels.md) (TL) estimates pairs of arms in that integral and derives a contradiction from large families of simultaneous failures.
* [Sparse powers](sparse-powers.md) (SP) gives useful counting and signed estimates when the depth is unbounded.
* [Cell scores](cell-scores.md) (CS) replaces MC §§2–3. It is the only change needed in the test for near laws.

Here we give all the modifications, including a replacement for the compactness argument in TL §6. In particular we do not assume the summability condition of SP. The passage from dense periodic models to arbitrary sets remains open.

## 2. Selection and small variation

Use the notation of MC, with $M=\lceil m/Q\rceil$, $X=M^\theta$ and $\mathcal P$ the split prime divisors of $Q$ through $X$. Uniform labels in $S$ reveal the nonsplit part first, then split powers in decreasing prime order. As in TL take $\lambda>0$ small. Set
$$
                   \rho=1-\lambda^2,\qquad b=1/\rho .
$$
Fix the lower dyadic threshold $H$ sufficiently large **after** this choice, including $\log H\ge\lambda^{-10}$. Take scores of both conditional marginals by CS for $p>H$, and use raw information $-\log f_i$ for $p\le H$. Include all of $\mathcal P$ in $R_*$ of MC and in the orientation MC (9).

Use the near and far histories, core flags, tests and kernel of MC §3 with the cores of CS §3. The first-side score for a core symbol of depth $j$ is $\rho(k-j)\log p+O(p^{-1/100})$. Distinct depths therefore still give a gap at least $\rho\log p-O(p^{-1/100})$. The estimates for the digit in CS §3 suffice without change for MC (6), including the assertion for initial products. In CS (5) the power saving beyond $1/p$ depends on $\lambda$, but is used only for a bounded product at fixed $\lambda$.

Follow MC §§4–5. We spell out the uniformity issues.

* Use cuts at **any** depth of either side, as in TL. In the exceptional interval choose one witness per prime. A cut suffices on either side in the shared success argument. There is no union bound over depths in making this selection.
* The class sieves still see just one affine exclusion on a free digit in test 2. At tested primes the first-side order is at most $k$, so the bound on the change of order is $k$ there. Even if we allow arbitrary powers of all primes dividing $Q$, the number of denominator and sign choices from these primes through norm $2m^2$ is $m^{o(1)}$ by SP §2. Thus the exterior cutoff, grouping by orders above $X$ and two-rotation deletion apply as in MC §4. The free-digit sieve on comparisons is unchanged.
* In MC (7) we get $O(\exp(b V_0)C^{\omega(q)}/q)$, with the same suffix estimate. Indeed CS §4 uses ratios with the scores scaled by $b$ at changes above $H$, and the absolute differences at changes are bounded by the variation through the pin plus $O(1)$ per prime. Primes through $H$ use factor one in place of $b$ on these differences. This argument takes absolute values **only at the changes**. No uniform bound on the scores is required.
* The largest-change argument MC §5 uses $V_0=0.001\log(2U)$ at the largest changed prime in $[U,2U)$ above $Y$. We still have the same depth on all three first sides for near histories in their cores. The deepest common residue and predictable next digit in MC (8) work at any depth. Since $0.001b<0.002$, the polylogarithmic factor can be absorbed for large $H$. The resulting bound is $O(U^{0.002}(U^{-0.2}+U^{-0.04\cdot7/32}))=O(U^{-0.006})$.
* In the interval case with only changes through $Y$, the same argument removing $\log q>R^{0.36}$ works since $b V_0\le16R^{0.04}$. The symmetric integral for the far case uses the original probabilities, the same closeness to uniform cosets and the same bounds on the excluded fraction on the cores. These use no bound on the cardinality of the symbol groups. In particular the coset stability input is [One-sided chains §4](../pin-depth/one-sided-chain.md), with absolute constants.

This leaves the fixed case with $Y=H$. Use the reference selection, orientation, $J_s$ and lists of TL §2. Use first lists on **all** of $\mathcal P$, including primes through $H$. We use no pruning of the kind in MC (4).

### Rare and common residues

In constructing the second lists and imposing TL (3) at primes above $H$, the following two facts remove the cost of summing over depths. As in TL the masses refer to the intersection of the prescribed ball with $T_0$ and are not renormalized.

1. On each side at a nonexceptional prime all common cells are nested. Two disjoint ones would give an exceptional cut. The mass missing some common cell is bounded by the mass missing the deepest, hence is below $U^{-0.04}$.
2. Agreement in any rare cell on a side is agreement in one of the inclusion-maximal rare cells there. These cells are disjoint. The sum over their rectangles in the proof of TL (3) therefore has the same operator error $O(\ell_p U^{-4})$ and independent agreement probability bound $U^{-0.04}$ as at a single depth, with $\ell_p=\log p$.

Thus all the prunings of TL §2 have the required bounds.

## 3. Large variation estimates

Use TL §§2–4 with the following conventions. Count $V_s,E_s$ and the active and singular terms on all of $\mathcal P$. Use the same threshold $A_0=\lambda^{-4}$. At a change $p^r\Vert q$ write $R_p=r\ell_p$. First-side orders mean actual orders of the arms, including at $p\le H$. They are finite for positive lengths. Their gap times $\ell_p$ is $R_p$, with the first side expanding from the arm of larger order. We do not truncate these orders at $k$. Keep the cap $\min(k,s_p)\ell_p$ in the singular terms of TL (5)–(6), justified directly by CS §4.

Use **exactly** TL (4) with the unscaled scores for the definitions of $G_y,G_z,G_x$ and the two directional pin totals. On active changes the error from using these in the estimates instead of the actual CS §4 costs is $O(\lambda^2 D)$ by CS and TL (2). In detail each local error is at most $2(b-1)$ times the largest of $v_y,v_z,e_y,e_z$, which is counted in TL (2) by activity. The inactive changes cost $O(\exp(4A_0))p^{-r}$ each. There is no need to bound the order gap by the variation. At changes outside $Q$ use just $p^{-r}$.

On unchanged levels, the signed integrals MC (11) and TL (14) apply by CS §§3–4, including singular levels in the pin estimate. In TL (14) sum over **all** $p\in\mathcal P$ with $p\nmid q$, even $p\le H$. At the latter primes raw scores work by the permutation estimate of CS §4. As in TL, the endpoint bounds lose $E_{c,s}+T_s$ and at most a fixed constant depending on $\lambda$ per prime of $q N(\beta-\alpha)$ in the exponent, where $\alpha/\beta$ denotes the reduced rotation. All these constants are within the divisor weights of [Drift (19)](drift.md). No estimates here use the sum of absolute variations below threshold at all unchanged levels.

### Cost of prescriptions

For $M_0\le100D$ the prescribed changes on a first list have sum of integer powers $O(D)$. The same is true for rounded singular prescriptions by SP §3. There are $O(\lambda D)$ entries in these lists, so by weak compositions and sign choices the number of specifications is
$$
                    \exp\big(O(\lambda\log(2/\lambda)D)\big).
$$
For $M_0>100D$ some first list sees more than $30D$ of active weight. Prescribe just enough of these factors to cross $30D$, adding one copy of a prime at a time and stopping on first crossing. This prescribes at most $30D/\log 2+1$ copies even if the last prime is huge. Divisibility by **at least** the specified signed powers suffices in the spacing argument, by cancellation in the quotient of any two rotations. Use $30D$ as lower bound for both $\log q$ and the prescribed log weight, omitting singular specifications. This proves the large-total estimate as in TL §3 since each of the directional signed totals has absolute value at most $4(1+O(\lambda))D$ by TL (2) and (4).

In TL (8), allow **every power with $r\ge2$** in addition to the earlier choices from the second list and the size cutoff. Here and below the extra powers are active changes outside the given first list. The increased Euler cost is bounded by
$$
             \prod_p\left(1+2\sum_{r\ge2}p^{-r(1-\sigma)}\right)<\infty
                       \qquad(\sigma=1/1000).
$$
Only first powers will therefore need a rare-agreement estimate.

These estimates give TL (7), (8), (14) up to $o(D)$ in the convention of TL §3. All scalar bins used there and in TL §4 still have size polynomial in $1+D$ at fixed parameters. In particular the sum of $\Psi$ in TL (14) is $O(D/\lambda)$ by MC (10) and the triangle inequality for $\sqrt{R_*}$.

## 4. Limits of fixed families

Take slow pairs as in TL §4, with $M_0\le100D$, $\lambda\to0$ and $D$ arbitrarily large after the parameters. Thus no available estimate gives the required decay, and TL (7), (8), (14) all have exponents at least $-o(D)$. As in SP (3), for $s=y,z$,
$$
                  G_s+E_{c,s}\le M_0,\qquad G_s\le V_s+o(D).               \tag{2}
$$
In taking these sequences require $A_0/\log D\to0$. The first bound is termwise. For the second observe that a product of distinct primes with log size at most $100D$ has $O(D/\log(2D))$ factors by comparison with a factorial. Thus the $O(A_0)$ threshold errors on the active changes are $o(D)$. The same will hold on the union for any fixed family.

It follows that $M_0\gg D$ and neither endpoint bound is truncated at $P_0$, as in SP §4 with zero extra cost. Indeed if $M_0=o(D)$ and $P_0\gg D$, then $F_x=o(D)$ by the pin bound and $F_s\ge T_s-o(D)$ at the endpoints. Adding the endpoint bounds using (2) contradicts $D_y+D_z=D$. If also $P_0=o(D)$ the contradiction is immediate. Now truncation with $y$ fixed would imply $V_z\ge P_0-o(D)$ by TL (5), (7), yet $D_z\le M_0+T_z-P_0+o(D)\le P_0/2+o(D)$ by (2).

### Normalizing local data

For any fixed family of $N\ge2$ arms with every pair slow, take as common divisor $D_*$ the maximum of the pair totals $D$. On the union of their active sets let
$$
     W_p=\max\left(\max_{\text{active pairs}}R_p,\
                             \max_{\text{arms }s}\{v_s,e_s\}\right).
$$
Then $\sum W_p=O_N(D_*)$ by the active weight bounds, TL (2) and the threshold estimate above. Give $p$ mass $W_p/D_*$.

Record relative score vectors (endpoint minus pin) divided by $W_p$, list and activity indicators, expansion directions and equality of actual orders. Record first-side orders multiplied by $\ell_p/W_p$ after subtracting the least order at that prime. These numbers are bounded by two. Indeed one arm has variation at least $A_0$ by activity. Every arm of different order from it forms an active pair with it, hence has rescaled gap at most one from it. Record the normalized local charges used in TL §4 as well. We can take weak limits of these finite measures on a fixed compact space. Let $r$ in such a limit denote the rescaled gap of a pair. It may be zero even for an active pair. All of TL (4) is homogeneous and continuous with the directions fixed. We also take limits of the scalar totals after division by $D_*$. A pair of negligible total contributes zero to the pair bounds as in TL §4.

The following conventions justify the use of the limiting measures.

* On the union, replacing thresholded by full increases and decreases costs $o(D_*)$ by the prime count above. Also $A_0/W_p$ has integral tending to zero. Thus, almost everywhere, a pair at different actual orders with either profile nonzero is active. Any two labels off their first lists have the same limiting relative profile, since their score distance is at most $2\lambda^{-2}$ before rescaling. This includes the pin with relative profile zero. No bound is needed on the reference itself.
* On unchanged primes the decreases of listed endpoints are charged to $E_s-E_{c,s}-T_s+F_s$ as in TL §4. The actual listing indicator suffices. At such primes equality of actual orders means the rotation is a unit on both sides locally.
* In a **single-pair** limit the local normalization can instead be taken just on this pair's active set. This will be useful when discarding errors in total weight before applying the tests.

As in TL §4 we need to exclude arbitrarily large fixed families of slow pairs with a common choice of branch in the pin minimum. Use finite Ramsey before taking limits.

## 5. The untruncated branch

Apply TL (9) at the rescaled gap $r$ and add the three bounds as in TL (10). At $r=0$ the local left side is at most
$$
                           -(v_y+v_z+e_y+e_z)/2
$$
by SP (3) and $X_p\le r$, so equality there requires zero profiles. All the charges to the listed labels remain valid, since unlisted labels coincide in profile. Thus equality holds throughout TL (10). In particular increases occur only at active changes of the pair, and almost everywhere on them the local inequality is an equality with exactly the necessary listings when $r>0$.

**At most two arms can have positive increase at a prime** in the limiting union. Indeed any two such arms have an active comparison and positive limiting gap. In the equal-endpoint and triple cases of TL (9), both of which are possible here, we have
$$
                       r=v_y+e_y=v_z+e_z .
$$
There is no third case with both increases positive. Hence three arms with positive increase would give three points on a real line at equal strictly positive pairwise distances.

As in TL §5, summing smaller increases on active changes over unordered pairs now costs at most $\sum_s V_s$. The sum of pair totals is $(N-1)\sum_s D_s$. If such families existed for arbitrarily large $N$, choose a pair with positive total and overlap ratio at most $1/(N-1)$, approximate it before taking limits, then let $N$ grow. Use single-pair limits with $D=1$. With our normalization $\max(r,v_y,e_y,v_z,e_z)=1$ in this measure, so the all-zero exception at $r=0$ disappears completely. The rest of the equality argument of TL §5 gives exactly TL (11), with each kind of weight $1/2$.

For clarity, the additional saving on these two kinds is still available. For the first kind the profile in expanding, contracting order approaches $(0,1,0,0)$ and $r=1$ **in rescaled units**. All actual powers of multiplicity at least two are already eligible for TL (8). So are all primes at most $(2+D)^{100}$ before rescaling. For the remaining first powers the smaller order on the expanding side is below $k$ as in TL §5. If that side is the second, test 1 on the longer arm would force first-side scores to differ by $O(p^{-1/100})$ by CS (4), impossible when the contracting-side difference exceeds $\ell_p/2$. Test 2 forces the second-side order of the longer arm to be at most $k$ since its first-side order is below $k$.

Thus the longer arm agrees in a residue that the other endpoint misses. We may use the predetermined ball since $J_s\ll D/\lambda$ and $U^{0.04}\gg D^4$ in this range. As in TL §5, unless the other endpoint has the prime on its second list, there is a rare agreement. Its cost is now just $\ell_p$, covered by TL (3) and §2 above. This reasoning applies in a neighborhood of the first kind with its list indicators fixed. Hence $L_z^*=1/2$ and TL (8) yields the same contradiction.

## 6. When the pin bound is truncated

We still have $G_x=M_0=P_0$ and therefore TL (12) on active comparisons, including at a zero rescaled gap. Moreover TL (14) gives identical profiles for a pair at equal actual orders in the limiting union. Indeed the sum of $\Psi$ is negligible on unchanged levels, and the number of primes in the union is $o(D_*)$. This last observation lets one pass from $\Psi$ to absolute score differences there.

### Coinciding orders after rescaling

At one prime of the limiting union, two arms at the same limiting order have the same profile. Besides the unchanged case, at an inactive change both profiles are zero, and at an active change with $r=0$ this follows from TL (12). In this last case the contributions are
$$
                       Y_p=Z_p=-e_y=-e_z.
$$
Erase such contributions from $G_y,G_z$ and the corresponding decreases from $E_{c,y},E_{c,z}$. This preserves the endpoint exponents, leaves $M_0,B_s$ unchanged and allows these decreases to be charged as repeated-state decreases. More explicitly, for a listed arm its erased decrease now lies in $E_s-E_{c,s}-T_s+F_s$, since a change contributes nothing to $T_s$. For actual equal orders we already have this charge by §4.

If there is a nonzero profile, then any two different limiting orders satisfy TL (12). Indeed every pair of different orders involving that profile is active. These relations already determine all profiles at the other orders, so even two zero profiles cannot occur at distinct orders. Thus the vectors have the form
$$
                          (u-\xi,u+\xi)
$$
with $u$ fixed and differences of $\xi$ equal to differences of the orders. If all profiles are zero there is no positive active limiting gap by TL (12). After the erasure such a prime contributes nothing and may be dropped.

Call a state unlisted if any arm with that order is off its first list. At most one state is unlisted, since unlisted profiles coincide. All remaining states are listed. With $J$ counting the weight of changes with both states listed, this convention can only reduce the required listings and repeated-state charges. We can apply TL (13), (15)–(17) to these real orders. We next give a quantitative replacement for TL (18) with no dependence on the number of orders or their separation.

### A distributional bound without a separation hypothesis

Use independent draws of two orders from any finite distribution at the prime. Write
$$
 \begin{gathered}
  v=(u+|\xi|)_+,\quad e=(|\xi|-u)_+,\quad r=|\xi-\xi'|,
                 \qquad j=r\,1_{\text{both listed}},\\
  g=\min(r,u+\max(\xi,\xi'),u-\min(\xi,\xi'))\quad(r>0),
                 \qquad g=0\quad(r=0).
 \end{gathered}
$$
Use a bar for expectation. Define three nonnegative errors
$$
 \begin{aligned}
  S_1&=\bar v-2\bar g+\tfrac32\bar j,\\
  S_2&=\mathbb E[(e+e')1_{\{r=0,\ \text{both listed}\}}],\\
  S_3&=\mathbb E[(2(r-g)-e-e')1_{\{r>0\}}].
 \end{aligned}
$$
Here use TL (15) and the pointwise $r-g\ge\max(e,e')$ on distinct states. We claim
$$
         2(\bar r-\bar g)+\bar j
           \le 34 S_1+2 S_3+2\sqrt{2\bar e(S_2+12 S_1)} .                   \tag{3}
$$

Write $q_0$ for the unlisted probability, abbreviated to $q$ only in this calculation, and put $h=1-q$. Use $v_0,e_0,\xi_0$ for the unlisted values. As in TL (15) write $H_1$ for mean listed $v$, $U_1$ for mean mixed $g$, $J_1$ for mean $2g-3j/2$ conditional on two listed draws. By the proof there,
$$
 U_1\le\min(v_0,H_1),\qquad
 k_1=h^2J_1\le\min(h^2 H_1/2,\omega),\qquad
             \omega=h^2(H_1+v_0-2U_1).
$$
Also $\bar j\le2\omega$ by the same triangle inequality through $\xi_0$, using $v_i+v_0-2g_{i0}\ge|\xi_i+\xi_0|$ for each listed $i$. Put $D_0=\bar v-4qh U_1\ge0$, so $S_1=D_0-k_1$.

For $2/5\le q<1$ we have $\omega\le(9/10)D_0$. For $U_1\ge0$ compare coefficients of $v_0-U_1,H_1-U_1,U_1$ using $h^2\le0.9q$, $h^2\le0.9h$. For $U_1<0$ use $2h^2\le0.9\cdot4qh$ as well. Thus $\bar j\le18 S_1$.

For $0<q\le2/5$ take a convex combination of the bounds on $k_1$, giving weight $0.9q/h^2\le1$ to $\omega$. For $U_1\ge0$ this gives
$$
   S_1\ge 0.1q(v_0-U_1)
      +(h-h^2/2-0.45q)(H_1-U_1)
      +(0.5-2.55q+3.5q^2)U_1
                \ge \bar v/32 .
$$
The last polynomial has minimum $1/2-(51/20)^2/14>1/32$. For $U_1<0$ take zero in its place in the displayed bound, since its combined coefficient $q(1.8-4h)$ is nonpositive. As $\bar g\le\bar v$, we get $\bar j\le22S_1$. If $q=0$, use $k_1\le\bar v/2$ directly. If $q=1$ the claim is immediate.

For $h>0$ the contribution of listed pairs to $2\mathbb E(r-g)$ is $\bar j/2-k_1\le12 S_1$ since $k_1\ge-S_1$. Thus with $E_1$ denoting mean listed $e$,
$$
                        2h^2 E_1\le S_2+12S_1 .
$$
On mixed pairs $r-g\le\min(e,e')+[2(r-g)-e-e']$. Hence their contribution to $\mathbb E(r-g)$ is at most
$$
           2qh\sqrt{E_1 e_0}+S_3
                  \le \sqrt{2\bar e(S_2+12S_1)}+S_3 ,
$$
with mixed part zero if $q=0$. This proves (3).

### Averaging

For each fixed family size $N$ normalize to mean $D_y+D_z$ equal to one for two uniformly and independently chosen arms, as in TL §6. Let $M,G,J$ be the integrals of $\bar r,\bar g,\bar j$ in this normalization, and $V$ the mean of $V_y+V_z$. Thus $\int\bar v\le V/2$ and $\int\bar e\le1/2$. With the erasure above the endpoint estimates TL (16) give
$$
                  (1-1/N)/2\le M-J/2\le 2G-3J/2\le V/2\le1/2.             \tag{4}
$$
Here are the specific losses this controls.

* The integral of $S_1$ is at most $V/2-2G+3J/2$.
* The integral of $S_2$ is at most $2G-M-J+1/N$. Indeed add the two endpoint estimates for a distinct pair of arms. Its sum of listed repeated-state decreases is bounded by the sum over $s=y,z$ of $E_s-E_{c,s}-T_s+F_s$, which is at most $2G_{\rm pair}-M_0-J_{\rm pair}$ by those estimates and $E_s\le D_s$. The diagonal contributes at most $1/N$.
* The integral of $S_3$ is at most $2M-J-(1-1/N)$, retaining the loss from $e+e'\le2(r-g)$ on distinct states in the second inequality of TL (16).

All three integrals tend to zero as $N$ grows, as does $2G-M-J$. By (3) and Cauchy–Schwarz we obtain $2(M-G)+J=o(1)$. Adding gives $M=o(1)$, contradicting (4). In fact (4) bounds the three integrated errors by $1/(2N),3/(2N),1/N$ respectively. Adding $2G-M-J\le1/(2N)$ to the integrated bound in (3) yields $M\le19.5/N+\sqrt{30/N}$, already impossible for $N=200$.

## 7. Conclusion, scope and next step

Apply TL §7 with these estimates. For some fixed sufficiently small $\lambda$, with $H$ and all lower thresholds then fixed, the graph of slow comparisons has bounded clique number. Otherwise Ramsey and the preceding arguments would apply to families of every fixed size. The weighted nonedge estimate gives a fixed fraction of squared group weight on the remaining comparisons including the diagonal. The decaying bins sum as in TL since $D\gg\lambda\log(2U_*)$ unless $U_*=H$, where $U_*$ denotes the largest change scale as there. Bounded totals in this range use the modified MC (7) from §2. With the small-variation estimates this gives $O(\Omega n^2)$ for the sum of squared group weights in the fixed case, against reserve $\gg\Omega n^2$. Cauchy–Schwarz and the bounded group count per pin and length give (1).

In particular every fixed positive fraction of the sites can play the role of $P$ in (1), giving the usual almost-all-pins and fixed tree consequences as in [Graph assembly](../pin-scales/graphs.md). The proposed proof supersedes the split-prime restrictions in TL and SP. It still uses a common periodic model, fixed positive density within that model and $\log(m/Q)\gg\log m$. Even for a union of translates of one square grid the shifts may have no common denominator of polynomial size. Can one allow separate denominators for the shifts? Unrestricted [Erdős 604](https://www.erdosproblems.com/604) remains open in this work.

Run [the checks](check_all_powers.py) and compare with [the saved output](all-powers-results.txt), also running the CS and earlier checks via [the runner](replay.py). The new script tests the span relation of §5, a quantitative version on the linearity cones and finite ordered triples, and (3) on distributions including large supports and very small relative gaps. The tests do not certify the limiting measures, the sieve, or the other proof dependencies.
