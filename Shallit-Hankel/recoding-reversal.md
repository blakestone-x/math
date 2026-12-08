# Reversal symmetry of the Shallit recoding search

For the signed eight-letter word \(d_n=7c_n+3c_{n+1}\) of Cora Shallit and Jeffrey Shallit, define \(\sigma(7a+3b)=7b+3a\) on its alphabet; this is well-defined because its eight pairs each code injectively. In signed increasing order \((-10,-7,-4,-3,3,4,7,10)\), the permutation of zero-based indices is \((0,3,5,1,6,2,4,7)\).

**Theorem.** The factor language of \(d\) is invariant under reversing a factor and simultaneously applying \(\sigma\) to its letters. Hence two recodings related by \(\sigma\), up to relabeling of colors, have exactly the same Hankel determinant obstructions, with shifts allowed to change. In particular, every color-independent obstruction for one applies to its partner, and each numeric zero-avoiding assignment for one would give a numeric zero-avoiding assignment for its partner.

**Proof.** Extend the positive Rook bits by \(R(-m)=1-R(m)\) at nonzero \(m\), and use the same formulas for \(c\) both at nonnegative indices and at sufficiently negative ones:
\[
b_j=1-R(j+2)-R(j+3),\quad c_{2j}=(-1)^j,\quad c_{2j+1}=(-1)^j b_j.
\]
For \(n\ge0\), reflection across \(n\mapsto-n-8\) fixes the values of \(c\): at even indices the new half-index is \(-j-4\), fixing its alternating sign; at odd indices it is \(-j-5\), negating both that sign and \(b_j\). Any finite reflected block, including all Rook arguments needed to generate it, can be shifted back into nonnegative indices while keeping its letters. Indeed, choose an integer \(e\ge2\) with \(e\ge \nu_2(x)+2\) for all the finitely many Rook arguments \(x\ne0\) needed there. Shifting the original index by a sufficiently large positive multiple of \(2^{e+1}\) shifts those Rook arguments by a multiple of \(2^e\), preserving their normalized odd part modulo 4 and hence their values. The signs and parities of \(c\) are also preserved. So the factor language of \(c\) is reversal invariant. Reversing a factor of \(c\) reverses its adjacent-pair sequence and swaps the two entries of each pair, giving the claim for \(d\). A length \(2r-1\) reversal acts on a Hankel matrix of order \(r\) by reversing both row and column indices, preserving its determinant.

**Residual cases.** Of the 42 recodings left by the earlier overlap and symbolic-Hankel certificate, \(00012221\) and \(01202021\) are a reversal pair and now both excluded by the dyadic filter theorem. The 40 remaining codes form eight singleton and sixteen two-element orbits. In each code below colors are numbered by order of their first appearance. A slash separates equivalent codes.

```text
00011122 / 01102012
00011222 / 01202012
00012121 / 01102021
00102120
00102121
00102122
00112122 / 01102122
00121102 / 01200221
00122101 / 01200212
00122120 / 01201210
00122201 / 01100212
01010221 / 01212001
01010222 / 01212002
01020212 / 01122001
01112120
01112220 / 01212120
01120210 / 01122200
01121210 / 01122220
01121220
01122102 / 01220211
01122120 / 01221210
01122210
01210201
01210202
```
