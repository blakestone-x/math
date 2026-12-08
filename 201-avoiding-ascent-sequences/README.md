# 201-avoiding ascent sequences: exact generating tree

**Status: partial progress toward a published conjecture.** The generating tree and functional equation below are proved for all lengths. They do not yet prove the algebraic generating function conjectured in [Guttmann and Kotěšovec (2023), §3](https://arxiv.org/abs/2109.09928). The sequence is [OEIS A202062](https://oeis.org/A202062).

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
The conjectured series is 1+F(1,1). The open step is extracting a certificate that this specialization satisfies the published algebraic equation or coefficient recurrence; deriving a correct counting recurrence with catalytic states does not by itself prove the conjectured scalar recurrence.

## Exact checks

Run `node check.js`. The state enumerator matches direct enumeration of all relevant words through length 9. With BigInt arithmetic it satisfies the paper's conjectured six-term scalar recurrence at each index 0–100, using lengths up to 105. These checks do not replace an all-index proof.
