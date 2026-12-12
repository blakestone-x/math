# Exact least periods for the scaled even terms of Kurkov’s modified Entringer diagonal

**Research manuscript · 12 December 2026 · proposed proof for review**

For Mikhail Kurkov’s [OEIS A386381](https://oeis.org/A386381), divide the term at index $2m+2$ by $4^m$. What is the least period of this integer sequence modulo each power of two? We show that the period starts at index zero and equals $2^{\max(2,h)}$ modulo $2^h$ for every $h\ge1$. The proof in Section 5 lifts an exact recurrence, tracking the first change in its coefficients at each doubling.

**Prior work.** Peter Luschny posed the valuation problem in [OEIS A402435](https://oeis.org/A402435). [OEIS revision 18](https://github.com/oeis/oeisdata/blob/main/seq/A402/A402435.seq) credits [Angel Miranda’s proof](https://angelmiranda.dev/papers/luschny-a402435.pdf) dated 28 November 2026. The [Caliko06 exposition](https://github.com/Caliko06/luschny-a402435/blob/main/demostracion.md) contains the same parity elimination, scaled recurrence and 16-residue table used here. See also the [singlelektron exposition](https://github.com/singlelektron/a402435-valuation/blob/main/PROOF.md) for a related normalization. Sections 1–4 give a self-contained derivation of this known foundation. We ask here for the least period at arbitrary precision, which the valuation alone does not determine.

## Statements

Write $a(n)=T(n,n)$ for the diagonal of the following triangle. This is the recursion in the Maple definition of A386381, with $T(0,0)=1$ and, for $n\ge1$,

$$
T(n,0)=0,\qquad T(n,1)=a(n-1),
$$

$$
T(n,k)=T(n,k-1)+(n-2)T(n-1,n-k)\quad(2\le k\le n).
$$

We write $v_2$ for the exponent of two and $s_2$ for the number of ones in a nonnegative integer's binary expansion.

**Theorem 1 (Luschny’s valuation formula, previously proved).** For $n\ge1$,

$$
v_2(a(n))=
\begin{cases}
n-s_2(n) & n\text{ odd},\\
n-2 & n\equiv 0,2,8,10\pmod {16},\\
n-1 & n\equiv 4,12\pmod {16},\\
n+1 & n\equiv 6\pmod {16},\\
n & n\equiv 14\pmod {16}.
\end{cases}
$$

Equivalently, $n+1-v_2(a(n))$ is A402435. The separate value $a(0)=1$ also gives the listed initial term of A402435.

**Corollary.** [A060818](https://oeis.org/A060818) at $n$ divides $2a(n)$ for every $n\ge0$, as Luschny conjectured in A386381 in July 2025. The factor two is necessary exactly at $n=2$ and $n=2^k$ for $k\ge3$.

Indeed, the divisor is $2^{n-s_2(n)}$, the largest power of two in $n!$. For positive even $n$ the only possible shortfall occurs in the $n-2$ row with $s_2(n)=1$. The positive powers of two in this row are precisely those listed. The odd case has equality of valuations.

**Theorem 2 (least periods).** The numbers

$$
u_m=\frac{a(2m+2)}{4^m}\qquad(m\ge0)
$$

are integers. Modulo $2^h$ their least positive period, starting at $m=0$, is $2^{\max(2,h)}$ for every $h\ge1$.

## 1. A differential equation from the triangle

This differential equation appears in [ProveIt report 180](https://github.com/VladimirReshetnikov/ProveIt/blob/3d6e73ab1e4efbbfdb69b6758cade7343f075d01/SetTheory/Cardinals/docs/reports/generating-functions-and-asymptotics/oeis-sequence-asymptotics/a386381-modified-entringer/article.tex) of October 2026. Luschny recorded it in A386381 on 20 November 2026.

All series are formal over $\mathbb Q$. Define

$$
S_N(i)=\frac{T(N+2,i+1)}{N!}\quad(0\le i\le N),\qquad
H(x,y)=\sum_{i,j\ge0}S_{i+j}(i)\frac{x^i y^j}{i! j!}.
$$

The update gives $S_N(i)-S_N(i-1)=S_{N-1}(N-i)$ for $1\le i\le N$. Coefficient comparison gives

$$
(\partial_x-\partial_y)H(x,y)=H(y,x).
$$

Set $Lf=(xf')'$ and $C(x)=\sum_{n\ge0}a(n+1)x^n/(n!)^2$. Then

$$
H(0,x)=C(x),\qquad H(x,0)=LC(x).
$$

For the second equality use $T(N+2,N+1)=T(N+2,N+2)$ since the final update adds zero. Now $F(z)=H(z,t-z)$ satisfies $F''=-F$, $F(0)=C(t)$ and $F'(0)=LC(t)$. Substituting $z=t$ into its sine and cosine expansion gives

$$
LC(t)=\cos t\,C(t)+\sin t\,LC(t),\qquad
LC=(\sec x+\tan x)C.
$$

This step takes place in bivariate formal series, so evaluating on the diagonal is valid by total degree.

## 2. An equation involving only the even-indexed sequence values

Write $C=A+B$ with $A$ even and $B$ odd, and put $D=LB$. Splitting the differential equation by parity and using $\sec^2 x-\tan^2 x=1$ yields

$$
A=\cos x\,D-\sin x\,B,\qquad LA=\sin x\,D+\cos x\,B.
$$

Apply $L$ to the first identity and compare with the second. The product rule $L(fg)=fLg+gLf+2xf'g'$ gives

$$
LD=xD+2xB'+2B+\tan x\,(2xD'+3D-xB). \tag{1}
$$

Let $b_m=a(2m+2)=4^m u_m$. Then

$$
B=\sum_{m\ge0}b_m\frac{x^{2m+1}}{((2m+1)!)^2},\qquad
D=\sum_{m\ge0}b_m\frac{x^{2m}}{((2m)!)^2}.
$$

Write $\tan x=\sum_{j\ge1}t_j x^{2j-1}$. All $t_j$ belong to $\mathbb Z_{(2)}$, the rationals with odd denominator. Indeed $t_1=1$ and

$$
(2j-1)t_j=\sum_{i=1}^{j-1} t_i t_{j-i}\quad(j\ge2)
$$

by the derivative of the tangent. In particular $t_2=1/3$, $t_3=2/15$ and $t_4=17/315$.

For $m\ge1$, the coefficient of $x^{2m-1}$ in (1), multiplied by $((2m-1)!)^2/4^m$, gives

$$
u_0=1,\qquad u_m=\sum_{j=1}^m q_j(m)u_{m-j}. \tag{2}
$$

The coefficients are

$$
q_1(m)=m\big((2m-1)^2+1\big).
$$

For $j\ge2$ put $r=m-j$ and define

$$
R_j(m)=\prod_{i=1}^{j-1}(m-i)(2m-2i+1),\qquad
P_j(m)=(2r+1)^2(4r+3)t_j-t_{j-1},
$$

$$
q_j(m)=\frac{R_j(m)^2}{4}P_j(m). \tag{3}
$$

To check the first lag, the terms $xD$, $2xB'+2B$ and the linear term of $\tan x$ multiplying $2xD'+3D$ contribute $(2m-1)^2$, $4m$ and $(4m-1)(2m-1)^2$ respectively before division by four. For $j\ge2$, the two tangent contributions give the bracket $P_j$ after extracting the common factor

$$
4^{-j}\left(\frac{(2m-1)!}{(2r+1)!}\right)^2=R_j(m)^2/4.
$$

## 3. The four surviving lags modulo 16

For $j=2$ equation (3) simplifies to

$$
q_2(m)=R_2(m)^2\,r(4r^2+7r+4)/3.
$$

For $j\ge3$ the factor $R_j(m)$ is even because it contains $j-1$ consecutive integers. Thus all $q_j(m)$ belong to $\mathbb Z_{(2)}$. By (2) all $u_m$ lie in the same ring. Since each $u_m$ is an integer divided by a power of two, it is an integer.

If $j\ge5$, four consecutive integers in $R_j(m)$ supply at least three factors of two. Consequently $q_j(m)\equiv0\pmod {16}$. The first four coefficients have period 16 modulo 16. This follows immediately for $q_1,q_2$, polynomials over $\mathbb Z_{(2)}$. For $j=3,4$, $R_j(m)/2$ changes by a multiple of eight on replacing $m$ by $m+16$, so its square changes by a multiple of sixteen. The remaining factor $P_j$ is a polynomial over $\mathbb Z_{(2)}$.

The table records the four coefficients and a cyclic solution $U$ of (2) modulo 16. All columns are indexed by $i=m\bmod 16$. The last column can be checked by taking the dot product of the four coefficients with $(U_{i-1},U_{i-2},U_{i-3},U_{i-4})$, subscripts read modulo 16.

| $i$ | $q_1$ | $q_2$ | $q_3$ | $q_4$ | $U_i$ |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 12 | 15 | 3 | 1 |
| 1 | 2 | 0 | 0 | 0 | 2 |
| 2 | 4 | 0 | 0 | 0 | 8 |
| 3 | 14 | 4 | 15 | 0 | 7 |
| 4 | 8 | 12 | 7 | 3 | 9 |
| 5 | 10 | 0 | 12 | 0 | 10 |
| 6 | 12 | 0 | 12 | 12 | 12 |
| 7 | 6 | 4 | 15 | 0 | 7 |
| 8 | 0 | 12 | 7 | 11 | 9 |
| 9 | 2 | 0 | 0 | 0 | 2 |
| 10 | 4 | 0 | 0 | 0 | 8 |
| 11 | 14 | 4 | 7 | 0 | 7 |
| 12 | 8 | 12 | 15 | 11 | 9 |
| 13 | 10 | 0 | 12 | 0 | 10 |
| 14 | 12 | 0 | 12 | 12 | 12 |
| 15 | 6 | 4 | 7 | 0 | 15 |

For example at $i=3$ the dot product is $14\cdot8+4\cdot2+15\cdot1=135\equiv7$. For $1\le m<j$ the extended coefficient in (3) vanishes because $m-i=0$ occurs in the product. Hence $u_0=U_0$ and induction prove $u_m\equiv U_{m\bmod16}\pmod {16}$ for every $m\ge0$.

No entry of $U$ is zero modulo 16. Reading off its exact valuations gives

$$
v_2(u_m)=(0,1,3,0,0,1,2,0)_{m\bmod8}.
$$

Adding $2m$ gives Theorem 1 for $n=2m+2$.

## 4. Odd indices

For $N=2m$, the identity $A=\cos x\,D-\sin x\,B$ gives

$$
\frac{a(N+1)}{N!}
=\sum_{r=0}^m(-1)^{m-r}\binom{N}{2r}\frac{4^r u_r}{(2r)!}
-\sum_{r=0}^{m-1}(-1)^{m-r-1}\binom{N}{2r+1}\frac{4^r u_r}{(2r+1)!}.
$$

Both $4^r/(2r)!$ and $4^r/(2r+1)!$ have valuation $s_2(r)$ by the factorial valuation formula. Thus every term with $r\ge1$ vanishes modulo two in $\mathbb Z_{(2)}$. For $r=0$ the first sum gives $(-1)^m$ and the second, if present, contains the even factor $N$. The quotient is therefore odd in $\mathbb Z_{(2)}$, proving

$$
v_2(a(N+1))=v_2(N!)=N-s_2(N)=N+1-s_2(N+1).
$$

This completes Theorem 1.

## 5. Lifting the period to all powers of two

The table already gives Theorem 2 for $h=1,2,3$. Modulo two and four, the period is four and indices zero and two differ. Modulo eight the period is eight and indices two and six differ. Here and below a sequence of period $2^k$ has least period dividing $2^k$, since the difference of any two distinct positive periods is again a period.

Let $M=2^h$ with $h\ge3$. We first prove the coefficient identity

$$
q_j(m+M)\equiv(1+M)q_j(m)\pmod {2M}. \tag{4}
$$

The polynomials $q_1,q_2$ have even derivatives and even values at every integer. For $q_2$, its polynomial reduction modulo two is $(m-1)^2(m-2)^2$. This proves (4) at the first two lags by expansion.

For $j\ge3$ abbreviate $R=R_j$, $P=P_j$. The derivative $P'$ has even coefficients. Expanding the polynomials at $m$ gives

$$
q_j(m+M)-q_j(m)\equiv
M\left(\frac{R(m)}{2}R'(m)P(m)+\frac{R(m)^2}{4}P'(m)\right)
\pmod {2M},
$$

because $M^2/4$ is divisible by $2M$. If $R(m)/2$ is odd, exactly one linear factor of $R(m)$ is even. That factor has slope one, so $R'(m)$ is odd. If $R(m)/2$ is even, both $R(m)R'(m)/2$ and $R(m)^2/4$ vanish modulo two. In either case the parenthesis is congruent to $q_j(m)$ modulo two. This proves (4).

Assume $u_M\equiv1\pmod M$, which holds for $M=8$ by the table. Define $w_0=0$ and for $r\ge1$ set

$$
w_r\equiv u_r+\sum_{j=1}^r q_j(r)w_{r-j}\pmod2.
$$

We claim

$$
u_{M+r}\equiv u_M u_r+M w_r\pmod {2M}\quad(r\ge0). \tag{5}
$$

At $r=0$ this is immediate. At $r\ge1$ every term with $j>r$ in (2) at index $M+r$ has $M$ as a factor of $R_j(M+r)$, so the coefficient vanishes modulo $2M$. Apply (4) and the induction hypothesis to the other terms. Since $u_M$ is odd, the resulting expression is

$$
u_M u_r + M\left(u_r+\sum_{j=1}^r q_j(r)w_{r-j}\right)\pmod{2M},
$$

as required.

Modulo two the table gives $w_{4k+1}=w_{4k+2}=0$ and $w_{4k+3}=1+w_{4k}$ for $k\ge0$. Also $w_{4k}=1+w_{4k-3}+w_{4k-4}=1+w_{4k-4}$ for $k\ge1$. Thus $w_{4k}\equiv k\pmod2$, so $w_M=0$ and $w_3=1$.

By (5), $u_{2M}\equiv u_M^2\equiv1\pmod {2M}$. This proves the induction hypothesis at every power of two from eight onward. Reducing (5) modulo $M$ now shows that $M$ is a period modulo $M$. Finally $M$ cannot be a period modulo $2M$. Such a period would force $u_M\equiv1\pmod{2M}$, while (5) with $r=3$ would give $u_{M+3}\equiv u_3+M\pmod{2M}$. Since every proper divisor of $2M$ divides $M$, the least period modulo $2M$ is exactly $2M$. This proves Theorem 2.

## Sources and scope

- [A402435, revision 18](https://github.com/oeis/oeisdata/blob/main/seq/A402/A402435.seq) records Luschny’s conjecture, the piecewise definition and the previous proof credit.
- [A386381, revision 41](https://github.com/oeis/oeisdata/blob/main/seq/A386/A386381.seq) provides Kurkov’s diagonal and the earlier divisibility question. [A060818](https://oeis.org/A060818) identifies the power of two in a factorial.
- The [Left to Solve statement for A386381](https://lefttosolve.com/p/oeis-a386381) and the [TrureTuring divisibility proof](https://www.trureturing.org/research/oeis-a386381-divisor-propagation/) address the different assertion that divisibility propagates under certain shifts of the original sequence. The proof above is self-contained.

This is a proposed mathematical proof. The finite checks can be repeated with [verify.py](verify.py) using standard Python 3. They help detect transcription errors. The arguments for all indices and all powers of two are the inductions above. No claim of peer review, formal verification or priority is made.


The companion [independent check](independent_check.py) reconstructs the triangle and verifies the coefficient identities without the combined lag formula.
