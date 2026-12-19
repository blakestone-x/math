# Whole endpoint contact chamber at the five-mark hexagonal-bipyramid witness

December 19, 2026 UTC. Independently cold-audited. Let \(N_s\), \(W_0\), six contact normals and the basis \(A,B,C\) of their equality tangent be as in [3833](https://github.com/blakestone-x/math/blob/823a3404c56dbe342dfc1f070e28b0de7b22409e/Additive-Sumsets/five-mark-cone-bound-and-local-optimum-3833/theorem.md). Scale all lengths by 5 as there. The **entire specified six-contact equality chamber** (not arbitrary contact choices) at \(s=0\) contains no admissible competitor of determinant magnitude at most 35 other than \(W_0\). In fact two of the prescribed sign inequalities and the single guard \(N_0(W(0,1,1))\ge5\) suffice. Combined with the positive local inward slope from 3833, the result also excludes this entire chamber for all sufficiently small positive \(s\), with no numerical value for the cutoff.

## Exact endpoint calculation

The six equalities imply \(W=W_0+\alpha A+\beta B+\gamma C\). Put
\[
 d=\beta-\gamma,\qquad q=\alpha-\beta-\frac{3d}{2},\qquad t=\beta-\frac d2 .
\]
Expansion and completion of squares give the exact identity
\[
 \det W-35=(3+2d)q^2+(8+2d)t^2+d^2\left(\frac54-5d\right).
\]
For independent verification, the quadratic part in \(q,t,d\) is \(3q^2+8t^2+\tfrac54d^2\) and the cubic part is \(2dq^2+2dt^2-5d^3\), with no linear term. The third row entries satisfy \(W_{31}=1-d\) and \(W_{31}-W_{32}+W_{33}=-3-2d\). The prescribed signs at \(n=e_1\) and \(n=e_1-e_2+e_3\) are respectively nonnegative and nonpositive, so \(-3/2\le d\le1\), with either weak endpoint harmless.

If \(d\le0\), all three terms are nonnegative and their simultaneous vanishing requires \(d=q=t=0\). If \(d>0\), apply the additional exterior guard. Directly substituting,
\[
 W(0,1,1)=\bigl(5+q-5d/2,\;-5+q+5d/2,\;2t\bigr).
\]
Because \(a=5-5d/2\ge5/2\), the endpoint gauge here is
\[
 N_0\big(W(0,1,1)\big)=2|t|+\max(a+|q|,2|q|).
\]
If the first term of the max witnesses the guard, \(|q|+2|t|\ge5d/2\) immediately. If the second term witnesses it, \(2|q|+2|t|\ge5\) implies \(|q|+2|t|\ge5/2\ge5d/2\). Therefore weighted Cauchy--Schwarz gives
\[
 (3+2d)q^2+(8+2d)t^2
 \ \ge\ 3q^2+8t^2
 \ \ge\ \frac{(|q|+2|t|)^2}{1/3+4/8}
 \ \ge\ \frac{15}{2}d^2.
\]
Consequently \(\det W-35\ge(35/4-5d)d^2\ge(15/4)d^2>0\). The equality orientation is positive since \(\det W_0=35\).

## A uniform inward exclusion without an effective width

For \(s\ge0\), require the same six moving contact equalities and all the corresponding facet sign inequalities in the closure of this branch. Assume the six test vectors are contacts of actual \(N_s\)-admissible nonsingular matrices, in particular with the seventh guard. The three unit coordinate vectors are among the six contact directions, so all \(W\) entries are uniformly bounded: each column lies in the radius-5 body for \(N_s\), and \(N_s\ge(|x|+|y|+|z|)/2\). If there were admissible matrices with determinant magnitude at most 35 in this chamber for arbitrarily small positive \(s\), a convergent subsequence would have an endpoint limit satisfying the six equalities, the two needed signs, the seventh guard and determinant magnitude at most 35. The endpoint certificate forces \(W_0\). But by 3833 the minimum in a fixed neighborhood of \(W_0\) for small \(s>0\) is \(35+12s+O(s^2)>35\), a contradiction. This does not prove the \(7/25\) global conjecture or control the same chamber for moderate \(s\); other facet patterns must still be eliminated.

The arithmetic checker can evaluate the entries from \(W_0,A,B,C\) using \(\alpha=q+t+2d,\ \beta=t+d/2,\ \gamma=t-d/2\). All tests of the identity have rational denominators that can be cleared by scaling.


Run **node check-chamber.cjs**: exact replay verified 88,725 scaled determinant identities and 87,493 tested guard cases. An independent check also recomputed 3,315 rational triples and examined the weak-sign endpoints. The analytic local theorem 3833, not numerical search, gives the inward extension. This leaves all other active contact patterns open.
