# A sharp first failure in a repeated-factor Eulerian transform family

The [closed-disk result](../eulerian-expansion/README.md) considers an
Eulerian transform whose **factorial-weighted input** has only real
nonpositive roots. Can that input condition alone force real-rootedness
outside the disk too? No: a repeated-factor family already fails in
degree 10, and in this family degree 10 is the first failure.

This is **not** a counterexample for the ordinary or weighted Eulerian
matrix square. The chosen outer coefficients are not the Eulerian
row of [Mao and Wang, §4, Conjecture 4.15](https://arxiv.org/html/2607.01572v1).
The project has a [separate ordinary-square manuscript](../Eulerian-matrix-powers/stability-lift/ordinary-eulerian-square-all-rows.md);
see also [Xie's preprint](https://doi.org/10.5281/zenodo.24630779).
Failure of general real-rootedness preservation by the Eulerian
transformation was known from
[Brändén and Jochemko](https://arxiv.org/abs/2103.00890).
The point here is the stronger factorial-input hypothesis and the
specific family, with no priority claim.

## Family and result

Let $A(k,j)$ count permutations of k letters with $j-1$ descents
and $E_k(x)=\sum_{j=1}^k A(k,j)x^j$. For $n\ge1$, $t>0$ use

    a_k = binom(n−1,k−1) t^(n−k) / k!,         1 ≤ k ≤ n,
    B(z) = Σ k! a_k z^k = z(z+t)^(n−1),
    P(x) = Σ a_k E_k(x),     Q(x) = n! P(x)/x.

Thus B has a simple zero at zero and all other roots equal to $-t$;
it has the required product form $t^{n-1}z(1+z/t)^{n-1}$.
Even the unweighted input $\sum a_k z^k$ has only real nonpositive
zeros: it is $z t^{n-1} L_{n-1}^{(1)}(-z/t)/n$ by the Laguerre
coefficient formula, and the associated Laguerre polynomial has
simple positive roots by orthogonality for the weight $u e^{-u}$
on $(0,\infty)$. This observation is not needed for the certificate.

**Theorem.** For $1\le n\le9$ and every $t>0$, P has one simple
zero at zero and all other zeros simple and negative. For $n=10$,
$t=22$, P has a simple zero at zero, seven simple negative zeros
less than $-1$, and one simple nonreal conjugate pair with modulus
greater than 1.

### Exact obstruction

At $n=10,t=22$, the coefficients of Q in descending order are

    1, 2993, 2609960, 1060705592, 232948979594,
    28907801801594, 1997073082841552, 71491039549396160,
    1129696964562669053, 5332808558907927901.

They are positive, and the constant term exceeds the sum of all
other coefficients. Thus by the triangle inequality Q is nonzero
throughout $|x|\le1$. In the Sturm chain starting with $Q,Q'$ and
replacing successive remainders by their negatives, positive
rescalings allowed, the degrees are $9,8,\ldots,0$. The signs and
variation counts are

    −∞     − + − + − + − − + −      8
    −1     + + + + + + + + − −      1
     0     + + + + + + + + − −      1
    +∞     + + + + + + + − − −      1

Hence Q is squarefree with seven real zeros, all below $-1$.
This calculation is independent of the disk proof.

### Why smaller degrees do not fail in this family

Q is monic of degree $n-1$ for all t and has positive coefficients
for $t\ge0$. At $t=0$ it is the ordinary Eulerian quotient $E_n(x)/x$
and has simple negative zeros. For completeness, these follow by
induction from $H_1=1$ and
$H_{k+1}=(1+kx)H_k+x(1-x)H_k'$ for $H_k=E_k/x$:
at the negative roots of $H_k$ the signs are the opposites of the
derivative signs. Together with the signs at zero and negative
infinity this forces one new root in each complementary interval
on the negative line.

For $3\le n\le9$ compute the discriminant of Q in x as a polynomial
in t. The following is the exact coefficient check; index means power
of t, and the leading coefficient is positive in each case.

    n                           3   4   5   6   7   8   9
    degree                      2   6  12  20  30  42  56
    nonpositive indices         ∅   ∅   ∅   ∅   ∅   ∅  {54}

For $n=9$, after removing the positive content, the coefficients
in degrees $55,54,53$ are respectively

    A = 83318833561600000,
    B = −5564195788892160000,
    C = 389465222115042304000.

Since $B^2<4AC$, these terms together are $t^{53}(At^2+Bt+C)\ge0$
for $t\ge0$. The whole discriminant is consequently strictly positive
in every listed case. Real simple roots of a monic polynomial of fixed
degree cannot become nonreal along a real parameter interval without
a collision. This proves the result; $n=1,2$ are immediate.

Run `python3 verify.py` (SymPy 1.14.0) for both Eulerian row computations,
the rational Sturm chain and the discriminants. No root approximation
is used.
