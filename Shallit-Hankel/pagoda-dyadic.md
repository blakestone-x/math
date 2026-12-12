# Exact next valuations at an infinite family of wrong shifts

Use the [three-symbol Pagoda lift](integer-lifts.md) \(w_n=1+3y_n\), where \(y_n\in\{0,1,2\}\) and \(\Delta^2y_n\equiv P_{n+2-s_0}\pmod3\). The initial values are arbitrary. Let \(h\ge4\) be a power of two. Then
\[
 \boxed{\quad \nu_3\bigl(H_{4h}(w;s_0+9h)\bigr)=4h .\quad}
\]
This order–shift pair is outside the previous sufficient region: \(4h\) does not divide \(9h\). At it the normalized determinant is zero modulo 3 but not modulo 9. The result does not say that all wrong shifts are nonzero; indeed there are [infinitely many actual order-two zeros](pagoda-order-two.md).

There is also a perturbation statement. For any integer word \(z\) of period dividing \(2h\), putting \(w'=w+9z\) leaves the normalized determinant at this pair unchanged modulo 9, hence the same exact valuation holds. Odd-order valuations of the original theorem are preserved by \(9z\) even without periodicity; the fixed even-order result here uses the period assumption.

It suffices to reindex from \(s_0\), so in the proof take \(s_0=0\). At the new index zero the choices of integration constants are still arbitrary.

## The kernel in the wrong-shift block

Put \(s=9h\), \(r=4h\), \(n=r-1\), and \(G(X)=1+X^2+\cdots+X^{h-2}\). Let \(q\) be the coefficient vector of length \(n\) of
\[
 Q(X)=G(X)(1-X^h)(1-X^{2h}).
\]
Its even coefficients form four blocks \(+1,-1,-1,+1\), each of length \(h/2\), and its odd coefficients are zero. Write \(B=H_n^{\rm mat}(\Delta^2 y;s)\), the \(n\times n\) Hankel matrix, and \(v=(\Delta y_{s+i})_{i=0}^{n-1}\).

Modulo 3, \(B\) is the Hankel matrix of \(P\) starting at \(s+2\). With \(T\) denoting the forward shift,
\[
 Q(T)P_\ell=-(1-T^h)^2(1-T^{2h}) R_{\ell-1}.
\]
Indeed \(G(T)(T-T^{-1})=(T^h-1)T^{-1}\). The polynomial on the right has coefficients \((-1,2,0,-2,1)\) at offsets \(0,h,2h,3h,4h\). At any index \(u\) from \(9h+1\) through \(13h-1\) these evaluate to zero modulo 3, because
\[
 R_u+R_{u+h}=R_{u+3h}+R_{u+4h}.
\]
If \(u\) is not divisible by \(h\), the four Rook bits are constant when \(\nu_2(u)<\nu_2(h)-1\), and alternate when \(\nu_2(u)=\nu_2(h)-1\). In both cases the two sums agree. If \(h\) divides \(u\), its quotient is 10, 11 or 12, and the identities are checked by the Rook values at 10 through 16. Therefore \(Bq\equiv0\bmod3\). The even-order Pagoda minor of order \(n-1\) is a unit modulo 3 by [Lunnon's Pagoda theorem](https://doi.org/10.4204/EPTCS.1.13), so \(B\) has rank exactly \(n-1\) modulo 3.

For the vector \(v\), integrate the equation once:
\(\Delta y_j\equiv R_{j+1}+R_{j+2}+c\pmod3\) with constant \(c\). Let \(S(u)=\sum_{i=1}^u R_i\). The four blocks in \(q\) pair consecutive Rook terms without gaps. For a full aligned block,
\[
 S((k+1)h)-S(kh)=h/2-1+(k\bmod2)+R_{k+1}.
\]
The constant counts contributions from valuations at most \(\nu_2(h)-2\); the midpoint gives \(k\bmod2\), and the last term has valuation at least \(\nu_2(h)\). The signed sum over blocks \(k=9,10,11,12\) cancels the constants and parity terms and gives \(R_{10}-R_{11}-R_{12}+R_{13}=-2\). Hence
\[
 q^{\mathsf T}v\equiv1\pmod3.
\]

## The quadratic kernel moment modulo 9

We claim \(q^{\mathsf T}Bq\equiv0\bmod9\). Here the integer representatives \(0,1,2\) matter. Denote reduction to those representatives by \(\langle\cdot\rangle_3\), and, with \(\eta=y_0\), write
\[
 y_j=\langle\eta+cj+2S(j)+R_{j+1}\rangle_3 .
\]
This follows by summing the first-difference formula. Put \(m=h/2\) (only in this subsection). Let \(L_h(u)\) count \(R_i=1\) for \(1\le i\le u\) with \(\nu_2(i)\le\nu_2(h)-2\). For \(0\le u<h\),
\[
 S(kh+u)=k(m-1)+\lfloor k/2\rfloor+S(k)+L_h(u)+[u\ge m](k\bmod2).
\]
This counts valuation classes as in the aligned-block identity. Define \(x_u=\eta+cu+2L_h(u)+\widetilde R_{u+1}\pmod3\), where \(\widetilde R_{u+1}=R_{u+1}\) except that the two exceptions \(u=m-1,h-1\) contribute zero. With \(d=(c+1)h-2\bmod3\), the block entries are
\[
 y_{kh+u}=\langle kd+2\lfloor k/2\rfloor+2S(k)+x_u+e_j(k)\rangle_3 .
\]
Here \(j=0,1,2,3\) corresponds respectively to \(u\in[0,m-2]\), \(u=m-1\), \(u\in[m,h-2]\), and \(u=h-1\), and
\(e_0=0,\ e_1=k\bmod2,\ e_2=2(k\bmod2),\ e_3=2(k\bmod2)+R_{k+1}\).
The exceptions follow from the midpoint and endpoint Rook scaling rules.

Define \(F(X)=(1-X)(1-X^2)\) and \(Z_k(u)=[F(T^h)^2y]_{kh+u}\). The coefficient vector of \(F^2\) is \((1,-2,-1,4,-1,-2,1)\). Substitution of the block-entry formula gives the following affine expressions for \(Z_k(u)/3\bmod3\) (the indicated \(Z_k(u)\) are divisible by 3), where \(x=x_u\).

| \(d\) | \(Z_9/3\), regions \(0,1,2,3\) | \(Z_{10}/3\), regions \(0,1,2\) |
|---:|:---|:---|
| 0 | \(x,\ 2x+2,\ 2,\ 2x\) | \(x,\ 2x,\ 1\) |
| 1 | \(2,\ x,\ 2x+2,\ x+2\) | \(1,\ x+2,\ 2x+1\) |
| 2 | \(2x+2,\ 1,\ x+1,\ 0\) | \(2x+2,\ 2,\ x\) |

These are finite evaluations at \(k=9,10\), \(d=0,1,2\), and \(x=0,1,2\); the [checker](verify_pagoda_wrong_shifts.js) reproduces them directly from Rook bits. The omitted \(Z_{10}(h-1)\) is not used. Since \((T-1)G(T)\) is the alternating sign polynomial on exponents \(0,\ldots,h-1\),
\[
 X:=q^{\mathsf T}Bq = (Q(T)^2\Delta^2y)_s
 =\sum_{u=0}^{h-1}(-1)^u(u+1)Z_9(u)
    +\sum_{u=0}^{h-2}(-1)^u(h-1-u)Z_{10}(u).
\]
In particular \(3\mid X\).

For \(h\ge8\), pair the low positions \(u=0,\ldots,m-2\) with the high positions \(m+u\). A second application of the Rook scaling rules gives
\[
\begin{aligned}
 x_{m+u}&=x_u+(c+1)m-2+2[u\ge m/2]+[u=m/2-1],\\
 x_{m-1}&=\eta-c+(c+1)m-2,\qquad x_{h-1}=\eta-c+d,\\
 \sum_{u=0}^{m-2}(-1)^u x_u&=\eta+(c+1)(m/2-1)\pmod3 .
\end{aligned}
\]
For the first equation the ordinary low bits repeat after the shift \(m\), except at the quarter position \(m/2\), where a zero changes to one; its contribution is counted either in the prefix sum (coefficient 2) or as the next Rook bit (coefficient 1). For the last equation use \(L_h(u)=S(u)\) in the low half, \(\sum(-1)^u u=m/2-1\), \(\sum(-1)^u S(u)=S(m/2-1)=m/4-1\), and \(\sum(-1)^uR_{u+1}=1\). The two alternating identities follow by separating even and odd entries.

In the displayed sum for \(X/3\), after pairing low and high positions the coefficient of \(x_u\), with \((-1)^u\) removed, is respectively \(h,2h,0\) for \(d=0,1,2\), as the affine table shows. Therefore the \(x_u\) contributions reduce to the displayed alternating sum. The remaining summands are \((-1)^u\) times affine functions of \(u\) on intervals with endpoints \(0,m/2-1,m/2,m-2\), plus the two special positions. Modulo 3 each affine alternating sequence has period six and sum zero on a complete period, so these remaining finite sums depend only on \(h,m,m/2\bmod6\) and on \(c,\eta\bmod3\). Powers of two \(h\ge8\) have only the two triples represented by \(h=8,16\). The checker evaluates these two representatives using the affine table for every \(c,\eta\), giving \(X/3=0\bmod3\). For \(h=4\) it checks the same equality directly from the recurrence. This proves the claim for all the dyadic orders.

## Extracting the exact valuation

Apply consecutive row and column differences to the Hankel matrix (in descending index order), then divide each of the last \(r-1\) rows by 3. Its determinant is the normalized integer \(D=3^{1-r}H_r(w;s)\), from the matrix
\[
 \begin{pmatrix}1+3y_s&3v^{\mathsf T}\\v&B\end{pmatrix}.
\]
Modulo 9 the scalar \(1+3y_s\) is a unit, and its lower Schur complement is \(B-3vv^{\mathsf T}\). Change basis in that symmetric block to start with \(q\) (its first coefficient is one), completing with the other coordinate vectors. The complementary block is invertible modulo 3, since the only radical modulo 3 is the span of \(q\). All first row/column off-diagonal entries are multiples of 3. The top-left entry is \(q^{\mathsf T}Bq-3(q^{\mathsf T}v)^2\equiv-3\bmod9\). Off-diagonal determinant terms use at least two multiples of 3, so \(\nu_3(D)=1\). This proves \(\nu_3(H_r)=r\).

For \(w+9z\), the only new term in the Schur complement modulo 9 is \(3H_n^{\rm mat}(\Delta^2z;s)\). If the period divides \(2h\), the factor \(1-T^{2h}\) of \(Q(T)\) annihilates \(\Delta^2z\), so its contribution to the top-left entry vanishes (in fact exactly). The complementary unit determinant is unchanged modulo 3 and the off-diagonal terms behave as before, proving invariance of \(D\bmod9\).
