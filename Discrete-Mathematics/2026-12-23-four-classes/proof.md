# A quotient count and a direct factorization

**LEAN-VERIFIED** · [Statement](README.md) · [Quotient count](lean/Outside.lean) · [Stability inequality](lean/Stability.lean) · [Graph application](lean/Walk.lean)

## Parity

Let $S=T\cup\{0\}$ and write $S=2A\cup(2B+1)$ as in the [statement](README.md). Then $A=-A$ and $B=-1-B$. All odd targets require one summand of each parity. Two even summands give $2(A+A)=2(A-A)$ and two odd summands give $2(B+B+1)=2(B-B)$. Therefore

$$A+B=\mathbb Z_n,\qquad (A-A)\cup(B-B)=\mathbb Z_n,\qquad a+b=D+1.$$

In particular $ab\ge n$. This uses ordinary two-step coverage, so the same jump can occur twice.

## Count outside any subgroup

Fix $r\mid n$, $r\ge2$ and put $H=\ker(\mathbb Z_n\to\mathbb Z_r)$. Let $d=|(A-A)\setminus H|$ and $e=|(B-B)\setminus H|$. Since the two difference sets cover everything,

$$r n\le n+r(d+e).$$

For the next step it suffices that $A=v-A$ for some $v$. Write $a_i$ for its counts in the residue classes modulo $r$. At least $a^2/r$ ordered pairs have difference in $H$, by Cauchy–Schwarz applied to $\sum a_i^2$. Sending $(x,y)$ to $(x,v-y)$ changes a difference into a sum shifted by $-v$. This turns the domain of pairs outside $H$ into a set closed under swapping. At most $a$ pairs are fixed by the swap. Counting unordered pairs gives

$$2rd+a^2\le r(a^2+a).$$

Combining the two counts yields $2(r-1)n\le(r-1)a^2+ra+2re$. Since $r/(r-1)\le2$, this implies $2n\le a^2+2a+4e$. The identity

$$
(2(a+b)+1)^2+12e-18n-12(ab-n)-(a-2b-1)^2
=3(a^2+2a+4e-2n)
$$

gives [`stability`](lean/Stability.lean). All subtractions in this identity are in the integers. For a confined $B$ choose a quotient with $e=0$. Use $ab\ge n$ and $M=2n$ to conclude $9M\le(2D+3)^2$. If it is $A$ that is confined, use the same proof with $A,B$ exchanged.

## Why two prime divisors suffice in the exact mixed case

Suppose $ab=n$. Then $A+B$ gives a direct factorization. The [Sands argument](lean/Sands.lean) checks that $A+uB$ remains a direct factorization for every unit $u$ modulo $n$. Here are the steps for a prime multiplier $\ell\nmid n$, starting with an existing factorization $A+kB$.

In the group algebra over $\mathbb F_\ell$, write $X,Y$ for the sums of the basis elements at $A,kB$ and $J$ for their sum over the whole group. Then $XY=J$ and $JY=bJ$. Therefore $XY^\ell=b^{\ell-1}J=J$. The Frobenius map sends $Y$ to the sum with labels $\ell kB$. The coefficient of every target is one modulo $\ell$, so each has a representation. The exact number of pairs implies uniqueness. Iterate over prime factors of a representative of $u$.

If both $A-A$ and $B-B$ contained units, multiplying one difference by a unit would give the other, contradicting uniqueness. So one factor has no unit difference. If the only prime divisors of $n$ are $p,q$, possibly equal, each pair of elements in this factor agrees modulo $p$ or modulo $q$. If some two differ modulo $p$, they agree modulo $q$, and every third element must agree with at least one of them modulo $q$. Thus the whole factor lies in one residue class. See [TwoFactors.lean](lean/TwoFactors.lean).

This last step stops at two prime divisors. The input to [`stability`](lean/Stability.lean) itself needs no such arithmetic restriction.
