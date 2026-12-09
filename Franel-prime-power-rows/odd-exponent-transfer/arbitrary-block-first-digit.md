# The complete first omitted digit for any coprime multiplier

Let \(p\ge5\) be prime, \(q\ge1\), \(P=p^q,\ U=P/p\),
\(a\ge1,\ p\nmid a\), and \(0\le b<a\). Put \(C=B_{p-3}/12\bmod p\).
Divide the child and parent binomials on the aligned block by the
common \(\binom{a-1}{b}\), even when this is not a \(p\)-adic unit.
The resulting entries are rational \(p\)-adic units congruent to
\((-1)^j\bmod p\) at local index \(j\). For such entries \(v_j\),
the normalized odd interpolant is \(\sum_j(-1)^j\langle v_j\rangle^z\),
where angular brackets remove the Teichmüller part. Let \(D_b\) be the
normalized child interpolant minus \(R^z\) times the normalized parent,
where \(R=2^{a(P-U)}\equiv1\bmod p\).

**Theorem.** Coefficientwise in the ring of restricted series,
\[
 P^{-3}D_b(z)\equiv
 Ca\left[a^2+7\left((1-a)/2+b(b+1-a)\right)\right]z
 -\tfrac74 C a^2z^2+\tfrac34 C a^3z^3\pmod p .
\]
Consequently every coprime block at every non-Wolstenholme prime is
sharp *as a series*, even when its linear digit vanishes, since the
cubic coefficient is nonzero. At a Wolstenholme prime the entire
series gains at least one digit for every block and coprime multiplier.
For a positive odd power \(r\) the extra-digit test after the common
normalization is precisely vanishing of the displayed cubic at \(r\bmod p\).
This does not determine the next digit on an exceptional input.

## Move a block to the origin

The signed product for the child binomial is built from \(1-aP/t\).
Removing the factors at multiples of \(P\) divides out its common top
binomial (and leaves the alternating local sign). The factors with
\(t\le bP,\ P\nmid t\) now form a constant principal-unit prefix; do
the same at the parent. The ratio of these two prefixes has logarithm
\[
 L=\sum_{1\le t\le bP,\ p\nmid t}\log(1-aP/t)\in P^3\mathbb Z_p .
\]
Indeed the reciprocal and inverse-square sums in each complete aligned
unit block vanish modulo \(P^2\) and \(P\), respectively, by the
[aligned harmonic lemma](full-cubic-precision.md); higher log terms
have valuation at least \(3q\). Locally the child factors at \(bP+t\)
for \(1\le t<P\) are
\[
 (1-xP/t)/(1-yP/t),\qquad x=a-b,\quad y=-b,\quad A=x-y=a;
\]
the parent has precisely the subproduct at \(p\mid t\). Set
\(c=(1-1/p)\log\langle2\rangle\in\mathbb Z_p\), so \(\log R=APc\).
The next lemma shows that the resulting alternating *local* residual
(child divided by \(R^z\), minus parent) is zero mod \(P^3\).
Multiplying it by any of the removed principal-unit prefactors does
not alter its leading digit. The additional difference from the unequal
prefixes is just \(zL/P^3\bmod p\) after division by \(P^3\), since
\(\exp(zL)-1\equiv zL\bmod pP^3\) and the local signed parent block
reduces to 1. In particular neither normalization changes degrees two
or three in the leading digit.

## Two formal amplitude variables

Treat \(x,y\) as independent formal parameters. For \(0\le k<P\) set
\(\lambda(t)=\log(1-xP/t)-\log(1-yP/t)\) when \(P\nmid t\), and put
\[
 d(k)=\sum_{t\le k,\ p\nmid t}\lambda(t)-APc,\qquad
 w_s(k)=\sum_{t\le k,\ p\mid t,\ p^s\nmid t}\lambda(t) .
\]
All sums start at 1. On an aligned interval \(I\) of width \(p^s\),
let \(\mathcal S_I\) denote alternating sum starting with plus, and set
\(D_s(I)=\mathcal S_I[\exp(zw_s)(\exp(zd)-1)]\).
Then \(D_q([0,P))\) is the desired local residual, by grouping
successive child terms into length-\(p\) intervals for the parent.

Grade by total degree in \(x,y\); all divisibilities below hold for
every coefficient in \(z,x,y\). The following bounds hold on every
aligned \(I\) of width \(p^s,\ 1\le s\le q\):
degree one has valuation \(\ge q+2s\), degree two \(\ge2q+s\),
degree three \(\ge3q\), and *all* higher degrees \(\ge3q+1\).
For the first two, put \(u(k)=-\sum_{t\le k,\ p\nmid t}1/t-c\),
\(B_2(k)=\sum_{t\le k,\ p\nmid t}1/t^2\),
\(h_s(k)=-\sum_{t\le k,\ p\mid t,\ p^s\nmid t}1/t\).
The exact homogeneous pieces are
\[
 zPA\,\mathcal S_Iu,\qquad
 -\tfrac12 zP^2(x^2-y^2)\mathcal S_I B_2
 +z^2P^2A^2 K_s(I),
 \qquad
 K_s(I)=\mathcal S_I(u^2/2+h_su).
\]
The aligned harmonic lemma and the universal \(K_s\)-divisibility in the
[full cubic precision proof](full-cubic-precision.md) give the asserted
bounds. These two expressions are valid without any induction on the
formal parameters.

For the last two bounds, at \(s=1\) every available nonconstant factor
has amplitude \(P\) times a unit denominator. The homogeneous degree
\(\ell\) in the products of \((1-xP/t)^z,(1-yP/t)^{-z}\) and
\(\exp(-zAPc)\) has valuation at least \(\ell q-v_p(\ell!)\):
each factor separately has this bound by its binomial or exponential
series, and products preserve it by multinomial integrality.
For \(\ell=3\) this is \(3q\); for \(\ell\ge4\) it is at least \(3q+1\)
since \(p\ge5\).

Pass from \(s-1\) to \(s\) by splitting \(I\) into \(p\) aligned
subblocks \(J\) and adding their residuals with alternating signs.
Each is multiplied by \(\exp(zW_J)\), where the constant increment
\(W_J=w_s-w_{s-1}\) on \(J\) uses only indices \(v_p(t)=s-1\).
Put \(\delta=q-s+1\). The degree-\(\ell\) coefficient of this
factor has valuation at least \(\ell\delta-v_p(\ell!)\) by the same
binomial argument. Its tails beginning at degrees \(1,2,3\) therefore
have valuations at least \(\delta,2\delta,3\delta\), respectively.
To form degree at least four from degrees one, two or three on
\(J\), the lower bounds are
\[
 q+2(s-1)+3\delta=2q+s-1+2\delta=3q+\delta\ge3q+1,
 \qquad 3q+\delta\ge3q+1.
\]
For degree three the corresponding first two bounds are \(3q\) and
the existing degree-three term already has that precision. There is
no degree-zero residual. This proves all four bounds, in particular
the divisibility and degree-three cutoff at top scale.

## Reflection eliminates the mixed invariant

A degree-\(j\) term in \(z\) contains at least \(j\) powers of \(x,y\)
because each log starts in degree one. In the leading local digit the
quadratic coefficient in \(z\) must therefore have the shape
\[
 A^2 U_q + A(x^2-y^2)V_q ,
\]
and the cubic coefficient the shape \(A^3 W_q\). Indeed the exact
quadratic expression is \(\mathcal S(w_qd+d^2/2)\); all linear log
parts are proportional to \(A\), all quadratic log parts to \(x^2-y^2\).
The cubic expression uses only linear log parts at surviving degrees.
The coefficient bounds make \(U_q,V_q,W_q\) integral modulo \(p\)
(read the pure \(x^2\) or \(x^3\) coefficient in its homogeneous piece).
They depend on \(p,q\) only. The same forms hold after restoring both
prefixes, since that changes only the linear digit.

Reversing the entire row exchanges blocks \(b\) and \(a-1-b\);
the top binomials agree and reversing an odd-length block preserves its
alternating signs. The full normalized residuals therefore coincide
exactly. Apply this at \(a=2\) to \(b=0,1\): \(A=2\) in both, but
\(x+y=2,0\), respectively. The equality of quadratic digits reads
\(8V_q=0\bmod p\), hence \(V_q=0\). The [multiplier-one digit](first-omitted-digit.md)
now gives \(U_q=-7C/4,\ W_q=3C/4\) at every depth. The remaining
linear coefficient is exactly the [arbitrary-block linear digit](arbitrary-block-linear-digit.md).
This proves the theorem.

## Literal powers and reduction of the full row

For a coprime multiplier write \(t_b=2b+1-a\). The same block digit is
\[
 (Ca/4)z\{3a^2(z^2-1)-7az+7+7t_b^2\}.
\]
At a non-Wolstenholme prime it vanishes at \(z=0\), and its other
possible roots are the roots of the quadratic in braces. Its
discriminant divided by \(a^2\) is \(36a^2-84t_b^2-35\); thus the
two candidate residues are \((7\pm\sqrt{36a^2-84t_b^2-35})/(6a)\)
when the square root exists. These candidates can coincide with
one another or with 0. In particular for \(p=7\) the precise residue
set is \(0,1,-1\), independently of \(a,b\) and depth.

For any positive multiplier \(a=p^h A,\ p\nmid A\), let \(Q=q+h\),
write \(A=pm+u\) with \(1\le u<p\), and put
\(F_j(r)=\sum_{k=0}^j\binom jk^r\). For positive odd integer \(r\)
set
\[
 \Delta_{a,q}(r)=F_{ap^q-1}(r)
 -2^{ar(p^q-p^{q-1})}F_{ap^{q-1}-1}(r).
\]
Then, for \(p\ge5\),
\[
 \frac{\Delta_{a,q}(r)}{p^{3Q}}\equiv
 F_m(r)\frac{C u r}{4}
 \sum_{j=0}^{u-1}\binom{u-1}{j}^{r}
 \big[3u^2(r^2-1)-7ur+7+7(2j+1-u)^2\big]\pmod p .
\]
Indeed \(\Delta_{a,q}=\Delta_{A,Q}\). In summing the normalized
coprime block digits for multiplier \(A\), multiply each by the
original factor \(\binom{A-1}{b}^{r}\). For \(b=pv+j\), Lucas's
theorem recovers \(\binom m v^{r}\binom{u-1}{j}^{r}\) modulo \(p\);
all \(j\ge u\) vanish and the bracket depends only on \(j\).
This proves the transfer to the full row; it does not assert
sharpness of the full row when block contributions cancel.

Run the [literal checker](verify-arbitrary-block-first-digit-733.js)
for direct independent binomial row evaluations, including nonunit
top binomials and the full-row Lucas formula.

