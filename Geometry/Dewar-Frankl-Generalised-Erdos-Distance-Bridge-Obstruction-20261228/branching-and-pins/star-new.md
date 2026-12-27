# Three branches in a slowly growing arithmetic box

27 December 2026 · Conditional research note

Suppose $G$ is a fixed connected simple graph on $v$ vertices with exactly three bridges. Deleting those bridges and contracting the remaining components gives a **three-arm star** when the bridge edges are restored. The three attachment vertices in the central component can be distinct, coincide in pairs, or all be the same. We count labeled records of positive edge lengths on injective drawings, denoted by $\mathcal D_G(P)$. This includes $G=K_{1,3}$ itself.

Let $N=|P|$, $L_N=\log(2N)$, $\delta_0=10^{-13}$. We propose the following result under the inputs below. Suppose a fixed positive fraction of $P$ lies in an arithmetic box in [Price v1](https://hexagonmath.org/2612.03581v1), Definition 1.2, with sufficiently large parameter $T\le L_N^{\delta_0/2}$ and degree $d\le(\log T)^3$. Then

$$
                   |\mathcal D_G(P)|\gg_G N^{v-1}/L_N^{3/2}.             \tag{1}
$$

The constant also depends on the fixed fraction. A matching upper bound forces a positive-density subset in a box of bounded parameter and degree. The extra box hypothesis for this result is substantial. The proof does **not** establish that an arbitrary set having few star records enters such a box.

Up to similarity the box hypothesis means a conjugation-stable field $K\subset\mathbb C$ of degree $d$ and log absolute discriminant at most $T$, a fractional ideal $\mathfrak a$, radii $R_\sigma$ equal on conjugate embeddings and integers $1\le m_x\le e^T$ such that $m_xx\in\mathfrak a$, $|\sigma x|\le R_\sigma$ and $\prod_\sigma R_\sigma\le Ne^T N\mathfrak a$. A reduction of the point count by a fixed factor can be accounted for by increasing the initial parameter by a constant.

**Dependencies.** We use the indicated intermediate proofs of Price §§11–17, 22–24 and 26–32, the [hinge box construction](../hinge-transfer/improve.md), [terminal estimates](../hinge-transfer/terminal-hinges.md), [iteration](../hinge-transfer/iteration.md) and the [refinement of the two-orientation upper bound](../hinge-transfer/next/pathmarks.md), §4.1. These include arithmetic, entropy, incidence and lifting arguments. We take as inputs the estimates there preceding the use of the graph support bounds, with the exact parameters specified here. The additional geometric inputs for nonsingleton components are the [dense drawing manuscript](../beyond-bridgeless/dense.tex) and the [mixed terminal argument](../separated-bridges/mixed-terminals.md). Section numbers referring to the original paper mean Price v1. This note does not independently certify the cited arguments.

## 1. Geometry at the attachments

Work on a sequence with the upper bound in (1) up to a fixed constant. Restrict first to the given portion inside the box. Keep only the root of each of the three end components, leaving the central bridgeless component $B$ on $w$ vertices and three extra leaves. Denote the reduced graph by $J$. By [the end-component argument](../hinge-transfer/next/README.md), each record of $J$ on a suitably chosen common subset of positive density extends in $\gg_G N^{v-w-3}$ ways on the original set, using disjoint record coordinates and avoiding all occupied positions. For singleton end components this needs no input. Denote the new ambient set again by $P,N$. Its fixed graph upper bound is

$$
             F=|\mathcal D_J(P)|\ll N^{w-1}(N/\sqrt{L_N})^3 .          \tag{2}
$$

Every line contains $O(N/\sqrt{L_N})$ points. In fact every pin sees at least half the size of a line, minus one, in positive radii. Draw $B$ using $\gg N^{w-1}$ records by the dense theorem, fixing one placement per record, and choose the three new lengths successively while avoiding all used vertices. This proves the cap. A singleton $B$ uses the empty record.

Let $t$ be the number of distinct attachments of $B$, $1\le t\le3$. We need two drawing properties. Choose a fixed set $P_0\subseteq P$ of size at least $0.9N$ as follows.

* For every $S\subseteq P_0$ of size $s\ge N/L_N^{0.1}$ we can retain at least $0.9s^tN^{w-t}$ injective drawings of $B$ with all attachments in $S$ and other positions in $P$. At any one attachment the position and the local record leave at most $O_G(1)$ retained drawings.
* A separate family on all of $P$ has the same bounded multiplicity and, for each $x\in P_0$ at the first attachment, there are $\gg_G N^{w-1}$ drawings with all other attachments in any prescribed subset of $P$ of size at least $N/5$. For this use choose the family by the dense theorem at each attachment, intersect them and discard from $P_0$ the pins missing more than $10^{-3}N^{w-1}$ assignments with that first position. The initial loss can be chosen small enough by averaging. Prescribing a subset for at most two other attachments retains at least $N^{w-1}/25$ assignments before those omissions.

Here are details for the first property, extending the mixed terminal argument. They simplify under the line cap. Use §§1–2 there, with the same good-pin set for ordinary free positions. Start an ear decomposition at any one attachment. On each added path between distinct old positions use the open-path estimate of §1. For a cycle the root domain is $A=S$ or $A=P$, and free domains are $S$ or $P$. The preliminary deletions and lightness estimates in §1 hold on this product. Delete ordinary or restricted free positions on a common rich line with the root. This costs $o(1)$ in relative size since each root has at most one such line after the preliminary deletions, and the maximum line size is $o(s)$. In the cycle comparison formula of §1, if any reflections occur, take the largest reflection index. Holding all other original entries and the list of indices fixed, the corresponding line must either contain the root, already excluded, or be a determined perpendicular bisector. The latter again loses $o(1)$ by the line cap.

The remaining comparisons are isometric. Take any two free positions, exclude collinear triples with the pin by the same line cap and split by orientation sign, so comparisons within a sign are rotations about the pin. For either free domain $D=P,S$ we have the rotation bound
$$
             \sum_{a\in A,g} m_{a,D}(g)^2\ll |A|\,|D|^2
$$
on retained pairs, with arbitrarily small fixed relative loss. Here $g$ ranges over rotations fixing $a$, and $m_{a,D}$ counts retained pairs $(a,b)$ with $b,gb\in D$. For $D=P$ this is §2 of the mixed terminal argument. For $D=S$ use the grouping in its §3, partitioning $A$ into sets of size $s$ to $2s$ and applying the rotation lemma to each group united with $S$. There are no heavy lines in those applications since the line cap is $o(s)$. Thus Cauchy–Schwarz gives $O(|A||D_1||D_2|)$ comparisons on the selected positions, with every other original position determining its image. Truncation as in §3 and the assembly of §4 give the first property after intersecting the constructions from each attachment. Choose the auxiliary errors small enough to impose both properties at once on $P_0$.

In what follows take a working set $Q\subseteq P_0$ of size $n\ge N/3$ and $L=\log(2n)$. Keep $P$ for the unmarked vertices of $B$ throughout all iterations. Apply any similarities to both sets. The upper bound (2) holds with $n,L$ in place of $N,L_N$ up to a fixed factor. For the second drawing property we can restrict the other attachments to any set of size $(1-o(1))n$ in $Q$ or any set of size at least $0.8n$ there.

For any retained family of $B$ drawings let $\nu$ be counting measure on ordered pairs of drawings with the same $B$ record divided by $n^{w+1}$. Write $z_i$ for the ordered pair of positions at the attachment of arm $i$. For the second property the marginal of every $z_i$ is bounded by a constant times uniform measure on $Q^2$ when all attachments lie in $Q$. Indeed first fix both positions, choose the first drawing in $O(N^{w-1})$ ways, and invoke bounded multiplicity for the other. In the first property the bound improves by $(s/n)^{t-1}$ when $S\subseteq Q$, since only $s^{t-1}N^{w-t}$ initial drawings are available. These estimates require no independence between attachments. For $w=1$ they hold directly.


## 2. A test for sets of first lengths

Under the hypotheses of [the terminal estimate](../hinge-transfer/terminal-hinges.md), fix the sieve sides of §27. Let $\omega$ be the passing parameter and $U$ the family of passing arms after the §27.1 exclusions, colored with boundedly many labels per length by §27.2. We use the large-product lower bound of (26.5) for the original sieve and the $O(e^{-T}\omega n^2)$ exclusions. In particular for each first-coordinate set of size $\ge n e^{-T/2}$ its product with $Q$ has at least half the expected number of passing pairs before exclusions. This is the two-sided large-product input, with cutoff $\log p>T^{100}$, also used for the large-discriminant application in §5 of the box construction. Consequently all but $O(ne^{-T/2})$ points have outgoing degree at least $\omega n/4$ in $U$. Omit the others as roots of the arms. By (26.6) this costs $O(\omega n^2 e^{-0.4T})$ segments with omitted initial point. We allow an enlargement of $T$ by a fixed lower threshold throughout.

Let $D(z)$ count same-color comparisons of outgoing arms at $z=(x,x')$. For $d=D/(n\omega)$ and uniform $z\in Q^2$, [the terminal estimate, (4)](../hinge-transfer/terminal-hinges.md) gives

$$
       \Pr(d>u)\ll \min(1,(B_0/u)^4),\qquad B_0=T^{116}.                \tag{3}
$$

Take any subfamily of first arms from the allowed roots and write $m_r$ for its segment counts by length, $D_1$ for its paired comparison counts with matching colors, and
$$
 \sigma=\frac{\sum_r m_r}{n^2\omega},\qquad
 q=\frac{\sum_r m_r^2}{n^3\omega},\qquad d_1=\frac{D_1}{n\omega}.
$$
In particular $d_1\le d$ and its uniform mean is at most $q$. With the second drawing property of §1 we have
$$
 \int d_1(z_1)d(z_2)d(z_3)\,d\nu \ll B_0^{8/3}q^{1/3}.              \tag{4}
$$
Indeed the part where all three full values $d$ are at most $u$ costs $O(qu^2)$. On the complement use the cube of their maximum and (3), costing $O(B_0^4/u)$ by the union bound on marginals and integration. Take $u=(B_0^4/q)^{1/3}$, with the zero case immediate. We also have the independent bound $O(B_0^3)$ by the third moment of the maximum.

For each first length $r$ write $Y_r$ for the number of records of $J$ on $P$ having first coordinate $r$. In particular it includes all other arm lengths and the $B$ record. For fixed $r$ there are at least $c m_r n^{w-1}(n\omega)^2$ drawings. Choose the first segment and then use the second drawing property, restricting other attachments to allowed roots and avoiding the first leaf. The forbidden leaf loses $O_G(N^{w-2})$ assignments when $w>1$. The remaining two arms can be chosen successively, since $n\omega\to\infty$. Each graph record has only boundedly many color lifts. The collision count of colored records, divided by $n^{w+1}(n\omega)^3$, is at most the integral in (4) by dropping the avoidance constraints. By Cauchy–Schwarz on the entire family and then separately within first lengths we obtain

$$
 \sigma^2(\omega\sqrt L)^3\ll B_0^{8/3}q^{1/3},\qquad
 \frac{q}{\tau}\ll B_0^{8/3}q^{1/3}
 \quad\text{if every used }Y_r\le\tau n^{w-1}(n\omega)^2 .             \tag{5}
$$

The first inequality uses (2). For the second, sum the squared lower counts at each $r$ divided by the stated upper bound on $Y_r$ times the label factor. In particular the total first-arm mass supported on these small $Y_r$ satisfies

$$
           \sigma\ll B_0^2 \tau^{1/4}(\omega\sqrt L)^{-3/2}.           \tag{6}
$$

The proof never compares first arms across different sieve choices. This is important since those comparisons need not belong to the same list of rotations.

For the full family $\sigma\gg1$ by the terminal inputs. Using $O(B_0^3)$ in the first collision bound gives
$$
 F\gg n^{w-1}(n\omega)^3 T^{-348}
        \gg n^{w-1}(n/\sqrt L)^3 T^{-198}.                           \tag{7}
$$
It follows that $\omega\ll T^{116}/\sqrt L$, hence (27.2) as in §1 of the hinge iteration.

## 3. The averaged comparison lower bound

Use the notation of [the iteration, §3](../hinge-transfer/iteration.md) for Price §28. Write $G_0=10^8$, $S=T^{G_0}\le L^{0.001}$, $\rho\ge S^{-0.02}$ for the area of the union of rectangles, $\omega_*$ for the product with lower cutoff $\log p>T^{1000}$, $w(e)$ for the original weights of §28.1, $Q_w$ for their length energy and $\eta n^3L$ for the unweighted comparison count in that union. Use (28.3) with the line cap of §1, and the [modified Hölder upper bound](../hinge-transfer/next/pathmarks.md), §4.1, to obtain
$$
 \sum_{e}w(e)\gg \rho n^2\omega_*,
 \qquad Q_w\ll n^3 L\omega_*^3(\eta^{3/13}+e^{-T^3}+L^{-0.015}).
                                                                    \tag{8}
$$
Here both expressions on the left use only edges of the union. The inputs to this step are the two-orientation and incidence estimates, with the original arithmetic cutoffs. The exponent $3/13$ comes from using $13/10$ in the weighted multiplicity sum, for which $(3/4)(13/10)=39/40<1$.

Take the enlarged parameter $T'=T^{10}$. The full families of §2 at this parameter have product $\omega_*$, with $\omega_*\sqrt L\gg1$ and $B_0=T^{1160}$. Choose the sides independently and uniformly. Use first edges within the rectangle union, imposing the numerical cutoffs, the §27.1 exclusions and the outgoing degree requirement of §2 at $T'$. Their mean mass is $\gg\rho n^2\omega_*$ and each edge is used with probability at most $w(e)$, by the test in §3 of the iteration and the exponential loss in §2. There is no need to add the reversals of these first edges. Use **all** allowed passing segments at the same choice of sides for the other two arms.

Put $\tau=T^{-10000}\rho^4$. Discard first edges with $Y_r\le\tau n^{w-1}(n\omega_*)^2$. By (6) their normalized mass at each choice is at most $O(\rho T^{-180})$. At least a fixed proportion of the average mass remains. The set of possible remaining first lengths over **all** choices has size at most
$$
          \frac{F}{\tau n^{w-1}(n\omega_*)^2}
              \ll \frac{n}{\tau L^{3/2}\omega_*^2}.
$$
By Cauchy–Schwarz on the averaged mass over that set of lengths,
$$
 Q_w\gg \rho^2\tau n^3 L^{3/2}\omega_*^4
      \gg \rho^6 T^{-10000} n^3 L\omega_*^3.                           \tag{9}
$$
This proves the §28 comparison threshold $\eta>S^{-0.60}$ for large $T$, since $0.12+10000/G_0=0.1201<1.8/13$ in (8)–(9). Thus the original box-regime arguments through §§29 and 30.1–30.2 use the same numerical inputs as in the iteration.

Return to the original parameter $T$ for the low-class deletion in §30.3. Use as first edges the passing segments in length classes of multiplicity at most $n T^{-500}$ after §27.1, omitting the negligible degree losses. For this subfamily $q\le\sigma T^{-500}$. By (5), $B_0=T^{116}$ and $\omega\sqrt L\gg T^{50}$,
$$
              \sigma^5\ll T^{8\cdot116-500-450}=T^{-22}.
$$
This is more than the required saving of $(\log T)^{-14}$. Counting the low-class edges at omitted roots separately recovers the deletion estimate for the original symmetric family. The high classes number $O(n\omega T^{500})$, so the rest of §30.3 and the common-neighbor argument for (30.1) use the unchanged list allowance.


## 4. The exceptional relation for three arms

Use the [box construction](../hinge-transfer/improve.md) with its stated inputs in §§1–3,5, including the first product upper bound of (22.2). We require **the listed arithmetic inputs**, without assuming the small hinge count in that note. In the improvement step these are the estimates for §32.4, with $R=T^{10^{-4}}$ at the relabeled parameter and the final product $\omega_*$, which in this section has the meaning of §22. Write $Z$ for the retained nonzero passing segments with at most $R^{0.04}$ labels per length, and $\mathcal E$ for (22.12). We prove
$$
        m=|Z\setminus\mathcal E|=\lambda\omega_* n^2,
        \qquad \lambda\ll R^{-0.075}.                                \tag{10}
$$

Let $D$ count same-color comparisons among these $m$ segments by their ordered pair of initial points. Use the main and error split in §3 of the box construction and normalize by $n\omega_*$. The normalized main part has weak fourth norm $O(R^{0.21})$ by (3) of that construction. Its hypotheses are checked there at the small height cutoff and at the full list cutoff. At the full cutoff the normalized total has weak fourth norm $R^{O(1)}$. The error has mean $O_A(R^{-A})$ for every fixed $A>0$ by its (6). Its third moment is therefore $o(1)$, since the third power below $R^H$ costs at most $R^{2H}$ times the mean, and above it costs $O(R^{O(1)-H})$ by the fourth-power tail. Choose $H$ large and then $A>2H$. This proves
$$
                  \mathbb E_{z\in Q^2}(D(z)/(n\omega_*))^3
                         \ll R^{0.63}.                              \tag{11}
$$

We may suppose $\lambda\ge R^{-0.075}$. We select a common set of roots for the three arms, since the degrees of the exceptional family need not be close to uniform. The first product bound of (22.2) gives at most $C\omega_* |A|n$ passing pairs from any $A$ of size at least $ne^{-R^{0.32}}$ into $Q$. Trim the largest $\lceil ne^{-R^{0.32}}\rceil$ initial degrees among the $m$ segments. Their mass is negligible and all remaining degrees are $O(\omega_* n)$. Sort these remaining degrees in decreasing order $d_j$, padding with zeros. There exists $s$ such that
$$
                d_s\gg\lambda\omega_* n(n/s)^{2/3}.
$$
Otherwise sum the strict reverse estimate with a sufficiently small constant, using $\sum_{j\le n}(n/j)^{2/3}\le3n$. Thus $z_0=s/n\gg\lambda^{3/2}$ by the degree cap. Since $R\le L^{0.01}$, the top $s$ surviving pins constitute a set $S$ satisfying the size threshold in §1. Write $d_*=d_s$.

Use the first drawing property of §1 on $S$ and choose the three arms from the exceptional family, avoiding previously used positions. Since $d_*\gg\lambda\omega_* n\gg n/\sqrt L$, the bounded exclusions leave
$\gg n^w z_0^t d_*^3$ drawings. Their ordered colored collision count is at most
$$
 n^{w+1}\int D(z_1)D(z_2)D(z_3)\,d\nu
      \ll n^{w+1}z_0^{t-1}(n\omega_*)^3 R^{0.63},
$$
by the improved marginal bound in §1, Hölder and (11). This works even if two or all three attachment variables coincide. Each record has at most $R^{0.12}$ color lifts, so
$$
 \begin{aligned}
 F&\gg n^{w-1}(n\omega_*)^3 \lambda^6 z_0^{t-3} R^{-0.75}\\
  &\gg n^{w-1}(n/\sqrt L)^3 \lambda^6 R^{0.45}.
 \end{aligned}
$$
Here $t\le3$, and $\omega_*\sqrt L\ge R^{0.4}$. Together with (2) this proves (10). The selection of $s$ is what prevents an extra loss in the power of $\lambda$ for three distinct attachment points.

## 5. Consequences and the missing entry step

Use the relabeling and restrictions of [the iteration, §§5–6](../hinge-transfer/iteration.md). Formula (10) is the same estimate used for the exceptional relation in the two-bridge argument. Under the stated §31–32 imports it improves the old parameter to its square root with relative point loss $O((\log T)^{-4})$ and the prescribed degree bound. The working sets remain subsets of the initial $P_0$, with similarities transported back when drawing $B$. Start with $P_0$ as the first working set, enlarging the parameter by a fixed constant to account for the changed size. Stop at a sufficiently large constant parameter so the sum of losses is below $1/3$, using the geometric series in the iteration. This leaves at least $N/3$ points throughout, including the internal relabelings. Hence the constants from (2) and both drawing properties are uniform. At the terminal parameter (7) gives (1) for the reduced graph, and the end components restore the remaining power of $N$. The bounded box consequence follows simultaneously. Formally if (1) failed, apply the upper-bound argument to a sequence with normalized count tending to zero, taking the upper constant fixed.

There is a second possible starting point. If the first application of §22 already supplies a family $Z$ with the hypotheses of §4 and the corresponding inputs of the [first box construction](../hinge-transfer/direct-sieve.md), the calculation (10) also works there. For the geometry, fix $P_0$ before producing this family, with the preliminary point losses sufficiently small. Use the first drawing property with that initial ambient set. After the positive-density box extraction, restrict to the box and restart §1 to obtain a fresh $P_0$ there. This provision avoids assuming the intersection of two independently chosen positive-density subsets is large.

For arbitrary sets the production of that first family remains an obstacle. The comparison count for three arms at one center involves a third moment. The fourth-power tail used here is available for the sieved motion lists. A general second-moment bound on unsieved comparisons would not justify substituting it at earlier stages. No unrestricted three-arm theorem or unrestricted strong pin conclusion follows from this note.
