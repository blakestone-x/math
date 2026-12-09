# A universal mean at every deletion level after any number of maximum insertions

Fix \(m>k\ge1\) and \(r\ge1\). Take an oriented permutation circle
on \(1,\ldots,m\) of circular Manhattan breadth at least \(k+2\):
for distinct original entries \(a,b\), their shorter circular
position distance plus \(|a-b|\) is at least \(k+2\).
Consider all insertions of the distinct new maxima
\(m+1,\ldots,m+r\) in every possible order, followed by all cuts.
An indexed child is equivalently an old linearization and a choice
of the \(r\) labeled new linear positions in the length \(m+r\) child.
There are \(m(m+r)!/m!\) children. Its deficit is
\(\binom{m+r}{k}\) minus the number of distinct standardized patterns
after deleting \(k\) entries.

**Theorem.** The sum of the deficits, hence their mean, is
independent of the parent for all \(k,r\). For fixed \(k,r\) that
sum agrees on the admissible orders with a polynomial in \(m\),
of degree \(k+r-1\) and leading coefficient \(2r/(k-1)!\).
The definition below is a finite coefficient algorithm for that
polynomial. For example, for \(k=2,r=3\) the sum is
\(6m^4+36m^3+48m^2+20m\). This is a first-moment statement,
not universality of the histogram or an identification of the
total-pattern maximizing child.

## Core loss and invariance under slot reordering

Use the core decomposition from [batch 737](Fathom-proof-batch-2026-12-09-737utc.md).
Every old linearization is \(k\)-prolific by circular breadth and
the [linear breadth theorem](https://arxiv.org/abs/1608.06931).
Removing the largest \(r\) values from any retained occurrence leaves
a core of \(m-k\) old values. Distinct old core occurrences cannot
yield the same full pattern at a fixed child. Write \(M\) for the
\(k\) omitted old values and let \(i\) be the initial run of
\(m,m-1,\ldots\) in \(M\). Its extra entries are any \(r\)
among the \(r\) new and the \(i\) distinguished omitted old values
above the entire core. If \(i=0\) the core loss is zero.

For one core and one cut, write the \(m-k+1\) slot words: the old
omitted entries lying before, between or after the successive core
entries. Use a marked symbol for each distinguished value and one
common inert symbol for the other \(k-i\) omitted entries. Given
the inserted letters in these words, an extra selection is encoded
by its slot names listed in increasing value order and, within each
slot, the reading order of the chosen entries named by their ranks
in that selection. Two selections have the same signature iff they
yield the same standardized pattern. Thus every permutation of the
whole slots induces a bijection on insertions and preserves *equality*
of signatures, even if it changes individual patterns. The sum of
losses over all linear insertions, for this core and cut, depends
only on the **unordered multiset of slot words**, including how
many empty slots there are. A slot with \(d\) letters has \(d+1\)
insertion gaps, also when it is a linear end slot. Equivalently
interleave any assigned new labels in each slot with its fixed word.

## Universal count of cyclic slot profiles

Fix \(1\le i\le k\), set \(K=k-i,\ h=i+1\). Force old values
\(m-i+1,\ldots,m\) to be deleted (marked), and \(m-i\) to be kept
(the barrier). These \(h\) distinguished sites are pairwise at
circular distance at least \(k+2-i=K+2\). Every directed open gap
between successive distinguished sites therefore has \(d_j\ge K+1\)
free old entries; \(\sum_j d_j=m-h\).

Choose the \(K\) additional deletions from the free entries.
Every gap retains at least one entry. Fix, separately at each
distinguished site's right and left sides, the numbers of free
entries consecutively deleted next to that site. For gap \(j\)
write these two endpoint lengths \(\ell_j,t_j\).
Sum them over gaps to \(e\le K\). Any such nonnegative assignment
is feasible as an endpoint prescription in every gap, since
\(d_j-\ell_j-t_j\ge1\). The leftover middle in each gap begins
and ends with a kept entry, possibly the same entry. All remaining
\(D=K-e\) deletions are internal runs. After the first kept entry
the middle has \(n_j=d_j-\ell_j-t_j-1\ge D\) positions.

Give an internal run of length \(a\ge1\) weight \(y_a x^a\), let
\(V(w)=1+\sum_{a\ge1} y_a w^a\) (one can truncate after \(K\)).
An internal segment after its first kept entry is a sequence of
tokens, each optional run followed by one kept entry. Its enumerator is
\[
 H_n(x)=\sum_{d=0}^{n}x^d [w^d]V(w)^{n-d}.
\]
Let \(v=v(x)\) satisfy \(v=x/V(v)\) with zero constant term. Then
\[
 H_n(x)\equiv \frac{V(v)^n}{1+vV'(v)/V(v)}\pmod{x^{D+1}}
 \qquad(n\ge D).
\]
Indeed the coefficient of \(x^d\) on the right is its formal
residue after multiplication by \(x^{-d-1}dx\). Substitute
\(x=vV(v)\); its Jacobian cancels the denominator leaving
\([v^d]V(v)^{n-d}\). This change of residue is valid since
\(vV(v)=v+O(v^2)\). Thus the product of the \(h\) gap enumerators
through degree \(D\) is
\[
 \frac{V(v)^{m-2h-e}}{(1+vV'(v)/V(v))^h}\pmod{x^{D+1}},
\]
independent of the individual gap lengths and their order. Coefficients
of the \(y_a\) in degree \(D\) count the multiset of interior runs.

At each marked site, join its two assigned tails to the marked symbol.
The two tails at the kept barrier are instead separate unmarked runs
(omit zeros); add the unmarked interior runs. This gives exactly
the multiset of nonempty circular deleted runs. Its distribution is
therefore independent of the parent: sum over tail lengths indexed
by the *named site and its side*, not by its geometric predecessor.
Every deletion mask is counted once, since both the tails and all
the kept entries used to delimit them are recovered from that mask.

## Summing cuts, then insertions

For a configuration of circular deleted runs of positive lengths
\(d\), a cut at any edge *between* two letters of one run splits
its word into two nonempty fragments, now in the final and first
linear slots. Count one cut for every internal edge of every run,
with multiplicity for repeated words. Every other cut, including
either boundary edge of a run, keeps all nonempty words unchanged.
There are \(m-\sum_{\mathrm{runs}}(d-1)\) such cuts. In both cases
pad with empty slots to \(m-k+1\). The unordered linear profile
distribution, summed over all old cuts, is thus universal. The
slot-reordering observation proves the theorem's universality.

For an explicit polynomial computation, let \(b\) be the number
of nonempty slots of such a profile. If \(j\) empty slots receive at
least one new value, multiply by \(\binom{m-k+1-b}{j}\), then enumerate
the ways to assign and interleave the \(r\) labeled new values in
the \(b+j\) named slots, requiring those \(j\) to be occupied.
Sum the signature losses. Everything except the binomial factor
depends only on the profile, \(k,r\). If \(j=r\), all additions
are in distinct previously empty slots. Every distinguished old
value has its own nonempty slot, so all signatures are distinct.
Consequently \(j\le r-1\) for a nonzero term.

The internal coefficient of degree \(D\) is polynomial in \(m\)
of degree at most \(D\): \(V(v)=1+O(x)\). The cut multiplicity
has degree at most one, and the preceding choice of empty slots
degree at most \(r-1\). Since \(D\le k-i\), the total degree is
at most \(k+r-1\). Its leading term comes only from \(i=1,e=0\),
with \(k-1\) singleton internal deletion runs. Indeed any monomial
with fewer runs uses fewer factors than \(k-1\) of the exponentiated
series and has lower degree: equivalently, in the residue at degree
\(D\) substitute \(x=wV(w)\) again to get
\([w^D]V(w)^{m-2h-e-D}(1+wV'(w)/V(w))^{1-h}\).
The leading coefficient from singleton runs is \(1/(k-1)!\).
The distinguished omitted maximum then occupies a singleton slot.
There are \(m+O_k(1)\) nonsplitting cuts. At \(j=r-1\), collisions
come in exactly two ways: (i) two consecutive new values occupy one
empty slot, the others being in distinct empty slots; (ii) the
smallest new value shares the old maximum's slot, all other new
values occupying distinct empty slots. In both cases exactly one
signature is lost. For (i), replacing either member of the pair
gives identical slot vectors precisely for consecutive ranks; any
nonconsecutive pair leaves an intervening rank in a different slot.
The same argument gives (ii). Thus over \(r-1\) named empty slots
the count is \(2(r-1)(r-1)!+2(r-1)!=2r(r-1)!\). The binomial
choosing those slots has leading coefficient \(1/(r-1)!\).
This proves the claimed leading term, also for \(r=1\) or \(k=1\).

## Three new maxima, two deletions

With \(k=2\), the \(i=1\) profiles have either distinct slots for
the marked maximum and the inert deletion, or one shared slot;
the two local orders in that shared slot are equivalent by reversal.
The latter occurs for \(2(m-1)\) old-cut/core choices, since the two
old neighbors of \(m\) cannot be \(m-1\). The former occurs for
\(m(m-2)-2(m-1)\) choices. For \(i=2\) the two marked values
occupy distinct slots, with \(m\) old cuts. For three inserted
labels, the local enumerations just described give:

| Type | 0 occupied empty slots | 1 | 2 |
|---|---:|---:|---:|
| \(i=1\), distinct slots | 136 | 64 | 12 |
| \(i=1\), shared slot | 90 | 58 | 14 |
| \(i=2\), distinct slots | 498 | 244 | 48 |

Multiply row \(t\), column \(j\) by its cut/core count and
\(\binom{m-3}{j},\binom{m-2}{j},\binom{m-3}{j}\) respectively
by row. Expansion gives the polynomial stated above.

## Exact replay

The [independent checker](../verify/greedy-all-r-k-universal-740.js)
compares cyclic profile distributions over 139,859 deleted cores
from 193 admissible parent/parameter choices, including 88 mutated
non-affine parents, and checks 58 linear-profile families and 336
formal diagonal-product fixtures. It also enumerates distinct
standardized patterns literally over 58,698 children in three cases,
including the stated polynomial at (m=8,11).
