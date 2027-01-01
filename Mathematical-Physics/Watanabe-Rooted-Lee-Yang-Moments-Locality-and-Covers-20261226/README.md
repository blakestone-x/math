# When does a spin detect a graph cover?

Research checkpoint · 26 December 2026

[Paper](paper.pdf) · [Editable LaTeX](paper.tex) · [Definitions and main proofs](manuscript.md) · [All orders and ranks on rings](rings.md) · [Exact checks](checks.txt) · [Research notes](../../Graph-Theory/Csernak-Soukup-Almost-Stacked-Exact-Tree-Classification-20261226/research.md)

**Continuation, 26 December.** The [new papers and checks](blocks/README.md)
compare individual lifts on cacti and more general graphs, with all
moment and cumulant orders for the indicated covers. They also propose
a first-zero comparison with a sharp equality criterion under a
general Lee–Yang multiplier, including any even spin product.
Interchanging the factors can reverse the comparison. The
[five-spin example](blocks/asymmetry.md) is smallest in a uniform field.
The arbitrary-cover questions remain open in this work.

**Sharp delay bound.** The [quantitative follow-up](blocks/delay/README.md)
gives a proposed sharp supremum of $\sqrt{1+hc}$ for the ratio of the
new to the old first zero after adding one bond to a positive
spin-symmetric Lee–Yang weight. Here $h=\tanh J$ and $c$ is the old
pair expectation. The universal supremum is $\sqrt2$. Allowing the
number of bonds to grow removes every fixed bound.

**A precise prediction.** Cut one vertex of a triangle into two
ends, join copies in a ring and keep the bond strengths unchanged.
Two copies make a hexagon, three make a nine-cycle. What can a spin
at one vertex tell about the size of its ring? The first five
coefficients of its normalized strong-field expansion after the constant
are identical in those two rings. Starting with the sixth, every
coefficient is strictly larger in the nine-cycle. This persists for
any positive bond strengths, repeated in the same order.

The [proposed theorem](rings.md) works with any connected graph split
at a vertex so that the two ends remain connected, including graphs
with arbitrarily many internal cycles. Each indexed positive Lee–Yang
zero arrives earlier as the number of copies grows, even when neither
ring covers the other. Zeros of different ranks can coincide. In
a given field direction the $j$-th zero for $m$ copies and the $k$-th
for $\ell$ copies coincide **exactly** when
$$
 \frac{2j-1}{m}=\frac{2k-1}{\ell}.
$$
For example the first zero of one copy is the second of three copies.
The rank result allows every nonnegative nonzero field direction
pulled back from the base. The moment proof uses a walk starting at
zero and returning to zero. Expanding the allowed interval first
matters when there is time to touch the old boundary and get back.

## The questions

In [a preprint of 1 December 2026](https://arxiv.org/abs/2612.02542v1),
Yusuke Watanabe asks whether a nontrivial finite graph cover always
brings the first imaginary-field zero of the ferromagnetic Ising
partition function closer to zero, at unchanged positive couplings.
He proves this in several regimes including double covers and their
towers. The location of that zero controls the radius of the
zero-field expansion of the log partition function. A graph cover
preserves all incident edges at each vertex, yet changes how walks return.

[The exact statements](manuscript.md) include tentative comparisons
for the phase with one spin fixed (12.1), the signed joint cumulants
of distinct spins summed over lifts (12.5) and all the coefficients
$q_k$ of the rooted magnetization divided by $\tanh h$ in powers of
$w=\operatorname{sech}^2 h$ (12.11). These coefficients are moments of
a probability distribution on the zeros. Watanabe's Problem 12.14 asks
whether $N_H(t)\ge N_G(t)$ for all $0<t<\pi/2$ in every finite cover,
where $N$ counts positive zeros up to and including $t$ in uniform field.

There is unusually extensive supporting evidence. Watanabe reports
10,759,716 grid comparisons of cumulants including repeated marks,
with 130 selected cases recomputed exactly. For the moments he reports
194,796 root and coupling pairs on 874 connected covers, all checked
exactly through order 80, with 24 covers checked through 200. The rank
question had a smaller floating-point search of 440 covers.

## Results and boundaries

- **One bond.** [Theorem 1](manuscript.md) gives monotonicity of
  every $q_k$ under strengthening of one edge on any finite loopless
  ferromagnet. If the nearest endpoint is $d$ positive edges away,
  the first strict change is at $d+1$. The proof uses the corrected
  two-copy covariance formula and an induction at infinite field.
- **Arbitrary finite covers.** At a chosen lift, let $R$ be the
  minimum number of base vertices needed by a closed walk from the
  root that ends on a different sheet. The moments agree below $R$.
  If $R$ is finite, [Theorem 4](onset.md) and [Theorem 6](next.md)
  give exact positive gaps at $R$ and $R+1$. A graph with four
  parallel edges shows why the second result needs a weighted
  average. Different lifts of the same vertex can have different $R$.
- **Double covers.** [Theorems 2 and 3](manuscript.md) prove the
  quotient condition (LT′) for towers of double covers. When every
  two sheet-exchanging cycles in the base meet at a vertex, the three
  stronger comparisons hold for connected double covers, including
  strict signed cumulant inequalities with repetitions. [Theorem 5](pinned.md)
  and [the branch argument](components.md) extend the pinned comparison
  to additional regimes with disjoint cycles.
- **Rings.** [Theorem 7](rings.md) treats all three comparisons and
  every rank for arbitrary ring sizes. It gives a sharp first differing
  order for each pair of sizes and an exact pinned phase formula at
  every base zero. Watanabe already proved the uniform first-zero law
  for this family in Proposition 3.5.

These are proposed proofs with internal adversarial review. The
general covering conjecture and the unrestricted comparisons remain
outside these results. Neither priority nor external peer review is
claimed.

## Reproduction

Use Python 3.12 with assertions enabled. Only the last Python
script needs an external package, SymPy 1.14.0. The Lean file uses
the standard library of Lean 4.19.0.

```sh
python3 -B verify.py
python3 -B verify_onset.py
python3 -B verify_next.py
python3 -B verify_sample.py
python3 -B verify_rings.py
lean -DwarningAsError=true Walks.lean
```

The [output](checks.txt) records the following checks.

- [Direct spin enumeration](verify.py) checks through degree 14,
  688 signed cumulants, selected pinned signs, and Watanabe's
  obstruction to the reverse quotient argument.
- [A three-sheet example](verify_onset.py) compares distances and
  connected edge sets at all nine lifts. [The next order](verify_next.py)
  uses independent spin and labeled-split calculations at 31 roots.
  A [seeded follow-up](verify_sample.py) checks another 533 roots
  on 60 covers with two to four sheets, using the same two algorithms.
- [The ring tests](verify_rings.py) compare recurrence derivatives
  with walk counts for 16 sizes and 35 orders. Separate spin sums
  check moments and 588 cumulant comparisons for sizes one to four.
  Exact real-root isolation orders 260 zeros with multiplicity
  across four field directions and two examples, retaining ties.
- [Walks.lean](Walks.lean) proves the sharp threshold for the central
  walk counts in (15). The spectral identity, Ising comparisons and
  analytic arguments remain prose proofs.

## Prior work and next questions

The main sources are Watanabe and Camia, Jiang and Newman's
[erratum](https://arxiv.org/abs/2611.09151v1). We used its
replacement proof. Periodic chain transfer matrices and their
spectra have a long history, including [Damanik et al.](https://arxiv.org/abs/1404.7065v2)
and [Damanik, Embree and Fillman](https://arxiv.org/abs/2211.01558v1).
Searches on arXiv, OpenAlex and DataCite also located related reports.

- Tony Newton's [Exact Lee–Yang Zero Counts in Double Covers](https://doi.org/10.5281/zenodo.25167430)
  reports $2j-1$ zeros by the $j$-th base zero under the same cycle
  hypothesis as Theorem 3, for all nonnegative nonzero directions.
- Xu Cao and Wenxuan Xiao report [strict rooted cumulant comparisons
  under local cycle restrictions in random lifts](https://doi.org/10.5281/zenodo.25270016)
  and [monotonicity results for combinations of ordered zero locations](https://doi.org/10.5281/zenodo.25269659).
- Zixuan He studies [temperature reversals of early zero counts](https://doi.org/10.5281/zenodo.25181047).
  Comparing different temperatures on covers with several twists
  differs from varying the number of copies of one fixed split graph.

For the Zenodo reports above we could check DataCite abstracts only.
Some bibliographic queries timed out or were rate-limited. The extent
of overlap with these or other reports remains uncertain.

Can the rooted comparisons be proved for two disjoint
sheet-exchanging cycles with arbitrary connections between them?
Can the averaging in (12) handle two repeated sites or one triple
occurrence at $R+2$? Can a higher-dimensional transfer matrix yield a
positive walk expansion for a split with three terminals?

## Manuscript files

The linked Markdown sections are editable. The combined [LaTeX source](paper.tex)
was generated with Pandoc. Run `pdflatex paper.tex` twice with TeX Live
to rebuild the PDF from that source. [Checksums](SHA256SUMS) cover the release files.

**Further result, 1 January 2027.** [A three-edge comparison on finite covers](../Lee-Yang-Covers-Rank-Seven-20270101/README.md) proposes strict first-zero comparison through cycle rank seven and for seven-vertex bases with a vertex of degree at most three. The proof uses Watanabe’s 29 December revision. Two independent programs check the finite obstruction.

**Further result, 1 January 2027.** [Every permutation orbit length](../Lee-Yang-Cactus-Cumulants-20270101/README.md) is allowed for the signed cumulant comparison if every twisted block is a cycle. The proof uses suppression of two-edge returns and attachment of untwisted blocks.
