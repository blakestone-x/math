# Forward solvability of the primitive span-70 recurrence

**13 December 2026 · Addendum to the [recurrence profile](proof.pdf) · AI-assisted proof proposal**

[Certificate](forward.py) · [Recorded output](forward.txt) · [Starting-index variants](variants.md)

Write the primitive shortest recurrence of the manuscript as

$$
\sum_{a=0}^{70} f_a(N)d_{N-a}=0\qquad(N\ge71),
$$

where the $f_a$ have no common polynomial factor. The variable here is $N=n+70$.

**Theorem.** The rational roots of the newest-term coefficient $f_0$ are $0,1,2,3,4,5,6,7$ and $9/2$. The root $2$ has multiplicity two and all others are simple. In particular **every step from $N=71$ onward is forward-solvable** from the preceding seventy terms. This concerns the primitive recurrence. Individual pivot determinants in the manuscript's evaluator can still vanish.

## The coefficient to track

Use $y=D_0(z)$, $\theta=z\,d/dz$, and the operators $U,V_*,C$ and polynomials $H,G,W$ in Sections 4–6. For $P=\sum_j a_j(z)\theta^j$ write

$$
\lambda(P)=\sum_j a_j(0)t^j.
$$

This is the coefficient of the newest term, since positive powers of $z$ select older terms. It satisfies $\lambda(\theta P)=t\lambda(P)$ and $\lambda(b(z)P)=b(0)\lambda(P)$. The first identity follows from $[z^0]\theta b(z)=0$ for polynomials.

Direct integer arithmetic gives $G(0)\ne0$ and $\lambda(U)$ equal to a nonzero constant times

$$
L(t)=(t-2)(2t-9)\prod_{i=0}^7(t-i).
$$

Consequently $G(0)\lambda(V_*)=(t-W(0))\lambda(U)$, since $C=\theta U$.

For $1\le j\le593$, reduce $P_j=\theta^j(z^{70}\theta^{10})$ to the normal form of Section 5 and call the remainder $R_j$. Start with $R_0=z^{70}\theta^{10}$. Retain the order-zero through order-ten coefficients $w_0,\ldots,w_{10}$ of each remainder. The higher orders have degrees below 70, so they stay reduced and cannot affect the bottom eleven under left multiplication by $\theta$. In parallel retain $r_j=\lambda(R_j)$, including **all** orders. In a step from $j-1$ to $j$, perform the two divisions of Section 6,

$$
a=w_{10}\mathbin{//}(V_*)_{11},\qquad
h_i=\theta w_i+w_{i-1}-a(V_*)_i,\qquad
b=h_{10}\mathbin{//}U_{10},
$$

where $w_{-1}=0$. Update $w_i=h_i-bU_i$. Since the full operator step is $R_j=\theta R_{j-1}-aV_*-bU$, the parallel update is

$$
r_0=0,\qquad
r_j=t r_{j-1}-a(0)\lambda(V_*)-b(0)\lambda(U).
$$

In particular $L$ divides every $r_j$.

## One modular calculation

Record from $R_j$ the 592 coefficients of $z^{71},\ldots,z^{662}$ in $w_{10}$. The first 592 records form a nonsingular square matrix. Set $c_{593}=1$ and solve for the other $c_j$ so that the records sum to zero with these weights. Then

$$
P=\sum_{j=1}^{593}c_j(P_j-R_j)
$$

has polynomial output, width at most 70 and order at most 603 by the normal-form argument. It is nonzero because $z^{70}\theta^{603}$ has coefficient one. By the profile theorem and uniqueness at span 70 this gives the primitive recurrence up to a scalar. Since $\lambda(P_j)=0$, its newest-term coefficient is $-\sum_j c_jr_j$.

Take $p=1000000009$. The certificate verifies that the leading coefficients of $G,U_{10},(V_*)_{11}$, of respective degrees 593, 663 and 70, survive modulo $p$. The inverse of $H$ modulo $G$ exists after reduction, so the characteristic-zero inverse is integral at $p$ by invertibility of the multiplication matrix. The first 592 records have nonzero determinant modulo $p$. Hence all divisions, the solution normalized by $c_{593}=1$ and the polynomial $B=\lambda(P)/L$ reduce correctly. The leading coefficient of $L$ is two. The final exact tests are

$$
\deg\overline B=593,\qquad \gcd(\overline B,t^p-t)=1\quad\text{in }\mathbb F_p[t].
$$

A rational root of $B$ written in lowest terms cannot have denominator divisible by $p$, since the leading coefficient of $B$ is a unit at $p$. Reduction would therefore give a root in $\mathbb F_p$, contrary to the gcd test. This proves the theorem.

## Exactly which initial coefficients fail

The polynomial output $Py$ is supported in degrees $8,\ldots,70$. The upper limit is Section 2 of the manuscript. For the lower limit, $Uy$ and $V_*y$ are both divisible by $z^8$ and the two divisions show inductively that each $(P_j-R_j)y$ has this property.

Every one of those 63 coefficients is nonzero. Otherwise the product of $\theta-i$ over just the occupied indices $i$ would turn $P$ into a nonzero operator of width at most 70 and order at most $603+62=665$ with zero output, contradicting the [zero-output threshold](variants.md). Since every polynomial recurrence of this span is a polynomial multiple of the primitive vector, the all-index recurrences are precisely the multiples with factor $t-70$. The zero-output ones are precisely those with factor $\prod_{i=8}^{70}(t-i)$. In particular at $N=70$ the primitive formula fails, and every formula of this span covering that step has all coefficients zero there.

Run **python3 -B forward.py** in this directory with the dependencies of the manuscript and assertions enabled. Compare with [forward.txt](forward.txt). The statement about occupied indices also uses the addendum's degree-666 minimum. No minimality of a seed count across other spans or methods is asserted.
