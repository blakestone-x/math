# Finite difference words, walks and block witnesses

This directory verifies finite mathematical statements in Lean 4.19.0 with
`Std`. The proofs use exact counts, integer masses and comparisons with
denominators cleared. All theorem names below are in namespace `Fractal`.

## Replay

Run from this directory with Lean 4.19.0 on the path. The file
`lean-toolchain` selects that version for elan.

```sh
./check.sh > replay.txt
diff -u axioms.txt replay.txt
```

The script recompiles twelve modules in a fresh temporary directory,
treats warnings as errors, and runs `Check.lean`. The saved transcript
`axioms.txt` includes the compiler version, which may vary by platform.
All 131 public theorems have `#print axioms` checks. Sixteen use no axioms.
The others use subsets of `propext`, `Quot.sound` and `Classical.choice`.
There are no additional axioms, unfinished proofs or native decision
procedures.

## Shared bits and information

A column of three bits $(l,c,r)$ produces the digit $(c-l,r-c)$.
`DifferenceWords.lean` proves the coordinate formula, exhaustiveness
and injectivity of the seven-symbol representation. Exactly two columns
produce $(0,0)$ and each other digit has one source. The product of the
fiber sizes over all eight inputs is four.

For words of length $n$, `source_count` and `word_count` give $8^n$ inputs
and $7^n$ outputs. Both listings have exact membership theorems and no
duplicates. With $k$ zero digits, `preimage_count` gives $2^k$ distinct
sources, so `word_mass` gives probability $2^{-I}$ for fair bits, with
$I=3n-k$. In `Histograms.lean`, Pascal recursion yields the exact class
sizes

$$
  \#\text{outputs}=\binom nk6^{n-k},\qquad
  \#\text{inputs}=\binom nk6^{n-k}2^k.
$$

`CenteredWalk.lean` proves the correct centering
$T=4I-11n=n-4k$. The increments are $+1$ on six input columns and
$-3$ on two. Over the $8^n$ inputs, `information_total`, `mean_zero`
and `second_moment` prove

$$
  4\sum I=11n8^n,\qquad \sum T=0,\qquad \sum T^2=3n8^n.
$$

Converting from bits to natural logarithms gives entropy
$(11/4)\log 2$ and variance $3(\log 2)^2/16$ per column.

## Biased digits and entropy comparisons

`WeightedDigits.lean` assigns natural masses $p,q$ to one and zero.
For $p,q>0$ the bit probability is $p/(p+q)$. Put $T_0=(p+q)^3$.
Output masses $m_v$ are $p^3+q^3$ at zero, $pq^2$ at each of three
digits, and $p^2q$ at each of three others. `preimage_weight` verifies
the product law on each fiber. Both input and output mass sum to
$T_0^n$. `RowMasks.lean` proves that zero has strictly largest mass.

With $M=\prod_v m_v^{m_v}$, the usual entropy formula gives
$e^H=T_0/M^{1/T_0}$. The formal comparisons use integer powers.
For fair bits `fair_comparison` gives $8^8=2^{22}M$ and
$6^8M<8^8<7^8M$. In `biased_comparison`, for bit probabilities
$1/4$ and $1/3$ the inequalities are respectively
$64^{64}<6^{64}M$ and $6^{27}M<27^{27}$. Thus the same seven digits
give entropy thresholds on opposite sides of six.

## Geometry and witnesses

`Separation.lean` treats finite words at every rational base
$\beta=A/B>3$, for integers $A,B$ with $B>0$. For a coordinate $z$
the code of a length-$N$ word is $B\,\mathrm{numerator}/A^N$, where
the integer numerator obeys $U(dw)=A^{|w|}z(d)+BU(w)$.
The code uses $\mathrm{signedGap}=(A-B)(U(w)-U(v))$.
For words first differing at position $j$ counted from one,
`first_difference` gives, after restoring the denominators, a
separation in some coordinate of at least

$$
  \left(1-\frac2{\beta-1}\right)\beta^{-j}
      +\frac{2\beta^{-N}}{\beta-1}.
$$

`equal_prefixes` gives injectivity at fixed length.
`good_separation` in `GoodSteps.lean` gives both coordinate inequalities when the
leading digit $(0,1)$ or $(1,0)$ competes with $(-1,0)$ or $(0,-1)$,
respectively.

In `Witness.lean` a witness is an equal-length alternative strictly
smaller in each of the two lexicographic orders. The first strict
comparison can occur at different positions in the two coordinates.
`witness_separation` preserves both inequalities under arbitrary
equal-length continuations. `minimal_separation` quantifies the reverse
obstruction at a first change of a minimal digit.

The theorem `free_iff` gives a complete recursion for blocks with no
witness. The empty block qualifies. For a nonempty block, apply the
rule for its first digit.

| First digit | Necessary and sufficient condition on the tail |
| --- | --- |
| $(-1,0)$ or $(0,-1)$ | The tail has no witness. |
| $(-1,1)$ | Every first coordinate of the tail equals $-1$. |
| $(1,-1)$ | Every second coordinate of the tail equals $-1$. |
| $(0,0)$ | The tail is empty. |
| $(1,0)$ or $(0,1)$ | Impossible. |

`WitnessMass.lean` sums the product masses of exactly these words.
Let $x=pq(p+q)$ and $s=x/T_0$. A block of length $L$ using only
minimal digits has mass $x^L$. The two types of tail constrained to
one coordinate at $-1$ also have mass $x^L$ individually.
For $L\ge1$, the total witness-free mass is

$$
 W_L=((L+1)x+p^3+q^3)x^{L-1}.
$$

Indeed $W_1=2x+p^3+q^3$ and $W_{L+1}=xW_L+x^{L+1}$ for $L\ge1$.
The exact probability for fair bits is **$(L+2)4^{-L}$**
(`fair_free_probability`). For general positive masses it is
**$(1+(L-2)s)s^{L-1}$** for $L\ge2$ (`biased_free_mass`).
These equalities retain the possibility of a last zero.

Run `python3 witness_sweep.py` for an independent finite check. It sorts
all pairs of coordinate strings and tests strict dominance by a sweep,
without using the block recursion. It checks lengths one through six for
bit probabilities $1/2$, $1/3$ and $3/4$ using only the standard library.

## Finite walk estimates

* `Passage.lean` verifies the first-passage identity directly on inputs.
  For target $m>0$, let $F(n,m)$ count first arrivals at time $n$.
  `passage_mem` requires the endpoint $m$ and every proper prefix below
  it. The count vanishes unless $n=m+4k$. In that case `ballot` proves
  $nF(n,m)=m\binom nk6^{n-k}2^k$. The proof compares the first-step
  recursion with the two terms of Pascal's recursion.
* `Occupation.lean` starts the walk at deficit $d$ below an absorbing
  ceiling. Up steps decrease the deficit by one, down steps increase it
  by three. For $k>0$, `occupation_bound` gives at most
  $(4/3)\min(d,k)$ expected visits to deficit $k$ through any finite
  horizon, including time zero. The induction uses
  $3\mathbf1_{d=k}+3\min(d-1,k)+\min(d+3,k)\le4\min(d,k)$ for $d>0$.
* `GoodSteps.lean` counts fair input words conditional on the entire
  sequence of up and down steps. A favorable digit is $(0,1)$ or $(1,0)$.
  If $D$ up steps land above cutoff $k$, the fraction avoiding favorable
  digits at all such steps is $(2/3)^D$ by `safe_ratio`. Starting at
  zero and taking $k\ge0$, `missed_heights` bounds this by
  $(2/3)^{(\max_j T_j-k)_+}$.
* `RowMasks.lean` gives a related identity for biased bits. Condition on
  the full sequence of rows in the mass table. Mark any subset of its
  positions. If $r$ marks have nonzero digits, `masked_ratio` gives
  exactly $(2/3)^r$ for the conditional fraction with no favorable
  digit at any mark.

## Deterministic recovery of entire rows

In `ReadableRows.lean` the unit of length is arbitrary and all lengths have been scaled to integers. Each car has width $w$, the preceding free length lies in $[0,G)$ and the unknown remaining displacement is in $[0,H]$. The leading bit contributes either zero or $s$.

* `readBit` proves the local implication when $s\ge G+2H$. Two compatible hypotheses agree on the new bit, and their true starts still differ by at most $H$.
* `row_unique` iterates this from a common left wall or from two possible preceding ends at distance at most $H$.
* `rows_unique` handles arbitrary finite lists of successively readable rows by subtracting each one.
* `gap_pair` proves the doubled-gap identity for a displacement step $|b-a|<G$ used to construct two legal layouts.

These results include the equality case of the integer-scaled upper criterion. The Cantor support argument, real-valued extension and probabilistic impossibility below threshold are in the manuscript.

## Scope

Lean proves the finite identities, inequalities and classifications.
Probability ratios and logarithmic units above explain the integer
statements. Extension from rational finite codes to arbitrary real bases
and infinite series uses ordinary analysis outside Lean. The infinite
probability models, asymptotic estimates and recovery theorems in the
manuscript remain mathematical proofs outside this formalization.
