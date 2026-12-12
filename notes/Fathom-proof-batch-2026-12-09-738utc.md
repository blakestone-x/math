# Shallit's integer-alphabet problem: a new solution and a smaller-height lift

Cora and Jeffrey Shallit have given an all-order, all-shift
construction on eight positive integers in their
[December 2026 preprint](https://arxiv.org/abs/2612.10148)
(Theorem 2). Thus the existence question in the
[older project note](../Shallit-Hankel/integer-lifts.md) is no
longer open. That note's three-letter results have a different
scope. The minimum alphabet size for the unrestricted problem
remains open; the new paper gives the gap from 3 to 8.

This addendum optimizes the largest positive letter, **not** the
number of letters, in the Shallit–Shallit two-prime linear lift.
It gives the alphabet
\[
 \{107,110,112,219,222,329,331,334\},
\]
and proves that maximum 334 is optimal within the precise residue
lift family below. It is not a priority claim on the eight-letter
existence result or an optimum among all zero-avoiding words.

## The admissible lift family

Use the source sequence \(c\) from the preprint:
\(\lambda_{2j}=(-1)^j,\ \lambda_{2j+1}=\lambda_j\),
\(b_j=(\lambda_{j+1}+\lambda_{j+2})/2\),
\(c_{2j}=(-1)^j,\ c_{2j+1}=(-1)^j b_j\).
The eight adjacent pair types are
\((\pm1,0),(0,\pm1),(\pm1,\pm1)\) with independent signs in
the last set. These types all occur in the first sixteen pairs.

Choose distinct primes \(p,q\equiv3\bmod4\) and integers \(u,v\)
with
\[
 v_p(u)=0,\quad v_p(v)=1,\qquad v_q(u)=1,\quad v_q(v)=0.
\]
Let \(M=p^2q^2\) and at each position choose any positive integer
congruent to \(u c_j+v c_{j+1}\pmod M\). All shifted Hankel
determinants of the resulting word are nonzero.
In fact at an even shift use \(p\) and the forward lift
of Proposition 4 and Lemma 5 of the preprint: the dominant
Hankel determinant for \(c\) is either a unit or a signed
square divisible by \(p^2\) with both adjacent even orders
units. The forward perturbation then gives a nonzero
residue modulo \(p^2\). At an odd shift, the dominant \(c\)
matrix is at the next, even shift, and the corresponding
backward lift at \(q\) gives a nonzero residue modulo \(q^2\).
Both arguments use only the stated valuations, so taking
least positive representatives preserves the proof.

For \(p=3,\ q=7,\ u=112,\ v=219\), which satisfy the four
conditions, the distinct residues of
\(\pm u,\pm v,\pm(u+v),\pm(u-v)\pmod{441}\)
give the claimed alphabet.

## Why no smaller maximum works in this family

For any \(p,q\) as above the four residues \(0,u,v,u+v\) are
distinct, as is seen by reducing modulo \(p,q\). The eight pair-code residues are exactly their signed nonzero
differences. They are distinct: reducing a code equality modulo
\(p\) recovers the first coordinate and modulo \(q\) the second,
since the coordinate values \(-1,0,1\) are distinct in each field.
If the largest positive letter is at most \(B\), every such
difference has cyclic distance at least \(M-B\): both its signed
residues occur in the alphabet. Four cyclic gaps sum to \(M\),
so some gap is at most \(\lfloor M/4\rfloor\), proving
\(B\ge M-\lfloor M/4\rfloor\). Except for the prime pair \(3,7\),
this already gives \(B\ge817\).

For that pair, reversing the order of the two primes simply
interchanges \(u,v\) and leaves their signed differences unchanged.
Take \(p=3,q=7\). If \(B\le333\), all four types of cyclic
distance are at least \(441-333=108\). Let \(U,V\) be the least
absolute residues of \(u,v\), in \([108,220]\). We may change
their signs independently because the set of differences is
unchanged. In particular \(|U-V|\ge108\). The smaller of \(U,V\)
is at most 112. If \(U\) is the smaller, its divisibility by 7
forces \(U=112\), hence \(V=220\), not divisible by 3. If \(V\)
is the smaller, its divisibility by 3 but not 9 in that range
forces \(V=111\); then \(219\le U\le220\), again impossible.
This proves optimality for the family.

The [standalone replay](../verify/hankel-residue-height-738.js)
checks all admissible pairs modulo 441 and directly computes
sample Hankel determinants. The proof for all orders and
shifts invokes the cited preprint, not finite extrapolation.
