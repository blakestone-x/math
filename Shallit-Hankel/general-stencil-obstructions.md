# The dyadic Rook filter for broader numerical and symbolic recodings

The input is the signed word \(d=7c+3Tc\) in Cora Shallit and Jeffrey Shallit's [eight-letter construction](https://arxiv.org/abs/2612.10148). A recoding \(w_n=f(d_n)\) assigns values to its signed alphabet \((-10,-7,-4,-3,3,4,7,10)\). Set
\[
L_f(X)=f(-7)-f(-4)+(f(3)-f(10))X
 +(f(10)-f(7))X^2+(f(4)-f(-3))X^3.
\]

**Theorem (cyclotomic stencil obstruction).** Suppose \(L_f(X)=\alpha X^v(1+\epsilon X+X^2)\), with \(v\in\{0,1\}\), \(\epsilon\in\{-1,1\}\), and \(\alpha\ne0\). For every power of two \(H\ge4\), the recoded word has a Hankel zero of order \(8H-1\), for example at shift \(18H-3+v\). These zeros hold identically when the assigned values are formal color symbols and satisfy the stencil identity, or numerically for arbitrary real or complex values satisfying it. The same sufficiency works for congruences in any modulus when the stencil identity holds in that residue ring. The polynomial kernel is
\[
Q_H(X)=(1-X^{4H})\frac{1+X^{2H}+X^{4H}}{1+\epsilon X+X^2}.
\]

**Proof.** Use the Rook block model
\[
(d_{8q},\ldots,d_{8q+7})=(7-3e,-3-7e,-7+3r,3+7r,10-3r,4-7r,-7-3e,3-7e),
\quad e=q\bmod2,\ r=R(q+1).
\]
In \((1-T^{4H})w\), the periodic entries cancel because \(4H\) is divisible by 16. In each remaining modulo-8 subsequence, the Rook argument changes by \(H/2\). This preserves its odd part modulo 4 unless the argument is a multiple of \(H/4\). Write an exceptional argument as \((H/4)u\). Then the Rook bit difference is \(R(u+2)-R(u)\) if one takes the difference of the two Rook bits in forward order. Multiplying by the coefficient differences encoded in \(L_f\) gives the net change at the four mutable positions beginning at \(8((H/4)u-1)+2=2Hu-6\); all other positions contribute zero.

Let \(V_H=Q_H/(1-X^{4H})\). The denominator of \(V_H\) is \(\Phi_3\) or \(\Phi_6\), dividing the numerator because raising the corresponding root to \(2H\) gives a nontrivial cube root. The integer coefficient array of \(V_H\) convolved against each stencil triple therefore leaves only three equal-weight impulses at offsets \(0,2H,4H\). More precisely,
\[
 (Q_H(T)w)(n)=
 \begin{cases}
 \alpha\,[R(u+3)+R(u+4)-R(u)-R(u+1)],&n=2Hu-4+v,\\
 0,&\text{otherwise},
 \end{cases}
\]
at every nonnegative \(n\); the Rook differences telescope across the three contributing impulses. The Rook expression vanishes at \(u=10,11,12\), giving the full kernel window beginning at shift \(18H-3+v\). This is a nonzero kernel polynomial of degree \(8H-2\). In characteristic zero all shifts with this kernel are precisely the families already characterized for the order-31 pair: for the chosen \(v\), the starts are \(2H(16j+9)-3+v\) with \(R(j+1)=0\), and \(2H(16j-1)-3+v\) with \(R(j)=1\). Other determinant zeros need not use this kernel.

## Symbolic partitions: two four-color reductions fail as well

For independent formal colors the positive-sign stencil is impossible: the two middle differences would require \(f(3)+f(7)=2f(10)\) without all three of those colors coinciding. For the negative sign one has exactly these two sets of compulsory identifications, with the first and second groups required to remain distinct and the last two groups allowed to be merged further:
\[
\begin{array}{c|c|c|c|c}
v&\text{first}&\text{second}&\text{third}&\text{fourth}\\
0&\{3,7,-4\}&\{10,-7\}&\{-3,4\}&\{-10\}\\
1&\{3,7,4\}&\{10,-3\}&\{-7,-4\}&\{-10\}
\end{array}
\]
For each row there are \(B_4-B_3=10\) possibilities, with four using two colors, five three colors, and one four colors. The rows are disjoint. Thus this single stencil criterion gives exactly 20 symbolic partitions, including two previously unconsidered four-color words. In the established sorted signed encoding these are \(01232321\) and \(01123332\).

The positive-sign stencil works numerically even with seven distinct values. For instance in sorted signed order the assignment \((40,21,20,30,11,30,9,10)\) gives \(L_f=1+X+X^2\), so its seven-letter recoding has zeros at all the displayed dyadic orders. This is a family obstruction, not a lower bound ruling out all seven-letter constructions.

Among the 40 unresolved ternary codes, precisely two admit this particular cyclotomic stencil with three distinct numerical values. For \(01122120\) the condition is that color 2 is the arithmetic midpoint of colors 0 and 1; for \(01221210\) it is that color 1 is the midpoint of colors 0 and 2. These two cases already have lower-order witnesses in the independent arithmetic-progression certificate; the filter additionally gives infinitely many orders. The finite linear constraint check in the companion verifier exhausts the stencil cases for these 40 codes, not all possible numerical obstructions.
