# Problem selection and adversarial checks

26 December 2026 · [Graph pebbling](README.md) · [Lee–Yang zeros](../../Mathematical-Physics/Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/README.md)

This is a joint research note for the two projects. The work was
AI-assisted. Three independent internal reviewers participated in
derivation, reconstruction, literature searches and adversarial checks.
There has been no external review. The linked manuscripts provide the
mathematical arguments and identify which inputs were already known.

## Correction after a second priority search

Our first search missed [John Fairfax-Ball's October work](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/README.md).
Its S003 precedes the November sources cited below and includes the
two predicted exceptional path levels. S015 and S016 already disprove
the critical comparison for both goals. The original search record
below describes the order in which we learned of the evidence.
The [new checkpoint](critical/README.md) credits the construction and
provides a separate calculation and a proposed unbounded proof.
See also the [unconditional grid results](rook/README.md).

## Further adversarial checks on 26 December

The [two-diamond notes](critical/README.md) give two different ways to
exclude the last restricted configuration. An integer enumeration and
an SMT encoding first located the obstruction. Inspecting which cuts
exclude the candidates led to a smaller balance equation and a
two-case hand proof. Internal reviewers reconstructed the unrestricted
loss, checked the clearing schedules and reproduced the short-bridge
tests. The graph family, finite counterexamples and prediction are
Fairfax-Ball's.

The [rook proof](rook/README.md) was checked against an independent
case analysis, a separate collection of path certificates for odd
sets and direct move searches. Searches of arXiv, OpenAlex, DataCite,
Crossref and GitHub used the terminology of perfect pebblability,
stacking and clearing, the named authors and the grid and rook
families. Some queries were rate limited. The two sparse graph
theorems in the October paper have different priority records.
We found an earlier unconditional proof of the second in Wang.

The [cover and first-zero continuation](../../Mathematical-Physics/Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/blocks/README.md)
uses an independent check of the five-spin example by absolute
total spin, as well as a proof audit through four spins. Exact
transfer calculations tested the range of the short-orbit identity
on both sides of the cutoff. The [priority note](../../Mathematical-Physics/Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/blocks/prior.md)
records an important unresolved overlap with older work.

## Why these questions

The initial survey included 150 recent arXiv combinatorics abstracts
returned by a conjecture search, targeted primary papers, the
[Open Problem Garden](https://www.openproblemgarden.org/),
[Problems from BCC30](https://arxiv.org/abs/2409.07216v1) and the
[33rd Workshop on Cycles and Colourings](https://arxiv.org/abs/2511.02892v1).
The conference questions included monotonicity of inversion counts
for 1324-avoiding permutations (30.1) and Rajník's proposed pair of
flows implying Tutte's 5-flow conjecture (6.1). The latter has
supporting tests on snarks through several size and oddness cutoffs.
We found no comparably specific mechanism for bypassing those tests.
These were screening leads only. We make no current-status claim for
the conference lists.

Other candidates with a sharper route to verification were as follows.

- **Weighted Bernoulli sums.** [Milojević and Sudakov, Conjecture 1](https://arxiv.org/abs/2606.30287v1)
  asks whether $\Pr[\sum w_i X_i\ge p]\ge p$ for all finite
  positive weights summing to one, independent Bernoulli variables
  of common parameter $0\le p\le1/3$. The boundary $p=1/3$ and
  configurations with repeated large weights suggested an exact
  search. [Shiao Liu's 11 December preprint](https://arxiv.org/abs/2612.17934v1)
  already claims the full inequality and equality cases. We did
  not reverify that proof.
- **Graph versus digraph counts.** [Mehrdad, Conjecture 1.1](https://arxiv.org/abs/2611.02191v1)
  already has a [concurrent proposed proof in this repository](../../Probability/Mehrdad-Graph-Digraph-Enumeration-All-Density-Conjecture1-1-20261226/README.md).
  We did not duplicate that effort.
- **Eulerian orientations.** For fixed even $d\ge4$ and every
  $n$-vertex $d$-regular pseudograph, [Srimani, Verstraëte and Yang,
  Conjecture A](https://arxiv.org/abs/2611.29726v1) asks asymptotically for
$$
 \frac{\varepsilon(G)}{[\binom d{d/2}2^{-d/2}]^n}
 \ \ge (1-o(1))e^{-\gamma/2}
       \sqrt{\frac{\pi n}{2\log_{d-1}n}} .
$$
  Here $\varepsilon$ counts Eulerian orientations using the paper's loop
  convention. Their Conjecture C bounds the logarithm of this ratio
  above by $c_d\sum_i\ell_i/(d-1)^i$ where $\ell_i$ counts simple
  cycles, including loops and pairs of parallel edges. Their Theorems
  1.1–1.2 give a lower bound from this statistic. Its leading
  $\frac14\log n$ lower estimate is sharp even on simple graphs,
  while the desired logarithm has leading term $\frac12\log n$.
  Keeping only simple cycles with the given multiplier cannot close
  this gap. Pairing half-edges can also generate long circuits that
  revisit vertices. We found no uniform control of their contribution.
  See also [Bencs et al.](https://arxiv.org/abs/2409.18012v1) and
  [Isaev et al.](https://arxiv.org/abs/2409.04989v2). We claim no
  improvement here.

In pebbling a difference between two quantifiers was directly testable
by computing *all* losing layers. In the Ising problem many inequalities
are extremely close to equality. Keeping the first degree at which a
walk can change sheets offered a way to distinguish exact equality
from small differences without any numerical tolerance. Both directions
also allow independent verification on finite objects.

## Pebbling review

The primary papers and [Soukup's implementation](https://github.com/lajossoukup/pebbling/blob/701cdd93dd19869a9b90947edd6361efd81cfc1f/pebbling.py#L178-L225)
were checked against the hypotheses. The [atlas driver](https://github.com/lajossoukup/pebbling/blob/701cdd93dd19869a9b90947edd6361efd81cfc1f/atlas_ash_report.py#L64-L72)
and archived report record no failure for 995 stacking and 924 clearing
tests. Rechecking those same samples for *first* restricted success gives
139 and 145 failures, respectively. Both results can be true.

An initial eight-vertex example was independently reconstructed by
closing the set of successes under inverse moves and permuting five
equivalent vertices. The seven-vertex core is a clique with an edge
$bc$ missing, plus an outside leaf $a$ at $b$. At size 12 the only
two failures for either goal have counts $(9,0,3)$ or $(9,2,1)$ on
$a,b,c$ and zeros elsewhere. All restricted placements succeed.
A later census included smaller examples. An independent priority
search then located [Levinstein](https://doi.org/10.5281/zenodo.24519728)
and [Eriksson](https://doi.org/10.5281/zenodo.24731571).
The earlier disproofs redirected the work to classification. For
even cycles there is also [Chen's report](https://doi.org/10.5281/zenodo.25481708)
of an unconditional threshold proof, checked at abstract level.

The tree review focused on whether an inactive branch was confused
with a nonempty branch sending zero, on whether a nonmaximizing leaf
could furnish a missing obstruction, and on the special score at a
terminal singleton. The [finite test](audit_trees.cpp) computes actual
destination scores using the published transfer. The separate
[graph census](layers.cpp) uses only legal moves. On the bull the
formal proof also checks sizes smaller than 12, so a nonmonotone
restricted test cannot invalidate the least-size comparison.

**Failed cut argument.** For odd cycles the conditional formula of
[Csernák and Soukup, Theorem 4.13](https://arxiv.org/abs/2610.09650v1)
is $\operatorname{clear}(C_{2n+1})=3\cdot2^n-2$. A tempting way
to prove the upper bound is to delete one edge and solve on a path,
possibly using that edge once as the first move. At the proposed
threshold both $(5,5,0,0,0)$ and $(20,2,0,0,0,0,0)$ defeat every
such choice but clear on the full cycle. [check_cut.py](check_cut.py)
tests all legal continuations by decreasing mass and prints winning
sequences. These are counterexamples to the reduction alone. The
argument leaves open within this work whether one crossing at a
later time suffices.

## Ising review

The [literature and verification record](../../Mathematical-Physics/Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/README.md)
lists the scope of each source check. The following points affected
the proofs.

- The authors of the 2023 Ursell-function proof [corrected an
  erroneous lemma](https://arxiv.org/abs/2611.09151v1). The fixed-graph induction
  uses its replacement calculation and takes all field derivatives
  before restricting to a common field.
- The sign of an individual term in the next-order formula can be
  wrong. With four transpositions on five sheets the cost is
  $7(99/100)^4>6$. Conditioning independent parallel edges on
  selection of two different images gives the needed *average*.
  Internal review checked the two choices of the repeated root,
  the order of the spanning path, and the disjointness of the
  exceptional groups. The follow-up sample used independently chosen
  graphs and the same two exact calculation methods.
- A first attempt to compare arbitrary covers by following spins
  that disagree with a base configuration leaves boundary spin
  products at several unmatched lifts. Even three independent spins
  give $\tanh^3h/\tanh h=1-w$, with a negative coefficient. We
  found no justified sign rule for the individual boundary terms.
  On split-vertex covers a transfer matrix removes this problem.
  The decisive sign comes from inclusion of one interval of walks
  in a larger interval.
- For the ordering of zeros the original approach counted crossings
  over a full period. Independent review supplied a shorter proof by
  moving the field continuously from the split vertex to its desired
  direction. It handles irrational and zero coordinates directly.
  The [ring manuscript](../../Mathematical-Physics/Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/rings.md) includes that
  argument and the exact phase offset at higher base zeros.

All source searches are bounded by availability and indexing on the
checkpoint date. A matching report could exist under other terminology
or in an inaccessible version. No public correspondence or journal
submission is part of this record.
