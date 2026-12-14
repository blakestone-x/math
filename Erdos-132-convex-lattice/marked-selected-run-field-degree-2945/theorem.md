# Algebraic degree bounds from a genuine marked selected run (2945)

Use the common-displacement setting of [2943][2943], with an actual original selected run of \(k\ge2\) consecutive retained pivots, common displacement \(q\), normalized diameter \(D>1\) and second distance one. Assume that an original **lag-three chord in the extended path** is unit. Put \(x=\ell^2/D^2\), where \(\ell\) is the common chord between actual extreme mates, and \(u=(1-q^2)/D^2\). Put \(d=[\mathbb Q(x):\mathbb Q]\), allowing infinity, and let \(s\) be the rational rank of all original squared distances. For \(j\ge0\), write \(P_j(x)=\{p(x):p\in\mathbb Q[X],\,\deg p\le j\}\).

**Theorem.**
1. The rational span of the actual squared distances of the extended path and its \(k\) selected isolates, normalized by \(D^2\), is exactly \(P_{k+1}(x)+uP_{k-1}(x)\). Its dimension is at least \(\min(d,2k+1)\), and exactly \(2k+2\) if \(d\ge2k+3\).
2. Therefore \(s\le2k\) implies \(d\le s\). If \(d=s\le2k\), the span of **all** original normalized squared distances is exactly the field \(\mathbb Q(x)\). In all cases \(D=(1-x)^{-1}\).
3. In particular a genuinely marked triple (\(k=3\)) of squared rank at most six forces \(x\) to be algebraic of degree at most six; rank at most five improves that bound to five. At either rank, \(d\ge4\) also forces \(u\in\mathbb Q(x)\) by [2943][2943].

These conclusions require the real unit lag-three mark, not merely its allowance, and do not cover separated selections. The degree bounds do not bound polynomial coefficient heights.

## 1. Exact marked span

From the concentric actual length formulas in [2816][2816], or [2943][2943], the three families of normalized squared lengths are
\[
 f_j(x)\ (1\le j\le k+1),\qquad
 u^2f_j(x)\ (1\le j\le k-1),\qquad
 A+u f_j(x)\ (0\le j\le k).
\]
Here \(A=q^2/D^2=(1-u)^2/(4-x)\), \(f_0=0\) and each \(f_j\) for \(j\ge1\) is monic of degree \(j-1\), with \(f_1=1,\ f_2=X,\ f_3=(1-X)^2\). Each listed pair type occurs; repeats among numerical values do not affect the span. The mixed lag one is an actual unit support, so \(A+u=1/D^2=f_3(x)\) by the true lag-three mark. Thus \(D=(1-x)^{-1}\) because \(0<x<1\), and
\[
 u^2=(x-2)u+R(x),\qquad R(X)=(4-X)(1-X)^2-1 .
\]
The quadratic \(U^2+(2-X)U-R(X)\) has discriminant \((4-X)(4-9X+4X^2)\), nonsquare in \(\mathbb Q(X)\) by its simple zero at \(4\). Substitution of any rational function for \(U\) produces a nonzero rational function.

The first family spans \(P_k(x)\), and mixed differences from lag zero span \(uP_{k-1}(x)\). Subtract \(u(x-2)f_{k-1}(x)\) from the actual last isolate term \(u^2 f_{k-1}(x)\). What remains is \(R(x)f_{k-1}(x)\), the value of a polynomial of degree \(k+1\) with nonzero leading coefficient, and gives \(P_{k+1}(x)\) together with \(P_k(x)\). Conversely, each family is contained in the asserted sum by \(A=f_3(x)-u\) and the quadratic equation.

## 2. Rational-function elimination

If \(d=1\), the lower bound is immediate from the positive original diameter label. Otherwise set \(d'=\min(d,2k+1)\), \(a=\lceil d'/2\rceil\), \(b=\lfloor d'/2\rfloor-1\). Then \(a\le k+1,\ b\le k-1\), \(a+b=d'-1\), and both \(a,b<d\). Hence \(P_a(x)\) and \(uP_b(x)\) have dimensions \(a+1,b+1\), using \(u>0\). If their sum has dimension less than \(d'\), the intersection has dimension at least two, since the dimensions sum to \(d'+1\). This is impossible when \(b=0\); take \(b\ge1\).

Take two independent intersection entries \(p_i(x)=u q_i(x)\) with \(\deg p_i\le a,\ \deg q_i\le b\), for \(i=1,2\). They and their denominator values are nonzero. The determinant polynomial \(p_1q_2-p_2q_1\), of degree at most \(a+b=d'-1<d\), vanishes at \(x\), so is identically zero. Thus the ratios agree as rational functions. Reduce the common quotient to coprime \(p/q\). Both pairs \((p_i,q_i)\) are polynomial multiples of the reduced pair; two independent entries cannot both come from constant multipliers. Thus \(\deg p\le a-1\) and \(\deg q\le b-1\). Now
\[
                     p^2+(2-X)pq-R(X)q^2
\]
is nonzero, by the nonsquare discriminant, and vanishes at \(x\). Its degree is at most \(\max(2a-2,a+b-1,2b+1)\le d'-1<d\), a contradiction. Here \(q(x)\ne0\) since its degree is below \(d\). This proves the lower bound including infinite \(d\).

For \(d\ge2k+3\), any nonzero intersection of the full spaces \(P_{k+1}(x),uP_{k-1}(x)\) would give one relation \(p(x)=u q(x)\) with degrees at most \(k+1,k-1\). The same nonzero polynomial has degree at most \(2k+2<d\), impossible. The sum is direct with dimension \(2k+2\).

Finally, when \(s\le2k\) the lower bound forces \(d\le s\). If \(d=s\), the exact span cannot have \(u\notin\mathbb Q(x)\): the two summands would then be independent with combined dimension \(\min(k+2,d)+\min(k,d)>d\) for \(1\le d\le2k\). Thus the local span belongs to \(\mathbb Q(x)\) and already has dimension \(d\). The whole normalized palette has the same dimension, so its span equals the field. This proves the theorem. \(\square\)

The geometry and lengths are credited to [2816][2816]; the exact rank restriction and its marked quadratic build on [2943][2943]. The new step is an exact polynomial rank calculation using actual local labels. No priority claim is made.

[2816]: https://github.com/blakestone-x/math/blob/f886aef30b241aa9cd301d2273f948830b90a5dc/Erdos-132-convex-lattice/concentric-all-pair-seam-normal-form-2816/theorem.md
[2943]: https://github.com/blakestone-x/math/blob/9f6de7c7e636d186a3ebc947c9327d0f46c67f60/Erdos-132-convex-lattice/common-turn-rank-field-obstruction-2943/theorem.md
