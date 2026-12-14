# Counting cost-two skips before the tenth-term tail

**14 December 2026 · Blake Stone math project · AI-assisted, computer-assisted proof proposal**

Write $w_i=\gamma_i(h)$ for the positive greedy $B_h$ terms, $W=w_9$, $Y=w_{10}$ and $w=(w_1,\ldots,w_9)$. We start at zero and require uniqueness of the unordered sums of $h$ elements, with repetitions. A skip is an integer $W<x<Y$. Its cost is the least positive multiplicity of $x$ remaining in a collision after cancellation. Write $N_2(h)$ for the number of cost-two skips.

## 1. Results and inputs

**Theorem.** The digit maximum in §2 and its canonical box algorithm give a terminating count for every positive order below 23,324. The thirteen inequalities in §3, with the **actual** old terms and the actual endpoint, give a lower count $L(h)$ for $4,000\le h<23,324$. They give equality for $6,000\le h<23,324$. The extension of equality down to 4,000 fails. In particular

$$
L(4124)=37,120,084,630+13,365,807,297,\qquad
N_2(4124)=L(4124)+6,492=50,485,898,419.
$$

The lower count is zero by definition on $S=\{1,5,11,15,21\}\pmod {30}$ in this range. Across **all** positive orders on $S$, there are 26,004,094 cost-two skips, at 51 orders. Among all orders from 6,000 through 23,323 there are 596,028,799,840,263,895,591 such skips.

The proof uses the prior [all-order tenth terms and exactly two triples](../../../finite/README.md), the [quarter cover](../../../README.md), [maximum cost](../../README.md), [density](../README.md) and [onset](../onset/README.md). The weight and endpoint inputs are reconstructed by [inputs.py](../../../inputs.py) and [complete.py](../../../finite/complete.py). The prior minimum proofs remain dependencies. For $h\ge23,324$ use the onset formula and its signed corrections unchanged.

For $v$ integral let $P(v)=\sum\max(v_i,0)$ and $N(v)=P(-v)$. Separating signs and padding with zero gives the standard [signed criterion of O'Bryant](https://arxiv.org/pdf/2312.10910v3#page=5) for a collision of multiplicity $m$,

$$
w\cdot v=mx,\qquad P(v)\le h,\qquad N(v)\le h-m.
$$

Hence count the **one-copy escapes**, then subtract one at each of $h=5,21$. The only triples are 21,506 and 3,048,576,791 respectively. This last step depends on the earlier all-order classification.

## 2. A maximum on canonical digits

The gap is empty for $h=1$. For $12\le h<23,324$ put $l=\lfloor h/4\rfloor$ and $Q=\lfloor(Y-1)/W\rfloor$. Values with top digit $q<l$ have one copy by the quarter cover. The finite weight check gives $W>4w_8$ throughout this range.

For $0\le r<W$ take its descending Euclidean digits $d\in\mathbb Z_{\ge0}^8$. They are characterized by

$$
r=\sum_{i=1}^8 d_iw_i,\qquad \sum_{i=1}^j d_iw_i<w_{j+1}\quad(1\le j\le8).
$$

Each $k\in\ker_{\mathbb Z} w$ gives a trial $v=(d,q)+k$. In a feasible trial $k_9W=r-\sum_{i<9}v_iw_i\ge-hw_8$, hence $k_9\ge-l$. Therefore $q+k_9\ge0$ throughout the interval of interest. With $k'$ the first eight entries set

$$
T(d)=\max\big(\{l-1\}\cup
\{h-k_9-P(d+k'):\ k\in\ker_{\mathbb Z} w,\ k_9\ge-l,\ N(d+k')\le h-1\}\big).
$$

Only trials attaining at least $l$ need consideration. Such trials satisfy both budgets at $q=l$, so the effective list is finite. A one-copy trial covers an initial interval of top digits. The exact answer is

$$
N_2(h)=\sum_{0\le r<W}\max\left(0,\left\lfloor\frac{Y-1-r}{W}\right\rfloor-T(d(r))\right)-\mathbf1_{h=21}.
$$

For $2\le h\le11$ take the top digits from $1$ through $Q$ separately. At fixed $q$ use $\max(0,q+k_9)$ as the positive charge and $\max(0,-q-k_9)$ as the negative charge. Exclude $q=1,r=0$ and subtract the triple for $h=5$. In particular the small-order argument never presumes that a negative top coefficient is impossible.

### A finite list independent of the candidate

[canonical.cpp](canonical.cpp) generates all needed $k$ in descending order. Each lower coordinate is in $[0,\lfloor(w_{i+1}-1)/w_i\rfloor]$ and the top digit lies in the selected interval. Suppose the remaining difference is $R=-\sum_{j>i}k_jw_j$, the remaining budgets are $p,n$, and the current digit lies in $[a,b]$. Set $w_0=0$. Every feasible choice satisfies

$$
-n-b\le k_i\le p-a,\qquad
R-pw_{i-1}\le k_iw_i\le R+nw_{i-1}+w_i-1.
$$

Indeed the lower signed sum lies between $-nw_{i-1}$ and $pw_{i-1}$, while the lower Euclidean remainder is between zero and $w_i-1$. Subtract only the minimum charges $\max(0,a+k_i)$ and $\max(0,-b-k_i)$ before descending. At the end $R=0$ is required. This allows surplus rules but omits no feasible trial. All surviving rules are genuine kernel shifts.

### Count whole boxes where possible

Partition the eight lower digits into disjoint integer boxes $[a,b]$, splitting a longest side. For each rule let $g=k_9$ and $e=0$ in the monotone range. In a fixed small layer use $g=\max(0,q+k_9)-q$ and $e=\max(0,-q-k_9)$. Its charges excluding $q$ are $g+P(d+k')$ and $1+e+N(d+k')$. Write $p,P_*$ and $n,N_*$ for their respective corner minima and maxima.

Carry down a guaranteed covered threshold $t$, initially $l-1$ (or $q-1$ for one layer). A rule with $n>h$ or $h-p\le t$ can be discarded. If $N_*\le h$, raise $t$ to at least $h-P_*$. The maximum of the initial threshold and the possible thresholds $h-p$ of retained rules bounds the true threshold above. Top digit $q$ is bounded by the chosen cap, decreased from $Q$ by one when the eighth lower digit alone exceeds $\lfloor(Y-1-QW)/w_8\rfloor$.

For this top bound $q_*$ close a box when $t\ge q_*$. When $P_*+q_*\le h<N_*$, a survivor must have negative cost above $h$. Set $s=N_*-h-1$. For each $j$ with $-k_j-a_j>s$, restrict to $d_j\le a_j+s$. Otherwise that coordinate alone would save at least $s+1$. The reflected cut uses $s=P_*+q_*-h-1$ when $N_*\le h<P_*+q_*$ and requires $d_j\ge b_j-s$ if $k_j+b_j>s$. Earlier threshold bounds persist on every contracted box. Cuts remove only points already proved covered.

If the upper and lower thresholds agree, the upper corner is canonical and the top cap is constant (tested by the extreme remainders), multiply the resulting layer count by the box cardinality. At a singleton recheck the remaining rules because later contractions can make an earlier rule decisive. Test canonicity and the exact endpoint there. At $h\le21$ always descend to points when counting survivors. Every path is finite. This is an exact adaptive count even when it visits many boxes.

In the finite range the weight check gives $W<10^{33}$ and $Y<10^{37}$. In the descending recurrence $|R|\le h w_i+w_{i+1}$ on entry below the top, by the previous bounds. Thus even $R\pm h w_{i-1}\pm w_i$ fits signed 128 bits. Digits have at most $h+1$ choices. The whole box contains at most $2^8W$ tuples by telescoping the eight successive weight ratios. Total nodes are below twice that per layer and a counted block has at most $Y$ contributions. The depth bound is $8\lceil\log_2(h+1)\rceil\le120$. The code uses 128-bit totals and counters.

## 3. A lower count from the actual weights

Use [the onset notation and input identities](../onset/proof.tex). We detail the modifications because a continuation of old digits can give the wrong count. For $h\notin S$, repair the eight relation columns against the actual weights as in [the finite construction](../../../inputs.py). Append the last coordinate $-\mathbf1_{i=8}$ to column $i$. These columns form an integer kernel basis by the successive $-1$ entries and $w_1=1$.

Adjoin the zeroth coefficient $m-\sum v_i$. The augmented positive sum equals $\max(P(v),m+N(v))$, so permutations preserve the budgets. Apply the permutation $\pi_m$ of [geometry.py](../geometry.py) for the old model and omit the new zeroth coefficient. Multiply the permuted relation columns by the same unimodular matrix $U$ as there, giving columns $B$. Thus $X(y)=w\cdot\pi_1^{-1}(y)$ has precisely the trials $y+Bz$ at multiplicity one. The last row of $B$ has a single $-1$ in column eight.

Use the nine pairs in `CONTACTS` and the thirteen in `FACETS` from [geometry.py](../geometry.py). For each such pair define its inequality by

$$
u\cdot y\ge h+u_9-u\cdot Bz. \tag{1}
$$

Each inequality excludes that shift from giving a one-copy collision. Indeed $u$ is the positive support with $u_9=1$, or minus the negative support with $u_9=0$. The named support gives a lower bound even when actual signs change.

Let $Jy\ge b$ be the thirteen secondary inequalities. Use the actual top two digits of $Y-1$, namely $Q$ and $p=\lfloor(Y-1-QW)/w_8\rfloor$. Count integer points in the disjoint sets

$$
P_9=\{Jy\ge b,\ y_9\le Q-1\},\qquad
P_8=\{y_9=Q,\ Jy\ge b,\ y_8\le p\}.
$$

On the five zero classes use $L=0$. Elsewhere $L=\#P_9+\#P_8$.

### A certified enclosure and the remaining shifts

Put $G=288000$, $D=GB-hA$ for the common slope $A$ in [geometry.py](../geometry.py). Work first in $P^+=\{Jy\ge b,y_9\le Q\}$. For each coordinate objective with either sign, the function `dual` exhibits a nonnegative rational combination of the fourteen rows giving this objective. Its right side is a valid lower bound even if the associated vertex has disappeared. [model.py](model.py) checks these combinations, all actual right sides, and the following assertions separately on $[4000,10000)$ and $[10000,23324)$. The [transcript](geometry.txt) gives all endpoints $a,b'$ of the resulting enclosure for $Gy/h$, and $f_i=\max_h\lceil\sum_j|D_{ij}|/h\rceil$.

The inverse of the upper square of $A/G$ has maximum absolute row sum at most 10. If $y+Bz$ gives a collision, its coordinates have magnitude at most $h$, hence

$$
Z=\|z\|_\infty\le
\left\lfloor\frac{10(G+\max b')}{G-10\max f}\right\rfloor .
$$

Inflate the enclosure by $Zf_i$ on each side, and enumerate every $Az$ that might meet the budgets $G,G$ there. The ninth lower endpoint remains positive. In descending order each diagonal multiple must lie between the negative budget minus the current upper endpoint and the positive budget minus the lower endpoint. Charge the minimum positive and negative parts and continue. Repeating with the new maximum $Z$ gives respectively 22 and 15 shifts. For each surviving shift outside the thirteen facets, choose a signed support $c$ and certify by the same dual bounds that $c\cdot (y+Bz)$ exceeds the corresponding budget on every row. The minimum verified excess is 50. This proves the one-copy exclusion. Equal values at distinct points would similarly give $Z\le10\max_i(b'_i-a_i)/(G-10\max f)<1$, proving injectivity.

### The endpoint

All nine scaled coordinates are strictly between zero and $G$, the ninth exceeds $G/3$, the seventh lies between 16000 and 24100 and the eighth is at most 43000. Undoing the permutation bounds all original entries in magnitude by $9h$. Put $e=9h\sum_{i\le6}w_i$ and $t=\lceil24100h w_7/G\rceil+e$. The finite checks give
$$
0<\lfloor16000h w_7/G\rfloor-e\le t<w_8,\quad
\lceil43000h w_8/G\rceil+t<W,\quad t\le Y-1-QW-pw_8.
$$
Thus $X(y)$ has top digits $y_9,y_8$ and the next remainder is at most $t$. This gives exactly the displayed cut for $X(y)<Y$ in $P^+$. All counted points are above $W$, and no triple occurs here. This proves $L\le N_2$.

### Exact cone evaluation

Use [the onset chamber proof](../onset/proof.tex) for each actual right side, without assuming any permanent sign regime. The fourteen row normals in each dimension are unchanged. Their positive dependence on the first thirteen in dimension eight and all fourteen in dimension nine, with full rank on those rows, kills the recession cone. Perturb the right sides outward by $\epsilon^i$. This preserves integer points and turns every feasible basis into a simple vertex for sufficiently small positive $\epsilon$. The primitive circuit signs are the tests in [chambers.py](../onset/chambers.py). On a tie the first nonzero coefficient determines the sign. Sum all active tangent cones using [Brion's formula](https://franksottile.github.io/research/pdf/brion.pdf) and the slack-class polynomial construction of that proof.

[poly.py](poly.py) computes the rational coefficients first and inverts their denominators modulo $2^{127}-1$, checking invertibility through each modular inverse. Every compressed slack key separates the entire finite dictionary. Both true integer counts are less than $Y<2^{127}-1$ by injectivity, so reduction loses nothing. The [reverse-order checks](cones.txt) use base 73 and rational sums in place of the tabulation's base 71 and modular accumulation.

## 4. The reverse inclusion and the adaptive correction

### Reducing the canonical representatives

Fix a skip with no one-copy collision. Its canonical digits have top entry $1\le q\le Q$. Apply $\pi_1$ and reduce the first three coordinates in the order $3,2,1$ using the first three columns of $hA/G$. In scaled units the intended coordinate intervals start at $-18000,0,0$ and have lengths $A_{ii}$. The initial entries have magnitude at most $10h$. The third column on these rows is $(1,1,1)h/2$, and the first and second columns are coordinate vectors times $h$. The third reduction requires a coefficient of magnitude at most 20 and the subsequent two at most 22.

Apply the same coefficients to the actual columns of $B$ instead. This preserves $X$ and the top digit. For each row $i$ the added scaled error has magnitude at most $22\sum_{j\le3}|D_{ij}|/h$. The input checks bound these errors and the remaining canonical upper digits. Consequently, in the scaled first eight coordinates a representative lies in the box with lower and upper endpoints

$$
(-24000,-7200,-7200,-7200,0,0,0,0),\quad
(A_{ii})_{i=1}^8+(-12600,7200,7200,7200,3000,3000,3000,3000).
$$

If the nine primary inequalities (1) hold, the [onset translation identity](../onset/bridge.py) gives all nine old contact inequalities for $\pi_1^{-1}(y-B\delta)$ with the same value $X(y)$. This is an identity in the coefficients, valid with the repaired columns. The [shortest-path certificate](../../../finite/build.py) checks for each such order that the least possible value in this system is at least $Y$. Indeed the inverse expresses the weighted value as a constant plus a nonnegative combination of integer slacks divided by the determinant. A necessary congruence on the last digit fixes a residue of their weighted sum. A potential on these residues bounded on each slack edge by the corresponding weight bounds the cost of every path to that residue below. Thus a primary closure excludes a skip.

### The shared search

[cover.cpp](cover.cpp) follows the onset box proof, now using exact finite maxima over each group. Let $[a,b]$ be a scaled box of the first eight coordinates, $z$ a trial shift, $v=Az$ and $e_h=D_hz$. Use outward integral envelopes $l_i=v_i+\lfloor\min_h e_{hi}/h\rfloor$, $u_i=v_i+\lceil\max_h e_{hi}/h\rceil$ for these coordinates. With $T=101752$ and $t_h=GQ-hT$, write
$$
p_0=G-T-\left\lceil\max_h(t_h-Gz_8)/h\right\rceil,
\quad n_0=G-\left\lceil\max_h G\max(1,z_8)/h\right\rceil.
$$

These suffice because the last entry is $q-z_8$, $Q>10$ and $|z_8|\le10$. A shift covers the box if $P(b+u)\le p_0$ and $N(a+l)\le n_0$. For fixed positive terms at the worst corner, $I=\{i:b_i+l_i\ge0\}$, one can increase the positive budget to the maximum of $p_0$ and
$$
G-T+\sum_{i\in I}(u_i-v_i)-
\left\lceil\max_h(t_h-Gz_8+\sum_{i\in I}e_{hi})/h\right\rceil.
$$
For $J=\{i:a_i+u_i\le0\}$ the analogous negative alternative is
$$
G+\sum_{i\in J}(v_i-l_i)-
\left\lceil\max_h(G\max(1,z_8)-\sum_{i\in J}e_{hi})/h\right\rceil .
$$
These improvements retain the errors of one order together. Negative maxima are retained. The code uses the improvement only after depth 43.

Let $p,n$ be the resulting budgets. When only $N(a+l)-n=s>0$ is positive, restrict to $y_j G/h\le a_j+s$ for $-a_j-u_j>s$, since an increase of $s$ saves $s$ at every row. For the uncorrected envelope $n=n_0$, its own decrease suffices, allowing the test $-a_j-l_j>s$. Reflect for the positive excess. Retain the boundary in these **real** cuts. Every discarded trial simply weakens the search. No exhaustiveness of the trial list is needed here.

A contact test verifies the signs of all first eight entries on the entire box and verifies the inactive budget. The last coordinate is nonnegative for the contact shifts. Avoiding a collision then forces (1) by integrality. A negative inequality can also pass directly when its supported linear form already exceeds the budget everywhere. Force either all nine primary inequalities or all thirteen secondary inequalities. The former case has been excluded. The latter puts the representative in $P^+$ and hence in the counted sets by the endpoint test.

### Transfer to actual integer coordinates

Bisect a longest side and include the common boundary. Boxes unresolved at the transfer width are intersected with the actual integer grid by ceilings of lower bounds and floors of upper bounds, including for negative endpoints. Use the same rules with exact shifts $Bz$, budgets $h-Q+z_8$ and $h-\max(1,z_8)$, plus the contact tests. Here a surviving integer distance strictly below $s$ is at most $s-1$. Split into disjoint integer subintervals. At singleton boxes retry retained trials after the last cuts. Any unresolved singleton is recorded or causes a failed certificate. Real overlap cannot affect the count because the search proves inclusion only.

In [coverage.txt](coverage.txt), twelve disjoint groups exhaust the 14,436 ordinary orders in $[6000,23324)$. They use 135,649,472 shared boxes and 607,468,909 individual boxes, with **zero** unresolved singletons. The other 2,888 orders have maximum cost one. The partition by the size of two errors in [model.py](model.py) affects speed alone. All shared inputs obey $\sum |D_{ij}|<250G$ and $|t_h|\le100G$. With trial coefficients bounded by 10, absolute error sums in the C++ margins are below $2610G<2^{31}$. Products involving $hA$ or an endpoint times $h$ use 64 bits.

### The extra component at 4,124

A failed upper cover is inconclusive until the surviving values have been checked. The single-order mode returns each unresolved vector $a$ of eight unscaled integers. For $q=Q,Q-1,\ldots,1$ test $x=X(a,q)$ in the gap by [exact signed recursion](../../signed_cost.py). Decreasing $q$ by one decreases $X$ by $W-w_j$, where $j$ is the omitted old index in the permutation, possibly zero. Above $hW/4$ a one-copy trial has positive ninth coefficient since $W>4w_8$. Reducing it by one and adding one at index $j$ preserves the two bounds. Thus one can stop at the first one-copy hit or at the known quarter cover.

[residual.py](residual.py) verifies two copies for each additional escape and checks
$$
(x\bmod W)\bmod w_8>t
$$
with the bound from §3, excluding overlap with the region. Deduplicate the actual values across all the surviving boxes. Every such value is a genuine escape. Conversely the reduction, cuts and contact tests show that every escape outside the region occurs in the residual search. Any failed separation or aborted cover in the calculator sends the order to §2.

At 4,124 there are **6,475 unresolved vectors** but **6,492 distinct additional skips**. Counting one point per vector misses layers. The smallest extra is $979261133075789375455965329621$. The [transcript](example.txt) includes the largest, a digest of the sorted list, and four single-order controls. This is a counterexample to using the bare repaired region throughout $[4000,23324)$. Neither 4,124 nor 6,000 is asserted to be its last failure or sharp onset.

## 5. Exact scope

The direct table contains one-copy escapes, so the two subtractions in §1 matter. The signed tests in [audit.txt](audit.txt) independently check each listed point through order 21 and all lower multiplicities. Using the earlier maximum-cost theorem, the only nonzero populations on $S$ arise at the 49 exceptions of maximum cost two and the two triple orders. All 51 are in the direct computation. The previous proof supplies every remaining zero. The sums in §1 follow by addition.

The resulting lookup covers **19,561** orders below 23,324. The **3,762** remaining entries have a terminating evaluator and are absent from the exact lookup table. A region value below 6,000 alone is a lower bound. External specialist review and formal verification are pending.
