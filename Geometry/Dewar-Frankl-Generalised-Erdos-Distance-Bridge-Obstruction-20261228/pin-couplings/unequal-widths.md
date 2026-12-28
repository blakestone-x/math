# Arbitrary imbalance on correlated grids

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Intermediate widths](intermediate.md) · [Two labels](free-points.md) · [Checks](check_unequal_widths.py) · [Output](unequal-widths-results.txt)

## 1. Statement

Fix $0<\epsilon,\delta<1$ and $C,L\ge1$. As in [Intermediate widths](intermediate.md) (IW), take $1\le Q\le m^{1-\epsilon}$ and a nonempty set $S$ of Gaussian residues modulo $Q$. Take $P$ of size $n\ge2$ and relative density at least $\delta$ among the sites of the Gaussian integer square $[0,m)^2$ reducing into $S$.

Draw a uniform label from $S$. Reveal its joint residue on the nonsplit part, including 2, then the split prime powers in any fixed order. At $p^k\Vert Q$, $p\equiv1\bmod4$, on each feasible history, let $m_i$ denote the support size of split coordinate $i$ modulo $p^k$ for $i=1,2$. Our only transition hypotheses are
$$
 \begin{gathered}
    m_i\le p^L,\qquad
    \max_{a\bmod p^k}\Pr(x_i=a\mid\text{history})\le C/m_i,\\
    \max_{a\bmod p}\Pr(x_i\equiv a\bmod p\mid\text{history})
                          \le C/\min(m_i,p).                               \tag{1}
 \end{gathered}
$$
The widths and joint distribution can vary with the history. In particular at a squarefree split level we ask only that on **each marginal separately**, largest atom times support size be bounded. One side can be fixed while the other side uses any number of digits from $1$ through $p$.

**Claim.** With $D_x(P)$ counting positive distances into $P$,
$$
                    \sum_{x\in P} D_x(P)
                      \gg_{\epsilon,\delta,C,L} n^2/\sqrt{\log(2n)} .        \tag{2}
$$
We also give the extension of IW §8 to discarded symbols. This is a proposed removal of the last inequality of IW (1). The unrestricted planar problem and arbitrary nonuniform transitions remain open.

**Plan.** IW deleted agreements when the widths differed substantially. Now the two labels can agree on the narrow side with certainty. We charge an agreement only when there was width on the actual agreeing side. At the remaining changes one arm can gain the entire prime power in a rotation count. But then the two labels on that arm reveal a short list containing the prime. Fixing them for the comparison in the opposite direction lets us recover the same prime power. If all these costs and savings balance, most of the loss must come from endpoints widening on opposite sides of the same prime. It suffices to count a positive fraction of the comparisons, on which this last possibility has a strict upper bound.

Besides IW and its dependencies, this uses ideas from [Free points](free-points.md) (FP) on fixing two inputs, and the averaging over opposite lines in [First digits §4](unbalanced-axes.md). We give the changes in detail. All references to these notes concern internal proof candidates.

## 2. Widths and the choice of direction

Use $M=\lceil m/Q\rceil$, $X=M^\theta$ for small fixed $\theta>0$, the split divisors $\mathcal P$ of $Q$ through $X$, uniform measure $\mu$ on $S$ and the dense classes $T_0$ from IW §2. Thus $\mu(T_0)\gg_\delta1$ and $n\asymp_\delta M^2 |S|$. Assume $m$ sufficiently large. Choose $0<\lambda<1/10$ small, then $B$ large and finally a large dyadic $H>2B$. We can increase the lower thresholds on $B,H$ at fixed $\lambda$. In particular require $\log H>\lambda^{-6}$ and $\log(2B)/\log H<\lambda^3$.

For $p\in\mathcal P$ use IW (3) with the coordinates centered,
$$
 t_{xi}=\log\frac{\max(B,\min(p^k/2,m_{x,i}))}{B},\qquad
 r_p(x,y)=\max_i |t_{xi}-t_{yi}|,\qquad
 R_*(x,y)=\sum_{p\in\mathcal P}r_p(x,y).                                     \tag{3}
$$
Here $m_{x,i}$ refers to the past of label $x$ at the prime in question and $k=v_p(Q)$. Thus $0\le t_{xi}\le L\log p$, $m_{x,i}\le 2B e^{t_{xi}}$, and $t_{xi}>0$ implies $m_{x,i}\ge B e^{t_{xi}}$.

Write $a_+=\max(0,a)$ and put
$$
 \begin{aligned}
 d_p(x,y)&=\max_i(t_{xi}-t_{yi})_+,\qquad A_0=\lambda^{-3},\\
 f(t)&=\begin{cases}\lambda t &0\le t<A_0,\\ t&t\ge A_0.\end{cases}
 \end{aligned}
$$
In the fixed case below orient arms $x\to y$ by requiring
$$
                \sum_p f(d_p(y,x))\le\sum_p f(d_p(x,y))=:D_y .              \tag{4}
$$
The use of $D_y$ in the rest of the proof is only for this sum, **not** a distance count. The sums in (4) are over $\mathcal P$. This is a comparison of the pair in the two directions. It retains at least half the mass of any symmetric family of pairs with symmetric weights. We have $D_y\le R_*(x,y)\le 2D_y/\lambda$. A large increase is thus paid for mainly by large decreases, except when the sum of small unweighted decreases is very large. This distinction will allow a constant cost per large decrease.

### Tests and the reserve

Use the classification in IW §2 on **side one alone**. A small history now means $m_{x,1}\le B$. Otherwise call it near if the first digit on side one has counting $\ell^1$ distance at most $p^{-1/10}$ from uniform, and far if it does not. For $p>H$ a nonsmall history has maximum atom below $1/2$ on this digit. A near history has $m_{x,1}\ge p/2$ and maximum atom $O_C(1/p)$ on this digit.

Use the two tests of IW §2 at split $Y<p\le X$. Test 1 is for two near histories at $p\mid Q$. It requires distinct first digits on side one with the two clipping factors of FP §2. In test 2 require order exactly $k=v_p(Q)$ on the first side with order at least $k$, giving constant weight $1-1/p$ if neither qualifies. Write $W$ for the arm weight, $\Omega=\prod(1-1/p)\asymp\sqrt{\log Y/\log(2n)}$ over these split primes, $\mathcal K=\prod\mathcal K_p$ for the normalized label kernel (test 1 divided by $1-1/p$, one elsewhere), and $d\Lambda=\mathcal K\,d\mu^2$. The bounds of IW §2 are unchanged since only side one enters test 1.

Choose the common ball, exception scale $R$ if present and $Y$ as in IW §3 with this definition of far. In detail, on each dyadic interval $[U,2U)$ above or starting at $H$, use balls of radius $U^{0.04}$ in $R_*$ and masses on their intersections with $T_0$ under $\mu$. A prime of $\mathcal P$ there is exceptional for a ball if the far histories have mass at least $U^{-0.04}$, or a side-one residue at some depth through $k$ and its complement both do. Take the largest dyadic $R$ with at least $R^{0.8}$ exceptional primes for a single ball.

* If such $R$ exists, the interval case has $Y=\exp(R^{0.24})$ and $\eta=R^{-0.04}$. Use the same success fractions as in IW §3. No orientation or pruning is needed.
* Otherwise $Y=H,\ \eta=1$. In this fixed case use the six-cycle of IW §3 with (4) for orientation. We have a single reference $w$ such that on a family of arms from $T_0^2$ of $\Lambda$-mass bounded below,
$$
              R_*(x,w),R_*(y,w)\le3R_*(x,y) .                              \tag{5}
$$
The dense-class lower sieve gives weight $\gg\Omega n^2$ in this case.

### Pruning on the agreeing side

For such an arm write
$$
         j_s(p)=r_p(s,w),\qquad J_y(p)=j_x(p)+j_y(p),\qquad
         \sum_p J_y(p)\le 6R_*(x,y).
$$
Use $I_{pi}$ for agreement of $x,y$ modulo $p$ on side $i$. Require
$$
 \sum_{p,i} 1_{I_{pi}}\min(J_y(p),\max(t_{xi},t_{yi}))
            \le\lambda^6 R_*(x,y)+O_\lambda(1).                            \tag{6}
$$
This loses arbitrarily little $\Lambda$-mass. Indeed normalize the local kernels as in IW §3, keeping the removed masses of at most one outside the expectation. With $b=\max(t_{xi},t_{yi})>0$, the conditional probability of $I_{pi}$ is at most
$$
             C' B^{-1/L} e^{-b/L}.
$$
One support has size at least $Be^b$, so both that size and $p$ are at least $(Be^b)^{1/L}$. Use (1) and the bound of four for the normalized density against independent draws from IW. When $b=0$ the charge vanishes.

Taking $s=1/(4L)$, the conditional mean of the exponential of $s$ times the sum at one prime is at most $\exp(O_C(B^{-1/L})J_y(p))$. Use Cauchy–Schwarz on the sides and $e^{2s\min(J,b)}-1\le2sJ e^{2sb}$. Divide out these predictable bounds and use exponential Markov with (5), choosing $B$ sufficiently large. This proves (6). All statements with a subscript $\lambda$ may also depend on the fixed data and the auxiliary constants chosen at that $\lambda$.

## 3. Reduction to large variation

Use IW §4 to group by pin, length and split orders above $X$, keeping the exterior cutoff and the two-rotation deletion in originally large groups. Each pin and length has boundedly many groups. The deletions leave the same order of available weight as in IW, including the success factor in the interval case. In a comparison between distinct remaining arms of an originally large group,
$$
     z=x+u(y-x),\qquad u=\alpha/\beta\ne1,\qquad
     q=N\beta=N\alpha\le M^{1/2}
$$
for a reduced Gaussian rotation, with $N$ the Gaussian norm. Primes $p^r\Vert q$ are the changes. At one side $i$ the rotation expands by $p^r$, so $x,y$ agree modulo $p$ on $i$ and $x,z$ agree on the other side $i'$. No prime above $X$ changes. All changes above $Y$ are in $\mathcal P$ with $r\le k$.

Measure comparison weight $W(x,y)W(x,z)$ in units of $\Omega n^2$. The integral upper bound and one-label estimate IW (6) are unchanged since they use the two atom bounds separately. The two-label estimate IW (7) holds for a specified change $p_0$ **expanding on side one** with small output, since only $m_{z,1}$ enters the lift bound there. The use of (7) in IW §5 is precisely in this orientation. The arm agreeing at the next depth has higher order on side one, and is taken as input. Thus the small-variation argument there applies verbatim. In particular a small and a near history at the largest prime have first log widths separated by at least $\log(p/2B)$, and the far histories at selected primes in the interval case have the required stability deficit on side one. This proves (2) in the entire interval case.

In the fixed case it leaves comparisons with largest denominator prime in $[U,2U)$, $U$ dyadic, for which
$$
  V=R_*(x,y)+R_*(x,z)\ge0.001\log(2U)
  \quad\text{or}\quad U\le H .
$$
Units have bounded cost directly. Put $D=D_y+D_z$ with (4) on both arms, so $D\le V\le2D/\lambda$.

### Some comparisons suffice

For each arm $x,y$ at prime $p$ assign weight $v_y(p)=f(d_p(y,x))$. When positive give it the color of the coordinate on which the maximum increase is attained, breaking ties in favor of the first. Count only comparisons satisfying
$$
   \sum_{p:\ \text{opposite colors}} \sqrt{v_y(p)v_z(p)}
                              \le \tfrac34\sqrt{D_yD_z}.                   \tag{7}
$$
This includes the diagonal. Indeed in any group draw the two arms independently in proportion to their weights. Give each color at $p$ the random variable $\sqrt{v_y(p)/D_y}$ on that color and zero otherwise, using zero if $D_y=0$. With the means of these two variables denoted by $a,b$, the expected normalized contribution is $2ab\le(a+b)^2/2\le\mathbb E(v_y(p)/D_y)/2$ by disjointness. Sum using (4). Markov gives at least one third of the product weight on (7).


### Bookkeeping convention

We prove exponential decay in $D$ up to a power of $\log(2U)$ for sufficiently small **fixed** $\lambda$. We use a limiting contradiction to avoid optimizing constants. For clarity the details of this convention follow.

Use unit intervals for $D,D_y,D_z$, and for the scalar sums below, including those on subclasses of changed or singular primes. They are a fixed finite collection, each $O_\lambda(D+1)$. The full $\log q$ will **not** need binning. Within each bin we derive bounds
$$
          O_\lambda\big((1+\log(2U))^{O_\lambda(1)}\big)\exp(E) .           \tag{8}
$$
Each bound concerns the very same comparison sum, before passing to the indicated integral. We include constants independent of $D,U$ in the prefactor. Supremizing over the bin in the exponents below costs $O_\lambda(1)$ by rounding. Where a total is only bounded above or below by other totals we use those inequalities for every path in the bin. The estimates are uniform over the ordering of levels.

It suffices to rule out $\lambda\to0$, $D\to\infty$ with **every** exponent $E$ at least $-o(D)$ on nonempty bins. Here $D$ can always be taken arbitrarily large after the data at each $\lambda$ are fixed, so any $O_\lambda(1)$ is $o(D)$. Indeed, otherwise for every sufficiently small $\lambda$ the minimum of the exponents is at most $-c_\lambda D$ for all sufficiently large $D$, for some $c_\lambda>0$. If no such conclusion holds we can take a sequence of failures with $c_\lambda\to0$ and $D$ as large as needed. The prefactors are not included in comparing exponents. In what follows $o(D)$ refers to this sequence. We may pass to subsequences for bounded ratios.

## 4. Extracting changed powers from the two input labels

Unless otherwise indicated the following sums over changes use only $p>H$. With $\ell_p=r\log p$ at $p^r\Vert q$, put
$$
    g_{p,y}=\min(\ell_p,(t_{yi'}-t_{xi'})_+),\qquad
    g_{p,z}=\min(\ell_p,(t_{zi}-t_{xi})_+),\qquad G_s=\sum g_{p,s}.
$$

Mark the change for the input pair $x,y$ if
$$
              \max(t_{xi},t_{yi})\le\lambda^4 J_y(p).
$$
For a marked change put $c_{p,y}=\min((1-\lambda^2)\ell_p,2J_y(p))$, putting $c_{p,y}=0$ otherwise. Write $C_y=\sum c_{p,y}$. Use the reverse rotation for $z$, so that the analogous mark uses $i'$.

We have exponents in (8) of the form
$$
                     G_z-C_y+o(D),\qquad G_y-C_z+o(D).                     \tag{9}
$$
Indeed fix both input labels $x,y$ and retain $d\Lambda$ as in IW (7). At a change $p>H$ the cost in lifts before normalization is at most
$$
       1_{I_{pi}}\min(1,m_{z,i}p^{-r})
           \ll_B e^{g_{p,z}} 1_{I_{pi}}\min(1,m_{x,i}p^{-r}).
$$
This uses (3) and the input agreement required for integrality. At primes through $H$ use the same lift estimate with $m_{z,i}\le p^L$ or integrality outside $Q$, giving a bounded Euler factor depending only on $H,L$. At changed primes account for the possible dropped normalization by an additional bounded factor per prime.

Take out $\exp(G_z-C_y)$, inserting $\exp(c_{p,y})$ in the local sums over signed powers. Without these insertions the Euler product over primes through $2U$ has integral at most a power of $\log(2U)$ against $\Lambda$ by the first moment argument of IW (7). In detail, after summing $r$ the increments are bounded by
$$
        O_{B,L}(1)\sum_i 1_{I_{pi}}\min(1,m_{x,i}/p)
$$
with conditional means $O_{B,C,L}(1/p)$. There are at most four units per specification of the signed powers.

The extra increment at any $p>H$, summed over marked powers, is at most
$$
     O(1)\, B p^{2L\lambda^4}J_y(p)\sum_{r\ge1}p^{-\lambda^2 r}
                         \le\lambda^3 J_y(p)
$$
for small $\lambda$ and large $H$. Use $e^c-1\le c e^c$ and $J_y(p)\le2L\log p$. More directly, before inserting the extra factor, the local lift bound divided by $e^{g_{p,z}}$ is at most $2B e^{t_{xi}}p^{-r}$. For $g_{p,z}=\ell_p$ this follows from the bound one, and otherwise use $m_{z,i}\le2B e^{t_{zi}}$. This comparison to the original product is pointwise on the fixed input labels. Its total cost is $\exp(O(\lambda^2D))$ by (5). This proves (9).

On unmarked changes (6) gives
$$
            \sum_{\rm unmarked} J_y(p)
                      \le \lambda^2 R_*(x,y)+O_\lambda(1)=o(D).
$$
On marked changes $c_{p,y}\ge(1-\lambda^2)g_{p,y}$. As each $G_s\le V\le2D/\lambda$, both directions together in (9) force
$$
       \sum_p|c_{p,s}-g_{p,s}|=o(D)\quad(s=y,z),\qquad
                           G_y=G_z+o(D).                                 \tag{10}
$$

### The remaining changes

Let $\mathcal Y$ consist of the marked changes for $y$ with $g_{p,y}\ge\ell_p/2$, and define $\mathcal Z$ in reverse. Then
$$
 \sum_{p\in\mathcal Y}(\ell_p-g_{p,y})
       +\sum_{p\notin\mathcal Y}\min(\ell_p,J_y(p))=o(D).                   \tag{11}
$$
To check this, unmarked changes are already covered. When $c_{p,y}=2J_y(p)$, we have $g_{p,y}\le c_{p,y}/2$, so (10) controls their cost, since $\ell_p\le 2g_{p,y}$ on $\mathcal Y$. For the remaining marked powers use $c_{p,y}=(1-\lambda^2)\ell_p$ and (10), using $\sum_{\mathcal Y}\ell_p\le2G_y$ for the rounding in $\lambda^2$. The same estimate holds on reversal.

Write $h,a,b$ for the sums of $\ell_p$ on $\mathcal Y\cap\mathcal Z$, $\mathcal Y\setminus\mathcal Z$ and $\mathcal Z\setminus\mathcal Y$, respectively. We will use the following consequences.
$$
 \begin{gathered}
       G_y=h+a+o(D),\qquad G_z=h+b+o(D),\qquad a=b+o(D),\\
       h+a\le D_y+o(D),\qquad h+b\le D_z+o(D),\\
       \sum_{p\mid q,\ p\in\mathcal P}(d_p(x,y)+d_p(x,z))=o(D),\\
                           h\le3D/8+o(D).                                 \tag{12}
 \end{gathered}
$$
Indeed off $\mathcal Y$ even $r_p(x,y)\le\max(1,L)\min(\ell_p,J_y(p))$ at changes. On $\mathcal Y$ only side $i$ can decrease, by at most $\lambda^4 J_y(p)$. The increase on $i'$ is at least $\ell_p/2>A_0$, so (4) pays the full $g_{p,y}$, and a larger increase on $i$ would cost at least $\ell_p/2$ from $\lambda^4 J_y(p)$. Hence up to changes of total weight $o(D)$, the color is $i'$ on $\mathcal Y$ and $i$ on $\mathcal Z$. On their intersection (7) therefore includes at least $h-o(D)$ by (11) and $\sqrt{v_y v_z}\ge\min(v_y,v_z)$. This proves (12), counting primes through $H$ at bounded cost.

## 5. The decreases cannot be hidden at small scales

We first reduce to decreases of size at least $A_0$. In fact
$$
                \sum_{p\in\mathcal P}(d_p(x,y)+d_p(x,z))=O(D)              \tag{13}
$$
on the hypothetical sequence. Here and below this means an absolute multiple depending at most on the original fixed data, independent of $\lambda$.

Call an unchanged prime singular if $p\mid N(\beta-\alpha)$, nonsingular otherwise. For nonsingular decreases above $H$ use the tilted integral of IW §6, replacing $f_x f_y$ by $f_x\sqrt{f_y f_z}$ for local laws $f_x,f_y,f_z$. The products agree on feasible paths by uniformity. All unchanged levels have conditional cost at most one. At nonsingular $p>H$ in $\mathcal P$ we have the gain $\exp(-c_C d_p(x,z))$ by IW (12), with $c_C>0$ independent of $B,\lambda$. This uses the full atom and first-digit bounds when a positive decrease occurs, and no lower bound for the other coordinate. The choice of tests here still permits the proof there, with the single tested digit on side one.

For changes we need the following ordinary bounds. With $y$ fixed including its lift, integration in $x$ at a change costs
$$
           O_{C,B}(p^{-r})\exp(g_{p,z}),
$$
since the probability is at most one and at most $Cm_{z,i}/(p^r m_{x,i})$ by IW (6), before test normalization. With $x$ fixed and $y$ varying the same bound holds with the additional factor $\exp((t_{xi}-t_{yi})_+)$. This latter exponent is at most $\min(J_y(p),\max(t_{xi},t_{yi}))$, already covered by (6). Use the reverse bounds by interchanging the endpoints. Changes through $H$ cost $O_H(1)$ times their inverse denominator. As in IW (11), the tilted bound at a change follows by Cauchy–Schwarz between the two orientations at fixed pin, using that rotation preserves Haar measure. The ordinary and tilted estimates thus all have cost at most
$$
            O_\lambda(1) C_2^{\omega(q)}q^{-1}
                             \exp(\max(G_y,G_z)+o(D))                     \tag{14}
$$
before any savings on unchanged levels. Here $\omega$ counts distinct prime factors and $C_2$ may depend on $B,C$.

By the ordinary Euler sum IW (8), (14) sums over rotations at logarithmic cost. By (12) this leaves an exponent $O(D)$ before the nonsingular gains. Thus either nonsingular decrease sum above $H$ is $O(D)$, since otherwise the tilted estimate or its reverse would contradict the hypothesis on the exponents.

For the singular decreases apply the exponential expansion of IW §7 at each fixed label $s=x,y,z$ with weights $j_s(p)$ above $H$. Namely put $\sigma=1/(8L)$. In the rotation sum with weights $C_2^{\omega(q)}/q$, multiplying by
$$
                \exp\left(\sigma\sum_{p\ {\rm singular}} j_s(p)\right)
$$
costs a power of $\log(2\max(U,H))$ times at most $\exp(O(\sigma H^{-3/8}D/\lambda))$. Indeed each squarefree requirement $f\mid N(\beta-\alpha)$ for split primes costs $O(f^{-1/2})$ apart from the logarithmic factor by [Variable widths (2)](widths.md). Expand and use $j_s(p)\le L\log p$ and $\sum j_s(p)\le 6D/\lambda$. By (14) and the fixed-label integral for $s$, the singular sum of each $j_s$ is therefore $O(D)$. Use $d_p(x,y)\le J_y(p)$ and its reverse, together with (12), to obtain (13).

It follows that decreases below $A_0$ contribute $o(D)$ to the **weighted** sums $D_y,D_z$. Up to this error we may take $D_y,D_z$ entirely on unchanged $p>H$ with the respective decrease at least $A_0$. Define
$$
 T_y=\sum_{\substack{p>H\ {\rm singular}\\ d_p(x,y)\ge A_0}}
             \min(d_p(x,y),s_p\log p),\qquad s_p=v_p(1-u).
$$
Here and below only primes in $\mathcal P$ enter these sums. The two valuations agree by inversion. Define $T_z$ in reverse. Since $N(\beta-\alpha)\le4q$,
$$
   T_y\le D_y,\qquad T_z\le D_z,\qquad
                 2\max(T_y,T_z)\le\log q+\log4.                             \tag{15}
$$


## 6. Spacing for the two-label and single-label estimates

For a fixed label $s=x,y,z$ form the list of primes $p>H$ with $j_s(p)\ge\lambda^{-2}$. By (5) and (4) the list has size $O(\lambda D)$. Specifying a subset and at each selected prime either a signed denominator power with exponent at most $\lceil2L\rceil$ or a congruence $u=1\bmod p^t$ on both sides with $t\le\lceil L\rceil$ costs $\exp(O_L(\lambda D))$ choices. A pair of fixed labels gives both lists at the same order of cost. In particular

* the two lists of $x,y$ cover $\mathcal Y$ by $J_y(p)\ge\ell_p/2$, and $r\le2L$ on $\mathcal Y$,
* these lists also cover every contribution to $T_y$. We can specify powers there by rounding each summand up to the next multiple of $\log p$, including equality, since $s_p$ is integral. The log of the resulting modulus is at least $T_y$.

**Spacing fact.** Among rotations of denominator norm at most $e^P$, suppose signed denominator powers of total log weight $E$ are prescribed and congruences to one hold on both sides of a coprime modulus of log size $F$. There are $O(1+e^{P-E-F})$ rotations. In the quotient of two candidates, all common signed powers cancel. The denominator norm is at most $e^{2(P-E)}$, while for distinct candidates the difference of numerator and denominator has norm at least $e^{2F}$. Hence their separation on the unit circle is at least $e^{F+E-P}$. The same bound works after prescribing any further common signed powers, including powers at very many primes.

### Fix both $x,y$

Use their two lists to prescribe the signed powers on $\mathcal Y$ and the congruences of $T_y$. Also fix, for now, **all** signed powers outside $\mathcal Y\cup\mathcal Z$, including any through $H$. Only those in $\mathcal Z\setminus\mathcal Y$ are missing, of total log weight $b$. The spacing fact gives
$$
                          O\left(1+\exp(b-T_y)\right)
$$
rotations per specification, allowing unit interval rounding. Here $\mathcal Z$ can depend on earlier lifts. Partition feasible lifted paths by the specifications just given. For each such specification and rotation, its remaining denominator powers are forced. We do not have to guess the missing primes.

Use the same lift integral as in (9). At primes of $\mathcal Y$ the lift cost is at most
$$
          O_{C,B}(1)p^{-r}\exp(g_{p,z}+t_{xi})
$$
per prime. Summed in the exponent, $\sum_{p\in\mathcal Y} t_{xi}\le\lambda^4\sum_p J_y(p)=o(D)$ by the mark, and $\sum_{\mathcal Y} g_{p,z}\le h+o(D)$ by (11). Hence the product is at most $\exp(-a+o(D))$. Here the number of primes in $\mathcal Y\cup\mathcal Z$ is $O(D/\log H)$ by (12), absorbing even $O_{C}(B)$ per prime by the choice of $H$. At the missing powers use just the bound one for the lifts, paying at most a further $\exp(o(D))$ for normalizations.

It remains to sum over the prescribed powers outside the union. These have $\sum g_{p,z}=o(D)$ by (11). After extracting this cost we can drop restrictions on these specifications and sum their lift bounds by precisely the **unmodified** Euler product of §4. Its integrated cost is a power of $1+\log(2U)$ up to constants at fixed $\lambda$. This order of summation is important. The power costs at these primes need only hold after averaging the pair of labels. Summing over the lists and reversing as well now gives two exponents in (8),
$$
                   -a+(b-T_y)_++o(D),\qquad
                   -b+(a-T_z)_++o(D).                                    \tag{16}
$$

### Fix a single label

For each $s=x,y,z$ let $B_s$ be the weight $\ell_p$ summed over $\mathcal Y\cup\mathcal Z$ on its list. At each prime contributing to $T_y$ or $T_z$ use the larger of the two local contributions (zero for an absent one), and put $F_s$ equal to their sum on its list. Thus
$$
 \begin{aligned}
      B_y+B_z&\ge h+a+b-o(D),\\
      B_x+B_y+B_z&\ge2h-o(D),\\
      F_x+F_y&\ge T_y,\qquad F_x+F_z\ge T_z.                              \tag{17}
 \end{aligned}
$$
For the first line consider $p\in\mathcal Y\setminus\mathcal Z$. Unless $y$ lists $p$, $j_x(p)\ge\ell_p/2-\lambda^{-2}\ge\ell_p/3$ by the triangle inequality at this prime. But $J_z(p)\ge j_x(p)$, so the total weight of these omissions is $o(D)$ by (11) in reverse. Apply the same reasoning to $\mathcal Z\setminus\mathcal Y$.

At a prime of the intersection $x,y$ and $x,z$ differ in profile by at least $\ell_p/2$ each. Also $t_{yi'}\ge t_{xi'}+\ell_p/2$ and $t_{zi'}\le\lambda^4 J_z(p)$ by the reverse mark. Thus $r_p(y,z)\ge\ell_p/3$ except on primes of total weight $o(D)$. All three pair distances being at least $\ell_p/3$ forces at least two of the three lists to contain the prime. This proves the first two lines. The last follows from the two-list coverage of $T_y,T_z$.

For each fixed label use its own list to prescribe powers for $B_s$ and congruences for $F_s$ by the same rounding. Use the lower bound $\log q\ge P_0-O(1)$ where
$$
                     P_0=\max(h+a+b,2T_y,2T_z).
$$

With the weights $C_2^{\omega(q)}/q$ the sum over rotations per specification costs at most a logarithmic prefactor as in (8) times
$$
                  \exp(-\min(P_0,B_s+F_s)+o(D)).                           \tag{18}
$$
Indeed put $v=1/\log(2\max(U,H))$, $v'=\lambda v/(1-\lambda)$. With weight $q^{-1-v'}$ instead, the spacing fact summed on unit intervals of $\log q$ gives
$$
                      O\big(e^{-P_0}+(1+1/v')e^{-B_s-F_s}\big).
$$
With weight $C_2^{\omega(q)/\lambda}q^{-1+v}$ use the elementary Euler estimate IW (8) without any specifications. Interpolate by Hölder with proportions $1-\lambda,\lambda$. Since $P_0=O(D)$ the loss is $o(D)$. The list cost is also $\exp(o(D))$.

At fixed $y$, integrate $x$ using the ordinary bound of §5 with $G_z$. Obtain additional savings at the unchanged primes above $H$ where $d=d_p(x,z)\ge A_0$. Choose a side attaining this decrease. In order that
$$
                              (1-u_i)x_i+u_i y_i
$$
belong to the output support, at most $p^{s_p}m_{z,i}$ input values are possible modulo $p^k$, with $s_p=0$ at nonsingular primes. Since $m_{x,i}/m_{z,i}\ge e^d$, the normalized local cost is at most
$$
              2C \exp\big(-d+\min(d,s_p\log p)\big)
$$
by (1). All histories are known before the current input. The number of such factors is at most $D/A_0$. By (13) and the negligible changed decreases in (12), this gives a total exponent $-D_z+T_z+o(D)$ in addition to the change costs. With $x$ fixed we need no unchanged savings. The original integral with any of these labels fixed is uniform in its lifts, so averaging after (18) and reversing gives the three exponents

$$
 \begin{aligned}
           &\max(G_y,G_z)-\min(P_0,B_x+F_x)+o(D),\\
           &G_z-D_z+T_z-\min(P_0,B_y+F_y)+o(D),\\
           &G_y-D_y+T_y-\min(P_0,B_z+F_z)+o(D).                            \tag{19}
 \end{aligned}
$$

## 7. Incompatibility of the estimates

Divide all the quantities in (12) and (15)–(19) by $D$ and pass to limits, keeping the same letters for limits. All are bounded by (12) and (15) or their definitions. Thus $D_y+D_z=1$, $a=b$, $G_y=G_z=h+a$ and $h\le3/8$. By hypothesis both terms in (16) and all three terms in (19) are nonnegative.

If $a>0$, (16) forces $T_y=T_z=0$. The last two expressions of (19) then sum to at most
$$
             2(h+a)-1-(h+a+b)=h-1<0
$$
by (17), since $B_s\le P_0$. Hence $a=b=0$.

Now the last two expressions of (19) sum to at most $h-1+T_y+T_z$. Therefore $P_0\ge T_y+T_z\ge1-h>h$. Since $T_j\le D_j$, a truncated minimum equal to $P_0$ would give a strictly negative expression in (19). Thus we may use $B_s+F_s$ in all three. The sum of the three expressions is at most
$$
     3h-1+T_y+T_z-2h-\max(T_y,T_z)
                    = h-1+\min(T_y,T_z)\le h-1/2<0.
$$
This contradiction proves the required decay.

For specificity, in the convention of §3 one may bin the profile sums $D_s,V$, the changed sums $G_s,C_s$ and the totals in (10)–(12) (including the separate sums on each of the three parts of the union and its complement), the unchanged decrease sums split at $A_0$ and by singularity, the singular sums of $j_s$, and $T_s,B_s,F_s,h,a,b$. Here $s$ ranges over applicable labels. These involve no count of the neutral denominator powers except through bounded profile payments. Before the limiting simplifications, (16) uses
$$
        -h-a+\sum_{\mathcal Y} g_{p,z}
            +\sum_{p\notin\mathcal Y\cup\mathcal Z}g_{p,z}+(b-T_y)_+
$$
and its reverse, with the mark, normalization and list errors bounded as above. In (19) subtract the actual large unchanged decreases in place of $D_y,D_z$ prior to (13). Thus the bounds whose exponents are tested can be taken simultaneously without any assumptions of saturation.

Fix parameters giving decay. There are polynomially many bins in $1+D$ per unit interval of $D$, with constants allowed to depend on $\lambda$. The decay absorbs this polynomial. The sum over $U$ and $D$ converges since $U$ is dyadic and $D\ge0.0005\lambda\log(2U)$ for $U>H$. Bounded $D,U$ are harmless by IW (6) and its Euler estimate. Diagonal terms and originally small groups are bounded by three times the total arm weight. By (7) this controls the full squared group weight by $O(\Omega n^2)$ in original units. With the reserve $\gg\Omega n^2$ and boundedly many groups per pin and length, Cauchy–Schwarz gives (2).


## 8. Scope, examples and checks

**Discarded symbols.** The extension at the end of IW §8 applies with the minimum-width condition omitted. At each step choose acceptable next symbols and use (1) for their unnormalized subprobability, taking $m_i\le\min(p^k,p^L)$ positive integer upper bounds for the acceptable support sizes. Suppose the sites of $P$ using acceptable symbols throughout have density at least a fixed $\delta'>0$ among all sites reducing into $S$. Then (2) holds with dependence also on $\delta'$.

Indeed use the acceptance flags and conditional test on accepted symbols from IW, now on side one alone. Use the initial $S$ for the probabilities, retaining only the surviving sites in the proof. The reserve, small-variation and tilted integral arguments of IW apply as there. The Kneser argument uses the first-digit bound only for the side on which the pin has width greater than $B$. For (6) in this note count only accepted agreements. For (9) include both acceptance indicators in each increment of the Euler sum. The conditional bound on the increment follows from the accepted first-digit mass, while the added part from marking is bounded pointwise as before. Each application of the ordinary changed or unchanged estimates needs only the accepted mass on a prescribed input value and an upper bound on the number of possible outputs. On complete accepted paths the products of unnormalized probabilities remain identical. The list and spacing estimates are unchanged.


**Example.** In the triple of primes in IW §8, keep the first selector at $r$ and the switch between $q,p$. At the selected prime replace the diagonal by
$$
                     \{(j,0):1\le j\le \lfloor\sqrt p\rfloor\}.
$$
At the other prime take $(0,0)$. There are the same numbers of completions for either value of the selector. Concatenate as many independent triples as desired in decreasing order. Both marginals are uniform on their supports on every history. The new assertion applies with $C=L=1$. At each varying level the earlier imbalance condition fails on one branch as $p$ grows, and FP cannot count this intermediate projection as either bounded or broad. Charging a width difference to any agreement would charge the full difference with certainty on the second side. This is the reason for the minimum in (6).

**Remaining question.** Even for exponent one, (1) imposes a restriction on how the mass is distributed within each marginal. A uniform label can give very different probabilities to the next symbols through unequal numbers of completions. Can the argument treat many different scales of atom mass within a single history without losing an unbounded factor at every change? The realized-information counterexample at the end of IW is an obstacle to simply substituting the observed probabilities in (6). The unrestricted [Erdős 604](https://www.erdosproblems.com/604) does not follow. As in IW, fixed positive fractions in the full version give the usual almost-all-pins and tree consequences.

Run the [standard-library diagnostic](check_unequal_widths.py) and compare with [the recorded output](unequal-widths-results.txt). The checks concern agreement charges, exponential factors in the denominator sum, local equality cases, weighted groups and the final linear inequalities. They do not certify the asymptotic estimates or their dependencies.
