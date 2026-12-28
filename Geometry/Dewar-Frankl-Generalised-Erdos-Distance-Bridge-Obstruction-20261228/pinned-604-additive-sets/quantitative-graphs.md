# Uniform graph counts from a positive moment for pins

**28 December 2026 · AI-assisted proposed proof for independent review**

[Plane guide](README.md) · [Pin input](quantitative-pins.md) · [Finite checks](check_quantitative_graphs.py) · [Output](quantitative-graphs-results.txt)

## 1. Labeled records and growing graphs

Let $P$ be any $n\ge2$ points in the plane, $L=\log(2n)$, and $G$ any connected simple graph on $1\le v\le n$ labeled vertices with $b$ bridges and $\Delta=\max(1,\max_i\deg_G i)$. A drawing is a uniform random **injection** into $P$. The record gives the lengths of the labeled edges. A pinned record includes the location of one designated root. Write $M$ for the number of drawings with the same record as the random drawing, counting the drawing itself. We give positive moments for this full class size, including competitors outside any selected family.

The input proposed in [Quantitative pins](quantitative-pins.md) is that some absolute $c_0>0$ satisfies
$$
       \frac1{n(n-1)}\sum_{x\ne y} k(x,y)^{c_0}\le e^{C_0\sqrt L},
       \qquad k(x,y)=|\{z\in P: |x-z|=|x-y|\}|.                    \tag{1}
$$
We use the geometry of the [dense drawing manuscript](../beyond-bridgeless/dense.tex), denoted by DD, and for the bridge path improvement the norm estimate of the [operator manuscript](../beyond-bridgeless/operator.tex), denoted by OP. All three are research inputs subject to review.

Delete the bridges, calling each remaining connected component a block here, including singletons. Starting with any specified vertex in a block, we add **ears**. An ear is a simple path between two distinct placed labels, with all its interior labels new, or a simple cycle with exactly one label already placed. Each ear adds at least one label. We may ignore unused edges. Assume each block can be spanned in this way from any specified start with at most $c_1\sqrt L$ distinct labels per ear, for a sufficiently small absolute $c_1>0$. The assumption holds if all nonsingleton blocks have at most that many vertices. Indeed each unplaced component in a block sends at least two edges to the placed set, and joining their new ends within the component gives an ear. Trees have no ear condition.

**Proposed bounds.** There are absolute $C,c>0$ such that with $\theta=c/\Delta$,
$$
         (\mathbb E M^\theta)^{1/\theta}
              \le n\exp(Cv+Cb\sqrt L) .                              \tag{2}
$$
For pinned records omit the $n$ on the right. Consequently every family of fraction $\delta>0$ of the $(n)_v$ injections has at least
$$
       \boxed{\displaystyle n^{v-1}\delta^{1+C\Delta}
                                  \exp(-Cv-Cb\sqrt L)}                \tag{3}
$$
records. Multiply by $n$ for pinned records. In particular a fixed positive density costs only $e^{O_\delta(v)}$ even for growing degree. There is no fixed-graph qualification on these bounds. For arbitrary graphs one can always use a spanning tree, at the cost of replacing $b$ by $v-1$ and using the tree degree.

**Bridge paths.** If contracting the blocks gives a path, for ordinary records the stronger bound is
$$
      (\mathbb E M^\theta)^{1/\theta} \le n e^{Cv}L^b,
      \qquad
      |\text{records on the family}|\ge
                        n^{v-1}\delta^{1+C\Delta} e^{-Cv}L^{-b}.        \tag{4}
$$
More generally choose $q\ge1$ vertex-disjoint paths in the contracted tree with $s$ edges in total. A path may be a single block. Then
$$
       (\mathbb E M^\theta)^{1/\theta}
         \le n^q L^s\exp\big(Cv+C(b-s-q+1)\sqrt L\big).               \tag{5}
$$
Thus a diameter path incurs the $\sqrt L$ term only for bridges off it. Paying for extra starting locations can be useful for several long branches.

DD and OP give fixed-graph, fixed-density support estimates for the bridgeless and bridge path cases. The issues here are uniform constants, sparse families, and multiplicities in the **original** drawing space. Even for a single cycle the argument below allows the number of vertices to grow as a small multiple of $\sqrt L$. It uses a single bound on the product of the successive pin multiplicities, and a common threshold for the lines in all backward steps.

## 2. A product estimate under injections

Consider functions $F_j\ge1$ of the sites on sets $V_j$ of labels. Assume
$$
      \log\mathbb E F_j^\alpha \le B_j
$$
under uniform injections of those labels, with $0<\alpha\le1$ common to all $j$. Put $d_i=|\{j:i\in V_j\}|$, $D=\max(1,\max_i d_i)$. Then for $0<t\le\alpha/D$,
$$
    \frac1t\log\mathbb E\bigg(\prod_j F_j\bigg)^t
                \le \frac1\alpha\bigg(\sum_j B_j+\sum_i d_i\bigg).    \tag{6}
$$

To prove this, let $\nu$ be an arbitrary law on injections and let $K$ be its relative entropy against uniform injections. Order labels by **decreasing** $d_i$. Let
$$
       h_i=\log(n-i+1)-H_\nu(X_i\mid X_1,\ldots,X_{i-1})\ge0,
       \qquad \sum_i h_i=K .
$$
The relative entropy $K_j$ of the marginal on $V_j$ against a uniform injection there is at most
$$
       \sum_{i\in V_j}\big(h_i+\log(n/(n-i+1))\big)
$$
by the chain rule and conditioning on more labels. Since the second summand increases with $i$, rearrangement gives
$$
       \sum_j K_j\le DK+\frac{\sum_i d_i}{v}\log\frac{n^v}{(n)_v}
                     \le DK+\sum_i d_i.
$$
The last log is at most $v$, by averaging the first $v$ terms of the increasing sequence up to $n$ and using $n!\ge(n/e)^n$. The entropy inequality $\alpha\mathbb E_\nu\log F_j\le B_j+K_j$ follows by Jensen. Sum it and take $\nu$ proportional to $(\prod F_j)^t$ under uniform injections. This proves (6). Ordering the labels avoids a loss $Dv$ in the exponent when many steps share a single site.

A second fact concerns a partition of a finite drawing space into records $R$. Suppose $f(X)>0$ and $\sum_{X\in R}1/f(X)\le1$ in every class. Then for any $t>0$,
$$
                          \mathbb E M^t\le \mathbb E f^t                \tag{7}
$$
under uniform drawings. Indeed the harmonic mean of $f$ in the class is at least $|R|$. One way to obtain the hypothesis is to generate a drawing with the prescribed record, choosing uniformly at each step among the local fillings of that step. A choice incompatible with past or future constraints can simply fail. Then $1/f$ is the product of the choice probabilities for the actual drawing.

## 3. Local multiplicities on short paths and cycles

For an open path on $k$ labels include both ordered endpoint sites in its record. For a cycle on $k$ labels include the site of label zero. Write $M_k$ for the local class size, using only the edges of that path or cycle and injectivity on its own labels. We claim that for absolute $\alpha>0$,
$$
                \mathbb E M_k^\alpha\le C^k,
                        \qquad 3\le k\le c_1\sqrt L.                  \tag{8}
$$
All constants in this section are independent of $k$. We can require $n$ sufficiently large by decreasing $c_1$.

Order the labels $0,\ldots,k-1$ along the path or cyclically, dropping the closing edge for the moment. Define
$$
                    F=\prod_{i=1}^{k-1} k(x_{i-1},x_i),
$$
where $k(\cdot,\cdot)$ denotes (1). By (1), (6) and (7), for some absolute $0<\beta\le1$,
$$
             \mathbb E M_k^\beta\le\mathbb E F^\beta
                                       \le e^{C_2 k\sqrt L}.           \tag{9}
$$
Indeed the first site is given, and we can generate along the path using its edge lengths. The product bound also limits the **number** of competing prefixes from any specified initial site with prescribed lengths and product at most $n^e$ to $n^e$, by the same probability argument.

Take $e=10^{-5}$, $T=n^{1-8e}$, $\sigma=9e$, $d=100e$. Initially retain only drawings with $F\le n^e$ and $k(x_i,x_j)\le n^e$ for all distinct labels. By (1) and (9) this costs at most $O(n^{-a_0})$ in probability for some absolute $a_0>0$, taking $c_1$ small. For instance require $C_2 k\sqrt L\le(\beta e/4)\log n$. Call a line or an irreducible real conic with infinitely many real points rich if it has at least $n^{1-d}$ sites. Two different such curves meet in at most four points. Thus there are $O(n^{5d})$ rich curves by counting five-element sets and $O(n^{10d})$ sites on more than one. Delete all drawings meeting the latter set. This costs $O(k n^{-1+10d})$. In this range $(n)_k\ge n^k/2$.

### A common line threshold for backward tracing

Use the setup of DD §2. In a prefix of $j$ edges suppose the competitor has starting site $b$ and last site $y_j=g x_j$, where the isometry and starting site come from a list of $O(n^{2\sigma})$ pairs determined by $P,x_0$ alone. The competitor's prefix product is at most $n^e$. Trace backward. Given $y_l=h x_l$, either $y_{l-1}=h x_{l-1}$, or $x_l$ lies on the bisector of $x_{l-1}$ and $h^{-1}y_{l-1}$ and we replace $h$ by $h s_{L_l}$ with $s_{L_l}$ reflection in this bisector.

For the first nonrich bisector in this trace **fix all original entries except $x_l$**. The previous rich choices use the unique rich lines through the already fixed $x_{l+1},\ldots,x_j$. Each suffix position supplies at most a binary choice, even when the comparison itself depends on $x_l$. Thus there are $O(2^k n^{2\sigma})$ possibilities for $(h,b)$. The competing prefix through $y_{l-1}$ uses lengths independent of $x_l$ and has at most $n^e$ choices. Each offending bisector then permits fewer than $n^{1-d}$ choices for $x_l$. The union of failures has probability
$$
                           O(k2^k n^{2\sigma+e-d}).                  \tag{10}
$$
After deletion, starting with the identity and equal endpoints shows that an open path has at most $2^k$ retained drawings per class. Apply this also to the path obtained from a cycle by dropping the closing edge.

### Cycle comparison

We detail the dependence on $k$ in DD §3 to justify using the single threshold $d$. Write $a=x_0=y_0$, $j=k-2$. In centered coordinates let
$$
  Q(u,v)=|u|^2-|v|^2,\qquad B((u,v),(s,t))=u\cdot s-v\cdot t,
$$
and $D_a=\{(x-a,y-a): x,y\in P\setminus\{a\},\ |x-a|=|y-a|,\ k(a,x)\le n^e\}$. Thus $|D_a|\le n^{1+e}$. The pair $h=(x_j-a,y_j-a)$ and the final pair $z=(x_{k-1}-a,y_{k-1}-a)\in D_a$ satisfy $Q(z-h)=0$. Discarding $O(T)$ completions per pair of prefixes costs $O(n^{k-1+e} T)$ ordered comparisons by the prefix bound, hence fraction $O(n^{-7e})$ of drawings even deleting every participant.

* If $Q(h)=0$, equal Gram matrices give a common orthogonal map on the last two displacements. There are at most two maps given $h$, and at most $2|D_a|/T$ maps having $T$ matches in $D_a$. Discard the others by the preceding estimate.
* Otherwise $z$ lies on $B(z,w)=1/2$ for $w=h/Q(h)$. In such a hyperplane take all lines with at least $T/4$ matches in $D_a$. Across all hyperplanes there are $O(n^{2\sigma})$ of these by pairs. On each such line $Q$ vanishes identically, so the two projected lines correspond under an orthogonal map. The first projection is injective and misses zero since the original line misses zero. The orthogonal map is unique. As in DD §3 the translated first line $J$ is the bisector of $x_j,U^{-1}y_j$ for the corresponding motion $U$ about $a$. In particular $y_j=U s_J x_j$ and $J$ is rich.
* Remove these lines within the hyperplane. Discard fewer than $T$ residual matches by the prefix estimate. If no two-plane has at least $T/2$ residual matches, $\gg T^4$ quadruples determine the hyperplane, so we can exclude $O(n^{4\sigma})$ choices of $x_j$ per $a$. Otherwise $\gg T^3$ triples determine such a plane, giving $O(n^{3\sigma})$ planes per $a$. Use the residual-plane calculation of DD §3, paragraphs “Residual hyperplanes and planes” and “Using the second projection.” For each such plane either $a,x_j$ share a rich line or $O(n^{1-d})$ choices of $x_j$ suffice for deletion. To recall why, the possible $w$ lie on an affine line with nonisotropic direction, and $h=w/Q(w)$. Its first projection lies on a line through zero or on a nonsingular conic through zero. In the conic case the second projection is a linear image. A rank-one image has at most two preimages per point and lies on a different curve through zero. An invertible image cannot preserve this conic by the tangent and eigenvalue calculation there. Thus at least one of the translated curves fails the richness test by uniqueness at $a$. A zero image violates injectivity.

The last bullet therefore adds probability $O(n^{-1+4\sigma}+n^{3\sigma-d})$ of deletions. For the first two bullets the initial motions on the prefix are $U$ or $U s_J$, from a list determined by $P,a$ of size $O(n^{2\sigma})$. Apply (10). Outside the rich-line exception, every remaining comparison has the form
$$
          y_t=U\left(\prod_{i\in I,\ i>t}^{\searrow}s_{L_i}\right)x_t,
           \qquad 0\le t\le k-1,                                    \tag{11}
$$
where $I\subseteq\{1,\ldots,k-1\}$, each $L_i$ is the unique rich line through $x_i$, and larger indices occur on the left. The full reflection product fixes $a$. Together the preceding deletions cost $O(n^{-a_1})$ for some absolute $a_1>0$, since $k2^k=n^{o(1)}$.

### Turning the energy bound into a moment

Fix $0<u<\min(a_1,1/32)$, also small enough for the open path deletions above. For any $n^{-u}\le\lambda\le1$ we claim that after fraction at most $C^k\lambda$ is removed, the sum of squared class sizes on the remaining drawings is at most
$$
                              C^k\lambda^{-1}n^k.                     \tag{12}
$$
For the open path this follows already. For a cycle we give the parameter choices in DD §4.

Call lines with at least $\lambda n$ sites heavy. There are $O(1/(\lambda^3 n)+1/\lambda)=O(1/\lambda)$ by Szemerédi–Trotter since $\lambda\ge n^{-u}$. Ordered triples $(a,x,y)$ with $|a-x|=|a-y|$ and either $a$ or $x$ on a heavy line number $O(\lambda^{-1} n^2)$. Indeed on a fixed line each distinct target pair gives at most one pin unless the line is its bisector, when reflection determines the second target. The diagonal costs at most $n^2$. For a target on a fixed line use circle-line intersection. At pins on heavy lines, count the triples $(a,x_{k-1},y_{k-1})$, the other $k-2$ original sites and then at most $2^k$ competitors by the open path bound applied at endpoints $a,y_{k-1}$. This meets (12).

At other pins exclude $a,x_i$ on a common rich line, losing at most $k\lambda n^k$ tuples by uniqueness at $a$. For the first two targets impose the rotation estimate of DD §4 with parameters $K=A=\lceil 2/\lambda\rceil$, $D=3K$. Specifically retain only pairs on lines of population at most $K$ and exclude pins incident to more than $A R^{1/8}n/t_R^2$ lines of population at least $t_R=\lceil D R^{3/4}\rceil$ at any dyadic $1\le R\le\sqrt n$. Here $t_R\le\sqrt n$ for large $n$. The Szemerédi–Trotter bounds in DD §4 give loss $O((1/K+\lambda+1/A)n^2)$ pairs. For the first restriction sum the rich-line estimate on dyadic sizes between $K$ and $\lambda n$, and for the second sum the incidence bound using $\sum_R R^{-1/8}=O(1)$.

If $m_a(g)$ counts retained targets mapped into $P$ under a rotation $g$ about $a$, then
$$
                          \sum_{a,g}m_a(g)^2\ll D n^3.
$$
In fact for $n/(2R)<m_a(g)\le n/R$ and nonidentity $g$, at most $K A R^{1/8} n/t_R^2<m_a(g)/2$ matches have bisectors of population at least $t_R$, since a given bisector determines the line from $a$ to the target. Remaining ordered target pairs allow at most $t_R$ pins each, determining the rotation. Thus this scale costs $O(D n^3 R^{-1/4})$. Rotations of multiplicity at most $\sqrt n$ cost $O(n^{5/2+e})$ by the pair cut $k(a,x)\le n^e$, and identities cost at most $n^3$.

Exclude collinear $(a,x_1,x_2)$ at cost $O(K n^{k-1})$. It suffices to count comparisons of equal orientation signs of this triple and double their count by Cauchy–Schwarz. When $I$ is empty in (11), $U$ is then a rotation. The last display multiplied by $n^{k-3}$ suffices. Otherwise let $i=\max I$. For fixed $I$ and all original entries except $x_i$, the earlier reflections take $a$ to a fixed $a'$. If $a'=a$ the final reflection would require $a\in L_i$, already excluded. Thus $L_i$ is the bisector of $a',a$. If it is not heavy delete these tuples, losing at most $2^k\lambda n^k$. If heavy, $y_i=U x_i$ and the triple $(a,x_i,y_i)$ is covered by the heavy target bound. Each triple allows at most two $U$. The other $k-2$ original sites and $I$ determine all remaining images. This proves (12).

Return now to the **full** class size. In classes with at least half their drawings removed, charge all members to twice the removed count. For the others with size at least $t$, charge to $4/t$ times the retained squared count. Hence
$$
       \Pr(M_k\ge t)\le C^k(\lambda+\lambda^{-1}/t).
$$
For $1\le t\le n^{2u}$ use $\lambda=t^{-1/2}$ to get the explicit tail $C^k t^{-1/2}$. For $t\ge n^{2u}$ use (9), further decreasing $c_1$ so $C_2 k\sqrt L\le\beta u\log n$. This gives probability at most $t^{-\beta/2}$ in the latter range. Integrating proves (8) for some absolute $0<\alpha<\min(1/2,\beta/2,c_0)$. The choice of $u$ preceded the final decrease of $c_1$ and remains valid.

## 4. Assembly at a pin

Start at the root and add ears within its block. Take outgoing bridges one at a time, adding the new block from the incoming terminal in each case. For every ear use $F_j=M_k$ on its labels. For each bridge use $F_j=k(x,y)$ with $x$ the previously placed end. Each label occurs in at most $\Delta$ steps, since each occurrence uses a distinct incident edge. The sum of the step sizes is at most $3v$, since each adds at least one label and uses at most two old labels. Equations (1), (6), (8) give
$$
       \left(\mathbb E f^t\right)^{1/t}\le e^{C(v+b\sqrt L)},
         \qquad f=\prod_j F_j,\qquad 0<t\le\alpha/\Delta.              \tag{13}
$$
The reciprocal of $f$ is a generation probability conditional on the pinned record, allowing failed generations. Equation (7) proves the pinned claim in (2). Choosing the root uniformly costs a factor $n$ for ordinary records.

For any such moment bound $(\mathbb E M^\theta)^{1/\theta}\le B$, the number of records on any fraction $\delta$ of drawings is at least
$$
                           \frac{(n)_v}{B}\,\delta^{1+1/\theta}.      \tag{14}
$$
Indeed the sum of the $(1+\theta)$ powers of the full class sizes is at most $(n)_v B^\theta$, so apply Hölder to the classes hit. Use $(n)_v\ge n^v e^{-v}$ to obtain (3).

## 5. Bridge paths with weighted comparison counts

Choose the paths of (5) and root the remaining blocks as a forest extending these paths. For instance, direct each outside block toward a neighbor one step closer to the chosen union. Keep the parent edges and the $s$ path bridges, ignoring other bridges. The number of parent edges is $b+1-q-s$. Use the bridge and ear factors of §4 for extending to these outside blocks.

In each block on a chosen path, the two terminals are its entry and exit labels. Repeat the sole terminal at an end, and use any one twice on a singleton path. Run the local ear construction separately from each terminal, and use **both** products of ear factors in $f$. Thus the local reciprocal weight $w_i$ of a path block satisfies $0<w_i\le1$, and for either terminal, fixed site and fixed local record,
$$
                             \sum_X w_i(X)\le1.                        \tag{15}
$$
This is (7)'s generation argument from each terminal. The bounds on occurrences and total step sizes at most double. By (6),
$$
        (\mathbb E f^t)^{1/t}\le
          \exp\big(Cv+C(b+1-q-s)\sqrt L\big),
                              \qquad 0<t\le\alpha/(2\Delta).           \tag{16}
$$

For each full record $R$ put $Z_R=\sum_{X\in R}1/f(X)$. Then
$$
                          \sum_R Z_R^2\le n^{v+q}(C L)^s.             \tag{17}
$$
To see this, sum over pairs of drawings with matching lengths, dropping global injectivity across blocks. First fix the path drawings in each copy. In each attached block of size $w$ and its incoming bridge, choose the first local drawing in at most $n^w$ ways, bounding its reciprocal weight by one. The second local drawing, constrained by the first record and its own already placed parent site, has total reciprocal weight at most one by generation. This bound holds uniformly over the two parent sites. Equivalently, sum out the attached blocks from the leaves inward. Keep the incoming bridge lengths positive in this relaxation.

For a path block $i$ of size $w$, use the matrix of OP §6 indexed by pairs of entry and pairs of exit sites, counting pairs of equal-record drawings with product of their two weights $w_i$. Its row and column sums are at most $n^{w-1}$ by (15), by choosing the first drawing with one terminal fixed, then summing weights of the second. Thus its Euclidean operator norm is at most $n^{w-1}$. For each path bridge the equal-distance comparison matrix has norm at most $C n L$ by OP Theorem 1. The all-ones vectors at each end have norm $n$. Multiplying these bounds along a path on $w'$ original labels with $s'$ bridges gives $n^{w'+1}(CL)^{s'}$. Multiplication over paths and the outside contributions proves (17).

For $0<\theta<1$, writing $m_R=|R|$ and $t=2\theta/(1-\theta)$, Hölder and the harmonic mean bound give
$$
 \begin{aligned}
    \sum_R m_R^{1+\theta}
       &\le \left(\sum_R Z_R^2\right)^\theta
              \left(\sum_R m_R (m_R/Z_R)^t\right)^{1-\theta}\\
       &\le \left(\sum_R Z_R^2\right)^\theta
              \left(\sum_X f(X)^t\right)^{1-\theta}.
 \end{aligned}
$$
Consequently $(\mathbb E M^\theta)^{1/\theta}$ is at most $(\sum Z_R^2)/(n)_v$ times $(\mathbb E f^t)^{2/t}$. Choose $\theta=c/\Delta$ with $c$ sufficiently small for (16). This proves (5), and (14) gives (4).

## 6. Scope and checks

Some dependence of the density exponent on degree is essential. Place $n-1$ sites on a circle together with its center. For a star with $b$ edges restrict the center label to the center site. This has fraction $1/n$ of all injections and only one record, forcing exponent at least $b$ for fixed $b$ as $n$ tends to infinity in a bound of the form (3).

The argument leaves open the $L^{b/2}$ loss for general graphs. Even on paths the comparison step uses an untrimmed second moment. For long cycles the issue in (9) is that the prefix product can exceed every usable fixed power cut once $k$ grows much faster than $\sqrt L$. [Longer ears](long-ears.md) uses powers of a weighted comparison matrix to extend the estimate through $L/\log L$ vertices per ear, with [a grid example](ear-lower.md) limiting the range of any such result.

The [script](check_quantitative_graphs.py) and [saved output](quantitative-graphs-results.txt) test actual prefix probabilities, full versus restricted class counts, the role of degree ordering in (6), and the weighted matrix comparison on a graph with branching and distinct terminals. These finite calculations do not verify the geometric estimates or (1).
