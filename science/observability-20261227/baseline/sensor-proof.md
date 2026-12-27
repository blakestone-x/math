# How often should two sensors move as reliability changes?

**Research note · 27 December 2026**  
**Status.** Candidate proof for review. No claim of priority or independent peer review. The model is an idealized graph process. The results concern expected coverage in that process, with no claim about the behavior of a physical grid.

## Model and question

Let $T$ be a finite tree with at least two vertices. Put one sensor at each of two **distinct** vertices. Each fails independently with the same probability $q$. Given a surviving set $W$, first mark its vertices and all their neighbors. Then whenever a marked vertex has exactly one unmarked neighbor, mark that neighbor. Repeat until no rule applies. Write $O(W)$ for the final marked set, with $O(\varnothing)=\varnothing$.

This is fragile power domination [1, 2]. We maximize **expected number of marked vertices** over all unordered pairs. We allow pairs that do not cover the entire tree even when both sensors work. The question here concerns the number of times the global optimum changes as $q$ varies. A crossover of two preselected pairs need not affect the optimum.

For a pair $u,v$ define

$$
c=|O(\{u,v\})|,\qquad s=|O(\{u\})|+|O(\{v\})|,\qquad d=s-c.
$$

Its expected coverage is $(1-q)^2 c+q(1-q)s$. On $0<q<1$, dividing by $1-q$ leaves the affine score $c+dq$. Define a **regime** as a maximal interval of positive length on which the upper envelope is affine. Identical scores count once. Ties at an isolated point add no regime.

**Candidate theorem.** Let $R(n)$ be the maximum number of regimes among trees of at most $n$ vertices. Then

$$
R(n)=\Theta(n^{2/5}).
$$

The same order holds with maximum degree at most three. In particular, the optimum may change an unbounded number of times even for two sensors on a branching tree.

## A small example

A center has three arms. Two consist of a neighboring branch vertex with two leaves. The third is a path of four edges from the center. The tree has 11 vertices. Exhaustion of all 55 pairs gives the following envelope.

| Range of $q$ | Optimal pair | $c$ | $s$ | Score after division by $1-q$ |
|---|---|---:|---:|---:|
| $(0,2/5)$ | Both neighboring branch vertices | 11 | 8 | $11-3q$ |
| $(2/5,2/3)$ | Center and either neighboring branch vertex | 9 | 11 | $9+2q$ |
| $(2/3,1)$ | Center and any of the four other vertices on the long path | 7 | 12 | $7+5q$ |

At a breakpoint both adjacent choices win. In the first regime the two branch sensors together enable the center to mark the long path. In the last, each sensor alone covers more vertices, even though their coverage overlaps.

## Upper bound

### Reducing the placements

Call a vertex of degree at least three a branch. A tree without branches is a path and has one regime. Otherwise compress each maximal path with degree-two interior to one edge, called an arm. This gives a tree whose vertices are the branches and the leaves. Give each arm its original length in edges, denoted $\ell$. The sum of lengths is $|V(T)|-1$. In the following argument, distances in the compressed tree count arms, without weighting them by length.

The singleton closure at a branch consists of every incident arm, including endpoints. At a nonbranch it consists of just its own arm, including both endpoints. These descriptions follow by propagation through vertices of degree two. A branch reached from a single direction still has at least two unmarked neighbors.

The forcing closure after the initial marking step is monotone and independent of the order of legal forces. Indeed, a legal force from a smaller marked set either remains legal in a larger set or its target is already marked. Hence every terminal set reached from given initial marks contains the marks in every legal sequence from those initial marks. In particular one can begin joint propagation from the union of the two singleton closures without changing the outcome. The initial neighborhood rule is applied only once.

A nonbranch sensor can therefore be moved to any branch endpoint of its arm without decreasing $c$ or $s$, whenever this keeps the sites distinct. Repeat until both sites are branches or no such move is possible. If blocked, the only remaining nonbranch sensor lies on a pendant arm of the occupied branch. This includes the outcome when both sensors initially lie on the same pendant arm. A pair of the latter reduced type has $d=\ell+1$, since every vertex seen by its nonbranch sensor is already seen by the branch. The reductions preserve the upper envelope.

### Counting the slopes

Keep just the largest intercept for each slope. We claim that the sum of the absolute values of *distinct* retained slopes is $O(n)$, including when branch degrees are unbounded. For a pair of branches take the following cases by compressed distance.

1. **Distance one.** Their singleton sets overlap in their connecting arm, endpoints included. No further force is possible. Thus $d=\ell+1$.
2. **Distance two.** The singleton sets meet in the middle branch. If its degree is at least four then $d=1$. If its degree is three, the middle branch forces down its unused arm of length $r$, adding $r$ vertices. Thus $d=1-r$.
3. **Distance three.** The singleton sets are disjoint. The two intervening branches can interact only when their connecting arm has original length one. Otherwise each sees at most one marked neighbor. When they are adjacent in the original tree, each has two marked neighbors. Each of degree three forces down its only unused arm. Each of higher degree stays blocked. Thus $d$ is zero, $-r$ for one contributing arm of length $r$, or $-(r+t)$ for two contributing arms of lengths $r,t$.
4. **Greater distances.** The disjoint singleton sets have no edge between them, so $d=0$.

In cases two and three a newly traversed arm terminates at a leaf or at a fresh branch reached from only one side. An additional connection back to the marked part would make a cycle. This excludes further propagation.

The slopes $\ell+1$ from adjacent branches and pendant placements cost at most the sum of arm lengths plus the number of arms. For $1-r$ and $-r$, counting once per possible contributing arm and endpoint is an upper bound on the sum over distinct values, regardless of how many pairs yield the same value. For $-(r+t)$ both intervening branches have degree three. A fixed spare arm at one such branch has at most two choices of connecting arm, and the other intervening branch then has at most two choices of spare arm. Each arm length is charged only a bounded number of times. Together with the possible values 0 and 1 this proves the claim.

### From slopes to regimes

Suppose $k$ distinct lines $c_i+d_iq$ attain the envelope on positive-length intervals, in increasing order of $q$. Their slopes increase strictly. The switches are distinct fractions

$$
q_i=\frac{c_i-c_{i+1}}{d_{i+1}-d_i}=\frac{a_i}{b_i}\in(0,1),\qquad 1\le i<k,
$$

where $a_i,b_i$ are integers with $0<a_i<b_i$. They need not be in lowest terms. Take the middle indices $\lceil k/4\rceil\le i\le\lfloor 3k/4\rfloor$. At most $H^2$ different fractions can have $b_i\le H$. Taking $H=\lfloor\sqrt{k}/3\rfloor$ shows that the sum of $b_i$ on the middle indices is $\Omega(k^{3/2})$ for large $k$.

For each $1\le j\le\lfloor k/4\rfloor$, the difference $d_{k+1-j}-d_j$ contains every one of the middle increments $b_i$. Its value is at most $|d_{k+1-j}|+|d_j|$. These pairs of indices are disjoint. Hence

$$
O(n)\ \ge\ \sum_{i=1}^k |d_i|\ \ge\ \Omega(k^{5/2}).
$$

This gives $k=O(n^{2/5})$.

## Matching construction

Choose an integer $h\ge2$. List the reduced fractions $a_j/b_j$ with $1\le a_j<b_j\le h$ in strictly decreasing order, for $1\le j\le m$. Then $m=\Theta(h^2)$. For an elementary count, among ordered pairs in $[1,h]^2$ at most $h^2\sum_{d\ge2}d^{-2}\le3h^2/4$ share a factor larger than one, by a union bound and integral comparison. Remove the lone coprime diagonal pair, then take one half by symmetry.

For $0\le i\le m$ set

$$
L_i=4+2\sum_{j>i}b_j,\qquad B_i=L_0+8+\sum_{j\le i}a_j,\qquad M=B_m.
$$

Build a backbone of branches $D_0,\ldots,D_m$ in that order, with a leaf beyond each end. At each $D_i$ attach the path of branches $D_i,X_i,C_i,Y_i$. Each connecting arm just described has length two. Complete the tree by attaching the following pendant arms, each ending in a new leaf.

| Branch | Pendant lengths to add | Total singleton coverage |
|---|---|---:|
| $D_i$ | None beyond the backbone end leaves already specified | 7 |
| $X_i$ | $B_i-5$ | $B_i$ |
| $C_i$ | $L_i$ | $L_i+5$ |
| $Y_i$ | $2$ and $B_i-5$ | $B_i$ |

Subdivide each arm into the indicated number of unit edges. Every branch has degree three. For the pair $X_i,Y_i$, the common branch $C_i$ forces down the arm of length $L_i$, so

$$
(c_i,s_i)=(2B_i-1+L_i,2B_i),\qquad F_i(q)=2B_i+(1-q)(L_i-1).
$$

We must check *all* competing pairs. By the reductions above it suffices to consider branch pairs and branch-plus-pendant pairs. Every singleton covers at most $M$, so $s\le2M$. Only distance-two branch pairs can add coverage beyond the sum of their singleton counts, since all branch-to-branch arms have length two.

- Through $D_i$, the spare arm has length two, hence $c\le2M+1$.
- Through $X_i$, the only possible pair is $D_i,C_i$. Its joint count is $7+(L_i+5)-1+(B_i-5)=B_i+L_i+6\le 2M$.
- Through $C_i$, the only pair is $X_i,Y_i$, already listed.
- Through $Y_i$, there are too few branch neighbors for such a pair.

The last listed block has $(c_m,s_m)=(2M+3,2M)$, so it beats every reduced outsider for $0<q<1$. Consecutive candidate scores differ by

$$
F_i(q)-F_{i-1}(q)=2a_i-2(1-q)b_i.
$$

Each difference changes from negative to positive at $1-a_i/b_i$. These switches strictly increase. Between consecutive switches the scores increase up to the winning index and then decrease, so every block wins on a positive-length interval, including the first and last.

There are $\Theta(h^2)$ blocks with $O(h^3)$ vertices each, giving at most $Ch^5$ vertices for a fixed constant $C$. Choosing $h=\lfloor(n/C)^{1/5}\rfloor$ for large $n$ yields $\Omega(n^{2/5})$ regimes. This completes the candidate proof.

## Reproduction and scope

Run `python sensors.py` using standard-library Python. It enumerates every pair in the 11-vertex example, checks small trees of maximum degree three, and reconstructs the lower-bound family for $h=2,3$. The optional command `python sensors.py --trees 15 --height 4` extends both checks. The code propagates the original marking rule without using the compressed-tree reductions. Its comparisons use rational arithmetic. These finite checks do not establish the asymptotic bound.

With three sensors the normalized scores can be quadratic. The proof's use of distinct, ordered slopes then requires a new argument. Heterogeneous failure probabilities and common-cause failures are also outside the model.

## Background

1. Beth Bjorkman, Zachary Brennan, Mary Flagg and Johnathan Koch. [Power domination with random sensor failure](https://arxiv.org/abs/2312.12259), arXiv:2312.12259. Introduces the model and studies, among other questions, prescribed crossovers between placements.
2. Beth Bjorkman, Sean English, Johnathan Koch and Amanda Verga. [On Fragile Power Domination](https://arxiv.org/abs/2507.14620), arXiv:2507.14620. Studies expected coverage polynomials and how graph structure changes their coefficients.
