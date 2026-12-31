# 201-avoiding ascent sequences: proof of the scalar recurrence

**Status: the all-length recurrence is proved, with a complete Lean 4.24.0 formalization.** [`actual_counting_recurrence`](CountingRecurrence.lean) proves [Guttmann–Kotěšovec’s equation (23)](https://arxiv.org/html/2109.09928#S3) for the actual number of 201-avoiding ascent sequences at every length ([OEIS A202062](https://oeis.org/A202062)). The formal enumeration is exhaustive and duplicate-free, and `actual_counting_initials` verifies the first five counts: `[1, 1, 2, 5, 15]`.

- [Classical proof manuscript](full-proof.md): a readable derivation of the counting kernel and algebraic branch. The [separate exact certificate](verify_recurrence.py) can be replayed with `python verify_recurrence.py` (requires SymPy).
- [Lean proof and replay guide](formal-proof-complete.md): rebuild the 37 required modules from source with `bash check_lean.sh` and Lean 4.24.0. The final theorem uses only the standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`; the build requires neither mathlib nor SymPy.

The Lean result certifies the recurrence and its initial values, not the paper’s coefficient asymptotics. This is not a claim of external peer review. The [Left to Solve adapter](lts-adapter/README.md) connects the verified result to the site’s exact theorem type.

## A complete state compression

A nonempty ascent sequence starts with zero. After a prefix with A strict ascents, the next letter lies between 0 and A+1 inclusive. A word avoids 201 when there are no indices i<j<k with w_i>w_k>w_j.

For an avoiding prefix, call a candidate letter b forbidden if some earlier descent (u,w) satisfies w<b<u. Precisely these candidates would create a 201 occurrence ending at the new letter. Let M be the current maximum letter. No candidate at least M is forbidden. Let a be the number of allowable nonnegative letters strictly below M, let s=A+1−M, and let h=1 if the last letter equals M, or 0 otherwise. In particular s≥1: reaching every new maximum is a strict ascent, and the ascent-sequence bound implies inductively M≤A.

If the new letter b<M is appended, the new forbidden interval is exactly the open interval (b,M), in addition to the old forbidden set: the earlier maximum M produces that entire interval, and every other earlier letter yields a subset. Consequently, whenever the last letter is below M, it is the greatest allowable letter below M. This is also why the actual values of the allowable letters need not be stored.

The seed [0] has state (0,1,1); the empty word contributes separately. From (a,s,h):

| Next letter | New state | Choices |
|---|---|---|
| i-th allowable letter below M (in increasing order) | (i,s,0) | i=1,…,a |
| M | (a,s+1−h,1) | one |
| M+j | (a+j,s+1−j,1) | j=1,…,s |

The first row never creates an ascent because the previous letter is M or the largest allowed smaller letter. The second creates an ascent exactly when h=0. The third always creates one and adds the allowable letters M through M+j−1 below the new maximum.

## Two-variable functional equation

Let F(x,y) be the generating function of nonempty avoiding words, each word of length n and state (a,s,h) weighted by z^n x^a y^s. Let L(x,y) count just h=0, so H=F−L counts h=1. All series in z have polynomial coefficients in x,y. Summing the rows of the generating tree gives
```
L(x,y) = z*x/(1-x) * (F(1,y)-F(x,y)),
H(x,y) = z*y + z*H(x,y) + z*y*L(x,y)
         + z*x*y/(y-x) * (F(x,y)-F(x,x)).
```
Both quotients are polynomial coefficientwise. Put t=1−z. The kernel after multiplication by (1−x)(y−x) is
```
K(x,y) = z^2*x*y^2 + (1-t*x)*(t-z*x)*y - t*x*(1-t*x).
```
More precisely,
```
K(x,y)*F(x,y) = z*y*(1-x)*(y-x)
                + (t+z*y)*z*x*(y-x)*F(1,y)
                - z*x*y*(1-x)*F(x,x).
```
The full generating series is 1+F(1,1). The [proof manuscript](full-proof.md) identifies this specialization with an algebraic branch by using the order-seven kernel group, and proves that branch satisfies the scalar recurrence.

## Exact checks

Run `node check.js`. The state enumerator matches direct enumeration of all relevant words through length 9. With BigInt arithmetic it satisfies the paper's conjectured six-term scalar recurrence at each index 0–100, using lengths up to 105. These checks do not replace an all-index proof.

**Strict-ascent refinement:** [Exact rational-weight D-finiteness dichotomy](../Combinatorics/GuttmannKotesovec-A202062-StrictAscentRefinement-SharpRationalWeightDFinitenessDichotomy-20261231/README.md). The length series is algebraic at q=0 and q=1, and not D-finite at every other positive rational ascent weight. Every positive rational length specialization gives a non-D-finite ascent series; the bivariate function is not D-finite.
