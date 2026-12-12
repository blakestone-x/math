# All ordinary 5-adic single-anchor branches: defect roots and row-root motion

Here \(p=5,\ 1\le a<5\), and \(e=0,2\) is the even exponent class. Use \(r=e+4t\), viewed as a coordinate in \(\mathbb Z_5\), and define the corrected ordinary branches and normalized increments by
\[
 L_q(r)=\frac{1-a5^q r}{5^q}F_{a5^q-1}(r),\qquad
 A_q(r)=\frac{L_q(r)-L_{q-1}(r)}{5^{3q}}\quad(q\ge1).
\]
The ordinary \(F_n(r)=\sum_k\binom nk^r\) at nonnegative integer exponents in the branch is analytically interpolated by \(\psi_e(b;r)=\omega(b)^e\exp_5(r\log_5\langle b\rangle)\). We use signed bases inside the transfer, which do not affect the even class. All reductions of functions are coefficientwise in \(\mathbb Z_5\langle r\rangle\), and \(v_5(0)=+\infty\). A statement about zeros of \(A_q\) is **not** a statement about zeros of the individual ordinary branch \(L_q\).

**Complete root and valuation classification.** Each entry below lists the \(\mathbb Z_5\)-zeros of \(A_q\) by residue modulo 5, with multiplicities interpreted as separate simple zeros when a residue is repeated. Put \(A=A_{5,a,e,q}\) in the table if the prime and branch need to be explicit.

| \(a,e\) | \(q=1\) roots (residues) | \(q\ge2\) roots (residues) |
|---|---|---|
| \(1,0\) or \(1,2\) | \(0,-1,1\) | \(0,-1,1,-1\) |
| \(2,0\) or \(2,2\) | \(0\) | \(0\) |
| \(3,0\) | \(0\) | \(0\) |
| \(3,2\) | \(0,0,2\) | \(0,2\) |
| \(4,0\) | \(0,-1,1\) | \(0,-1\) |
| \(4,2\) | \(0,2\) | \(0,2\) |

In every row, 0 is an exact root. For \(a=1\), the \(\pm1\) roots are exact and the additional root at \(q\ge2\) has residue \(9\bmod25\), by the [signed separation theorem](https://github.com/blakestone-x/math/blob/09bcc40f246a9fc0886f3dc3952a7b1c94540a4b/Franel-prime-power-rows/five-defect-separation.md). At \(a=3,e=2,q=1\) the second root in the 0-disc is \(500\bmod625\), so its distance from 0 has order 3. The root in residue 2 is \(12\bmod25\) at \(q=1\), \(17\bmod25\) at \(q\ge2\). At \(a=4,e=0\), the bottom negative and positive roots are \(14,21\bmod25\); the higher negative root is \(9\bmod25\). At \(a=4,e=2\) the root in residue 2 is \(17\bmod25\) at every level.

If \({\cal Z}\) is the listed set of actual \(A_q\)-roots, then for all \(r\in\mathbb Z_5\),
\[
 v_5(L_q(r)-L_{q-1}(r))
 =3q+\sum_{\zeta\in{\cal Z}}v_5(r-\zeta)
      +{\bf 1}_{\{a=4,\ e=0,\ q\ge2,\ r\equiv1\bmod5\}} . \tag{1}
\]
In particular the higher-step \(a=4,e=0\) double **residue** \(1\) contains no actual root, although every value there gains exactly one digit.

**Actual ordinary row roots.** Except \(a=4,e=2\), \(L_q\) itself has one simple zero \(\rho_q\equiv1/a\bmod5\); in \(a=4,e=2\), \(L_q/5\) has two simple zeros, 0 and \(\rho_q\equiv1/a\bmod5\). These assertions hold for all \(q\ge0\). For integer positive exponents in the branch, the individual ordinary Franel valuation is
\[
 v_5(F_{a5^q-1}(r))=
 \begin{cases}
 q+v_5(r-\rho_q), &(a,e)\ne(4,2),\\
 q+1+v_5(r)+v_5(r-\rho_q), &(a,e)=(4,2)
 \end{cases}\qquad(q\ge1). \tag{2}
\]
The root at \(a=1\) is exactly 1 at every level. For all other rows, the displacement \(\rho_{q+1}-\rho_q\) and the limiting displacement \(\rho_\infty-\rho_q\) have the same order and first unit digit shown below. Each cell gives (order, first digit modulo 5); \(\rho_0=1/a\).

| \(a,e\) | \(q=0\) | every \(q\ge1\) |
|---|---|---|
| \(2,0\) or \(2,2\) | \((3,4)\) | \((3q+3,4)\) |
| \(3,0\) | \((3,1)\) | \((3q+3,1)\) |
| \(3,2\) | \((4,2)\) | \((3q+5,1)\) |
| \(4,0\) | \((4,1)\) | \((3q+4,4)\) |
| \(4,2\) | \((2,3)\) | \((3q+2,3)\) |

## 1. All reductions, and the two new singular discs

Use the [coefficientwise cubic digit theorem](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-defect-digit.md). For \(c_2=-r(r-1)(r+1)/12\), \(S=\sum_{j=0}^{a-1}(\binom{a-1}j)^e\), \(M=\sum_j(j-(a-1)/2)^2(\binom{a-1}j)^e\) in \(\mathbb F_5\), the reduction of the \(L\)-normalized defect is
\[
 \overline{A_q}=4a\left[\frac r2(3-ar)M+
    \left(\frac r8(1-a^2)(1-ar)+c_2 a^2(1-3ar/2)\right)S\right]
       +{\bf1}_{q=1}\,a^5 S(r^5-r). \tag{3}
\]
The scalar \(4\) equals \(H_2(5)/5\bmod5\), and the extra factor \(a\) and the power \(a^5\) in the bottom term are from \(L=aD\). The even classes \(e=0,2\) give identical functions at \(a=1\) and \(a=2\), because every Teichmüller weight of their signed row is a character value of \(1\) or \(-1\), trivial at both even exponents.

Inserting the four short anchors into (3) gives the full polynomial table:
\[
\begin{array}{c|l|l}
(a,e)&\overline{A_1}&\overline{A_{q\ge2}}\\\hline
(1,0),(1,2)&r(r-1)(r+1)(r^2+3r+4)&3r(r-1)(r+1)^2\\
(2,0),(2,2)&4r(r^4+4r^3+2r^2+3r+2)&r(r^3+3r^2+2r+2)\\
(3,0)&4r(r^4+r^3+2r^2+2r+2)&4r(r^3+2r^2+2r+3)\\
(3,2)&3r^2(r-2)(r^2+3r+3)&3r(r-2)(r^2+4r+2)\\
(4,0)&r(r-1)(r+1)(r^2+2r+4)&2r(r+1)(r-1)^2\\
(4,2)&2r(r-2)&2r(r-2)
\end{array}
\]
Each remaining displayed quadratic, cubic, or quartic has no root in \(\mathbb F_5\), by evaluation at the five residues. Every simple residue therefore lifts uniquely. Also \(L_q(0)=S_a(0)\) for every level by Lucas (principal exponentials are 1 and each short character weight occurs \(5^q\) times). Thus \(A_q(0)=0\) exactly. The \(a=1\) repeated residue is handled by the signed theorem cited above.

At \(a=3,e=2,q=1\), divide out the exact root 0 in the restricted ring and write \(Q(r)=A_1(r)/r\). The reduction satisfies \(Q'(0)=2\bmod5\), so it has a unique simple zero in \(r\equiv0\bmod5\). The finite arithmetic identity
\[
 A_1(625)\equiv 156250=625\cdot250\pmod{5^8}
\]
certifies \(Q(0)=A'_1(0)\equiv250\bmod625\), since \(Q\) is an integral restricted series. Hence its zero has order 3 and is \(500\bmod625\) by a linear Taylor expansion (higher terms are divisible by \(5^6\)). This shows it is distinct from the fixed zero and establishes the two simple roots in that disc.

At \(a=4,e=0\) and \(q\ge2\), \(A_q(1)\equiv15\bmod25\). For \(q=2,3\) use the two exact finite row evaluations, and for \(q\ge4\) use the [normalized-limit theorem](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md) at precision \(5^2\). The small length-\(20\) expression \(V_2(1)\equiv10\bmod25\) and \(\eta_5^*\equiv19\bmod25\) give \(4^4\eta_5^* V_2(1)\equiv15\bmod25\). Since \(A_q'(1)\equiv0\bmod5\), the value modulo 25 is constant on \(1+5\mathbb Z_5\). Thus precisely one extra power of 5 occurs everywhere on that disc, with no zeros.

At all other nonzero simple residues the modulo-25 lifts follow by one Taylor digit. The relevant evaluations are:
\[
\begin{array}{c|r|r|r}
(a,e),z&A_1(z)\bmod25&A_{q\ge2}(z)\bmod25&
                  (A_1'(z),A_{q\ge2}'(z))\bmod5\\\hline
(3,2),2&15&15&(1,4)\\
(4,2),2&15&15&(4,4)\\
(4,0),-1&10&5&(1,2)\\
(4,0),1&20&15&(4,0)
\end{array}
\]
As above, higher values use the length-\(a5\) expression \(V_2\) and finite rows at \(q=2,3\). Outside the one nonsplit double disc, dividing \(A_q\) by its actual simple linear factors leaves a function whose reduction is nowhere zero on the remaining discs. In the split double discs, division by both distinct roots removes the whole double residual factor. This gives (1).

## 2. Actual row-root motion

For every \((a,e)\ne(4,2)\), the anchor sum in (3) is a unit, and \(L_q\bmod5=(1-ar)S\) by cubic transfer. This gives a unique simple row root, and for \(a=1\) it is exactly 1 by the signed binomial identity. For \(a=4,e=2\), use the [Bernoulli anchor formula](https://github.com/blakestone-x/math/blob/4b559540d3ab39c286a81c670f90f2ac847af621/Franel-prime-power-rows/bernoulli-and-double-residues.md): \(B_2=1/6\) gives \(L_q/5\bmod5=2r(1+r)\). Its zero at 0 is exact (the short Teichmüller sum is zero), and the other root is simple. The correction \(1-a5^q r\) in \(L_q\) is a unit at positive levels. Dividing each series by its simple root factors gives (2).

At \(r_0=1/a\), \(L_0\) vanishes exactly. For the unnormalized simple branches, cubic transfer gives \(\rho_q\equiv r_0\bmod125\). Thus evaluation of \(A_{q+1}\) at \(\rho_q\) may be replaced by evaluation at \(r_0\) to the one, two or three digits needed below; in the \(L_q/5\) branch only one digit is needed. The exact data are
\[
\begin{array}{c|c|c|c|c}
 (a,e) & \text{modulus} & A_1(r_0)&A_{q\ge2}(r_0)&
        (L_q/5^b)'(\rho_q)\bmod5\\\hline
 (2,0),(2,2)&5&1&1&1\\
 (3,0)&5&4&4&1\\
 (3,2)&125&5\pmod{25}&75&2\\
 (4,0)&25&5&20&4\\
 (4,2)&5&1&1&3
\end{array}
\]
Here \(b=1\) for \((4,2)\) and \(b=0\) otherwise. The first and fourth columns use (3) where only one digit is needed. For \((3,2)\) at precision \(5^3\), the length-\(75\) expression \(V_3(r_0)\) and the harmonic factor give \(A_q(r_0)\equiv75\bmod125\) for \(q\ge6\); the rows \(q=2,3,4,5\) give the same value directly. For \((4,0)\) at precision \(5^2\), use the length-\(20\) expression \(V_2(r_0)\) for \(q\ge4\), and the two finite rows \(q=2,3\).

Since \(L_q(\rho_q)=0\), the order and digit of \((L_{q+1}/5^b)(\rho_q)=5^{3(q+1)-b} A_{q+1}(\rho_q)\) follow from the table. The divided difference from \(\rho_q\) to the simple zero of \(L_{q+1}/5^b\) in the same disc is a unit with the listed derivative residue. Negating and dividing by this residue gives exactly the orders and digits in the statement. Subsequent displacement orders strictly increase, so the limiting displacement has the same order and digit as the first step of its tail.

As an additional compatibility consequence, every persistent simple increment-root disc in these cases has a limiting root, with agreement modulo \(5^h\) for \(q\ge2h\). This follows from the coefficientwise normalized-limit theorem and simple-root Hensel. At \(a=1\) apply it after dividing by the fixed factors; the disappearing bottom root of \(a=3,e=2\) and the disappearing positive \(a=4,e=0\) root are not persistent discs.

Run `python3 -B verify_five_ordinary_branches.py` for the factored polynomials, the finite values, and direct checks of small-level row-root displacement. No calculation above extrapolates a finite run without the stated analytic transfer, and the proof does not infer that any nonfixed increment root is rational or transcendental.
