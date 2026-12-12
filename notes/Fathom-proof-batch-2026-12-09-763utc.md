# Batch 763: the integral Dakota Hankel obstruction as a single 3-adic root

The positive ternary word under study is \(2+d_s\), where \(d_s\) is Lunnon's Dakota word on \(\{-1,0,1\}\) (the encoding in [batch 756](https://github.com/blakestone-x/math/blob/9edb84f693e928df86857dbd372fc65d2013835d/notes/Fathom-proof-batch-2026-12-09-756utc.md)). This note reduces every cell not certified modulo 3 to one explicit 3-adic root. It does **not** prove that the roots avoid 2 at all orders.

For a start \(s\) and order \(n\ge1\) write \(P(x)=\det(x+d_{s+i+j})_{0\le i,j<n}\). We use the known finite-field statement from [Cavalcante's version 2 certificate](https://zenodo.org/records/22253667): the Dakota pencil is nonzero at the stated offset in \(\mathbb F_9\) at every shift and order. In particular \(P(x)\bmod3\) is not the zero polynomial. This is a statement about the finite-field word; the resulting all-order nonvanishing at irrational real offsets in that work does not imply anything at the fixed integer offset 2.

## Exact reduction

Apply the unimodular change of basis \(e_0,e_1-e_0,\ldots,e_{n-1}-e_{n-2}\) to both rows and columns. Only the upper-left entry retains \(x\), and the resulting matrix is
\[
 \begin{pmatrix}x+d_s & u^{\mathsf T}\\ u&D\end{pmatrix},\qquad
 u_i=d_{s+i}-d_{s+i-1},\quad D_{ij}=d_{s+i+j}-2d_{s+i+j-1}+d_{s+i+j-2}
 \quad(1\le i,j<n).
\]
In particular \(P(x)=(x+d_s)\det D-u^{\mathsf T}\operatorname{adj}(D)u\). For \(n=1\) the empty block has determinant 1 and the quadratic term is zero.

- If \(D\) is singular modulo 3, the reduced pencil is a nonzero constant, so \(v_3(P(x))=0\) for all \(x\in\mathbb Z_3\).
- Otherwise \(D\) is invertible over \(\mathbb Z_3\), and the exact identity \(P(x)=\det(D)(x-x_*)\), for \(x_*=u^{\mathsf T}D^{-1}u-d_s\), gives \(v_3(P(x))=v_3(x-x_*)\) for every integral 3-adic offset. In particular each modulus can be tested by solving just the unit-block system, no large determinants or singular pivots needed.

Equivalently, in the modulo-3 exceptional cells at \(x=2\), the kernel has dimension one, and its vector has nonzero coordinate sum. In the transformed basis the kernel vector has nonzero first coordinate, since \(D\) is invertible. The sum of the original coordinates is exactly that first coordinate. If \(w\) is any integer lift of a nonzero vector in the modulo-3 kernel, the condition \(9\mid P(2)\) is equivalent to \(w^{\mathsf T}H(2)w\equiv0\bmod9\). For this last statement, adjoin \(w\) to the columns \(e_i-e_{i-1}\) and apply congruence. The basis has determinant a 3-adic unit, the lower block is \(D\), and the entries coupling \(w\) to that block are divisible by 3, so the Schur correction is divisible by 9.

## Exact diagnostics

The [replay](../verify/dakota-schur-763.js) compares ordinary exact Bareiss determinants with modular Schur solves on all 24,832 cells in the eight canonical two-block factor buffers through order 32. These buffers include every required factor at **every** shift by the pair-closure argument of batch 756; cells may repeat. Of 6,330 modulo-3 exceptions, exactly 1,696 survive modulo 9: the mod-9 screen certifies the other 4,634. A different sample, the first 512 shifts and orders 1–32, gives the same arithmetic checks and two obstructions to naive fixed-modulus approaches:

- Start 14, order 16 gives \(-108899478=-3^8\cdot16598\), even though the integer determinant is nonzero. Precision \(3^j\) for \(j\le8\) cannot by itself certify all cells.
- Start 6, order 19 gives \(-1090640040\), divisible by each of \(2,3,5,7\). Testing this set of small primes cannot by itself certify all cells.

The [recorded output](../verify/dakota-schur-763.out) contains both exact counts and valuation histograms. The all-order integral question still requires excluding the exact equality \(x_*=2\) wherever \(D\) is a unit.
