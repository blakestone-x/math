# Logarithmic samples for the tangent space of sparse planar comparisons

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Incident directions](incident-directions.md) · [Coordinate recovery](coordinate-seeds.md) · [Tangents](tangent-rank.md) · [Checks](check_sparse_tangents.py) · [Output](sparse-tangents-results.txt)

## 1. Result

Use the hypotheses of [Coordinate recovery §1](coordinate-seeds.md) (CS). There are $n\ge3$ distinct labeled planar sites $P$, with a list $\mathcal C$ of distinct ordered comparisons $(x,y,z)$ of three distinct sites certifying $|x-y|=|x-z|$. Include both target orders. At each pin $x$ each first target $y$ occurs with at most two partners, and at least $\sigma n$ different first targets occur with two partners, $0<\sigma\le1$. Put $L=\log(2n)$.

Write $\mathcal V$ for the real vector space of fields $v:P\to\mathbb R^2$ satisfying
$$
     (x-y)\cdot(v_x-v_y)=(x-z)\cdot(v_x-v_z)
                                      \qquad ((x,y,z)\in\mathcal C).
$$

**Claim.** Fix $A>0$. For suitable constants depending only on $A$, assume
$$
                      \sigma^3 n\ge K_A L^2 .                              \tag{1}
$$
For a uniform set $T$ of $\min\{n,\lceil C_A \sigma^{-1} L\rceil\}$ sites, with probability at least $1-n^{-A}$ the restriction of $\mathcal V$ to $T$ is injective. In particular
$$
                     \dim\mathcal V\ll \sigma^{-1} L                       \tag{2}
$$
under (1) with $A=1$. The transcendence degree of all coordinates over the coordinates on a successful $T$ is zero. There is a certificate of $2(n-|T|)$ comparisons from the list for which the sampled coordinates and the comparison residuals together admit a Lipschitz inverse locally at $P$.

**Simultaneous erasures.** When the sample size is smaller than $n$, the same conclusions hold with the same probability simultaneously for all the following changes. Erase any $\lfloor L\rfloor$ or fewer sampled sites from the anchor set. At **each** site outside the remaining anchors, delete any $\lfloor\sigma n/4\rfloor$ or fewer of its ordered comparisons. Keep all rows with a remaining anchor as the pin. The field, restriction and certificate assertions use the retained anchors and comparisons, with a new certificate allowed for each choice. The sample can also be uniform inside any fixed allowed set of size at least $(1-\sigma/100)n$, provided the requested number is available there.

The result in particular applies at fixed density or at inverse polylogarithmic density. It saves one logarithm over the tangent assertion of CS in this range and is sharp in sample size on the disconnected examples of CS §1. Indeed a translation of any unsampled component is already a nonzero field in the kernel. For general $\sigma$ the CS bound continues to apply. The argument here uses the actual target coordinates to linearize. We do not obtain global uniqueness or a rational decoder at this smaller sample size.

There is a useful geometric simplification with **no assumption (1)**. If each site has at most one line through it containing two or more other sites, the claim holds for every $\sigma$. This includes sets with no three collinear points.

### Applications and allowed anchors

* Given all true equalities at a site $x$, choose two neighbors for each target on each positive circle having at least three targets, using a cyclic order of the labels. This gives at least $n-1-2D_x(P)$ first targets with two partners, where $D_x$ counts distinct positive distances. For fixed $\eta>0$ and $\max_x D_x(P)\le (1/2-\eta)n$, large $n$ therefore gives $O_\eta(\log n)$ tangent nullity and $O_{\eta,A}(\log n)$ random anchors, even for this sparse choice. Compare the small absolute constant and use of all equalities in [Tangents](tangent-rank.md).
* One may prescribe **any** set $B\subseteq P$ of allowed anchors if the hypotheses hold internally on $B$, with the parameters evaluated at $|B|$, and every external pin has two listed comparisons against the same first target with three distinct targets in $B$. Keep these external comparisons intact. Apply the result in $B$ and add these two comparisons per external pin. Once $v$ vanishes on $B$, the two independent chord vectors force zero velocity there as well. The same extension works in stages, with targets of each added pin in the preceding stages. For full comparisons $\max_{x\in P}D_x(P)\le |B|/4$ suffices for any $B$ of size at least four, with $\sigma=1/4$ inside and small sizes handled by taking $B$ itself. The failure probability uses $|B|$ in place of $n$. Arbitrary sets missing an isolated component cannot in general be used.
* For [Erdős 604](https://www.erdosproblems.com/604), if $\sum_x D_x(P)=o(n^2)$, deleting the pins with $D_x(P)>n/8$ gives an internal set of $(1-o(1))n$ sites with this logarithmic bound. Nothing here rules out such a sequence.

## 2. One repeated direction and the private count

The target row at a pin $x$ is
$$
             f_{xyz}(v)=(x-y)\cdot v_y-(x-z)\cdot v_z .
$$
A row in a family with pins as labels is **private** if it lies outside the span of all the rows with other labels. At each site $y$ designate one line $\ell_y$ through $y$, for now arbitrary. For distinct pins $x,x'$ let
$$
  w_{xx'}=\#\{y\in P:y\in\ell(x,x'),\ \ell_y\ne\ell(x,x')\},
        \qquad W(S)=\sum_{\substack{x,x'\in S\\x\ne x'}} w_{xx'},
$$
where $\ell(x,x')$ is their line.

For any $N\le n$ targets and any subfamily of rows on those targets with labels in $S$, the private count is
$$
                            O(NL+W(S)).                                   \tag{3}
$$
Indeed first remove rows at any block $y$ whose pin $x$ lies on a nondesignated line through $y$ containing another pin $x'\in S$ distinct from $x,y$. This costs at most $4 W(S)$ since there are at most four ordered rows per pin and incident target. Remaining private rows stay private. Only the designated direction can now repeat across different labels at $y$.

Here are details on the extension of [Incident directions](incident-directions.md) (ID) to this situation. Keep just the private rows and split into at most eight lists as in ID §2, so at a block within each list all labels are different. Use the parameters of ID with two columns, $D$ a sufficiently large multiple of 16 of order $L$, $m=D/16$, $R=4D$. At a block keep two pools, the entries on its designated direction and all other entries together. In either pool with between one and $512D-1$ entries delete all its rows, continuing at all blocks until no such pool remains. Each pool can be charged just once. This costs $O(NL)$ rows in total across the lists.

Partition **each** surviving pool evenly over the **same** $2R$ indices at its block. Any $m$ indices see at least $m\lfloor512D/(2R)\rfloor=4D$ entries from each nonempty pool. One entry suffices to test the designated direction by homogeneity. The other pool, if nonempty, supplies more than $D$ pairwise different projective directions. Hence a homogeneous binary polynomial of any fixed degree at most $D$ vanishing on all entries of those $m$ groups vanishes on every entry of the block. This also holds with either pool empty.

This is precisely the evaluation property of ID §2. For clarity, in ID §3 the local assignment of one Vandermonde vector per group is possible since **labels** are distinct. Contraction against $m$ different such vectors tests the scalar polynomial on the corresponding $m$ groups. Its vanishing therefore extends to the entire evaluation table, even if that table includes proportional inputs. Such contractions span, and the simultaneous assignment by minors uses just injectivity on the space of these tables. The multiplicity contradiction of ID §4 now leaves no surviving row. This proves (3). The argument also permits a row with one block omitted, using the zero endpoint as in ID, and arbitrary nonzero signed multiples of the indicated local vectors.

When each site has at most one line containing two other sites, designate it if present. The initial deletion step then costs zero, so we may **replace $W$ by zero throughout**. The definition of $w$ above can overcount because it allows $y$ equal to one of the pins.

## 3. Controlling the exceptional cost on random labels

Designate at every site a line of maximum population through it, breaking ties arbitrarily. Then
$$
          \max_{x\ne x'} w_{xx'}\ll \sqrt n,\qquad
          \sum_{x\ne x'} w_{xx'}\ll n^2 L.                               \tag{4}
$$
To see this, group the lines spanned by sites by dyadic population $H\le h<2H$, $H\ge2$. Szemerédi–Trotter gives $O(n^2/H^3+n/H)$ lines of population at least $H$, as in [Arcs §2](arcs.md). In a group with $H\le\sqrt n$ a line contributes at most $h^3$ to the sum. For $H>\sqrt n$ each counted site on the line is its intersection with a different line of population at least $H$, so the weight per pair is $O(n/H)$. The contribution per group is $O(n^2)$ in either case and the pointwise bound follows too.

Let $d_x=\sum_{x'\ne x}w_{xx'}$. Start with all sites as candidates, or with any fixed allowed set omitting at most $\sigma n/100$ sites. Discard from the **sampling pool only** candidates with $d_x>C n L/\sigma$, choosing the absolute constant so that the remaining pool $Q$ misses at most $\sigma n/50$ sites by (4). Take
$$
                  t=\lceil c_A L/\sigma\rceil,\qquad c_A\ge1,
$$
and assume $2t<n$, since otherwise taking all sites suffices. For a uniform sample $S_t$ of $t$ sites in $Q$, we have with failure probability at most $n^{-A}/8$
$$
                    W(S_t)\ll_A t^2 L+\sqrt n\, L^2.                       \tag{5}
$$

Here and below the probability constants can be increased for finite small $n$. For the proof, a sample without replacement of length at most $t$ from the pool, possibly after an earlier disjoint sample with total length at most $t$, has the following bound for fixed nonnegative weights $a_x\le b$. Except with probability at most $n^{-A-6}$ the sampled sum is
$$
                 O_A\left((t/n)\sum_{x\in Q} a_x + b L\right).
$$
Indeed at each step the remaining population is at least $n/3$. For $b>0$ use $e^{a_x/b}\le1+(e-1)a_x/b$, iterate conditional expectations, and apply Markov's inequality. This also works conditionally for weights determined by the earlier sample.

Split the sample at random into halves $I,J$ of sizes differing by at most one. Set $w_{xx}=0$. For the first half the preceding estimate gives simultaneously, except with probability at most $(n+1)n^{-A-6}$,
$$
  \sum_{x\in I}d_x\ll_A ntL,\qquad
  \max_{y\in Q}\sum_{x\in I}w_{xy}\ll_A tL/\sigma+\sqrt n\,L.
$$
Here we used $t\ge L/\sigma$. Apply the estimate to the second half for weights $\sum_{x\in I}w_{xy}$ indexed by $y$. Their total over $Q$ is $O_A(ntL)$ on this event, so the crossing sum is $O_A(t^2L+\sqrt n\,L^2)$. Given the unordered set $S_t$, its expected crossing sum is at least $W(S_t)/4$ and the sum is at most $W(S_t)/2$. Thus with conditional probability at least $1/3$ it is at least $W(S_t)/8$. This proves (5) by increasing constants.

Write $B=\sigma n/8$. Once $c_A$ is fixed take $K_A$ in (1) sufficiently large that (5) gives
$$
                               W(S_t)\le BL.                              \tag{6}
$$
Indeed $t^2\ll c_A^2 L^2/\sigma^2$ and $\sqrt n L\le \sigma n/\sqrt{K_A}$ by (1). In the geometric simplification of §2 use all candidates as $Q$ and (6) always holds with the zero cost convention.

## 4. Testing zero velocities

We adapt CS §§2–4. For a sample $S$ start with known set $S$ and unknown set $F^0(S)=P\setminus S$. In round $i+1$ take the space of test fields
$$
 \mathcal L_i(S)=\{v:\ v_y=0\ (y\notin F^i(S)),\
                   f_{pyz}(v)=0\ ((p,y,z)\in\mathcal C,\ p\in S)\}.
$$
A row is missed if $f_{xyz}$ is nonzero somewhere on this space. Add to the known set every pin having at least $\sigma n/2$ different first targets with two unmissed comparisons each, obtaining unknown set $F^{i+1}(S)$. Enlarging $S$ shrinks the unknown sets by induction, since every test space then shrinks.

Compute the tests on the original list. Consider any velocity field vanishing on $S$ that respects the differentiated comparisons after deleting at most $\sigma n/4$ ordered comparisons at each pin outside $S$. It vanishes on all known sites. Indeed such a field belongs to the test space at each step by induction, since the sampled rows were untouched. At a newly added pin there is at least one first target whose two unmissed comparisons both survived the deletions. Thus we get
$$
                     (z-y)\cdot v_x=(w-y)\cdot v_x=0
$$
from the two comparisons, and $y,z,w$ are three distinct sites on a circle, hence noncollinear. Conversely a pin still unknown after the step accounts for at least $\sigma n/2$ missed ordered rows, one for each eligible first target with at least one missed comparison. Each miss touches the preceding unknown set. Thus if a pin remains unknown, the preceding unknown set has size at least $B$.

## 5. One sample for all the rounds

Use a uniform permutation of $Q$, with prefix sets $S_j$ and new labels $x_j$. For
$\lfloor t/2\rfloor<j\le t$ and a fixed $i\ge0$ put $M_j=|F^i(S_j)|$, $g(M)=\max(M,B)$ and
$$
 X_j^i=\frac{\#\{\text{misses at } x_j \text{ in round } i+1
                                  \text{ for }S_{j-1}\}}{4g(M_{j-1})},
 \qquad V_j^i=\frac{M_{j-1}-M_j}{g(M_{j-1})}.
$$
Both variables are in $[0,1]$. The lower cutoff in the denominator lets us use (6) up to the last round.

### Reverse exposure

Condition on the prefix **set** $S_j$ and ordered suffix after it. Then $x_j$ is uniform on $S_j$. We claim for an absolute $C$ that
$$
    \mathbb E_{\rm rev}\!\left[ X_j^i {\bf1}_{W(S_j)\le BL}\right]
               \le C L/j+C\mathbb E_{\rm rev}V_j^i .                       \tag{7}
$$
We include the counting details since the unknown sets change with the deleted label. Assume $W(S_j)\le BL$, let $F=F^i(S_j)$, $M=|F|$, and for each possible deletion $x\in S_j$ put
$$
         F_x=F^i(S_j\setminus\{x\}),\qquad D_x=F_x\setminus F,\qquad
                        \Delta_x=|D_x|.
$$
For $\Delta_x>g(M)$ we have $X_j^i\le 2V_j^i$. In the remaining sums take just deletions with $\Delta_x\le g(M)$. Write
$$
        e_z=\#\{x:z\in D_x\},\qquad G=F\cup\{z:e_z>L\},
        \qquad |G|\le M+L^{-1}\sum_x\Delta_x .
$$

* For each such deletion $x$, misses touching $D_x$ cost at most $4\Delta_x$. Any other miss touches $F$.
* Misses with both endpoints in $G$ are private among all rows with targets in $G$ and pins in $S_j$. Indeed a witnessing test field vanishes on every other label's rows. By (3) these cost $O(L|G|+BL)$ in total.
* In a remaining miss the unknown endpoint $y$ belongs to $F$ and the other endpoint $z$ lies outside $G\cup F_x$. The value $v_y$ in a witnessing test field gives a linear functional nonzero on $x-y$ and zero on $p-y$ whenever $p\in S_j\setminus\{x\}$ compares $y$ to any target outside $F_x$. At fixed $y$ choose at most two of the remaining misses whose vectors span the vectors of all of them. Each functional is nonzero on some basis vector $p-y$ with partner $z'$. Thus either $p=x$ or $z'\in F_x$, in which case $z'\in D_x$ because $z'\notin G$. Each basis vector allows at most $1+e_{z'}\le1+L$ choices of $x$. At four ordered rows per label per endpoint this costs $O(LM)$ in total.

The numerators together cost $O(Lg(M)+\sum_x\Delta_x)$. For these deletions $g(M)\le g(|F_x|)\le 2g(M)$, proving (7) upon division and averaging. In particular the constant there does not depend on the eventual choices of $c_A,K_A$.

### Two tails

Take $r=\lceil\log(8/\sigma)\rceil$. Average $X_j^i,V_j^i$ over $0\le i<r$ to obtain $X_j,V_j$, and put $\widehat X_j=X_j{\bf1}_{W(S_j)\le BL}$. Deterministically $\sum_j V_j\le1+\log n$ by telescoping for each $i$ while the unknown count stays positive and allowing one last drop to zero. By (7), for an absolute $a>0$ small enough,
$$
            \mathbb E_{\rm rev}\exp(a\widehat X_j-V_j)
                         \le 1+2a C L/j .
$$
Indeed use $e^{a u}\le1+2au$ and $e^{-u}\le1-(1-e^{-1})u$ on $[0,1]$. Iterate in reverse order, using $\sum_j 1/j\le2$ on this interval. Markov's inequality gives
$$
               \Pr\left(\sum_j\widehat X_j>C'_A L\right)
                                     \le n^{-A}/8                         \tag{8}
$$
for suitable $C'_A$. On (6) the truncation in (8) changes nothing, by monotonicity of the cost.

In forward order, whenever $F^{r+1}(S_{j-1})$ is nonempty, the unknown sets through round $r$ have size at least $B$. At least half the sites in each such set are in $Q$ and all are unsampled. Each site still unknown after round $i+1$ gives at least $\sigma n/2$ misses in that round. Therefore
$$
 \mathbb E_{\rm for} X_j^i\ge
         \frac{\sigma}{16}
         \frac{|F^{i+1}(S_{j-1})|}{|F^i(S_{j-1})|},\qquad
 \mathbb E_{\rm for} X_j\ge\frac{\sigma}{16}(\sigma/8)^{1/r}
                         \ge \frac{\sigma}{16e}
$$
by the arithmetic-geometric mean inequality. Set $Z_j=X_j$ on these histories and $Z_j=1$ otherwise. Then
$$
            \mathbb E_{\rm for} e^{-Z_j}
                     \le\exp(-(1-e^{-1})\sigma/(16e)).
$$
There are at least $t/2$ such steps. Iteration and Markov's inequality give $\Pr(\sum_j Z_j\le C'_A L)\le n^{-A}/8$ on taking $c_A$ sufficiently large. If $F^{r+1}(S_t)$ is nonempty then $Z_j=X_j$ at every step. Together with (6) and (8) this proves success with failure probability at most $3n^{-A}/8$.

Finally, a uniform ordered sample of $2t$ sites from all candidates contains at least $t$ sites of $Q$ with failure probability at most $\binom{2t}{t}40^{-t}\le n^{-A}/8$, increasing $c_A$ if necessary. Conditional on this event of sufficient size the first $t$ sites of $Q$ are uniform there. Success persists on adding sites. This proves success of the tests on a uniform sample of size $2t$. The order of choices is $C'_A$, then $c_A$, then $K_A$.

### Simultaneous anchor losses

Use the preceding estimates with exponent $A+4$. Choose the final sample constant $C_A$ large enough that the requested set $T$, when smaller than $n$, contains at least $4t$ sites with these new constants. Use the corresponding $K_{A+4}$ as the threshold in §1. When $T=P$ and no anchor losses are claimed the result is immediate.

Choose a uniform subset of $2t$ sites from $T$. Unconditionally it is uniform among the candidates. If any deletion of $k\le\lfloor L\rfloor$ anchors leaves a set on which the tests fail to clear the unknown set, fix one such deletion given $T$. With probability at least $4^{-k}$ the subsample avoids it. Indeed each of the $k$ specified sites, conditional on avoiding the earlier ones, is avoided with probability at least $1/4$ since $k\le t$ and $|T|\ge4t$. Then the subsample also fails by monotonicity. Consequently the probability of any such deletion is at most $4^L n^{-A-4}\le n^{-A}$. Section 4 gives the simultaneous comparison erasures at every unanchored site for each successful remaining sample.

## 6. Local stability and algebraicity

Use $T$ now for any successful remaining anchor set and the corresponding surviving list. The matrix of the differentiated comparisons restricted to velocities off $T$ has full column rank. Take $2(n-|T|)$ independent rows on these columns. For a variable configuration $U$ write $\mathcal R(U)$ for the coordinates on $T$ followed by the selected residuals
$$
        \frac12\left(|U_x-U_y|^2-|U_x-U_z|^2\right).
$$
Its square Jacobian at $P$ is invertible. Let $\lambda>0$ denote its least singular value, with Euclidean norms on all coordinates and outputs together. Each residual has a constant Hessian of operator norm at most four by the triangle inequality. Thus
$$
  \|D\mathcal R(U)-D\mathcal R(P)\|_{\rm op}
      \le 4\sqrt{2n}\,\|U-P\|.
$$
By the exact midpoint identity for quadratic maps, for any two configurations $U,V$ within radius $\lambda/(8\sqrt{2n})$ of $P$,
$$
   \|\mathcal R(U)-\mathcal R(V)\|
      =\left\|D\mathcal R\left((U+V)/2\right)(U-V)\right\|
      \ge (\lambda/2)\|U-V\|.
$$
This gives the claimed local inverse estimate including perturbations in the anchors. It gives no uniform lower bound on $\lambda$.

For the field assertion put $E=\mathbb Q(P)$ and $F=\mathbb Q(T)$, using all scalar coordinates of the indicated sites. If $E/F$ had positive transcendence degree, differentiate in a member of a transcendence basis, extending to $E$ by separability in characteristic zero. The coordinate derivatives give a nonzero real field in $\mathcal V$ vanishing on $T$, a contradiction. Thus $E/F$ is algebraic, in fact finite by finite generation. This does not assert $E=F$.

### Checks and remaining questions

Run [the standard-library checks](check_sparse_tangents.py) and compare with [the saved output](sparse-tangents-results.txt). These test the grouping with a repeated direction, secondary collinearity charges, propagation, anchor losses, and an anchored Jacobian certificate in small examples. They cannot prove the probability estimates. Can the exceptional cost in (3) be localized to unknown targets to remove (1)? For coordinate recovery, can one use the tangent bound to rule out other isolated realizations with the same sampled inputs?
