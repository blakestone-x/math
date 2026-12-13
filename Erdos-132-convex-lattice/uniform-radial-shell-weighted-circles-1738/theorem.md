# Uniform concentric-shell control by pruning repeated directions

Let $n\to\infty$ and let $Y$ be a set of at most $n$ planar sites in horizontal lexicographic order. Use the constants
$$
\alpha=4501/10000,\qquad \gamma=123/250,\qquad L=\log(2n).
$$
Assume the following, for an integer $n^{1/4}\ll B\le n^{\alpha+o(1)}$.

* At most $n$ distances occur on $Y$, including zero. Each site has at most $B$ steep neighbors, where steep means $|\Delta y|>|\Delta x|/10$.
* Every line carries $O(B)$ sites of $Y$, and every circle carries $O(n^{3/4})$ sites of $Y$.
* In every ordered subsequence of $Y$ a fixed displacement occurs on $O(B)$ ordered pairs whose index gap in the subsequence is at least $2B+2$. The constant is uniform over subsequences and vectors.

For $v\in\mathbb R^2$, let $Y_v$ consist of the sites on positive-radius circles about $v$ with more than $n^\gamma$ sites of $Y$ each.

**Theorem.** For every fixed $A>0$,
$$
\sup_{v\in\mathbb R^2}|Y_v|=o(n/L^A).
\tag{1}
$$
The center may vary arbitrarily with the set. This is a concentration theorem under the stated hypotheses, not a full rare-distance conclusion.

For radial triples, the earlier [lift to lines](../rare-distance-three-sevenths-growth-1717/telescopes.md#3-uniform-shell-estimate) counted the normalized images against their supporting circles. Here we count overlaps between **two** images by pulling the second system of circles back to the original test set. A separate displacement argument keeps the weights under control.

## 1. Reduction and incidence input

Suppose (1) fails. Along a subsequence choose one violating center $v$ for each $Y$. Dyadically split the relevant circles by occupancy into $(T,2T]$ with $T=2^j n^\gamma$, integer $j\ge0$. Only $O(L)$ ranges are nonempty. Some one range carries $m\gg n/L^{A+1}$ sites. Use all of them as $P$, so $v\notin P$ and $P$ lies on $k\le m/T$ circles with the same center $v$, of radii in a set $\mathcal R$ of size $k$. Each carries more than $T$ and at most $2T$ sites of $P$. Write $q=n/m$ and $X=Bq^4$. Thus $q=n^{o(1)}$, $X\le n^{\alpha+o(1)}$ and $m=n^{1+o(1)}$. In every estimate below a strictly negative exponent before the $o(1)$ terms suffices.

Use $s=\lceil n^\zeta\rceil$, with
$$
(\zeta,\rho_-,\rho_+)=
\begin{cases}
(1/20,\gamma,57/100),& T\le n^{57/100},\\
(21/100,57/100,3/4),& T>n^{57/100}.
\end{cases}
\tag{2}
$$
Then $n^{\rho_-}\le T\ll n^{\rho_+}$ by the circle bound, $B=o(m)$ and $16\le s\le 2^{-18}B$ eventually.

**Weighted incidences.** We use Sharir and Zahl, *Cutting Algebraic Curves into Pseudo-segments and Applications*, [Theorem 1.3, p. 5](https://arxiv.org/pdf/1604.07877v1#page=5) and [Definition 3.1 and the precise family version, pp. 13–14](https://arxiv.org/pdf/1604.07877v1#page=13) ([journal](https://doi.org/10.1016/j.jcta.2017.02.006)). For $b$ distinct plane algebraic curves of bounded degree in a fixed $d$-dimensional family of bounded complexity, no two sharing an irreducible component, and $a$ points, the bound is
$$
I\ll (ab)^{2/3}+a^{2d/(5d-4)}b^{(5d-6)/(5d-4)+\varepsilon}+a+b .
$$
Fix $\varepsilon=1/50000$. With positive integer curve weights totaling $W\le n^j$, each at most $R$, we have
$$
I_{\rm wt}\ll a^{2/3}W^{2/3}R^{1/3}
 +n^{j\varepsilon}a^{2d/(5d-4)}W^{(5d-6)/(5d-4)}R^{2/(5d-4)}
 +aR+W .
\tag{3}
$$
Apply the unweighted theorem to curves of weight at least $l$ for each positive integer $l\le R$. Their counts $b_l$ satisfy $\sum b_l=W$ and $\sum b_l^\theta\le R^{1-\theta}W^\theta$ for $0<\theta<1$; use $b_l^\varepsilon\le n^{j\varepsilon}$. We use only nondegenerate conics. Arbitrary positive-radius circles lie in a three-dimensional family, explicitly noted after Definition 3.1: their projective quadratic coefficients have equal diagonal terms and zero mixed term. For ellipses we use the specific four-dimensional family below, not the whole family of conics.

## 2. Local parts and the radial extraction

Rank the distances, including zero. Use the groups of $B$ consecutive sites of $P$ from [1712, placements §1](../rare-distance-forty-one-over-102-growth-1712/placements.md#1-local-parts-and-the-width-sum). In a full group $b$, a test $z\in P$ and a cut between successive ranks form an active column if both disk membership bits occur among sites not steep to $z$. Write $c_b$ for their number. We use
$$
\sum_b c_b\ll nm,\qquad
\text{active-column disagreements per pair in a part}\ll\sqrt{s/B}\,c_b.
\tag{4}
$$
Indeed on either side of $z$, reading outwards, an outside-before-inside inversion between two sites not steep to $z$ forces them steep to one another, by the positive scalar product for successive nonsteep increments. From the first outside through the last inside of such an inversion, each intermediate site is steep to $z$ or to at least one endpoint. Thus inversions span $O(B)$ indices and each column is active in $O(1)$ groups. For the second bound [1703, Lemma 4](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf) uses only the trace bound for disks. It yields at most $B/(100s)$ parts per group before subdivision. Discard parts smaller than $s$ and subdivide the rest into sizes in $[s,2s)$ by adjoining remainders. These parts cover $\gg m$ sites since $B=o(m)$, even discarding the last incomplete group. **All** sites of $P$ remain tests.

First suppose parts with at least half their sites on some line through $v$ cover at least half of these covered sites. Choose such a line in each of them. We recall the [telescoping extraction, 1717 §§1–2](../rare-distance-three-sevenths-growth-1717/telescopes.md). Order the chosen sites on their line and split into two consecutive halves differing in size by at most one. Take consecutive triples within each half. There are $M\asymp m$ distinct placements. At each test, use one whole half on which distances to the test are monotone; its perpendicular projection cannot be interior to both halves. Tests steep to a chosen endpoint are discarded for that part, at cost $O(mB)=o(Mm)$ in all, by using the four fixed endpoints per part. The sum of triple rank spans on the monotone half is at most twice its endpoint span. Each unit of the latter is an active-column disagreement. By (4) and the bound $B/s$ on parts per group, the total is $O(mn\sqrt{B/s})$.

Consequently $\gg Mm$ incidences have width $O(q\sqrt{B/s})$. Record the three distances in order, once per record per placement, still leaving $\gg Mm$ records with this multiplicity since two fixed anchors allow at most two tests. The support size is $V\ll n q^2 B/s$. Noncongruent ordered collinear triples share only $O(B)$ records by [1712, placements §3](../rare-distance-forty-one-over-102-growth-1712/placements.md#3-the-special-collinear-comparison), since their distinct linear relations on squared-distance differences restrict tests to a line. Assign each record to its most frequent shape (breaking ties arbitrarily), erasing it for other shapes. If its total frequency is $f$ and largest shape frequency $f_0$, it contributes at least $f(f-f_0)$ ordered cross-shape pairs. By Cauchy–Schwarz the erasures cost $O(\sqrt{V M^2 B})=o(Mm)$, since $VB/m^2\ll B^2 q^4/(sn)=o(1)$ by $2\alpha-\zeta-1<0$ in (2).

The supports now separate by shape. Drop shapes with support larger than a sufficiently large constant times $V/M$ times their placement count. This costs an arbitrarily small fraction of the placements, hence at most that fraction of $Mm$ records. Some remaining shape has $r=O(m)$ placements and $\gg rm$ records. Normalize its triples by direct isometries $h_i$ taking the first site to zero and the second to the positive horizontal axis; the third is fixed by ordered collinearity. They are distinct since the normalized triple has a unique inverse image under each frame. Take $D_i\subseteq h_i(P)$ to be the images of retained tests. The bound of two images per record after normalization, and alternatively two per pair of first ranks in their narrow window, yield
$$
\sum_i |D_i|\gg rm,\qquad
\eta=\max(1,|\bigcup_i D_i|/m)\ll\min(Xr/(ns),\sqrt{X/s}).
\tag{5}
$$
Indeed $V/(Mm)\ll X/(ns)$, $nq\sqrt{B/s}/m=\sqrt{X/s}$, and the mass lower bound absorbs the maximum with one.

Write $h_i(p)=U_i(p-v)+w_i$ with $U_i$ a rotation matrix. All $w_i=h_i(v)$ lie on the common horizontal axis. Any one value has at most $2T$ indices: its owner $h_i^{-1}(0)$ is on the shell of radius $|w_i|$ about $v$ and is different from $v$. The images of $v$ and the owner fix a direct motion.

## 3. Pruning directions

For each occurring rotation matrix $U$ put $J_U=\{i:U_i=U\}$, $N_U=|J_U|$, $M_U=\sum_{i\in J_U}|D_i|$. For any subcollection $\mathcal U$ of these matrices,
$$
\sum_{U\in\mathcal U}\frac{M_U^2}{N_U}
\ll \eta m\big(m|\mathcal U|+Br+Bm\big).
\tag{6}
$$
To see this, Cauchy–Schwarz on the union gives $M_U^2\le\eta m\sum_{i,j\in J_U}|D_i\cap D_j|$. Divide by $N_U$ and sum. The diagonal contributes at most $m|\mathcal U|$ inside the parentheses. For $i\ne j$ in $J_U$, the two preimages of a common image differ by a nonzero fixed vector $U^{-1}(w_j-w_i)$, taking the preimage at $i$ minus that at $j$. Long gaps give $O(B)$ per pair, hence $O(Br)$ in total after division.

For short gaps fix an ordered pair of different preimages in $P$. Its displacement is sent to a horizontal vector by at most two rotation matrices, one for each sign. For each such $U$, a given first index $i$ allows at most one $j$ since the $w_j$ are distinct within $J_U$. This costs at most $N_U$ per rotation before the division. Thus all short gaps contribute $O(Bm)$, proving (6) without assuming equal sizes of orientation classes.

Discard matrices with $N_U>C\eta$ and their indices, where $C$ is a sufficiently large constant. For this subcollection $|\mathcal U|\le r/(C\eta)$. Cauchy–Schwarz with (6) gives
$$
\left(\frac{\sum_{U\in\mathcal U} M_U}{rm}\right)^2
\ll 1/C+\eta B/m+\eta B/r.
$$
The last terms have powers at most $\alpha+(\alpha-\zeta)/2-1$ and $2\alpha-\zeta-1$, both negative by (2), (5). Thus the remaining indices still carry $\gg rm$ mass. Below $r,\eta$ continue to denote their **original** values.

## 4. Pulling back the opposite circles

Cauchy–Schwarz on the normalized union gives total ordered overlap at least a constant times $r^2m/\eta$ for the remaining indices. Pairs with $w_i=w_j$ cost at most $2Trm$, negligible since $T\eta/r\ll TX/(ns)$ has power at most $\rho_++\alpha-1-\zeta<0$ in each range.

For every ordered pair $i,j$ left with $w_i\ne w_j$, a common image $x$ gives a site $p=h_i^{-1}(x)\in P$ with
$$
|p-b_{ij}|\in\mathcal R,\qquad b_{ij}=h_i^{-1}(w_j)\ne v.
$$
Indeed the distance equals $|x-w_j|$. At each fixed ordered pair this is injective from common images into incidences. Take all $k$ circles around each $b_{ij}$ with radii in $\mathcal R$, counted with multiplicity. Their total weight is at most $r^2k\le n^3$ eventually because $r=O(m)$, $k\le m/T$ and $T\to\infty$.

For a fixed $b=b_{ij}\ne v$, the nonzero vector $b-v$ is sent to $w_j-w_i$ by $U_i$, so there are at most two possibilities for $U_i$. For each there are at most $C\eta$ remaining indices $i$ by §3. For a fixed $i$, the label $w_j=h_i(b)$ occurs at most $2T$ times. Thus each circle has weight $O(T\eta)$, including all possible coincidences of radii and centers.

Apply (3) with $d=3,j=3$ to the $m$ sites:
$$
1\ll \frac{\eta}{r^2m}
\left(m^{2/3}(r^2k)^{2/3}(T\eta)^{1/3}
+n^{3\varepsilon} m^{6/11}(r^2k)^{9/11}(T\eta)^{2/11}
+mT\eta+r^2k\right).
\tag{7}
$$
After substituting $k\le m/T$ and both inequalities of (5), the cube of the first term and the eleventh power of the second, with the prefactor included, are bounded up to constants by
$$
\frac{(X/s)^3}{qnT},\qquad
n^{33\varepsilon}\frac{(X/s)^{17/2}}{q^4 T^7},
$$
respectively. Indeed these powers before (5) are at most $\eta^4 m/(r^2 T)$ and $n^{33\varepsilon}\eta^{13}m^4/(r^4 T^7)$. The last two terms of (7) are $O(T(X/(ns))^2)$ and $O(\sqrt{X/s}/T)$. Thus the four powers to check are
$$
3(\alpha-\zeta)-1-\rho_-,\qquad
33\varepsilon+\tfrac{17}2(\alpha-\zeta)-7\rho_-,\qquad
\rho_++2(\alpha-\zeta)-2,\qquad
(\alpha-\zeta)/2-\rho_- .
$$
They are all negative for both rows of (2), contradicting (7).

## 5. Nonradial parts

In the other branch take all ordered pairs $i,u$ from the remaining parts that are noncollinear with $v$. There are $M\asymp ms$ placements: at least half of each such part is off the line through $v$ and any first site. Drop tests steep to either site at total cost $O(MB)=o(Mm)$. Each unit of the pair rank span at other tests is an active disagreement. Using (4), each group has $O(Bs)$ pairs and the total span is $O(Mn\sqrt{Bs})$. So $\gg Mm$ incidences have width $O(q\sqrt{Bs})$. Keep one common weak order between the first site and test radii about $v$, losing at most half. We have $V\ll nq\sqrt{Bs}$ distinct squared-distance records in these two coordinates.

Use [1712, concentration §§3–4](../rare-distance-forty-one-over-102-growth-1712/concentration.md) for the ellipse labels. With $v$ as origin, set $a=|i|^2,b=|u|^2$ and let $c>0$ be the squared test radius. At that radius the records lie on
$$
(x,y)=(a+c,b+c)-2\sqrt c\, (i\cdot z,u\cdot z),\qquad |z|=1 .
$$
Noncollinearity makes this a nondegenerate ellipse with at most one test per incidence at a fixed placement and radius. Its center and first squared coordinate half-width give $a+c,4ac$; the common weak order recovers $a,c$ separately, also at a tie. The second center coordinate and squared half-width of $x+y$ give $b,i\cdot u$. Hence at most $2T$ owners and two partners per owner are possible, for weight at most $4T$. Use only labels satisfying the chosen order. The four-dimensional family from the cited argument uses the common root $c$ of $c^2-h_jc+N_j/4=0$ for the two center coordinates $h_j$ and squared half-widths $N_j$. Its nonzero degree-eight homogeneous relation, with a smooth real point, is independent of $n$ and of the chosen $v$.

The total weight is at most $Mk\le n^2$ eventually since $\zeta<\rho_-$. Apply (3) with $d=4,j=2$:
$$
1\ll\frac{V^{2/3}(Mk)^{2/3}T^{1/3}
+n^{2\varepsilon} V^{1/2}(Mk)^{7/8}T^{1/8}+VT+Mk}{Mm}.
$$
Using $k\le m/T$ gives the four powers before $o(1)$
$$
(\alpha-\rho_-)/3,\qquad
(2+2\alpha+\zeta-6\rho_-)/8+2\varepsilon,\qquad
\rho_+-1+(\alpha-\zeta)/2,\qquad -\rho_-.
$$
They too are negative for both rows of (2). This contradiction finishes the proof of (1).

**Checks.** Run `python3 verify.py` with assertions enabled to test the pruning and pullback counts on exact data and check the rational exponents. The finite examples are not premises of the proof. No claim of formal verification, external review or priority is made.
