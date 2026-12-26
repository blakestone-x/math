# Exact checks of the multivariate Hankel prediction branch

26 December 2026

## Scope and reproduction

The standalone program flat.py implements the candidate obtained by rational Hankel ranks and commuting shifts. Its deterministic receipt is flat.txt. Use Python 3.9 or newer, with only the standard library. I ran both commands below under Python 3.12.14. They produced identical output matching flat.txt. The explicit checks remain active under optimization.

~~~sh
python3 -B flat.py
python3 -OB flat.py | diff -u flat.txt -
~~~

Ten successful extrapolation cases compare all **4,692** requested moments with exact generating formulas, including **4,110** outside the input boxes. The program also tests four rejections. Each successful case checks the matrix identities and separately evaluates the corners by individual moment calls. All arithmetic is exact. These checks address the algebraic branch only. They do not implement the approximate algorithm or its final switch, test an unknown noise threshold, certify admissibility from rank alone, or prove the general theorem.

## Interface

For instance a single off-grid point with coordinates \(a,b\) on the complex unit circle and amplitude \(2-i\) gives the following input.

~~~python
from flat import Flat, G, indices

a, b = G(3, 4, 5), G(5, -12, 13)
data = {(p, q): G(2, -1) * a**p * b**q for p, q in indices(2, 1)}
model = Flat(data, k=2, f=1)
v = model.box(8)
assert v[-8, 7] == model.moment((-8, 7)) == G(2, -1) * a**(-8) * b**7
~~~

Here \(G(u,v,d)=(u+iv)/d\) with integer arguments. The input mapping must contain every index in \([-f,f]^k\). Its values can be integers, Python Fractions or G objects. A true site \(t\) has complex coordinates \(X_j(t)=\exp(-2\pi i t_j)\). With triangular=True the given low moments must already include the product gains \(\prod_j(1-|\alpha_j|/(f+1))\). The exact output always contains the unweighted moments. Use model.box(4*H) if the switch calls for the enlarged band. An unequal-rank result raises RankFailure, with the ranks ordered as full, inner and successively translated inner blocks.

## What is checked

After dividing gains put \(Y_\alpha=y'_{\alpha-f\mathbf1}\) on \(\{0,\ldots,2f\}^k\). For \(F=\{0,\ldots,f\}^k,\ D=\{0,\ldots,f-1\}^k\), the program forms \(H_E=(Y_{\alpha+\beta})_{\alpha,\beta\in E}\) and requires equal ranks on \(F,D,D+e_1,\ldots,D+e_k\). The matrices are complex symmetric, using no conjugations in the Hankel pairing.

The columns selected by exact row elimination on \(H_D\) have indices \(I\). Put \(G_0=H_I,\ b=(Y_i)_{i\in I}\) and \(v=G_0^{-1}b\). The program forms
\[
      T_j=G_0^{-1}(Y_{i+i'+e_j})_{i,i'\in I},
      \qquad x_\alpha^R=b^{\mathsf T}\prod_j T_j^{\alpha_j+f}v .
\]
It verifies \(G_0 T_j=T_j^{\mathsf T}G_0\), exact inverses and commutation for all successful tests. The grid of output indices is traversed by sharing partial products, starting a coordinate with the required positive or negative power and then applying one forward shift per index increment. The rank-zero case uses empty matrices and the zero pairing. No eigenvectors, approximate roots, locations or ground-truth amplitudes are supplied to the algorithm.

## Independent generating formulas

**Ordinary points.** The coordinates \(a=(3+4i)/5,\ b=(5-12i)/13,\ c=(8+15i)/17\) are unit Gaussian rationals. None is a root of unity, since \(z+z^{-1}=2\Re z\) is a nonintegral rational in each case. The one-dimensional signed measure has moments \(a^p-(-a)^p\). At \(f=2\) the first diagonal entry vanishes although the two-column matrix has full rank, requiring a pivot exchange. The three-dimensional test has amplitudes \(2,-3\) on \((a,b,c),(b,c,a)\). The two-dimensional complex signed example uses three sites \((a,b),(a,c),(b,c)\), testing repeated coordinate projections without repeated joint sites.

**A cubic orbit and its derivatives.** Let \(t\) run over the three roots of \(t^3-3t+1=0\). The roots are distinct and real by the signs at the turning points, and the polynomial is irreducible over the rationals by the rational root test. It is irreducible over \(\mathbb Q(i)\) as well, since a reducible cubic would have a root in that quadratic field. Set
\[
      z=\frac{1+it}{1-it}
       =\frac{4+i+2it-2t^2}{4-i}\pmod{t^3-3t+1}.
\]
All three \(z\)'s have modulus one. Their common cubic is
\[
          (1+4i)z^3+3z^2+3z+1-4i=0 .
\]
They form a degree-three orbit over \(\mathbb Q(i)\), as the transformation is invertible. They cannot be roots of unity because their trace \(-3/(1+4i)\) is not a Gaussian integer. The test generator computes \(s_n=\sum z^n\) by reducing powers of the displayed polynomial in \(t\) and using the traces of \(1,t,t^2\), which are \(3,0,6\). For \(n<0\) it conjugates \(s_{-n}\). It independently verifies the transformed cubic recurrence on 51 shifts.

The moments \((2-i)s_{p+q}\) have rank three. Multiplication by \(1+p+2q\) gives a first-order derivative functional at each diagonal point \((z,z)\), yielding rank six. Indeed the restrictions of \(1,X,X^2\) distinguish the three diagonal points, and the three tests \((X-Y)X^a Y^b\) for \((a,b)=(0,0),(1,0),(1,1)\) vanish there with independent derivatives in the direction represented by \(p+2q\). These six tests fit the inner box at \(f=3\).

**Mixed nilpotence.** The three-dimensional confluent example has moments
\[
    a^p b^q c^s\big(1+2u-3v+5uv\big),
        \qquad u=p+s,\quad v=q+s .
\]
After removing the geometric factors the translates span \(1,u,v,uv\). In the extracted representation put \(A=T_1/a-I,\ B=T_2/b-I,\ C=T_3/c-I\). The first two shifts produce separate forward differences in \(u,v\). The third translates both variables together. This predicts \(A^2=B^2=0\), \(C^2=2AB\ne0\), and every ordered triple product zero. All these identities, including all 27 triple products, are checked in the computed matrices. The derivative examples test the algebra of a possible confluent candidate. They are not asserted to be ordinary atomic truths under a low site-count promise.

**A nearby ordinary cluster.** For \(w=(10^{12}+i)/(10^{12}-i)\), put \(\phi(n)=(w^n-1)/(w-1)\). Replacing \(u,v\) in the preceding formula at \(s=0\) by \(\phi(p),\phi(q)\) gives four ordinary sites \((a,b),(aw,b),(a,bw),(aw,bw)\). Their amplitudes include terms of order \(|w-1|^{-2}\). Despite cancellation the generated low and extrapolated coefficients agree exactly with the shift output. The program also checks the limiting \(s=0\) jet as a separate input and compares the two input boxes directly. Their maximum difference is strictly positive and less than \(10^{-7}\) by exact squared-modulus comparisons. This is a collision test, with no claim that this particular perturbation is below the theoretical tiny-noise cutoff.

**Rank failures and the scope of acceptance.** At \(k=f=2\) impulses at the upper corner, the lower corner and the center fail with the three rank tuples printed in the receipt. A test supported along the lower edge of the second coordinate passes the full, inner and first translated checks but fails the second translated check. Conversely the sequence \(2^p3^q\) passes every rank test at \(f=1\) and extrapolates exactly. It cannot come from a single torus atom because the zeroth moment is one and the next coordinate moment has modulus two. This deliberately retained example distinguishes computing a rational candidate from certifying a torus model.
