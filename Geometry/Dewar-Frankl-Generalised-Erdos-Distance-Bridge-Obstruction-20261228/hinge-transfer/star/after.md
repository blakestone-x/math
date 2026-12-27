# Three-arm stars after the first sieve

**Conditional proof for review.** Write $N_\star$ for the number of ordered triples of lengths on injective copies of the three-arm star in $P\subset\mathbb R^2$, $n=|P|$, $L=\log(2n)$. Suppose
$$
 N_\star\le C n^3/L^{3/2}. \tag{1}
$$
All section numbers above 10 refer to [Price v1](https://hexagonmath.org/pdf/2612.03581v1). We assume the intermediate arithmetic, incidence and box arguments specified below, including the two-orientation comparison estimate. The initial input is the height-compressed setting and **retention** of [the first sieve](../direct-sieve.md), §§1–2, with the checks in §5 there. In particular we need the retained family and its multiplier list in each discriminant case. We do not assume a bound on the total number of lengths. This note does not establish compression or retention from (1).

Under these inputs a positive fraction of the points lie in a bounded-parameter box and $N_\star\gg_C n^3/L^{3/2}$. The main step is a mixed comparison estimate. In §28 one arm will come from the given rectangles, averaged over all choices of sides. The other two arms will come from the entire square for a single fixed choice.

## 1. Pin matrices

For nonnegative weights $u(x,y)$ on directed nonzero segments define
$$
 d_u(x)=\sum_y u(x,y),\qquad
 p_{u,r}(x)=\sum_{y:\,|x-y|=r}u(x,y),\qquad
 D_u=\sum_r p_{u,r}p_{u,r}^{t}.
$$
If the index $r$ includes an additional label we call this the colored matrix. Its sum of entries counts weighted equal-color comparisons. All these matrices are positive semidefinite. We use $\mathbb E$ for expectation at a uniform pair $(x,x')\in P^2$, and powers inside such expectations are entrywise.

For uncolored $u$, and $v$ carrying at most $B$ labels per length, let $D_v$ be colored. Then
$$
 \left(\sum_x d_u(x)d_v(x)^2\right)^2
 \ll B^2 N_\star n^2\,\mathbb E[D_u D_v^2]. \tag{2}
$$
Indeed count triples of arms allowing coincident leaves. An ordered list of their distinct lengths, in order of first appearance, extends to an injective star by choosing additional unused leaves when $n\ge4$. The original triple can be recovered from the extended record and a map from its three positions to positions in the extended record. Hence there are at most $27N_\star$ length records, each admitting at most $B^2$ label pairs. Apply Cauchy–Schwarz to their total weights. The sum of squared weights is exactly the comparison count on the right before the support factor. With all three arms colored the same argument uses $B^3$ and $\mathbb E[D_v^3]$.

Let $u=\mathbb E_i u_i$ for a probability law on segment weights, with $D_u$ uncolored and $D_i$ the colored matrix of $u_i$, at most $B_1$ labels per length for each $i$. Then
$$
 D_u\preceq B_1\,\mathbb E_i D_i.
$$
Test against an arbitrary real vector, use Jensen at each length, then Cauchy–Schwarz on the labels for the given choice. The entrywise cube of $D_v$ is positive semidefinite since it is the Gram matrix of third tensor powers. Taking its trace pairing with the last inequality and using Hölder twice gives
$$
 \begin{aligned}
 \mathbb E[D_uD_v^2]
 &\le (\mathbb E D_u)^{1/3}
         (\mathbb E[D_uD_v^3])^{2/3}\\
 &\le (\mathbb E D_u)^{1/3}
 \left[B_1(\sup_i\mathbb E D_i^4)^{1/4}
             (\mathbb E D_v^4)^{3/4}\right]^{2/3}. \tag{3}
 \end{aligned}
$$
In particular the small first moment can be that of the **average multiplicities**. Every fourth moment uses just one choice. Equations (2) and (3) require neither symmetry of the segment sets nor compatible labels across different choices.

## 2. Passing segments in a box

Take a box as in [the terminal estimate](../terminal-hinges.md), with parameter $T$ sufficiently large, $d\le(\log T)^3$, $T^{112}\le\sqrt L$. Use the three imports there from §§26–27 with $X=T^{100}$, survival product $\omega$, and any fixed choice of sides. There are boundedly many labels per length. For **any** subfamily of the surviving segments, let $D$ count same-color comparisons and put $F=D/(n\omega)$. We claim
$$
 \mathbb E F^3\ll T^{348},\qquad
 \mathbb E F^4\ll T^{574}. \tag{4}
$$
In fact, the selected-pair bound (4) of the terminal estimate and its single-rotation bound with $m=n$ give, for the entry of rank $j$ in decreasing order, $\gamma=j/n^2$,
$$
 F^*(j)\ll\min\{T^{116}\gamma^{-1/4},\ \exp(T^{108})\gamma^{-1/20}\}.
$$
For the latter estimate sum the single-rotation bound $O(\omega n^3\gamma^{19/20})$ over the list and divide by $j n\omega$. Both estimates hold under restriction by nonnegativity. The first suffices for the third moment. For the fourth, integrate the decreasing upper bounds on $0<\gamma\le1$. Below $e^{-T^{110}}$ the second costs $O(\exp(4T^{108}-(4/5)T^{110}))$. Above it the first costs $O(T^{464+110})$. Thus the fourth moment has no loss depending on $\log n$.

Take all survivors $v$ with $\sum_x d_v(x)\gg\omega n^2$. By convexity $\sum_x d_v(x)^3\gg\omega^3n^4$. Apply the three-colored version of (2) and (4) to get
$$
 N_\star\gg n^3\omega^3 T^{-348}
 \gg n^3 L^{-3/2}T^{-198}, \tag{5}
$$
since $\omega\gg T^{50}/\sqrt L$. By (1), $\omega\ll_C T^{116}/\sqrt L$, implying (27.2) as in [the iteration](../iteration.md), §1.

## 3. Constructing and improving a box

Use [the modified box construction](../improve.md), §§1–3 and 5, replacing the hinge hypothesis by (1). We check the change in §22.6 both at the first application and in §32. Let $m=|Z\setminus\mathcal E|=\lambda\omega_* n^2$. Normalize its same-color matrix by $n\omega_*$ and write it as $F=F_0+F_e$ for the main and error comparisons of that note. We have
$$
 \mathbb E F_0^3\ll R^{0.63},\qquad
 \mathbb E F_e\ll_A R^{-A}\text{ for every fixed }A,\qquad
 \mathbb E F^{7/2}\ll R^{O(1)}.
$$
The first uses the selected-pair estimate (3) there with $v=R^{0.21}$ and $M=O(1)$. The second is (6) there. For the last use its full list and parameter $V\le R^{O(1)}$ in (3), then integrate the rank bound with exponent $7/2<4$. Hence
$$
 \mathbb E F_e^3\le(\mathbb E F_e)^{1/5}(\mathbb E F^{7/2})^{4/5}=o(1)
$$
by choosing $A$ sufficiently large. In particular $\mathbb E F^3\ll R^{0.63}$.

Use all three arms in $Z\setminus\mathcal E$, with at most $R^{0.04}$ labels per length. The total mass of triples is at least $m^3/n^2$. As in (5),
$$
 N_\star\gg \lambda^6\omega_*^3 n^3 R^{-0.63-0.12}
 \ge \lambda^6 n^3 L^{-3/2} R^{0.45},
$$
using $\omega_*\sqrt L\ge R^{0.4}$. Therefore $\lambda\ll_C R^{-0.075}$. This is precisely (2) of the modified construction, also sufficient for its stronger conclusion in §32.4. Under its stated inputs the remaining parts of §§22.6–22.7 apply. In the first application take $\delta_0=10^{-13}$ and any fixed $0<a\le\delta_0/1000$ as in [the first sieve](../direct-sieve.md), §5. We obtain the initial positive-density box with parameter $L^{\delta_0/2}$ after relabeling.

## 4. Rectangles in §28

Use the box regime $T\le L^{\delta_0}$, $G=10^8$, $S=T^G$, $Y=T^{1000}$, and the notation $F,\rho,w,Q_w,\eta,\mu_*,\omega_*$ of [the iteration](../iteration.md), §3. Thus $F$ consists of ordered nonzero segments of a union of at most $\exp(T^{200})$ disjoint rectangles, $\rho=|F|/n^2\ge S^{-0.02}$, and $\eta n^3L$ counts unweighted ordered length comparisons in $F$. We have
$$
 Q_w=\sum_r\left(\sum_{e\in F:\,|e|=r}w(e)\right)^2,\qquad
 \sum_F w\gg\rho n^2\omega_*,\qquad \omega_*\gg L^{-1/2}.
$$
Here the mass estimate is (28.3). The needed line bound holds since $h$ collinear points give $(h-1)(h-2)(h-3)$ records at an extreme pin. This also rules out a real field for large $n$. Use (27.2) from §2 above for (28.2). For the energy take the strengthened two-orientation bound of [the path argument](../next/pathmarks.md), §4.1,
$$
 Q_w\ll n^3 L\omega_*^3
      (\eta^{3/13}+e^{-T^3}+L^{-0.015}). \tag{6}
$$
The exponent matters here. In §28.6, $p=13/10$ gives $\sum_f k_f^2 q_f^p\ll n^3\sum_{1\le j\ll L}(L/j)^{39/40}\ll n^3 L$ over $k_f\ge2$ by dyadic motion counting. Hölder on $\sum q_f C_f$ therefore gives the power $1-1/p=3/13$. The exceptional domains retain the original fifth moment, and the second orientation uses the new bound with $q_g=O(1)$ on $k_g\ge n^{1/10}$, as detailed in that argument.

Set $T'=T^{10}$ for this step, so $(T')^{100}=Y$ and $(T')^{112}\le\sqrt L$. Choose sides uniformly and independently, calling the choice $i$. Use indicators $u_i$ for the segments of $F$ passing this test, satisfying the numerical hit and line cutoffs of §28.1 and surviving §27.1 at $T'$. Before the §27.1 exclusions the survival probability on $F$ is exactly $w$. They cost $O(\omega_* n^2 e^{-T'})$ for each choice. Thus $u=\mathbb E_i u_i$ satisfies
$$
 \sum_x d_u(x)\gg\rho n^2\omega_*,\qquad
 n^2\mathbb E D_u\le Q_w.
$$
The second inequality follows by summing the squares of the averaged counts at each length.

Fix any one choice for the two other arms. Use as $v$ **all** its nonzero passing segments in the whole square surviving §27.1, with the §27.2 labels. We claim
$$
 \sum_x d_u(x)d_v(x)^2\gg \rho\,n^4\omega_*^3. \tag{7}
$$
Indeed let $A=\{x:d_v(x)<n\omega_*/2\}$ and $b=|A|/n$. By the lower bound (26.5) on $A\times P$, followed by the exclusions and diagonal deletion,
$$
 b/2\ge 0.9 b-O(e^{-Y/2}\sqrt b+e^{-T'}+1/(n\omega_*)).
$$
Hence $b\ll e^{-T'}$ in this regime. For each $i$, (26.6) gives $\sum_{x\in A}d_{u_i}(x)\ll n^2\omega_* b^{19/20}$. This remains true on averaging and is negligible against the retained mass since $\rho\ge T^{-0.02G}$. The complementary pins prove (7).

Put $a_0=Q_w/(n^3\omega_*)$. Normalize each matrix by $n\omega_*$. By (3) and (4) at $T'$ the right mixed moment satisfies
$$
 \frac{\mathbb E[D_u D_v^2]}{(n\omega_*)^3}
 \ll a_0^{1/3} T^{11480/3}.
$$
All label counts are bounded. By (1), (2) and (7) the left side is at least a constant times $\rho^2(\omega_*\sqrt L)^3$. Cubing and substituting $a_0$ gives
$$
 \frac{Q_w}{n^3 L\omega_*^3}
 \gg_C \rho^6(\omega_*\sqrt L)^7 T^{-11480}
 \gg_C S^{-0.12-11480/G}. \tag{8}
$$
If $\eta\le S^{-0.60}$, (6) instead gives $O(S^{-1.8/13})$ since $S\le L^{0.001}$. As $0.1201148<1.8/13$, we recover Proposition 28.1 at its original threshold for sufficiently large $T$. The use of two unrestricted arms in (7) is what keeps the sixth power of $\rho$ in (8).

## 5. The deletion in §30.3 and termination

Use §29 and §§30.1–30.2 with the original box-regime thresholds as in [the iteration](../iteration.md), §4. Return to the original $T$, $X=T^{100}$ and $\omega$. Among the surviving passing segments for one choice, let $u$ indicate the union of length classes of size at most $nT^{-1200}$ and put $m=\sum_x d_u(x)=z\omega n^2$. Use this family on all three arms and its colored version as $v$. The normalized uncolored mean satisfies
$$
 \frac{\mathbb E D_u}{n\omega}\le\frac{mnT^{-1200}}{n^3\omega}=zT^{-1200}.
$$
By (3)–(4), the normalized mixed moment is $O((zT^{-1200})^{1/3}T^{1148/3})$. By (1)–(2) and $\sum_x d_u(x)^3\ge m^3/n^2$ it is $\gg_C z^6(\omega\sqrt L)^3$. For $z>0$ this gives
$$
 z^{17}\ll_C T^{-52}(\omega\sqrt L)^{-9}\ll T^{-502}.
$$
Thus the deletion costs $o(\omega n^2/(\log T)^{14})$. Only $O(n\omega T^{1200})$ lengths remain by the full passing count. As in the iteration, use the per-length estimates with $\xi/2$ to absorb $T^{1200}$ inside $\exp(T^{\xi/10})$. This gives the same displacement-list allowance and both common-neighbor arguments of §30.3 apply.

Follow [the iteration](../iteration.md), §§5–6, using §3 above for §32.4. In particular each step replaces $T$ by $\sqrt T$ with relative loss at most $C_1/(\log T)^4$. Given an initial fraction $c$, use $C(2/c)^3$ as a uniform bound in (1) while at least $c/2$ of the original points remain, allowing a fixed further factor for internal relabelings. The sum of the losses down to a sufficiently large fixed terminal threshold is at most $1/2$ by the geometric series in reverse order. The resulting bounded-parameter box on a positive fraction gives the lower bound by (5) and bounded additive doubling by the packing argument there. This conclusion remains conditional on the initial retention and the intermediate inputs stated above.
