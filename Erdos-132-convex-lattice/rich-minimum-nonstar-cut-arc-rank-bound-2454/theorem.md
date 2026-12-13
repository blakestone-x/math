# A rich minimum costs another rank on long cut arcs

Let $n$ distinct planar sites realize $K$ distances, ranked in increasing order
$$
             \lambda_1=m<\cdots<\lambda_{K-1}=1<\lambda_K=D.
$$
A distance is **rich** if it occurs on more than $n$ unordered pairs, and rare otherwise. Let $A$ be the set of diameter endpoints. A **cut** is a unit pair with neither endpoint in $A$; let $C$ be the set of cut endpoints. Write $\mathcal H=A\cup C$ with its convex cyclic order; all arc counts below are in this list, **not** in the full hull.

**Theorem.** Assume there is at least one cut, some diameter component is not a star, and the minimum $m$ is rich.

* If $K\ge9$, then $|\mathcal H|\le 2K-4$. In fact, for each cut with an endpoint of cut-degree one, each open arc contains at most $K-3$ sites.
* If $K\ge10$, the same arc bound holds for **every** cut, without a degree restriction.

**Consequence for a one-rare configuration.** If the set has a cut and a nonstar diameter component but not two different rare distances, then
$$
  \begin{array}{c|ccc}
     n & 19,20 &21,22&23,24\\\hline
     |A|+|C|\text{ at most} &14&16&18.
  \end{array}
$$
These are restrictions, not solutions of the unrestricted cases. There is no minimum-gap inequality or hypothesis on the number of nontrivial diameter components.

## 1. Cut arcs and turns

Use the [cut-arc theorem 2444][m2444], in particular its §1. The list $\mathcal H$ is strictly convex. Fix a cut $UV$ and write $P_1,\dots,P_a$ in order along one open arc from $U$ to $V$. Then:

* $a\le K-2$. All internal chords $P_iP_j$ are low (below one). Their ranks strictly increase under proper inclusion of index intervals.
* The contacts from $U$ to this arc form an increasing low prefix followed by unit contacts. The same holds from $V$ in reverse. If $U$ has at most one unit contact in the arc, the strict inclusion rule also holds on $U,P_1,\dots,P_a$: the comparisons from $U$ are strict, and $UP_k>P_jP_k$ for $j<k$ by the strict diagonal-sum inequality on $U,P_j,P_k,V$ and $P_jV\le UV$. The reversed statement holds for $V$.
* There are at least two actives on the open arc, and a site $Q_*$ on the opposite open arc has two consecutive diameter mates $P_i,P_{i+1}$. The two actives have different distances from $U$ and likewise from $V$, by the strict comparisons using their diameter mates.

The exterior turns at the $P_i$ along the closed arc $U,P_1,\dots,P_a,V$ have sum **strictly below** $\pi$. Indeed, close the convex polygon by $VU$. The sum in question equals its interior angles at $U,V$ added together. Both are acute: $VP_1\le UV$ and $UP_a\le UV$, so the cosine law gives positive cosines. Consequently the same turn bound holds on every subchain.

By [1319][m1319] richness of the minimum gives
$$
           \lambda_2/m\le\sqrt{2+\sqrt3}=2\cos(\pi/12).
$$
Only this numerical consequence of richness is needed for the geometric assertion.

## 2. The seven-step lemma

Consider a subchain with the strict inclusion rule, on which the rank of every chord of span $s$ (number of steps) is at most $s+1$. The lower bound $s$ follows by nesting. In any interval containing a two-step chord of rank three the rank is necessarily $s+1$: enlarge that chord one step at a time. In particular the same upper and lower rules follow on **all** subintervals if the full interval of length $J$ has rank at most $J+1$, by extending each subinterval in a strict chain to the full one.

**Lemma.** If $J\ge7$, the chain is a regular circular chain: equal angular steps in one direction about a common center. Every chord of span $s\ge2$ has actual rank $s+1$.

It suffices to prove this on seven steps. Consecutive such windows overlap in seven sites, hence have the same circle, step and direction. All two-step ranks will be three, which also gives the assertion for longer spans.

Work on $X_0,\ldots,X_7$ in convex order. Record seven side ranks in $\{1,2\}$ and six two-step ranks in $\{2,3\}$. This is the complete list of local choices we need; equalities are recorded as equal ranks. A two-step rank must exceed both included side ranks. Temporarily use $m$ as the unit of length, writing $t=\lambda_2/m$, $v=\lambda_3/m$. There are three types of turn:

1. A **B** turn has two-step rank two, so sides $1,1$ in these scaled lengths. Its exterior turn is $\theta=2\arccos(t/2)\ge\pi/6$. Write $b$ for their number.
2. A **short** turn has two-step rank three and sides $1,1$. Its turn is less than $\theta$ since $v>t$.
3. An **extended** turn has two-step rank three and at least one side of length $t$. Write $e$ for their number.

Six B turns are impossible by the strict total-turn bound. Two more tests apply **only when there are adjacent B turns**. Three consecutive unit steps turning by $\theta,\theta$ then give a chord of length $1+2\cos\theta=t^2-1$ (positive since $t>1$). Its rank is at least three, so $v\le t^2-1$.

* For sides of lengths $a,b'$ and two-step length $v$ the cosine of the exterior turn is $(v^2-a^2-b'^2)/(2ab')$, decreasing in either side for $a,b'<v$. Thus at an extended turn this cosine is at most
$$
       \frac{(t^2-1)^2-1-t^2}{2t}
              =\frac{t(t^2-3)}2=\cos(3\theta/2).
$$
Here $0<3\theta/2<\pi$ since $t>1$, so each such turn is at least $\pi/4$. Exclude $2b+3e\ge12$.
* If $b\ge3$ then $\theta<\pi/3$. A short turn adjacent to a B turn is impossible: its presence gives $v<2$ while the three-step chord through the adjacent B pair has length $1+2\cos\theta>2$, forcing rank four. The three-step chord through the B and short turn also has rank four, as it includes a two-step chord of rank three. But it is strictly longer. For the three unit steps, the squared length is $3+2(\cos x+\cos y+\cos(x+y))$ in their exterior turns $x,y$; replacing one of $\theta,\theta$ by a smaller positive turn strictly increases this expression.

### Reconstructing the shift

To test the remaining words, use the intended shift $X_i\mapsto X_{i+1}$ on indices $0,\dots,6$. Call a pair of these indices **known** if the mutual distance is guaranteed equal to the mutual distance of their images. The following sufficient rules are used:

* for spans one and two, the recorded ranks before and after the shift agree;
* for a longer span, each of the two intervals contains a two-step chord of rank three, forcing rank span plus one in both.

Start with any known pair. There is a unique orientation-preserving plane isometry taking that ordered pair to its images. A new index with known distances to two already fixed indices is also taken to its image. In fact, the two circles about the images of the fixed indices determine the point uniquely on the prescribed side of their line: the strict convex ordering gives the same nonzero orientation sign for the triple and its shifted triple, regardless of which index is between the others. In particular the other intersection does not qualify. Repeat and try all initial pairs until a reconstruction succeeds.

The accompanying [exact word checker](verify.py) uses the following exhaustive procedure, with no floating-point tests:

    for all 2^7 side words and 2^6 two-step words:
        discard failures of strict nesting
        discard six B turns
        if adjacent B turns exist:
            discard if 2b+3e >= 12
            discard if b>=3 and some B abuts a short turn
        require some known pair whose closure is all seven source indices

The respective discard counts are $7582,1,102,65$; all $442$ remaining words admit the reconstruction. For example the periodic word of side ranks $2112112$ and two-step ranks $323323$ is covered: start at indices $0,4$, add $5$, then $1,2$, then $6$, then $3$. The two initial distances of span four are both rank five. There is no assumption of distinct low lengths at unrelated positions, nor of the same witness used to increase the rank before and after shifting.

The reconstructed direct isometry is not a translation, by strict convexity. It is a rotation, and the sites have consecutive equal angular steps about its center, advancing less than a full turn by convex order. The two-step ranks are identical and cannot all be two. This proves the lemma.

## 3. Extension and obstruction with a single contact

Suppose one open arc has $L=K-2$ sites, the maximum allowed by 2444. Assume $K\ge9$, so $L\ge7$. First suppose $U$ has at most one unit contact with $P_1,\dots,P_L$. If an endpoint, say $U$, has cut-degree one, then it cannot have two unit contacts with the arc: these would include $P_{L-1},P_L$, and the latter cannot be active by the strict comparison at an active site. Thus $UP_L$ would give another cut. Hence the first case indeed covers either cut endpoint of degree one.

The list $U,P_1,\dots,P_L$ has the strict inclusion rule and its full rank is at most $K-1=L+1$. By the lemma this chain is regular, has rank $s+1$ at every span $s\ge2$, and $UP_L=1$. If $V$ has two or more unit contacts on the arc, then $VP_1=VP_2=1$. Since $VU=1$, its unit circle through $U,P_1,P_2$ would contain the entire chain, contrary to the two actives with different distances to $V$. Thus the lemma applies also from $V$ in reverse. Now both endpoints extend the same regular chain.

Write $P_0=U,\ P_{L+1}=V$. Let $R$ be the common radius and $2\alpha$ the step. Since $UP_L=UV=1$ and the ordered chain advances less than a full turn, $\alpha=\pi/(2L+1)$. As in [2444 §3][m2444], use $Q_*$ with consecutive diameter mates $P_i,P_{i+1}$, $1\le i<L$. With the radial direction to the short-arc midpoint positive, the regular vertex of index $i+L+1$ modulo $2L+1$ has coordinate $-R$ on the perpendicular bisector and is one from the two mates. Strict convex order puts $Q_*$ on the inward side of this chord; its common distance $D>1$ puts its coordinate at $-s$ with $s>R$. Each squared distance from that regular vertex to the chain at regular step $j$ changes as
$$
              \ell_j^2\ \longmapsto\ (s-R)^2+(s/R)\ell_j^2,
                   \qquad \ell_j=2R\sin(j\alpha).
$$
The regular steps to $P_0,\dots,P_{i-1}$ are $L-i,\dots,L-1$, and to $P_{L+1},P_L,\dots,P_{i+2}$ are $i,\dots,L-1$. One list contains both $L-2,L-1$. These lengths have actual ranks $L-1,L$ before displacement; the new lengths strictly increase from their respective old lengths, are strictly ordered and are less than $D$ (the new length at step $L$). Thus they must have ranks $L,L+1$. Their squared-length increases should be strictly increasing by the display. Instead the required increases are
$$
          \ell_{j+1}^2-\ell_j^2=4R^2\sin\alpha\sin((2j+1)\alpha),
$$
strictly decreasing between $L-2,L-1$ since $\sin4\alpha>\sin2\alpha$. This excludes the whole first case.

The cut graph is a nonempty forest by [1960 §1][m1960]. Choosing a cut incident to a leaf gives the arc bound on both sides, hence $|\mathcal H|\le 2+2(K-3)=2K-4$. This proves the first assertion.

## 4. Two contacts at each end

Now let $K\ge10$, $L=K-2\ge8$. If a cut has a saturated open arc with $L$ vertices, the chain $P_1,\dots,P_L$ has $L-1\ge7$ steps and full rank at most $K-2=L$ because its internal chords are low. Thus it is regular by §2. Write $R,2\alpha$ for its radius and angular step, and put $\ell_j=2R\sin(j\alpha)$ for $1\le j\le L-1$. We have
$$
       0<\alpha<\frac{\pi}{2L-3},\qquad
       \ell_j=\lambda_{j+1}\quad(2\le j\le L-1).
$$
The angle bound follows from increasing last chords on a single traversal. No assertion about the rank of $\ell_1$ is needed.

Neither $U$ nor $V$ can have three unit contacts to the chain: its circle would then contain every $P_j$. By §3 the only remaining situation is exactly two contacts at each end:
$$
                      UP_{L-1}=UP_L=VP_1=VP_2=1.
$$
Take the common circle center as origin and the midpoint direction of $P_{L-1}P_L$ on the short arc as positive. By strict convex order and $UP_j<1$ for $j\le L-2$, the coordinate of $U$ on this perpendicular bisector is
$$
       R\cos\alpha-\sqrt{1-\ell_1^2/4}=-\rho<0.
$$
Indeed the other sign is on the wrong side, and a nonnegative coordinate would put every other vertex at least as far away as $P_L$. Likewise $V$ has radius $\rho$ in the opposite direction to the short-arc midpoint of $P_1P_2$. So
$$
       1=2\rho\sin((L-2)\alpha),\qquad
       2R\sin((L-2)\alpha)=\ell_{L-2}<1,\qquad \rho>R .
$$

Write $y_j=UP_j$. For $3\le j\le L-2$, the strictly increasing low prefix gives rank at most $j+2$ for $y_j$, since the last low rank is $L$. Also $y_j>P_1P_j=\ell_{j-1}=\lambda_j$ by the diagonal comparison with $V$. Thus
$$
 y_j=\ell_{j+d_j},\qquad d_j\in\{0,1\},\qquad
                 d_j\text{ nondecreasing}.
$$
By the midpoint coordinates just given this means
$$
 R^2+\rho^2+2R\rho\cos((2L-1-2j)\alpha)
                   =2R^2-2R^2\cos(2(j+d_j)\alpha).                 \tag{1}
$$
For each fixed offset $d$, this is a constant plus a sinusoid in $2j\alpha$ equaling zero. The sinusoid has nonzero amplitude: the two oscillatory terms have unequal amplitudes $2R\rho$ and $2R^2$. Thus at most two distinct angles modulo $2\pi$ work for each offset. All tested angles are distinct by the single traversal, so $L-4\le4$.

At $L=8$ we need offsets $0,0,1,1$ at $j=3,4,5,6$. Taking successive differences in (1) for the two equal-offset pairs and dividing by $4R\sin\alpha$ gives
$$
      \rho\sin(8\alpha)=R\sin(7\alpha),\qquad
      \rho\sin(4\alpha)=R\sin(13\alpha).
$$
All angles in these sines are in $(0,\pi)$ by $\alpha<\pi/13$. Since $\rho>R$, the first equality implies $\sin(8\alpha)<\sin(7\alpha)$ and hence $15\alpha>\pi$. The second implies $\sin(4\alpha)<\sin(13\alpha)$ and hence $17\alpha<\pi$, impossible. This proves the every-cut assertion.

## 5. Pair-count application and replay

With a cut the diameter graph is a forest, so the diameter is rare; with a nonstar it occurs at least three times. In the absence of a second rare length the minimum is rich and
$$
                    K\le1+\left\lfloor\frac{\binom n2-3}{n+1}\right\rfloor.
$$
This gives $9,10,11$ for the three pairs of orders in the opening table. If the actual $K\le8$, [2444][m2444] already gives $|\mathcal H|\le14$; otherwise apply the first assertion above. This establishes the stated consequence. $\square$

Run **python3 -B verify.py** and compare with [replay.txt](replay.txt). The seven-step enumeration is part of the proof; the checks of the final two offsets and the small-order arithmetic are supplementary.

[m1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[m1960]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[m2444]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
