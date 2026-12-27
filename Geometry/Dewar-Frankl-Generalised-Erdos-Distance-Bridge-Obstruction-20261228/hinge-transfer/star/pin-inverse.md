# An inverse statement for small pinned counts

**Conditional research draft · 27 December 2026.** This goes beyond the loss $L^\epsilon$ in [coarse pins](coarse-pins.md). We use that note's assumptions, in particular the intermediate steps in [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the proposed polylogarithmic pinned bound in [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). References above §10 are to Price. We make no graph-count assumption in the main argument.

Assume the [short-list condition or auxiliary path condition](all-trees.md) on a fixed positive fraction. For every fixed $\delta>0$ there is $\eta>0$ such that we propose the following alternative, with $N$ the original size and $L_N=\log(2N)$.

* Either $\sum_x D_x(P)\gg N^2/L_N^{1/2-\eta}$,
* or a positive fraction lies, up to similarity, in a Price box of parameter at most $L_N^\delta$ and degree at most $200(\log L_N)^2$ up to an absolute constant.

In particular, under the list hypothesis a sequence with $\sum_xD_x=O(N^2/\sqrt{L_N})$ must have such a fraction for **each fixed** $\delta>0$. The fraction can depend on $\delta$. This does not give a bounded box. The proof uses two size scales. A large one gives a surplus of segments, and a small one controls the number of times a pin and radius can be counted.

## 1. Preparing the segments

Use [two scales](two-scales.md) and then [coarse pins §1](coarse-pins.md). Relabel the compressed positive fraction $P,n,L$ with $L=\log(2n)$. Let $\lambda$ be the fixed parameter of the area estimate used for compression. Fix
$$
 0<a<\min(10^{-5}\lambda,\delta/100),\quad R=L^a,\quad
 Q=R^\sigma,\quad Z=Q^{0.02},\quad X=L/(\log L)^{10},
 \qquad 0<\sigma<0.01/(4+C_{\rm p}).
$$
Take $0<\rho<10^{-14}a\sigma$ sufficiently small for compression. Write $U=P-P$, $d=[K:\mathbb Q]$ and use the same integral coordinates as in that note. Let $H_D=\log D_K$ be the log field discriminant. We use the following preliminary parameters $P_*$.

| Case | $P_*$ | Additional band of full avoidance |
|---|---|---|
| $H_D\le Q^{0.1}$ | $Q$ | $Q^{0.1}<\log p\le Q^{0.6}$ |
| $H_D>Q^{0.1}$ | $Z$ | none |

Use $S_0$ of §25.1 at $P_*$ throughout each case, including for the tests at $R$. This set includes the exceptional primes that would be obtained from the narrower collection of generators of widths $\ge\exp(R^{0.4})$. By §§25.1–25.2 impose the preliminary exclusions at $P_*$. Use [coarse pins §1](coarse-pins.md) with $j_0=\lceil(\log Q)/10\rceil$ in both cases, giving at most $Q^{0.1}$ labels at a given length for the vector of orders off $S_0$ above $\log p>X$. In what follows an error called negligible in the full square is $O_D(n^2 L^{-D})$ for every fixed $D$. These preliminary deletions are negligible. Impose all edge exclusions in both orientations.

If $H_D<R^{0.8}$, impose one-sided avoidance off $S_0$ for $R<\log p\le X$ as in [coarse pins §5](coarse-pins.md). Also impose full avoidance of all degree-one ideals, including fixed ones, in the indicated band when present. If $H_D\ge R^{0.8}$ use no tests. Let $\omega$ be the product of their independent avoidance factors. Then
$$
                   \omega\sqrt L\gg R^{1/2}Q^{-1/2}.           \tag{1}
$$
Indeed the main interval costs at most its half reciprocal sum in the log estimate of (23.1) up to a bounded error, and the extra band costs at most $\frac12\log Q+O(1)$. Each interval starts above the required discriminant scale when used.

On all products of subsets of relative size at least $\exp(-P_*^{0.02})$ the full passing fraction before deletions is $\omega+O_D(L^{-D})$ for every fixed $D$. Repeat the Bonferroni argument of [coarse pins §3](coarse-pins.md) with $\lambda'=P_*^{0.05}$ and $s=P_*^{0.02}$ in §24. All tested primes exceed $\exp(P_*^{0.1})$. The repetition error $\exp(-P_*^{0.1}/2)$ off the diagonal absorbs the two subset costs and the log contribution $O((\log L)^3\log(2+dH_*))$ of the monomials. The upper cutoff still satisfies $X(\log L)^3=o(L)$. For the no-test case the assertion is immediate.

From this point distinguish the main avoidance interval above $R$ from the extra band. Apply every comparison argument and displacement deletion to the edges passing the main test only and surviving the preliminary deletions. The extra band will be used only to select seeds (and to count their density). Call the length together with its label the color. For all comparisons of one color we may require
$$
 h(u)\le R^2,\qquad
 \text{the joint list of orders at }p\le R^J
 \text{ has size }\le \exp(P_*^{0.1}),\qquad J=(d+2)^{10}\lceil\log R\rceil . \tag{2}
$$
Here $u$ is the ratio of the two displacements. For the small-prime list use §25.1 at $P_*$, since $J\log R=P_*^{o(1)}$. For the height condition in the avoidance case repeat §25.1(2) up to $\log p\le R$ with cutoff $\lceil R^{0.01}\rceil$ on the number of hit primes, keeping the original $S_0$. The factorial estimate is valid since $\beta_1$ is a unit off $S_0$ and $R^{1.01}=o(\log M_1)$. The resulting list of ratios has size $\le\exp(R^{1.1})$ as all orders above $R$ off $S_0$ are fixed within a color. Use [weighted (2)](weighted.md) to delete sources of ratios on the list of height $>R^2$. In the no-test case use [coarse pins §4](coarse-pins.md) through the height restriction with rotation cutoff $R$ and $S=S_0\cup\{p:\log p\le R^{0.1}\}$. The primary order list through $R^{0.1}$ has log size $\le R^{0.13}$ by the same factorial argument. The underlying good-product bound (25.2) at $P_*$ suffices since $b_*X=o(L)$, and $H_D\le L^{1-c+o(1)}$ for fixed $c>0$. This gives the same height conclusion. All these deletions are negligible.

## 2. Removing sources instead of counting comparisons

Use §22.2 with the definition of significant unchanged. Thus $h(u)\le R^2$ and some translation gives at least $n\exp(-R^4)$ matches for that rotation. Write $E$ for the field generated by the significant rotations. We first remove all sources participating in any comparison in (2) with a nonsignificant rotation.

Indeed put $W_u=U\cap u^{-1}U$. Since $W_u$ lies in $U$ and $uW_u$ in $U$, the triangle estimate through $uW_u$ gives
$$
   |P-uP|\le |P-uW_u|\,|uW_u-uP|/|W_u|
       \le n^2\exp(O(\kappa))/|W_u|,
   \qquad\kappa=\max(1,\log(|U|/n)).
$$
The largest match count at that rotation is at least $n^2/|P-uP|$. Consequently $|W_u|\le n\exp(O(\kappa)-R^4)$ for each such nonsignificant rotation. There are at most $\exp(O(d^2(R^2+1)))$ rotations in this height range. Deletion of all edges with those nonzero differences costs a negligible amount, using at most $n$ edges per displacement. This step matters for pins, where a small total comparison count alone could still include many comparisons at the very same pin.

Form $W_*,W_0,\psi,\varphi$ and the relation cutoff $H\ge\exp(R^5)$ as in §22.3. Use the middle rotation argument of §§22.4–22.5 with lower height cutoff $F_0=P_*^{0.2}$ and the list in (2). For clarity, those bounds continue to discard at most $n\exp(-P_*^{0.18})$ exceptional pairs of rotation and displacement. The rank, log offset count and log doubling are $O(L^\rho)$. The prescribed primes in (22.10) number at most $R^{12}$, and $dR^{12}(R^J)^{-c_1/(8d)}=o(1)$ for any fixed $c_1>0$. The other primes still have the summable weights of (22.11), since the upper height cutoff and long widths are unchanged. The fixed-ideal log cost $O(d^2+d\log(2+R^2))$ and the log list cost $P_*^{0.1}$ are absorbed by $c_1 F_0/(8d)$. These are exactly the summation checks in [two scales §3.3](two-scales.md) with the original large thresholds of §22.3. Delete all corresponding source edges, at negligible cost.

Call the remaining edges clean. At each clean source outside the original relation $\mathcal E$ of (22.12), every comparison to a clean edge of the same color therefore has ratio in $E$ of height at most $F_0$. If $\dim_E W_0\ge2$, take $\mathcal E$ empty. By the lifting and classification in §§22.4–22.6 the assertion holds for comparisons at arbitrary centers, in particular when the pin is fixed.

## 3. Enlarging the structured relation

We will create new pairs by joining neighbors. We must guarantee that these new pairs still fall outside $\mathcal E$. Define $\mathcal E^+$ to be empty for $\dim_E W_0\ge2$. Otherwise use the fixed representations $p=s_p+\alpha x_p$ from §22.1. Put $(p,q)\in\mathcal E^+$ if $s=s_p-s_q$ has a lift $c\in E^r$ such that
$$
 \alpha c=s,\quad m c\in\mathcal O_E^r,\quad
 1\le m\le e^{R^4}\text{ an integer},\quad
 |\sigma(m c_i)|\le e^{R^4}M_i\ \text{for all }i,\sigma,\qquad
 \psi([c+x_p-x_q])=0.                                      \tag{3}
$$
Here $\sigma$ inside the absolute value denotes an embedding. This contains the original relation by §22.4. It is symmetric by negation. Two allowed lifts of one offset difference have equal class, since clearing their difference gives a relation of coordinate bounds $\le 2e^{2R^4}M_i$ inside the cutoff defining $W_*$. Thus on the partition by $(s_p,\psi([x_p]))$, the enlarged relation is a union of products, with at most $|A_0|$ partner parts per part, where $A_0$ is the set of offsets. Fixing the other offset determines the other projection if a lift exists.

If at least a fixed positive multiple of $\omega n^2$ clean ordered edges passing also the extra band when present belong to $\mathcal E^+$, then $|\mathcal E^+|\gg n^2$. Indeed products with a side below relative size $\exp(-P_*^{0.02})$ have total area at most $2|A_0|\exp(-P_*^{0.02})=o(\omega)$ by summing first over their opposite sides. For all larger products use the uniform upper bound of §1. Fix a second endpoint with at least the average number of partners. Apply §22.7 with (3) replacing its bounds on $c$. Multiplication by $m$ now clears into $\Lambda\cap W_0$, and the body increases by at most $\exp(2R^4)$ before projection to the line. This adds at most $2dR^4$ to the log volume, so the original $R^{20}$ parameter still suffices for these partners, up to fixed volume factors for relabeling. This is the box alternative.

We record a useful implication of (3). If $x,y,z$ are distinct, $u=(z-x)/(y-x)\in E$, $h(u)\le Q^{0.25}$, and $(z,y)\in\mathcal E$, then $(y,x)\in\mathcal E^+$. Indeed write $t=c+x_z-x_y$ using the original §22.4 lift, so $[t]\in W_0$ and $\alpha t=z-y$. Now
$$
             c_1=t/(u-1)-(x_y-x_x)
$$
lifts $s_y-s_x$ and has the required projection after adding $x_y-x_x$. The original lift has log clearing and size costs at most $R^3$ in units of the widths. The scalar $1/(u-1)$ has height at most $Q^{0.25}+d\log2$ and can be cleared by its denominator norm with log magnitude at most twice this height at each embedding. Thus the new costs are at most $R^4$. This proves the implication.

## 4. Counting radii outside the relation

It remains to treat the case of $\gg\omega n^2$ clean ordered edges passing also the extra band when present outside $\mathcal E^+$. Use these as seeds in [the weighted lemma](weighted.md), with the following layers.

**When $H_D\le Q^{0.1}$**, a layer specifies the affine $E$-line and the entire vector $J_1$ of orders off $S_0$ at $\log p>Q^{0.6}$. For any two seed differences with the same vector, the ratio lies on a joint list of size $\le\exp(Q^{0.15})$ as in [coarse pins §3](coarse-pins.md). Only the empty band of orders between $Q^{0.1}$ and $Q^{0.6}$ and the list below it are needed for this statement. There is deliberately **no test** on $Q^{0.6}<\log p\le R$. Remove from the clean family all source displacements of ratios in this list with height above $Q^{0.25}$ by the scalar overlap bound, at negligible cost. Take the remaining seeds. Every completed pair in the weighted lemma lies on the same line and has the same vector $J_1$, by its §3.

**When $H_D>Q^{0.1}$**, let $F\subseteq E$ be the field generated by the significant rotations of height at most $F_0=Z^{0.2}$. This is proper in $K$ by the discriminant argument of [coarse pins §4](coarse-pins.md), since $O(d^2Z^{0.2}+d\log(2d))<Z^5$. A layer specifies just the affine $F$-line. On one such line all seed differences agree in every order off $S_0$ at $\log p>Z^{0.1}$, by §25.1(3) and [weighted §3](weighted.md). Thus the joint list of ratios at arbitrary lengths on these lines has size $\le\exp(Z^{0.15})$ by the low-order and unit counts. Remove all sources of ratios on that list above height $Z^{0.25}$ at negligible cost. Every completed pair lies on the same line and inherits the seed orders off $S_0$ for $\log p>Z^{0.6}$ by the height bound.

In both cases the word clean now includes the last scalar deletion, made symmetrically. Each layer has degree less than $\exp(Q)-1$ for large $Q$ by dividing by one incident displacement. Every ordered pair generated by the completion determines its layer uniquely. It lies outside $\mathcal E$, since the original seed is outside $\mathcal E^+$ and the implication of §3 applies to any two neighbors used for completion. Pairs involving the center are already seeds.

We next justify the multiplicity estimate, including a subtlety with the extra band.

* A completed pair may hit an ideal in the band of full avoidance. For purposes of the comparison and cleanliness checks, allow such hits on the new pair. More precisely use the family passing the **main** test only, with all the preliminary and displacement deletions, to define cleanliness and the rotation restrictions in §2. Use the extra band only for selecting the seeds in §§1, 3 and 4. This is legitimate because the list for equal colors in (2) uses agreement only above $R$, and all its exclusions are negligible on the full square. The final scalar deletion uses a list obtained from the seeds but is imposed on all edges. The test density $\omega$ in the mass and rectangle estimates always includes the band when present.
* Every generated pair passes the main test since its relevant orders were inherited. If it fails any of the other cleanliness conditions, charge it individually in (1) of the weighted lemma. Its layer is unique, so all such charges are negligible against $\omega n^2Q^{-C_{\rm p}}$. No bound on the number of new pairs that hit the extra band is required.
* At any one pin and radius, two clean generated pairs of the same color have ratio a significant rotation of height $\le F_0$ by §2. In the first case this gives the same $E$-line and the same $J_1$ by the height bound. In the second it gives the same $F$-line by definition. There are at most $Q^{0.1}$ possible colors.

Applying [weighted (1)](weighted.md) with $M=\exp(Q)$ gives
$$
 \sum_{x\in P}D_x(P)
    \gg n^2\omega Q^{-C_{\rm p}-0.1}
    \gg \frac{n^2}{\sqrt L}\, R^{1/2}Q^{-C_{\rm p}-0.6}
    \gg \frac{n^2}{\sqrt L}\,R^{0.48}.
$$
This is the first alternative, for example with $\eta=0.4a$, on returning to the original set. Otherwise §3 gave the second, since $20a<\delta$ with room for the volume factor.

## 5. Remaining gap

This inverse statement is weaker than a proof of sharp pins under the list hypothesis. Even inside a small but growing box, [localization](box-local.md) still loses a power of the box parameter. For graph counts, [the all-tree proof](all-trees.md) converts weak pins back to an upper bound on ordinary distances and uses it to reach (30.1) on the next scale. A small sum of pin counts alone has not supplied that step. Taking $\delta$ arbitrarily small in a fixed-exponent argument gives no control uniform as $\delta$ tends to zero.
