# A spin on a graph cover and a first zero that moves the other way

Research checkpoint · 26 December 2026 · Proposed proofs with internal review

[Cover paper](paper.pdf) · [Cover LaTeX](paper.tex) · [First-zero paper](zeros.pdf) · [First-zero LaTeX](zeros.tex) · [Project index](../README.md) · [Priority review](prior.md)

## The surprise in five spins

In a finite ferromagnetic Ising model, increasing a bond strength
can only bring the first positive imaginary-field zero earlier or
leave it unchanged. That zero is where the contributions of the
spin configurations first cancel. Its distance controls a power
series for the free energy. How much of the comparison comes from
the Lee–Yang property itself?

Take five spins $a,b,r,s,u\in\{-1,1\}$ with weight
$$
 N=150+147ab+10(a+b)(r+s+u)+2(rs+ru+su).
$$
Every weight is at least one. Its multivariate activity polynomial
has no zero in the open unit polydisc. Yet adding **any** positive
finite coupling between $a$ and $b$ delays the first zero in a
uniform field. Five sites are minimal in that field. In a positive
nonuniform direction three suffice.

Here is the mechanism. For $C=\cos t$ the original spin sum and
the part contributed by configurations with $a\ne b$ are
$$
 F=96C^3(121C^2-71),\qquad D=48C(3C^2-2).
$$
At the first zero $C^2=71/121<2/3$ and $D<0$. Adding a bond
reduces the influence of those negative terms. The exact
[criterion and minimality proof](asymmetry.md) shows that for
**any strictly positive, spin-symmetric Lee–Yang weight**, in any
nonzero nonnegative direction, a new bond delays the first zero
if and only if its disagreement sum is negative at the old first
zero. The sign decides this simultaneously for every positive
finite strength. A neighborhood of the displayed coefficients
gives more examples.

The example refutes an extension we tested. We know of no published
conjecture asserting it. Ordinary pair ferromagnets obey the classical
comparison. Watanabe's conjectures on covers are unaffected.

**How much later?** The [follow-up manuscript](delay/README.md)
gives the sharp supremum $\sqrt{1+hc}$ at fixed bond parameter
$h=\tanh J$ and pair expectation $c$ in $(0,1)$. One bond permits
a factor approaching $\sqrt2$. Arbitrarily many bonds of a single
fixed positive strength permit unbounded delay. The same paper
compares ordered zeros after general even insertions and shows
how a delay can stop growing at a finite coupling.

## A comparison that survives

Start with a finite connected Ising pair ferromagnet with positive
finite couplings. A multiplier $M$ may be any real spin function
invariant under global spin reversal whose activity polynomial
$\sum_\sigma M(\sigma)\prod_{j:\sigma_j=1}z_j$ is nonzero throughout
$|z_j|<1$. Normalize its sign at the all-minus spin.
Multiplying the Ising weight by $M$ brings the first positive zero
**no later** along any nonzero nonnegative angular ray. In a
strictly positive direction equality requires a constant multiplier.

For sparse directions mark the positive sites. Project every outside
branch onto its attachment to the union of paths between marked sites,
using just that site for a single mark. Equality holds exactly if
each spin monomial with nonzero Fourier coefficient projects to
even multiplicity at every site. The order of comparison matters.
Taking the product is commutative, but the two starting sums have
different first zeros.

* [Even products of spins](general.md) include a consequence for
  double covers. [The algebraic endpoint proof](endpoint.md) and
  [a second route to monotonicity](elementary.md) clarify which
  standard comparison results are needed.
* [Strictness](strict.md), [general multipliers](multipliers.md),
  [signed bonds](signed-bonds.md) and [magnetizations, phases and
  marginals](consequences.md) give the extensions and their hypotheses.
* [Ruelle](https://arxiv.org/abs/0811.1327v1) supplies classical
  closure and polarization results. Our [priority review](prior.md)
  includes the related 1983 paper of [Nishimori and Griffiths](https://doi.org/10.1063/1.525638).
  We could read its abstract only. No priority claim is made.

## Watanabe's questions

[Yusuke Watanabe, 1 December 2026, §12](https://arxiv.org/abs/2612.02542v1)
asks whether a finite cover with unchanged couplings increases certain
rooted moments and signed spin cumulants. A cover preserves each
vertex's immediate neighbors while changing where a closed walk
returns. [The original definitions](../manuscript.md) and [reported
computations](../README.md) give the setting and evidence.

Take finite covers of connected loopless graphs with finite positive
couplings. For a chosen lift $x$ of $i$ the [block theorem](blocks.md)
proves the proposed comparisons 12.11 and 12.5 at **all orders** in
either of two regimes.

1. In a double cover, within each block any two cycles that exchange
   sheets meet at a vertex. [Combining parallel edges](parallel.md)
   gives a further relaxation.
2. In any number of sheets, every block with nontrivial transport
   is a cycle and each of its permutation orbits has length at most
   three. This includes all two- and three-sheeted covers of a cactus,
   a graph in which each edge belongs to at most one simple cycle.

The signed cumulant comparison sums over lifts of all marks except
the first. It allows repetitions and is strict in components with
more than one sheet. [The reduction for repetitions](marks.md)
also applies to general covers. The moment inequality is strict
exactly for orders at least
$\min_{u\ne v,\ \pi u=\pi v}(d_H(x,u)+d_H(u,v))$.
For arbitrary orbit lengths in case 2 the [pointwise argument](cactus.md)
compares the imaginary magnetization at each individual lift
throughout the cover's first region. Watanabe's Theorem 11.10
gives a fiber average for nonregular cactus covers.

For connected double covers, [gluing](gluing.md),
[face insertions](insertions.md) and [the general insertion theorem](general.md)
prove the pinned phase comparison 12.1 when every twisted block
is a cycle. At the base first zero the continuous phase with one lifted
spin pinned is at least $\pi$. Equality holds exactly when deleting
its base vertex makes the cover trivial. The arguments also cover
every base of cycle rank at most two.

**Remaining obstacle.** Around a permutation orbit of size two or
three there can be at most two spin changes. Four changes introduce
another determinant term, so the short-orbit decomposition fails
already for alternating signs on four sheets. Can the pointwise
comparison be upgraded to every coefficient for interacting
four-cycles of the sheet permutations? The unrestricted conjectures
remain unresolved here.

**Update, 1 January 2027.** The [coincident-end reduction](../../Lee-Yang-Cactus-Cumulants-20270101/proof.md) gives the signed cumulant comparison for arbitrary orbit lengths, with strictness for multisheet components. The strong-field moment problem for long orbits remains open here.

## Verification

Run from this folder with Python 3.12, SymPy 1.14.0, Lean 4.19.0
and TeX Live. Keep the parent directory for the spin and distance
routines. The [script](verify.sh) compares with [the recorded results](checks.txt)
and [Lean axioms](lean-check.txt).

```sh
sha256sum -c SHA256SUMS
bash verify.sh
for manuscript in paper zeros; do
    pdflatex "$manuscript.tex"
    pdflatex "$manuscript.tex"
done
```

* [Direct spin sums](verify_asymmetry.py) and [independent harmonic
  grouping](verify_transfer.py) check the five-site example. The latter
  also checks the transfer identities at every terminal assignment
  in test orbits of lengths two to five. [Five.lean](Five.lean)
  kernel-checks positivity, both coefficient triples and the decisive
  integer sign without axioms. [Quadratic.lean](Quadratic.lean)
  proves the algebraic endpoint identities with explicit assumptions.
  Analytic arguments, minimality and the graph theorems are prose proofs.
* [Insertions](verify_general.py) and [multipliers](verify_multipliers.py)
  check 1,506 and 6,210 comparisons respectively by exact root
  isolation, with overlap. The second set includes 547 equalities.
* [Boundary and pinned checks](verify_insertions.py),
  [repeated marks](verify_marks.py), [parallel edges](verify_parallel.py)
  and [cactus tests](verify_cactus.py) exercise the cover arguments.
  The cactus tests include 99 pointwise checks and 714 strict
  cumulant comparisons. Finite tests support the arguments without
  establishing the unbounded conclusions.
