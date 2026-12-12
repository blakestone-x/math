# Franel Hankel matrices: rank parity, determinant character and two exceptions

Let $p>3$ be prime, $m=(p-1)/2$, $N=m+1$,
$f_n=\sum_k\binom nk^3$ and $H=(f_{i+j})_{0\le i,j\le m}$.
Write $A_m=\det H$ over the integers ([OEIS A225776](https://oeis.org/A225776)).
Use the two classical-sequence reversals proved in
[batch 1283](../A225776-franel-hankel-full-1283/theorem.md).
Here we combine their actions on the **same** bilinear form.

## Theorem

Over $\mathbb F_p$ let $r$ be the rank of $H$. Write $D$ for the
determinant of the induced nondegenerate form on the quotient by
its radical, taken modulo nonzero squares. This class is independent
of basis, since a basis change multiplies the determinant by a
square. In particular $D$ is **never** zero; it is the square class
of $A_m$ only in the nonsingular case.

For $p\not\equiv 1\pmod{24}$ the rank is even, with these refinements:

| $p\bmod 24$ | Further restriction | $D$ |
|---|---|---|
| 5, 13, 17 | nullity odd | square |
| 7, 19 | nullity even | square |
| 11 | nullity even | class of $(-1)^{r/2}$ |
| 23 | rank divisible by four | square |

Thus Sun's three classes force divisibility. For $p\equiv3\pmod4$,
**if** $p\nmid A_m$, its Legendre symbol is $-1$ in class 11 and
$+1$ in classes 7, 19, 23. Indeed for class 11 the full half-rank
$(p+1)/4$ is odd and $-1$ is nonsquare. When $p\mid A_m$ the
symbol is zero, not a sign prediction. We do not impose a sign in
class 1: $A_{36}\equiv7\pmod{73}$ is nonsquare while
$A_{156}\equiv25\pmod{313}$ is square.

The converse to the prime condition is false: **163** divides
$A_{81}$, even though $163\equiv19\pmod{24}$. Also, the nullity
in the target classes need not be one: at **53** it is three.

## Two substitutions

Identify the space with homogeneous binary forms of degree $m$ in
$X,Y$ with basis $e_i=X^iY^{m-i}$. The symmetric pairing $L$ has
Gram matrix $H$. Define linear maps

    (T F)(X,Y) = F(−8Y,X),
    (U F)(X,Y) = F(−X+8Y,X+Y).

Put $\alpha=(-8)^m$ and $\beta=(-3)^m$ in $\mathbb F_p$, both signs.
The substitution matrices anticommute and their squares are
$-8I$ and $9I$. Homogeneity and $9^m=1$ therefore give

    T²=α I,    U²=I,    TU=(−1)^m UT.

Moreover

    L(Tv,Tw)=L(v,w),      L(Uv,Uw)=β L(v,w).                    (1)

Indeed $T e_i=(-8)^i e_{m-i}$, so the first identity follows from
$f_n=(-8)^n f_{2m-n}$ modulo $p$. In the basis
$e'_i=(X+Y)^iY^{m-i}$, the Gram entries are $b_{i+j}$, with
$b_n=\sum_{k=0}^n\binom nk f_k$ by Vandermonde. Now
$U e'_i=9^i e'_{m-i}$, so the second identity follows from
$b_n=\beta 9^n b_{2m-n}$. These are precisely the two reversals of
1283. As the maps are invertible, (1) preserves the radical and all
relations descend to the quotient $W$, of dimension $r$.

## Restrictions on the quotient

On $W$, any involution $C$ reversing the sign of $L$ has two
totally isotropic eigenspaces: on vectors of one sign the pairing
equals its negative. They sum directly to $W$ since $p$ is odd;
nondegeneracy gives a perfect pairing between them. Thus $r=2d$,
and in dual bases the Gram matrix has identity off-diagonal blocks
and zero diagonal blocks, giving $D=(-1)^d$ modulo squares.

By the supplementary quadratic character laws and reciprocity,
$\alpha=1$ precisely for $p\equiv1,3\pmod8$, and $\beta=1$
precisely for $p\equiv1\pmod3$.

* If $\beta=-1$ (classes 5, 11, 17, 23), take $C=U$. In classes
  5 and 17, $-1$ is a square. This also proves the row for 11.
* In class 13, $\alpha=-1$ and there is an $i\in\mathbb F_p$
  with $i^2=-1$. Take $C=iT$: it squares to the identity and
  reverses the sign of $L$. Again $-1$ is a square.
* In classes 7 and 19, $U$ is an isometric involution, so its two
  eigenspaces are orthogonal and nondegenerate. Since $m$ is odd,
  $T$ interchanges them isometrically. Thus the rank is even and
  the determinant is a square.
* In class 23 we already have the perfect pairing between the
  two $U$-eigenspaces. Here $m$ is odd and $T^2=-I$, so $T$
  exchanges them and $T^{-1}=-T$. Consequently on the plus space
  $K(v,w)=L(v,Tw)$ is nondegenerate and alternating:
  $L(w,Tv)=L(v,T^{-1}w)=-L(v,Tw)$. Its dimension $d$ must be even
  (an odd-sized skew matrix is singular). This gives $4\mid r$
  and $D=(-1)^d=1$ modulo squares.

The nullity statements follow by subtracting from $N=(p+1)/2$.

## Exact exceptions

Here are small certificates using only elimination modulo $p^2$.
Let $B$ be the leading $r$ by $r$ block, and take the Schur
complement of $B$ in $H$. In each example all pivots up through
$r$ are units, the determinant of $B$ reduces to $a$ modulo $p$,
and the Schur complement reduces to $pS$ modulo $p^2$:

    p=53,  N=27, r=24, a=38,   S = [52 47 21]
                                      [47 37  3]
                                      [21  3 12]

    p=163, N=82, r=80, a=95,   S = [54 145]
                                      [145 40]

Thus the rank modulo $p$ is exactly $r$. Computing the Schur
complement over rationals with denominators prime to $p$, its
entries all have a factor $p$ and division by $p$ leaves $S$
modulo $p$. The block determinant formula gives

    A₂₆ / 53³  ≡ 19 (mod 53),      A₈₁ / 163² ≡ 10 (mod 163),

since the normalized residue in each case is $a\det S$.
In particular the valuations are exactly three and two respectively.

Run `python3 verify.py` (standard library) for the certificates and
finite checks from direct binomial cubes, including that 53 and 163
are the first respective exceptions among primes $p>3$. The general
rank and character claims follow from (1), not the finite scan.
