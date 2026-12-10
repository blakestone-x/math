# A376466 at the prime 3: a cubic tower with one digit lost

Let B denote Peter Bala's [A376466](https://oeis.org/A376466), with
row T from A108625. For every positive multiple N of 3,
```
B(N) ≡ B(N/3) (mod 3^(3 v_3(N)-1)).
```
Thus B(n·3^r) ≡ B(n·3^(r−1)) modulo 3^(3r−1) for every n,r≥1.
This is a companion to the ordinary-tower proof for p≥5, not part
of Bala's original prime range. See the [ordinary proof](../A376466-ordinary-cubic-tower/README.md) for the notation and numbered formulas used below. No all-index equality of valuations,
or unrestricted extra digit, is claimed.

We use the notation of the ordinary-tower manuscript: N=3M,
e=v_3(N), H denotes the initial 3-unit first harmonic sum, and D
the quadratic Cartier kernel. The following details account for
every lost digit. The ordinary proof's uniform row congruence (1),
quadratic D descent (2), unit ordinary summand expansion (4), and
signed row (6) already hold at 3 as written; they did not need a
reciprocal-square vanishing estimate.

## 1. Harmonic estimates at 3

On an aligned block of length 3^s (s≥1), the unit reciprocal-square
sum has valuation at least s−1. Indeed multiplication by 2
permutes units modulo 3^s, and 2²−1=3, so the sum multiplied by 3
vanishes modulo 3^s. Pairing h with its reflection in the aligned
block gives a first reciprocal sum of valuation at least 2s−1:
modulo 3^(2s) each pair is −C/h² with C divisible by 3^s, and
doubling the half-square sum recovers the full sum modulo 3^s.

For a unit harmonic sum of any degree, the universal aligned bound
s−1 follows as in the ordinary proof by induction on lifts. If A
is a nonnegative multiple of 3 and J a positive integer with
g=v_3(J)≥1, the translated first reciprocal sum on (A,A+J] thus has
valuation at least
```
g + min(g,v_3(A)) − 1.
```
For length 3^g expand each reciprocal as a geometric series from its
initial residue. The constant term has valuation 2g−1 and the linear
term has valuation at least g−1+v_3(A); all higher ones have valuation
at least g−1+2v_3(A). The general length is a union of 3^g blocks,
whose starting valuations are at least min(g,v_3(A)).
Take v_3(0)=infinity, with A=0 handled by its initial sum.

## 2. A stronger scaled row with one digit lost

For k>0 divisible by 3 and F=min(e,v_3(k)), the analogue of
the ordinary proof's (8) is
```
T(N−1,k) ≡ (1−N H(k)) T(M−1,k/3) (mod 3^(2e+F−1)).
```
Run the signed row argument with the harmonic bounds above.
For a unit j in the signed sum, the weight after extracting N²/j²
is V(j), with the same variation modulo 3^(e−s+1) on unit indices
in one aligned block of size 3^s. At coarsest scale F the
reciprocal-square sum has valuation F−1. On each refinement from
scale s to s−1, the weight difference has valuation e−s+1 and the
child squared sum contributes at least s−2, yielding e−1≥F−1.
Use the still better trivial valuation 0 for singleton child
blocks. So the signed unit shell vanishes modulo 3^(2e+F−1).

For j=3v>0 in the signed sum, let g=v_3(j). The exact lower
summand has valuation at least 2 max(0,e−g), unchanged, while the
linear harmonic discrepancy after replacing the unit product by
1−NH(k) has valuation at least g+min(g,F)−1. Combining these
bounds with the factor N gives 2e+F−1. For the quadratic
coefficient, the harmonic bound min(g,F) in the ordinary proof
becomes min(g,F)−1; adding the same lower-summand valuation gives
F−1. The j=0 linear part already has the required form, and its
quadratic coefficient has valuation at least F−1 by the aligned
bound on the interval ending at k. Cubic and higher unit-product
terms remain divisible by 3^(3e). This yields the scaled row
congruence also when k>N.

## 3. Both ordinary shells at 3

For the ordinary unit shell, the quadratic D descent and summand
expansion are unchanged. In the weighted block proof, each
reciprocal moment loses at most one digit: at scale s the
per-block bounds are 2s−1 for reciprocal first moments and
s−1 for squares. Therefore the sums with their N and N²
prefactors are both divisible by 3^(3e−1).

For k>0 divisible by 3 in the ordinary sum, use the same exact
outer-binomial separation as in §7 of the ordinary manuscript.
Its unit product remains 1+NH(k) modulo 3^(2e+F−1):
the quadratic coefficient has valuation at least F−1, the linear part
is unchanged, and all higher products have valuation at least 3e.
The cross term with the row's 1−NH(k) also disappears at this
precision because v_3(H(k))≥2F−1. The exact lower outer coefficient
contributes e−F additional factors of 3, as before, giving the
termwise exponent 3e−1. At k=0 the summands are equal exactly.
Summing the two shells proves the theorem.

## Finite diagnostics and limits

```sh
python3 check.py | diff -u replay.txt -
```
The finite checker verifies the scaled row, each actual scaled
term, and the entire unit shell through selected depths, including
mixed multipliers. It records that N=3^e attains exactly 3e−1 for
the checked e=1,2,3,4,5. This finite sharpness evidence is not
claimed as an all-e theorem. Already B(3)−B(1)=9432 has valuation
2, so an unrestricted 3^(3e) conclusion is false at e=1.

Attribution: Peter Bala's original ordinary conjecture is for
p≥5; Bajaj's signed-row identity and the ordinary cubic proof's
Cartier mechanism are as cited there. This is the explicit
prime-3 variant.
