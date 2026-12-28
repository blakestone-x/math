# Translation overlaps and arithmetic structure for three bridges

**27 December 2026 · Proposed argument for review.** The translation argument in §2 is elementary. The graph application uses [rich motions](../pin-couplings/rich-motions.md) (RM), the [orientation estimate](../hinge-transfer/star/orientation.md), [all bridge trees](../hinge-transfer/star/all-trees.md) and their assumptions. These include proposed proofs by [Price](https://hexagonmath.org/2612.03581v1) and [Zou](https://www.proofforum.org/abs/PF:2026.000053) and the rooted drawing estimates. We do not certify those inputs here. The additional reduction in §4 uses the progression lemma cited there.

## 1. Two tests with no initial arithmetic assumption

Let $G$ be a fixed connected simple graph on $v$ vertices with exactly three bridges, $P$ a planar set of size $n$, and $L=\log(2n)$. Write $\mathcal D_G(P)$ for its set of labeled edge-length vectors on injective drawings. Take $S\subset P$ of size at least $cn$ for fixed $c>0$. Allow symmetric deletion of $O(n^2/L^\gamma)$ directed arms of $S$, for fixed $\gamma>0$, and let $a_r(x)$ count remaining arms of positive length $r$ starting at $x$. For fixed $0<b\le3/2$ suppose
$$
                 \sum_{x\in S,r} a_r(x)^2
                   \ll n^2 L^{3/2+b-\epsilon}                         \tag{1}
$$
for some fixed $\epsilon>0$. Count translations on $S$ **before** any arm deletions:
$$
                      m_S(t)=|S\cap(S-t)|.
$$

**Translation test.** With (1), the following condition suffices for $|\mathcal D_G(P)|\gg n^{v-1}/L^{3/2}$:
$$
 \#\{t\in\mathbb R^2:m_S(t)\ge n/(8L^{2b})\}\le n/L^{50000}.           \tag{2}
$$
The exponent 50000 is deliberately loose. For example, $b=3/2$ allows any fixed power saving from $n^2L^3$ in (1) while testing only displacements with $\ge n/(8L^3)$ realizations. This needs no cap on rotations, reflections, or crowded conics. The geometric input removes points on crowded conics inside the proof.

**Small rank test.** For every fixed $0<\delta<1/20$ there is a fixed $b_\delta>0$ such that (1) with $b=b_\delta$ suffices for the same conclusion if no subset of $S$ of size $\ge n/L^\delta$ lies in a translate of a field of the form
$$
                \mathbb Q(i,z_1,\bar z_1,\ldots,z_d,\bar z_d),
                    \qquad d\le\delta\log L .                        \tag{3}
$$
Section 4 gives a stronger, bounded-expression necessary condition that can be used even when all coordinates are algebraic. The field in (3) can depend on $n$ and $S$. This second test uses information of a different kind from (2).

We prove both tests by studying a hypothetical sequence with $|\mathcal D_G(P)|=o(n^{v-1}/L^{3/2})$. The graph inputs already cover the three bridges in series. Our proof concerns the case where they branch at one component. The hypotheses of the two tests are additional restrictions, and the proof does not cover arbitrary planar sets.

## 2. From rich motions to translates of one set

First suppose that on some $W\subseteq S$ there are $M$ distinct maps $x\mapsto Vx+z$ with the **same** orthogonal part $V$, each mapping at least $\alpha n$ points of $W$ into $W$, with $0<\alpha\le1$. For each $z$ let $A_z$ be the set of these sources. Counting common sources gives
$$
              \sum_{z,w}|A_z\cap A_w|\ge\alpha^2 n M^2.
$$
At least $\alpha^2 M^2/2$ pairs have intersection of size $\ge\alpha^2 n/2$. Such a pair gives $m_W(z-w)\ge\alpha^2 n/2$ and each difference occurs at most $M$ times. Thus at least $\alpha^2 M/2$ **actual translations** have that many matches, regardless of the common orientation.

Here is a more quantitative consequence in the regime of small $b$. Fix $C\ge1$. For every sufficiently small fixed $\theta>0$, if
$$
              |\{t:m_W(t)\ge n/(8L^{2b})\}|\ge n/L^C                   \tag{4}
$$
with $b$ sufficiently small in terms of $C,\theta$, there exist a set $H\subset W-W$ and a set $Y\subset W$ satisfying
$$
 \begin{aligned}
 |H|&\ge n/L^{C+1},  & |H-H|&\le L^\theta|H|,\\
 |Y|&\ge n/L^\theta, & Y&\subseteq\Lambda+H,\qquad
                         |\Lambda|\le L^\theta n/|H| .
 \end{aligned}                                                        \tag{5}
$$
The point is that the loss in the size of $Y$ and the doubling of $H$ can be made much smaller than the initial loss in the count of translations. The method is a quantitative variant of the symmetry-set iteration in [Green's proof of asymmetric Balog–Szemerédi–Gowers, §§2–3](https://people.maths.ox.ac.uk/greenbj/papers/asym-BSG.pdf).

Set $\eta=\theta/100$, $J=\lceil(C+2)/\eta\rceil$, and
$$
 \alpha_0=1/(8 L^{2b}),\quad \alpha_{j+1}=\alpha_j^2/2,\quad
                     T_j=\{t:m_W(t)\ge \alpha_j n\}.
$$
Choose $b>0$ with $2^{J+2} b<\eta$, so $\alpha_j\ge L^{-\eta}$ for $j\le J$ at sufficiently large $n$. Then $|T_j|\le n/\alpha_j$. Thus at some $j<J$ we have $|T_{j+1}|\le L^\eta |T_j|$, by (4). At least $\alpha_{j+1}|T_j|^2$ pairs of $T_j$ differ by an element of $T_{j+1}$ by the common-source argument above.

Write $m=|T_j|$ and form the bipartite graph of these pairs on two copies of $T_j$, of density $\lambda\ge L^{-\eta}$. RM §2 gives $H$ of size at least $\lambda m/4$ on the left with $\gg\lambda^7m^3$ four-edge walks between each ordered pair of its vertices. The alternating sum of the four edge differences recovers the endpoint difference. For each endpoint difference fix one witness pair. The start and four differences determine the walk, so
$$
              |H-H|\ll \frac{|T_{j+1}|^4}{\lambda^7 m^3}
                          \ll L^{12\eta}|H|.
$$
Since $T_j\supseteq T_0$, this gives the first line of (5) for large $n$.

Finally for $y\in W$ put $d(y)=|\{h\in H:y-h\in W\}|$. The sum of these degrees is at least $L^{-\eta} n |H|$. At least $n L^{-\eta}/2$ targets have degree at least $L^{-\eta}|H|/2$. Sample $\lceil 4 L^\eta n/|H|\rceil$ sources independently and uniformly in $W$. For each of these targets the probability of being missed by all sampled translates of $H$ is at most $e^{-2}$. Some sample covers at least $n L^{-\eta}/4$ targets. Use those targets for $Y$ and the sampled sources for $\Lambda$. The ceiling is harmless since $|H|\le n L^\eta$. This proves (5).

## 3. Application to a hypothetical small graph count

The following details specify which parts of RM the argument uses. In the branching case, apply its §7 reduction to a rooted central graph with three leaves on a fixed positive fraction $V$ of $S$. On a sequence violating the desired lower bound, we may require at every retained point that
$$
                         D_x(V)<n/L^{4/5}                             \tag{6}
$$
by removing $o(n)$ points, as $1/2<4/5<5/6$. This includes cases where the attachment points in the center differ. Discard the points on crowded curves and use Markov on (1) as in RM §§4 and 7. We obtain $W\subseteq V$ of size comparable to $n$, with the normalized squared radial sums at most $O(L^{3/2+b-\epsilon/2})$ on the retained arms, and each conic or line containing $O(n^{7/9})$ points. These restrictions can be made anew inside any fixed positive fraction of $S$.

On $W$ more than $n/L^{12}$ distinct isometries must have at least $n/(2L^b)$ matches. Indeed, if there were no more than this, [orientation (2)](../hinge-transfer/star/orientation.md) with these exceptional maps applies to the symmetric family of retained lengths of multiplicity $\le nL^\xi$, where $0<\xi<\min(\epsilon/20,1/100)$. Its normalized energy is $O(L^\xi)$. The contributions to the upper bound for the third moment in that proof are
$$
 O\left(L^{4/3+5\xi/3}+L^{3/2-\epsilon/2+\xi}
   + L^{3/4+b/2-\epsilon/4+3\xi/2}
   + n^{-1/2}L^{6+\xi/2}
   + L^{(5(3/2+b-\epsilon/2)-12+\xi)/2}\right).
$$
Each has a power saving below $L^{3/2}$. Thus the arm family has density $O(L^{-c'})$ for some $c'>0$, using RM §7's weighted central drawings or [the central comparison, §1](../hinge-transfer/star/reduction.md). The other lengths number $O(n/L^\xi)$, contradicting the short-list argument of [all bridge trees](../hinge-transfer/star/all-trees.md). Only the upper bound in its area hypothesis is needed, and the missing arms from (1) cost $O(n^2/L^\gamma)$ by assumption.

In RM §§2–3 take $\asymp n/L^{12}$ of these maps of a common orientation. Its parameter $D$ is $\le L^{13}$ at large $n$. In the circle alternative at least $n/L^{O(1)}$ points lie on one circle, which is impossible on $W$. In the other alternative one common linear part occurs on $M\gg n/D^{1119}$ maps, using $h_0\gg n/D^3$, $K\ll D^{36}$, $s\ll K^{30}$ and $M\ge h_0/(2Ks)$ from that proof. Here $|W|$ and $n$ are comparable, with their fixed ratio absorbed in the constants. Thus $M\ge n/L^{15000}$ eventually. Apply §2 with $\alpha=1/(2L^b)$ to get (4) with $C=20000$. This contradicts (2).

Now take $\theta$ sufficiently small and $b=b_\delta$ as in §2, with $C=20000$. We obtain (5), as well as (6) for all $x\in Y$. We record a consequence using both facts. Partition $Y$ into its nonempty pieces $Y_i$ in the individual translates of $H$, resolving overlaps arbitrarily. For each piece,
$$
                |Y-Y_i|\le |\Lambda|\,|H-H|\le n L^{2\theta}.
$$
In $Y_i\times Y$ discard vectors with fewer than $|Y_i|/L^{5\theta}$ representations in that product. This costs at most $n|Y_i|L^{-3\theta}$ pairs. Each remaining length occurs at that many different pins in $Y_i$, because one witnessing displacement has at least that many representations. By (6) the row of $Y_i$ thus uses at most
$$
                             n/L^{4/5-5\theta}                         \tag{7}
$$
lengths. In total the deletion and its reverse cost at most $2|Y|^2 L^{-2\theta}$. These short lists can depend on the part. Their union need not be short enough for the global short-list theorem. The low-doubling set $H$, the large subset $Y$ and these row lists are obtained together without an initial grid or vector-list hypothesis.

## 4. Reducing the number of generators

For (3) we give the stronger conclusion that some $Y'\subseteq S$ of size at least $n/L^\delta$ lies in a translate of $\mathcal R_{300}$ in the notation of [arbitrary translates §1](../hinge-transfer/star/translated.md), starting from
$$
          B=\left\{\sum_{j=1}^d a_j z_j : a_j\in\mathbb Z,\
                    |a_j|\le\exp(L^{1+\delta})\right\},
                        \qquad d\le\delta\log L .                     \tag{8}
$$
Here $\mathcal R_0=B\cup\{0,1,i\}$ and one round adjoins conjugates, sums, differences, products and quotients with nonzero denominator. This implies (3). It also restricts the log heights of coefficients in expressions even when a field condition by itself says nothing.

We detail why one can use a small number of generators *and* control the coefficients. Let $K=2 L^{2\theta}$, so $|H+H|\le K|H|$ by Plünnecke–Ruzsa. Use the progression input (5.3) of Price as in [finite degree §2](../hinge-transfer/star/finite-degree.md) to obtain a proper progression $B_0\subseteq 2(H-H)$, with rank and $|\log(|B_0|/|H|)|$ bounded by $O((\log K)^7)$. No arithmetic assumption on $H$ is used in this additive input.

Starting with $B_0$, at step $j$ try to take $X_j\subseteq H$ with $\lceil2K\rceil$ elements giving disjoint translates of $B_{j-1}$ and set $B_j=B_{j-1}+X_j$. After $j$ successful steps,
$$
               (2K)^j |B_0|\le |B_j|\le K^{j+4}|H|
$$
by Plünnecke–Ruzsa. Thus there are $O((\log K)^7)$ steps. At the first failure take a maximal such disjoint collection. Then $H\subseteq X_j+B_{j-1}-B_{j-1}$, yielding representations of $H$ by
$$
       r=O(K(\log K)^7)\le L^{3\theta}
$$
generators, each coefficient of magnitude at most $n^3$. Indeed the initial widths are bounded by the size of the proper progression, and each set $X_i$ requires at most $\lceil 2K\rceil$ generators with coefficients in $\{-1,0,1\}$. Fix one integer vector $c(h)$ per $h$.

Let $U$ be the rational span of all $c(a)+c(b)-c(c)-c(d)$ with $a+b=c+d$ in $H$. The original evaluation map to the plane kills $U$. Project the coefficient vectors modulo $U$ by eliminating pivot coordinates in a basis drawn from these relations, clearing by the determinant of the pivot minor. This gives integer image vectors with coordinate magnitudes at most $\exp(O(r\log n))$ by Cramer's rule, also when $U=0$. The map on $H$ preserves and reflects all pair sum equalities, since evaluation factors through it. Its image has doubling at most $K$.

Apply the dimension lemma of Manners, stated as [Green–Manners–Tao, Theorem 1.8](https://arxiv.org/pdf/2306.13403#page=7), to this integer image. There is $H'\subseteq H$ of size $\ge |H|\exp(-O(\log^2 K))$ whose image has real affine dimension $d=O(\log K)$. Its affine dimension over the rationals is the same. With one image as origin, choose $d$ independent differences in the image and a nonsingular coordinate minor. Cramer's rule represents all image differences from that origin by rational coefficients with common denominator and numerators bounded by $\exp(O(dr\log n))$. Evaluate back into the plane and absorb the common denominator into the $d$ new generators. By choosing $\theta>0$ sufficiently small in terms of $\delta$, we have $d\le\delta\log L$ and even twice the numerator bound fits (8). Hence $H'-H'\subseteq B$.

A maximal disjoint collection of translates of $H'$ by elements of $H$ has size at most $|H+H'|/|H'|\le\exp(O(\log^2 K))$. By maximality the corresponding translates of $H'-H'$ cover $H$. Thus $Y$ is covered by $m\le\exp(O((\log L)^2))$ translates of $B$. Also
$$
         |3(Y-Y)|\le |\Lambda|^6 |3(H-H)|\le |Y| L^{O(1)}
$$
by (5) and Plünnecke–Ruzsa. The two size conditions of [arbitrary translates §1](../hinge-transfer/star/translated.md) hold, with $|Y|$ as the size parameter.

If the pin alternative there holds, the polylogarithmic pin input from Zou gives
$$
            \sum_{y\in Y} D_y(Y)
               \gg |Y|^2/(\log L)^{O(1)}.
$$
This contradicts (6) since $|Y|\ge n/L^\theta$. Therefore a translate of $\mathcal R_{300}$ contains at least half of $Y$, proving the assertion with $\theta<\delta$. The positivity of $b_\delta$ follows by choosing $\theta$ first, then $J$ and $b$ in §2. No usable numerical lower bound for $b_\delta$ is claimed.

In the special regime where (1) holds with exponent $3/2+o(1)$, one can apply these conclusions with every fixed $\delta>0$ and with $\epsilon=b_\delta/2$ for sufficiently large sizes. Along a putative violating sequence a diagonal choice then gives $n/L^{o(1)}$ points described by $o(\log L)$ generators and the coefficient bound $\exp(L^{1+o(1)})$. This still allows unbounded rank and greater than polynomial coefficients, both outside the range of the fixed-rank argument in [arbitrary translates §6](../hinge-transfer/star/translated.md).

[Finite checks](check_translation_packets.py) · [Recorded output](translation-packets-results.txt)

