# Distinct classical patterns in a uniform random permutation

## Abstract

Let $D_n$ count the different patterns obtained from **arbitrary**
subsequences of a uniform random permutation of length $n$, including
the empty subsequence. We obtain

$$
 \mathbb E D_n=2^n\left(e^{-2}+O(n^{-1})\right),\qquad
 \operatorname{Var}(D_n)\sim 4^n e^{-4}(e^{2/9}-1).
$$

The normalized count has a nonconstant limiting distribution given
by an infinite product of independent Poisson factors. The main
reduction is to count order-preserving partial maps simultaneously
in two independent orders. For a uniformly sampled subset of linear
size, with probability $1-O(1/n)$ **every** alternative realization
of its pattern splits into independent replacements of single
points. Counting lexicographically first realizations, rather than
subtracting the number of pairs in collision, avoids overcounting.
We also obtain a profile by pattern length and a limiting law for
the number of realizations of a randomly sampled subsequence.

## 1. Results

A pattern is the relative order of a subsequence. Write $P_{n,k}$
for the number of different length-$k$ patterns in the host, with
$P_{n,0}=1$, $D_n=\sum_k P_{n,k}$, and put

$$
 L_{n,k}=\frac{P_{n,k}}{\binom nk},\qquad
 W_n(p)=\sum_{k=0}^n p^k(1-p)^{n-k}P_{n,k}.
$$

In particular $W_n(1/2)=D_n/2^n$. All expectations below are for
uniform random hosts; the subset in the multiplicity statement is
also sampled at random. Removing the empty pattern subtracts one
from the total and has no effect on its limiting law.

**Theorem 1 (means).** For every fixed $\alpha>0$, uniformly in
$\alpha n\le k\le n$,

$$
 \mathbb E L_{n,k}=\exp\!\left(-2\frac{n-k}{k}\right)+O_\alpha(n^{-1}).
 \tag{1}
$$

For each fixed $0<p<1$,

$$
 \mathbb E W_n(p)=\exp\!\left(-2\frac{1-p}{p}\right)+O_p(n^{-1}).
 \tag{2}
$$

Here the subscript on big-O indicates dependence on the fixed
parameter, not stochastic order notation.

**Theorem 2 (host fluctuations).** Let $Z_d$, $d\ge2$, be independent
Poisson variables of means $2(d-1)$. For $0<p<1$ put

$$
 W(p)=\prod_{d=2}^{\infty}
       \left(1-p(1-p)^{d-1}\right)^{Z_d}.
 \tag{3}
$$

The product converges almost surely to a positive random variable.
Whenever $k/n\to p$, both $L_{n,k}$ and $W_n(p)$ converge in
distribution to $W(p)$. These convergences hold jointly for any
finite list of such observables, using the **same** $Z_d$ for all
parameters. All joint moments converge. In particular both
observables have limiting variance

$$
 e^{-4(1-p)/p}
 \left(\exp\!\left(\frac{2(1-p)^2}{(2-p)^2}\right)-1\right).
 \tag{4}
$$

**Theorem 3 (multiplicity).** Choose a uniform $k$-subset of positions
independently of the permutation, with $k/n\to p\in(0,1)$. The number
of $k$-subsets realizing its pattern, including the chosen subset,
converges in distribution to

$$
 2^J,\qquad J\sim\operatorname{Poisson}(4(1-p)/p).
 \tag{5}
$$

These statements concern uniform random permutations, not maximizing
or greedy permutations. The finite checks below are not assumptions
of the proofs.

## 2. Two orders and the nonlocal error

Use $n$ labeled points with independent uniform coordinates in the
unit square. The two coordinate orders are independent uniform total
orders. Reading the ranks of the second coordinates in first-coordinate
order gives a uniform permutation. Fix a set $X$ of $k$ labels. Its
positions form a uniform $k$-subset independent of that permutation:
the first-coordinate order is independent of the resulting rank word.
Almost surely all comparisons are strict.

For each pattern take the lexicographically first increasing list of
positions realizing it. Conditional on the permutation the chance
that $X$ is its pattern's representative is $L_{n,k}$. An alternative
realization corresponds exactly to a nonidentity injection
$\phi:X\to[n]$ increasing in **both** orders. Indeed the positional
matching is forced and equality of the patterns is precisely
preservation of the second order.

A **single replacement** exchanges a selected point for an omitted
one with no other selected point strictly between them in either
coordinate. It preserves the pattern. It is earlier if the omitted
point is to the left of the selected one.

**Lemma.** For $k\ge\alpha n$, except with probability
$O_\alpha(1/n)$, every alternative map simultaneously consists of
single replacements whose pairs lie in different gaps of the fixed
points in each order. In particular all the replacements of any
one such map can be made separately, and an earlier alternative
requires an earlier single replacement.

**Proof.** A nontrivial directed cycle is impossible in an increasing
partial injection: every step around it would have to preserve the
direction of the first strict move. The remaining graph consists
of $f=k-a$ fixed points and $s$ nontrivial directed paths of total
length $a$, so $1\le s\le a\le k$. The paths have $a+s$ vertices,
including $s$ terminal labels outside $X$. There are exactly

$$
 (k)_{\underline a}\binom{n-k}{s}\binom{a-1}{s-1}
 \tag{6}
$$

such maps before testing the two orders. Here
$(u)_{\underline j}=u(u-1)\cdots(u-j+1)$. Choose the $s$ terminals
and list them in a fixed label order. Order the $a$ moving domain
labels, break this list into $s$ nonempty pieces, and attach each
piece as a directed path to its prescribed terminal.

For **one fixed map** consider just one coordinate order, restricted
to the $k+s$ relevant labels. No arrow crosses a fixed point, by
comparison with that point. Thus each whole path lies in one gap
of the fixed points, including the two exterior gaps. For each
ordering of the $f$ fixed labels choose a weak composition
$(s_0,\ldots,s_f)$ of $s$ giving the number of paths in each gap.
Assign the distinct paths to the gaps in $s!/\prod s_i!$ ways.

Inside any one gap, write the vertices in order, specifying for
each whether it belongs to the domain only, image only, or both.
The word of these three symbols determines the directed edges
between the ordered slots: the $j$-th domain slot must map to the
$j$-th image slot. Some words are impossible. For a possible word
there are at most $s_i!$ labelings in this gap: biject its directed
paths to the assigned paths of matching lengths; direction fixes
all vertices on each path. Consequently the probability $q_\phi$
of preserving one order satisfies

$$
 q_\phi\le
 \frac{f!\binom{f+s}{s}s!\,3^{a+s}}{(k+s)!}
 =3^{a+s}\frac{(k-a+s)!}{(k+s)!}.
 \tag{7}
$$

The two orders are independent for the same map, so square (7).
The expected number of successful maps of parameters $a,s$ is
at most

$$
 \frac{3^{2(a+s)}\binom{a-1}{s-1} n^s}
      {s!(k)_{\underline a}}
 \ \le\ \frac{C_\alpha^a n^{s-a}}{s!},\qquad
 C_\alpha=162e/\alpha .
 \tag{8}
$$

Indeed $(k+s)_{\underline a}\ge(k)_{\underline a}$, and the
geometric mean of the first $a$ factors of the latter is at least
$(k!)^{1/k}\ge k/e$ by integrating $\log x$. Summing for $a>s$
is bounded by
$\sum_{s\ge1}C_\alpha^s/s!\sum_{j\ge1}(C_\alpha/n)^j=O_\alpha(1/n)$
for sufficiently large $n$. This summation includes long paths
and arbitrarily many paths, not just a bounded collection.

Now $a=s$, so every path is one arrow. We must exclude two paths
in the **same** fixed-point gap in either order. In (7) every weak
composition has the same upper bound on its number of orders.
The fraction of compositions with some $s_i\ge2$ is at most
$s(s-1)/(f+s)=s(s-1)/k$: in a uniform string of $s$ stars and $f$
bars this is the expected number of adjacent star pairs. Thus in
one factor of the squared bound we may include this extra factor,
and take a union bound over the two orders. By (8) the total cost
is at most

$$
 \frac{2}{k}\sum_{s\ge1}s(s-1)C_\alpha^s/s!
 = O_\alpha(1/n).
$$

Outside these events the two endpoints of every arrow have no
other selected point between them in either coordinate, since
there are no fixed points there and every other arrow is in a
different gap. Any subset of the replacements preserves both
orders. If the alternative is lexicographically earlier, its first
differing position moves to the left. This proves the lemma. $\square$

## 3. The mean via an empty union of rectangles

Write $u_1<\cdots<u_k$ for the first coordinates of the selected
points, $v_1<\cdots<v_k$ for their sorted second coordinates,
and $\sigma_i$ for the second-coordinate rank at $u_i$. Use
endpoints 0 and 1 as coordinates of ranks 0 and $k+1$ on each axis.
The spacings $A_i=u_i-u_{i-1}$ and $B_j=v_j-v_{j-1}$,
$1\le i,j\le k+1$, are independent uniform-simplex vectors,
independent of $\sigma$. This follows by sorting the independent
continuous samples; the joint density of the order statistics
is constant and the transformation to spacings has unit Jacobian.

An omitted point supplies an earlier single replacement for point
$i$ exactly when it belongs to

$$
 (u_{i-1},u_i)\times (v_{\sigma_i-1},v_{\sigma_i+1}).
$$

These rectangles are disjoint in the first coordinate. In particular
one omitted point cannot be counted against two different selected
points. Many omitted points may propose the same replacement target:
we count **avoidance**, not their sum. Given the selected points the
other $n-k$ points are still independent uniform points. With

$$
 Z=\sum_{i=1}^{k} A_i(B_{\sigma_i}+B_{\sigma_i+1}),
$$

the probability of no earlier single replacement is exactly
$\mathbb E(1-Z)^{n-k}$. By the lemma it differs from
$\mathbb E L_{n,k}$ by a nonnegative $O_\alpha(1/n)$.

For a uniform-simplex vector with $r=k+1$ coordinates each mean
is $1/r$, each second moment is $2/[r(r+1)]$, and each product of
different coordinates has expectation $1/[r(r+1)]$. These follow
from the simplex monomial integral
$\mathbb E\prod A_i^{j_i}=(r-1)!\prod j_i!/(r-1+\sum j_i)!$
(by successive beta integrals). Thus

$$
 \mathbb E Z=\frac{2k}{(k+1)^2},\qquad
 \operatorname{Var}Z=O(k^{-3}).
$$

Indeed set $C_i=B_{\sigma_i}+B_{\sigma_i+1}$ for $i\le k$ and
$C_r=0$. Given $B,\sigma$ the mean of $Z$ is $(2-B_1-B_r)/r$,
with variance of this conditional mean $O(k^{-4})$. The conditional
variance of $Z$ is at most $\sum C_i^2/[r(r+1)]$, and
$\mathbb E\sum C_i^2=6k/[r(r+1)]$.

On $[0,1]$ the second derivative of $(1-z)^{n-k}$ is bounded
in absolute value by $n^2$ (zero for exponents 0 and 1).
Taylor's theorem gives

$$
 \mathbb E(1-Z)^{n-k}
 = (1-2k/(k+1)^2)^{n-k}+O_\alpha(n^{-1})
 = e^{-2(n-k)/k}+O_\alpha(n^{-1}),
$$

where the last step uses $\log(1-2k/(k+1)^2)=-2/k+O(k^{-2})$.
This proves (1). Average over $k\sim\operatorname{Bin}(n,p)$ to
obtain (2): the range $k<pn/2$ costs exponentially little, and
the function $x\mapsto\exp(-2(1-x)/x)$ has bounded second derivative
on $[p/2,1]$. Taylor about $p$ and the variance $p(1-p)/n$ of $k/n$
give the required error.

## 4. Short pairs in a random host

For a host permutation, let $N_{h,v}$ count unordered pairs at
position distance $h$ and absolute value difference $v$, both positive.
We need the following local facts, related to the small-Manhattan-
distance analysis of [Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557).
We give a proof to specify the joint and support assertions used here.

For every fixed $R$, the variables $N_{h,v}$ for $1\le h,v\le R$
converge jointly to independent Poisson variables of mean 2.
Define the **support** of a pair as both endpoints and all points
strictly between them in either coordinate. With probability tending
to one, each of these bounded-offset pairs has support size $h+v$,
and the supports of different such pairs are disjoint.

To see the Poisson assertion, take any fixed mixed factorial moment
of total order $r$. Its ordered list has $r$ prescribed offsets
and distinct edges. For disjoint endpoints, the number of ways to
place their left and right positions is $n^r+O(n^{r-1})$; the
number of choices of distinct values is $2^r n^r+O(n^{r-1})$,
since each edge has two value directions. Divide their product by
$(n)_{\underline{2r}}$ to get $2^r+o(1)$. For any other incidence
graph on $u$ vertices in $c$ connected components, the choices of
positions and of values are each $O(n^c)$, by fixing one anchor per
component and following fixed offsets along a spanning tree. There
are only boundedly many graphs and sign assignments. Since an
overlap implies $u\ge2c+1$, dividing by $(n)_{\underline u}$ gives
$o(1)$. The mixed factorial moments therefore have the stated
independent Poisson limits. The moment criterion applies since these
laws have finite exponential moments; equivalently take subsequential
limits using bounded first moments, pass each moment by the next
higher moments, and use uniqueness of the resulting joint law.

For one specified bounded pair, conditional on its endpoints, a
point interior in both coordinates has probability of existence
$O_R(1/n)$, by testing the boundedly many intervening positions.
The expected number of pairs under consideration is bounded.
For two distinct pairs, shared endpoints already cost $O_R(1/n)$
in expectation. For disjoint endpoints, intersecting position
intervals or intersecting value intervals each cost one power of
$n$ in the preceding two-edge count. Otherwise a support overlap
requires another point with position in one interval and value in
the other; given the endpoints this costs $O_R(1/n)$. The bounded
second factorial moment completes the support assertion.

## 5. The limiting score and multiplicity

For each pair consider the event that the sampled mask selects only
its right endpoint on its support. This is exactly the earlier
single-replacement event for this pair. For the fixed-size model,
$L_{n,k}$ is the conditional probability of being lexicographically
first given the host; for the independent-bit model with inclusion
probability $p$, this probability is $W_n(p)$. In either model
replacing this probability by that of avoiding every earlier single
replacement changes it by $o(1)$ in $L^1$ over hosts, by §2 and,
for the independent-bit model, the binomial lower tail.

It suffices to keep bounded offsets. For support size $s$ the
fixed-size probability of selecting just the right endpoint is

$$
 \frac{k}{n}\frac{(n-k)_{\underline{s-1}}}{(n-1)_{\underline{s-1}}}
 \le \left(\frac{n-k}{n-1}\right)^{s-1},
$$

interpreting impossible choices as zero. Here $s\ge1+\max(h,v)$,
even with interior overlaps. Since $k/n\to p>0$, for all large $n$
this probability is at most $(1-p/2)^{\max(h,v)}$, and the same
bound holds for independent bits. Also

$$
 \mathbb E N_{h,v}=\frac{2(n-h)(n-v)}{n(n-1)}\le2
 \qquad (1\le h,v<n).
$$

Hence omitted offsets with $\max(h,v)>R$ affect the probability
by at most $2\sum_{j>R}(2j-1)(1-p/2)^j$ in expectation. This
goes to zero as $R$ increases. Permitting either endpoint instead
of only the right one at most doubles the bound.

For fixed $R$ the disjoint-support conclusion of §4 applies with
probability tending to one. Given such a host, the conditional
avoidance probability for independent bits is exactly

$$
 \prod_{h,v\le R}
 \left(1-p(1-p)^{h+v-1}\right)^{N_{h,v}}.
 \tag{9}
$$

For fixed-size masks it differs from (9) by a term tending to zero
in probability over hosts: the total number of involved sites is
tight by §4, and the membership of any bounded number of specified
sites tends uniformly to independent bits of parameter $p$.
For example a specified string on $u$ sites with $j$ ones has
probability $(k)_{\underline j}(n-k)_{\underline{u-j}}/
(n)_{\underline u}$.

Taking the joint Poisson limit in (9), then sending $R$ to infinity
using the tail estimate, gives (3), grouping by $d=h+v$.
The same truncation works simultaneously for finitely many
observables. Write $x_d=p(1-p)^{d-1}$. Since $x_d\le1/4$ and

$$
 \sum_{d\ge2}2(d-1)x_d=2(1-p)/p,
$$

the series of absolute logarithms has finite expectation, so the
product is positive almost surely. All observables are bounded
between zero and one; hence joint moments converge. In particular

$$
 \mathbb E W(p)^j=
 \exp\left(\sum_{d\ge2}2(d-1)((1-x_d)^j-1)\right).
$$

Using $\sum_{d\ge2}2(d-1)x_d^2=2(1-p)^2/(2-p)^2$ gives (4).

For multiplicity, call a pair active if exactly one endpoint and
nothing else in its support is selected. For the bounded offsets
their number has the limiting law of independently thinning the
Poisson counts with retention probabilities $2x_d$, by the same
disjoint-support and fixed-bit argument. Taking the cutoff to
infinity therefore gives a Poisson count of mean $4(1-p)/p$.
To justify exponentiating this count, work on the event that
all active pairs are within the cutoff, those supports are
pairwise disjoint, and the lemma of §2 holds. All subsets of
active pairs can be toggled in any order: one toggle changes no
other support, and every toggle preserves the pattern. Distinct
subsets give different masks. Conversely every alternative
occurrence is a set of these toggles, by the lemma. The probability
of failure of the event vanishes in the iterated limit, proving (5).
There is no assumption of convergence of unbounded moments in this
last argument.

## 6. Context and scope

* [Evelyn Fokuoh's 2018 thesis](https://dc.etsu.edu/etd/3461/)
  investigates repetitions of classical patterns, including
  single-point replacements (Type A). Her [Conjecture 2.1,
  p. 18](https://www.mobt3ath.com/uplode/book/book-122302.pdf#page=19)
  concerns the **nth root** of the expected count. Formula (2)
  gives that root limit 2. A ratio tending to one, discussed for
  example in [Godbole's PP 2025 abstract](https://sites.cs.st-andrews.ac.uk/pp25/program/abstracts/godbole.pdf),
  is a different and false statement.
* [Borrás-Serrano, Byrne, Godbole and Veimau, v1,
  §4](https://arxiv.org/pdf/2601.13194v1#page=20) asked for the
  limit of the normalized expectation and the variance and limit
  law. They also reported upper bounds due to Féray and Godbole.
  That preprint's claimed lower bound is **not** an input:
  [the authors withdrew it on 27 March 2026](https://arxiv.org/abs/2601.13194),
  announcing plans for a corrected result with another author.
  The constant $e^{-2}$ here is incompatible with the withdrawn
  half-density lower bound.
* [Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931)
  characterize permutations with distinct patterns under all
  deletions of a fixed number of positions by minimum Manhattan
  distance. [Blackburn, Homberger and Winkler](https://doi.org/10.1016/j.jcta.2018.09.002)
  analyze this distance for random permutations. The linear-sized
  sampled subsets here require a different estimate, §2, in
  addition to local pair statistics.
* Search date 2026-12-12: checked the arXiv version record and
  searched by author names and variants of distinct classical
  patterns, non-consecutive patterns, random subpermutations and
  the conjecture. No corrected successor giving these formulas
  was identified in that search. This is **not a claim of priority**;
  an independent or unpublished solution may exist.

## Reproduction

Run `python3 -I -B verify.py` with assertions enabled and compare
[the replay](replay.txt). The finite checks separately enumerate
host/mask pairs and path-order profiles, and compare exact simplex
moments with the single-replacement avoidance counts. The limiting
statements rely on the proofs, not on extrapolation.
