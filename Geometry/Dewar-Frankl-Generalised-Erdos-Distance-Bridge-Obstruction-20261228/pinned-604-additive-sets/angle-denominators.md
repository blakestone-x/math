# Common denominators from rotations and repeated chords

**28 December 2026 · Proposed inverse theorem for independent review**

[Plane guide](README.md) · [Effective lines](effective-lines.md) · [Consecutive chords](arcs.md) · [Local heights](local-heights.md) · [Exact checks](check_angle_denominators.py) · [Output](angle-denominators-results.txt)

## 1. A simultaneous height bound

Let $P\subset\mathbb C$ consist of $n$ distinct sites. Write $D_x$ for the number of positive distances from $x$ into $P$ and put
$$
              \rho=n^{-2}\sum_x D_x,\qquad
              J=1+\frac{\log n}{\log(1/\rho)}.
$$
Fix $0<\delta<1$. On each positive circle about each pin $x\in P$ select any subset of its targets in $P$. Assume at least $\delta n^2$ selected pin–target pairs altogether and $\rho$ sufficiently small in terms of $\delta$. Let $\mathcal U$ consist of all rotations
$$
                 u_x(y,z)=\frac{z-x}{y-x}
$$
between selected targets on the same circle, including $1$. Suppose these are algebraic. Set
$$
    k=\left\lfloor\frac{\delta}{16\rho}\right\rfloor,\qquad
    m=|\mathcal U|,\qquad m'=|\mathcal U/\mathcal U|,\qquad
    L_m=\log(2+\min(n,m/k)).
$$

We use absolute **logarithmic** heights. In a number field containing the entries, use absolute values extending the usual ones on $\mathbb Q$ and weights $\alpha_v$ equal to local degree divided by global degree. For a finite nonempty list $F$ write
$$
                 h_*(F)=\sum_v\alpha_v\max_{a\in F}\log^+|a|_v,\qquad
                 h(a)=h_*(\{a\}),
$$
with $\log^+0=0$. This is the projective height after adjoining the coordinate $1$. Put
$$
                 H=1+\max_{u\in\mathcal U} h(u),\qquad
                 B=1+h_*(\mathcal U).
$$
Thus $B$ measures the simultaneous arithmetic cost of the rotations, while $H$ only charges one at a time.

**Claim.** There is a set $A$ of at least $\delta n/2$ sites such that for any distinct $p,q\in A$, the coordinates $w_y=(y-p)/(q-p)$ for $y\in A$ belong to $\mathbb Q(\mathcal U)$ and satisfy
$$
\begin{aligned}
 h_*(\{w_y:y\in A\})\ll_\delta\;& H J^2+B L_m\\
 &+H\min\left\{
     \frac{E}{n^2k^2},\
     J^{4/3}\left(\frac{m}{k^2}\right)^{2/3},\
     \frac{J\sqrt{m'}}{k}\right\}.                                      \tag{1}
\end{aligned}
$$
Here $E=\sum_{y\ne z}s_{yz}(s_{yz}-1)$, where $s_{yz}$ counts the pins at which $z$ is the immediate counterclockwise successor of $y$ in the selected group **after the pruning in §2**. This pruning is independent of places and of $p,q$. Alternatively use the larger quantity counting all ordered pairs of distinct pins and all ordered distinct targets equidistant at both pins, without selections or circular order.

For example, suppose the selected rotations lie in $Q^{-1}\mathbb Z[i]$ for an integer $Q\ge1$. Then after a similarity $A$ lies in **one** Gaussian integer box whose log side length satisfies (1) with $H,B$ replaced by $O(\log(2Q))$. If $Q\le n^C$ for fixed $C$, the log side length is $n^{o(1)}$. It is $O_{\delta,C}((J^2+\log n)\log n)$ under either $E=O(n^2k^2 J^2)$ or $m=O(k^2 J)$, allowing dependence on those implied constants. The $n^{o(1)}$ estimate concerns the **logarithm** of the side length. It does not give a polynomial box.

A version requiring just positive probability of rotations with a common denominator is in §5. The starting point for the proof is the individual height estimate of [Effective lines](effective-lines.md). Individual bounds alone could lose a factor comparable to the cardinality when summed over places. We show that a large coordinate at a place where most coordinates are small forces a whole family of close pairs of rotations at that place. The multiplicity comes from drawing arcs on just the targets with large coordinates.

## 2. Selecting groups and normalizing

In the uniform-circle experiment draw $x,y$ uniformly distinct in $P$, then $z$ uniformly from the circle in $P$ about $x$ through $y$. If a circle has size $l$ and $a$ selected targets, it contributes $a^2/(l n(n-1))$ to the probability that both targets are selected. Thus $\Pr(u_x(y,z)\in\mathcal U)\ge\delta^2$ by Cauchy–Schwarz. Apply [Effective lines §§1,5](effective-lines.md) with parameter $\lfloor\rho^{-1/2}\rfloor$. The alternative lower bound there is impossible for sufficiently small $\rho$. Its complexity parameter is $O(J)$. In one normalization all sites with $D_x\le c_\delta n$ have coordinates in $\mathbb Q(\mathcal U)$ of height $O_\delta(H J^2)$ for some $c_\delta>0$. The same bounds hold on changing the normalization to any two of these sites, by the usual sum, product and quotient estimates for heights.

First remove sites with $D_x>c_\delta n$ on both sides. This costs at most $2\rho n^2/c_\delta$ arms. Repeatedly remove targets with current degree below $\delta n/8$ and groups with fewer than $k$ remaining targets. These deletions cost at most $\delta n^2/8$ and $k\rho n^2$ respectively. At least $\delta n^2/2$ arms survive. Take their targets as $A$ and their pins as $X$, using the surviving groups for $s_{yz}$. Every $y\in A$ now occurs at at least $\delta n/8$ pins and all used groups have size at least $k$. Fix $p,q\in A$ as in §1. We have
$$
                     h(w_y)\ll_\delta H J^2\quad(y\in A\cup X).            \tag{2}
$$

At each place $v$ write $M_v=\max_{y\in A}\log^+|w_y|_v$. Let $c_v$ be the $(1+\lfloor\delta n/16\rfloor)$-th largest value of $\log^+|w_y|_v$ on $A\cup X$. Then
$$
       \sum_v\alpha_v c_v\ll_\delta H J^2,\qquad
       \#\{x\in X:\log^+|w_x|_v>c_v\}\le\delta n/16.                       \tag{3}
$$
The first inequality follows by summing the pointwise bound by $16/(\delta n)$ times the sum on $A\cup X$ and using (2). Define
$$
       d_v=(M_v-c_v)_+,\qquad
       b_v=\mathbf1_{v\mid\infty}+\max_{u\in\mathcal U}\log^+|u|_v.
$$
The set of rotations is closed under inversion, so $e^{-b_v}\le |u|_v\le e^{b_v}$, and $\sum_v\alpha_v b_v=B$.

## 3. A family of large targets at a single place

Fix a place with
$$
                             d_v>C_\delta L_m b_v                         \tag{4}
$$
for a sufficiently large constant. Temporarily omit the subscript $v$ and write $M=c+d$. Call a pin interior if $\log^+|w_x|_v\le c$. Every $y\in A$ still occurs at at least $\delta n/16$ interior pins.

For integers $j\ge0$ with $4jb\le d/2$ set
$$
                    T_j=\{y\in A:\log^+|w_y|_v\ge M-4jb\}.
$$
If $y\in T_j$ occurs at an interior pin, its whole group is contained in $T_{j+1}$ whenever $4(j+1)b\le d/2$. Indeed
$$
                      w_z=w_x+u_x(y,z)(w_y-w_x).
$$
At a finite place $|w_y-w_x|_v=|w_y|_v$ and the second summand dominates the first. At an infinite place $|w_y-w_x|_v\ge |w_y|_v/2$ and $|w_z|_v\ge e^{-b}|w_y|_v/4$, using (4). This proves the assertion even when $b=0$, in which case all the $T_j$ agree.

There is an index $j\ge1$ in this range with
$$
                     t=|T_j|,\qquad |T_{j+1}|\le 2t,\qquad
                     4(j+1)b\le d/2.                                    \tag{5}
$$
To see the dependence on $m$, take one $y\in T_0$. At its interior pins it has at least $(\delta n/16)(k-1)$ partners counted with repetition, all in $T_1$. For fixed distinct $y,z$, a rotation $u\ne1$ determines $x=(z-uy)/(1-u)$ uniquely. Hence $|T_1|\gg_\delta nk/m$, as well as $|T_1|\ge1$. There can be only $O_\delta(L_m)$ consecutive doublings from there. Take $C_\delta$ in (4) large enough to allow this many steps and one further step.

Use **all** surviving groups at interior pins which meet $T_j$. They use at most $2t$ vertices and at most $2nt/k$ circles by (5). Draw the directed consecutive arcs of these groups, in their original surviving circular orders. There are at least $\delta nt/16$ arcs. Every arc here is among the ones counted by the original $s_{yz}$, since we select whole groups.

We give the multiplicity detail. For any $R\ge1$, the arcs in this drawing with ordered multiplicity at most $R$ number
$$
                   O\left(Rt+(R n^2 t^4/k^2)^{1/3}\right).                \tag{6}
$$
Indeed the undirected multiplicity of this subdrawing is at most $2R$ and the crossing count is $O((nt/k)^2)$. Arcs on one circle have disjoint interiors and different circles meet at most twice. Contacts and arcs through unrelated vertices can be separated as in [Consecutive chords §2](arcs.md), which also proves the multigraph crossing estimate used in (6).

Take $R=\eta\min(n,nk^2/t)$ for sufficiently small $\eta=\eta(\delta)>0$. This is at least one for sufficiently small $\rho$. The bound (6) is less than half the displayed lower bound on the arc count. Each bisector contains at most $2\rho n+1$ pins, since some pin has at most $\rho n$ circles and each circle meets a line at most twice. Thus $t\le k^2$ is impossible, as it would give multiplicity above $\eta n$. We obtain both facts below.

* Some ordered pair $y,z$ occurs at $\gg_\delta nk^2/t$ interior pins in the drawing.
* There are $\gg_\delta n^2 k^2$ ordered pairs of distinct interior pins $x,x'$ with a common ordered arc $y,z$, counting all such arcs. Indeed at least half the arcs have multiplicity exceeding $R$ and each of those has at least $R/2$ other occurrences for $k$ large.

For each such coincidence, $u=u_x(y,z)$ and $u'=u_{x'}(y,z)$ are distinct. The identity
$$
                     u-u'=\frac{(w_x-w_{x'})(u-1)}{w_y-w_{x'}}
$$
shows that
$$
                 |u-u'|_v\le e^{-d/3},\qquad |u/u'-1|_v\le e^{-d/4}.       \tag{7}
$$
In fact $|w_y|_v\ge e^{c+d/2}$ and both pins have absolute value at most $e^c$. The bound for the difference before absorbing constants is $\exp(-d/2+b)$ at finite places and at most $8\exp(-d/2+b)$ at infinite ones. Use (4) and enlarge $C_\delta$ if needed.

## 4. Summing the costs

Sum in this section just over the places satisfying (4), using the choice $t_v$ in (5). By (2) we have
$$
                 \sum_v\alpha_v d_v\, t_v/n\ll_\delta H J^2.              \tag{8}
$$
Indeed the $t_v$ targets each have $\log^+|w_y|_v\ge d_v/2$. For any nonzero algebraic $a$ the sum of its weighted negative log contributions is $h(a)$ by the product formula. Both $h(u-u')$ and $h(u/u'-1)$ for distinct rotations are $O(H)$.

First sum the negative log contributions in (7) over the $E$ ordered coincidences of arcs. At each place under consideration at least $\gg_\delta n^2k^2$ such coincidences contribute $\ge d_v/3$ each. Therefore
$$
                    \sum_v\alpha_v d_v\ll_\delta H E/(n^2k^2).            \tag{9}
$$
Alternatively use just the single arc with $\gg_\delta nk^2/t_v$ pins, which may depend on the place. Its rotations at these pins are all distinct. They give $\gg_\delta (nk^2/t_v)^2$ distinct ordered pairs of rotations with the first property of (7). Fixing one of them as denominator gives $\gg_\delta nk^2/t_v$ distinct nonidentity quotient values with the second property of (7). Sum over the $m(m-1)$ ordered pairs or over the $m'-1$ nonidentity quotients to obtain
$$
 \begin{aligned}
               \sum_v \alpha_v d_v(n/t_v)^2&\ll_\delta H m^2/k^4,\\
               \sum_v \alpha_v d_v(n/t_v)&\ll_\delta H m'/k^2 .
 \end{aligned}                                                           \tag{10}
$$
Hölder with (8) to power $2/3$ and the first line of (10) to power $1/3$ gives the second option in (1). Cauchy–Schwarz with (8) and the second line gives the third. Together with (9) this bounds the cost of the places in (4). The other $d_v$ cost $O_\delta(B L_m)$ and the $c_v$ cost $O_\delta(HJ^2)$ by (3), proving (1).

## 5. Common denominators, probability and scope

If $\mathcal U\subset Q^{-1}\mathbb Z[i]$, the rotations have modulus one at the infinite place of $\mathbb Q(i)$ and absolute value at most $|1/Q|_v$ at every finite place. Therefore $H\le B\le1+\log Q$. Also
$$
                        m\le 4\prod_{\substack{p^e\parallel Q\\p\equiv1\bmod4}}(2e+1)
$$
by factoring Gaussian integers of norm $Q^2$. This is $Q^{o(1)}$ as $Q\to\infty$ by the divisor bound. By §2 all $w_y$ for $y\in A$ are Gaussian rational. A least common Gaussian denominator $D$ has $\log|D|=\sum_{v\nmid\infty}\alpha_v M_v$, by taking the largest pole order at each Gaussian prime. Thus every $D w_y$ is a Gaussian integer of modulus at most $\exp(h_*(\{w_y:y\in A\}))$. This gives the box and estimates in §1.

If just $\Pr(u_x(y,z)\in V)\ge\delta_0>0$ in the uniform-circle experiment for an algebraic set of rotations $V$, choose in each circle a reference target maximizing the number reached by rotations in $V$ and select the reached targets. Averaging a uniform reference shows that at least $\delta_0 n(n-1)$ arms are selected. Apply (1) with $\delta=\delta_0/2$. Here $\mathcal U\subset V/V$, so for $V\subset Q^{-1}\mathbb Z[i]$ the result uses $Q^2$ in place of $Q$, by conjugation on the unit circle. There is no requirement on the other angles.

When **all** positive-circle rotations were used from the outset one can also bound a simultaneous denominator for the other low-distance pins at an extra cost. For a fixed $C>0$ let $F=\{x:D_x\le C\rho n\}$. Each such pin has a circle containing $\gg_{\delta,C} k$ sites of $A$ by pigeonholing. With a fixed target $y$ on this circle and $z$ varying over the others in $A$, the equations
$$
                 w_x=(w_z-u w_y)/(1-u)
$$
use $\gg_{\delta,C} k$ different $u\in\mathcal U\setminus\{1\}$. In particular $w_x$ lies in the same field. At a place $v$, take the pin in $F$ of largest absolute value if $F$ is nonempty. For each of its rotations just obtained,
$$
                 \log^+|w_x|_v\le M_v+b_v+\log^+ |1-u|_v^{-1}.
$$
Average the last term over these rotations and majorize their sum by the sum over all $u\ne1$ in $\mathcal U$. This gives
$$
             h_*(\{w_x:x\in F\cup A\})\le h_*(\{w_y:y\in A\})
                                   +B+O_{\delta,C}(H m/k).
$$
One can use $\rho=\max_xD_x/n$ throughout instead, taking $C=1$ here to include all sites. All uses of $\rho$ in the proof require only an upper bound on $n^{-2}\sum_xD_x$.

The [finite diagnostic](check_angle_denominators.py) checks pole levels, whole groups, multiplicity and the two local identities on rational examples. It also enumerates small angle sets and checks a Gaussian common denominator with different poles on the two sides of a split prime. See the [recorded output](angle-denominators-results.txt). These examples do not verify the asymptotic estimates.

The bound uses arithmetic information about rotations and gives no unconditional resolution of [Erdős 604](https://www.erdosproblems.com/604). Even for polynomial $Q$, an integral box of the size obtained here need not support any density estimate used in the periodic-grid proofs. An open step is to exploit simultaneous closeness of the rotations along many **different** chords at the same place, to reduce the dependence on the multiplicity moment or on $m$.
