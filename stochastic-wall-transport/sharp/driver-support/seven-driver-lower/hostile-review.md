# Hostile review of the unrestricted five-shell lower bound

Private cycle 19 record, 13 December 2026. Reviewed the theory draft
`Seven.tex` with SHA-256
`6adbde5a21e868c5265f64790583679acc8f711505d0c209374bb3938590f186`.
I independently reconstructed the obstruction, including a different proof
of the small-span lemma, and checked the arithmetic by direct signed-cube
enumeration. My verdict on the mathematical statement is **pass**. No
claim of external or formal review is implied.

## What must be shown

Suppose five real, pointwise orthonormal, finite Fourier vector fields on
the three-dimensional torus have squared frequencies
\(32,33,441,2466,2467\), respectively. Padding by zeros reduces every
target dimension at most six to dimension six. Write the five columns
\(P,D,A,Q,B\) in that order.

## 1. The cofactor column and the sparse penultimate shell

The signed-minor column \(N\) has finite Fourier support. The Cauchy–Binet
formula gives \(|N|^2=\det(F^T F)=1\), and expansion with a repeated
column gives \(F^TN=0\). Hence

\[
 PP^T+DD^T+AA^T+QQ^T+BB^T+NN^T=I_6.
\]

No choice of a variable phase or of a merely measurable normal is used.
If a frequency \(w\) of \(N\) were longer than every original frequency,
choose one of maximal length. At \(2w\) the sole contribution to the
matrix identity is \(N_w N_w^T\), by strict convexity of the Euclidean
ball. A nonzero complex vector has nonzero outer product with its own
transpose even when its bilinear square is zero. This argument bounds
the full Fourier support of \(N\) by squared radius 2467. The stronger
convex-hull statement follows as well by separating a point outside the
convex hull, perturbing the separating functional to have a unique
maximizer, and applying the same doubling argument.

Translation by the vector with all coordinates \(\pi\) acts on each
shell by the sign given by its parity. The five signs multiply to minus
one. Therefore \(N\) has no frequency of squared norm 2466. At twice
any frequency \(p\) of \(Q\), the term \(Q_pQ_p^T\) must be cancelled
within the sum of the last two dyadics. Even if those sums themselves
contain cancellations, there exists a contributing pair \(p+h,p-h\)
from a single one of their two supports, with nonzero integral \(h\).
Averaging their squared radii gives \(2466+|h|^2\le2467\), so
\(h=\pm e_j\) and \(p_j=0\). No reduction to half-axis collisions was
made for any other sum.

Direct shell enumeration gives precisely 24 candidates for \(p\), the
signed permutations of \((0,21,45)\). Distinct candidates have squared
distance at least 882, greater than \(4\cdot33\). Consequently every
ordered cross sum in the two rectangular signed lists involving \(Q\)
and \(P,D\), respectively, is unique. There are 288 and 1152 such sums
for the full candidate sets. The actual supports are subsets. Thus both
lower coefficient spaces are orthogonal to that of \(Q\), since the
cross products vanish individually, including all conjugate choices.

## 2. A second derivation of the single-pair step

For a real unit eigenmap in at most three real coefficient dimensions,
a nonzero coefficient \(v_p\) has bilinear square zero, by the unique
doubled frequency. Suppose there are at least two antipodal pairs.
Choose signed locations \(p,r\) with nonproportional coefficients at
smallest possible distance. They exist since the coefficient of \(-p\)
is the conjugate and has positive Hermitian pairing with \(v_p\).
They are not antipodal. Indeed, among \(q,-q\) with \(q\ne\pm p\)
at least one has coefficient nonproportional to \(v_p\), at distance
strictly below the diameter.

If \(p+r=u+v\) is another unordered decomposition, then
\(u\ne p,r\). The vectors \(p,r,u\) lie on the sphere with diameter
\([p,r]\), since the two chords have the same midpoint and lengths.
Thus \(u\) is strictly closer to both endpoints than they are to each
other. By the minimizing choice its nonzero coefficient is proportional
to both endpoint coefficients, impossible. Hence the coefficient at
\(p+r\ne0\) in the squared norm is \(2v_p\cdot v_r=0\).
Two independent mutually orthogonal null vectors span a two-dimensional
totally isotropic subspace of a nondegenerate bilinear space of dimension
at most three, impossible by the dimension formula for orthogonal
complements. This proves the single-pair assertion.

The generic-order induction in the candidate draft is also correct.
Every alternative decomposition of \(p_1+p_k\) must have both projection
values strictly greater than that of \(p_k\), since neither point has
the maximal projection. For \(k<n\) the sum is nonzero. The reality
contradiction uses a conjugate pair distinct from the extreme pair.

If \(Q\) had more than one pair, the preceding lemma forces its real
coefficient dimension to be at least four. Then \(P,D\) lie together
in at most two dimensions. Each is a single pair, yet orthogonality on
distinct shells forces their two planes to be orthogonal by uniqueness
of the four cross sums. Hence \(Q\) is a single pair. Its frequency
separation is now greater than the full diameter of every lower shell,
including 441. All three lower columns lie in the fixed four-dimensional
space \(W=\operatorname{coef}(Q)^\perp\).

## 3. The final obstruction

Take the signed-minor unit complement \(K\) of the three lower columns in
\(W\). In its fixed plane identify \(Q\) with \(e^{ip\cdot x}\). With a
quarter turn \(J\) one has \(B=fJQ+gK\), real scalar trigonometric
polynomials \(f,g\) satisfying \(f^2+g^2=1\). The projection of \(B\) to
the fixed plane has complex coordinate \(if e^{ip\cdot x}\).
Multiplication by a monomial cannot cancel frequencies. For each
coefficient of \(f\), its conjugate is also present, giving
\(|p+u|^2=|p-u|^2=2467\). Thus \(|u|^2=1\).
By the doubled-maximal-frequency test on \(g^2=1-f^2\), the squared
radius of \(g\) is at most one. The product \(gK\) has radius at most
\(1+6+6+21=34\), but it is the fixed-space projection of \(B\), whose
only possible squared radius is 2467. Therefore \(gK=0\), so \(g=0\).
Then \(f^2=1\), contrary to its positive shell. The zero projection
\(f=0\) is covered as well.

## 4. Stronger extension, independent of the large gap

For any \(n\ge2\) real eigenmaps on distinct positive shells in
\(\mathbb R^{n+1}\), the second largest shell cannot have a single
antipodal pair. This does not require consecutive top shells. Denote
the upper two shells by \(t<s\), assume \(Q\) is single at \(t\), and
form \(K\) in the \((n-1)\)-dimensional complement of its plane as
above. For \(n=2\), \(K\) is a fixed unit vector. Let \(c\) be the
largest lower shell, or zero if there are none.

The identity \(KK^T=I_W-\sum_{j<t}F_jF_j^T\) and the doubled-frequency
argument show that \(K\) has squared radius at most \(c<t\).
As before, \(B=fJQ+gK\), and \(f\) is supported on shell \(s-t>0\).
Since \(|f+ig|=1\), the Laurent polynomial \(f+ig\) is one unimodular
monomial. Otherwise the unique difference of largest and smallest
frequencies under a generic linear functional would have a nonzero
coefficient in its modulus squared. A constant monomial would require
\(f=0\) and \(g=\pm1\), contradicting the support bound for \(K\).
Thus both \(f,g\) are nonzero scalar eigenfunctions on shell \(s-t\).
Now \(-\Delta(gK)=s gK\), as this is a fixed projection of the top
column. Taking the dot product with \(K\) gives
\[
 g(|\nabla K|^2-t)=0,
\]
using \(K\cdot\partial_jK=0\), \(-K\cdot\Delta K=|\nabla K|^2\).
By the integral-domain property of Laurent polynomials,
\(|\nabla K|^2=t\) everywhere. Parseval and the squared radius bound
give \(\int|\nabla K|^2\le c\int|K|^2=c\) under normalized measure.
This contradicts \(c<t\). In particular the large-gap condition of the
candidate general theorem may be dropped.

## Reproduction and limitations

Run `python3 -B check_unrestricted.py` from this directory. The
first exploratory check guessed a minimum squared distance of 1152
from swapping 21 and 45 and failed its equality assertion. Moving
the 21 to the zero coordinate gives the actual minimum 882. The draft
uses only the valid weaker bound that one coordinate differs by at
least 21. The output and independent checker use 882. This correction
has no effect on either proof.

No support pruning, optimizer-to-frame transfer, or feasibility assertion
at rank seven is used. The analytic proof does not depend on a special
implementation of the enumeration.
