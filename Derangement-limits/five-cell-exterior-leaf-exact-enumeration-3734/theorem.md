# Exact algebraic enumeration for a five-cell monotone grid

Let \(M\) have row signs
\[
\begin{pmatrix}-&-&0\\+&+&-\end{pmatrix},
\]
top first, and weak integer cuts. Its row–column graph is a 4-cycle with one exterior leaf. Write \(A,R_T,R_B,Z,Z_T,K\) for the six series below. The unmarked ordinary generating function is exactly
\[
N(z)=(1-2z)A-z(1-z)R_T-z(1-2z)R_B-z(1-z)Z+z^2Z_T+zK.
\]
With \(D=\sqrt{(1-2z)(1-3z)(1-5z+2z^2)}\), branch \(D(0)=1\), the series are
\[
\begin{split}
A&=1/D, &R_T&=1/[(1-z)(1-4z+z^2)],\\
R_B&=1/[(1-2z)(1-4z+2z^2)],&
Z&=2(1-2z)/[D((1+z)(1-2z)+D)],\\
Z_T&=1/[(1-2z)(1-4z+z^2)],&
K&=1/(1-3z+z^2).
\end{split}
\]
Initial distinct counts at n=0,...,12 are 1,1,2,6,24,113,563,2814,13854,66954,318158,1490882,6909305.

## Euler identity for the cut complex

Write \(x,w,y\) for the first horizontal-coordinate cut, the second horizontal-coordinate cut, and the value-axis cut respectively, so positions up to \(x\) are left, \(x+1,\ldots,w\) are middle, and positions after \(w\) are leaf. Consider the cubical complex whose vertices are valid weak integer cuts \(0\le x\le w\le n\); include a unit coordinate cube precisely when all its corners are valid. For a fixed \(y\), top points must all be at positions \(\le w\), and every top ascent must straddle \(x\) because both top cells decrease. Thus the top ascent constraints give an interval \(T_y\) of possible \(x\) (each top ascent at positions \(i<j\) requires \(i\le x<j\)). Let \(R_y\) be the maximum of the last top position and the starting positions of all bottom ascents, with default zero. Then a decreasing bottom leaf and no top leaf require \(w\ge R_y\), exactly.

At fixed \(x,y\) the middle-bottom constraint becomes only stricter as \(w\) grows. Therefore the smallest possible \(w=\max(x,R_y)\) suffices if any \(w\) works. The bottom prefix must increase, giving the upper bound \(x<j\) for every bottom descent \(i<j\). The middle bottom points up to \(R_y\) must increase, giving the lower bound \(x\ge i\) for every bottom descent with \(j\le R_y\). These constraints give an interval \(B_y\) of admissible x. Thus feasible x at this y are precisely \(T_y\cap B_y\), and at each such x feasible w form an interval beginning at \(\max(x,R_y)\). At adjacent feasible x, these w intervals overlap: if the minima differ, they are \(x\) and \(x+1\), and the earlier cut can use \(w=x+1\) because its middle then contains at most one position. Each nonempty y-slice has Euler 1 (sum 1 for each w interval, minus 1 for each neighboring overlap).

As \(y\) increases one at a time, \(T_y\) expands. The sets of bottom points up to \(R_y\) are nested increasing: \(R_y\) can fall only if the newly bottom point p was the last top and was at old \(R_y\). Then the predecessor position is either still top or starts a new bottom ascent to p (unless p is first), so \(R_y\) falls by at most one, deleting no old bottom point from that prefix. Hence \(B_y\) shrinks. Suppose \(y_1<y<y_2\) with feasible outer slices. Individual intervals are nonempty at y by nesting. If \(T_y\) lies below \(B_y\), choose a top ascent \(u<v\) in positions and a bottom descent \(r<s\le R_y\) with \(v\le r\). The later feasible \(x_2\ge r\) cannot split the top ascent, so its lower point at u must become bottom. It then creates a bottom-prefix descent with the old bottom point at r (lower value than the formerly top point at u), contradiction. If \(B_y\) lies below \(T_y\), choose a bottom descent \(r<s\) and top ascent \(u<v\) with \(s\le u\). Earlier feasible \(x_1\ge u\) includes both descent positions. If the first point r was already bottom, so was s, contradiction. Otherwise r was top and forms a top ascent ending at u (r became bottom by y so is lower-valued than u), also contradicting \(x_1\ge u\). Thus the nonempty y-slices are consecutive.

For adjacent feasible y,y+1, the old \(T_y\) and new \(B_{y+1}\) intersect, hence there are common x. Indeed a disjoint inequality requires an old top ascent that disappears in the new slice, whose lower point must be p (the newly bottom point). If its end v is at/before r, the start of a new bottom descent enforcing the new lower bound \(x\ge r\), then p→r is a new bottom-prefix descent. If its start u is at/after s, the end of a new bottom descent enforcing new \(x<s\), that descent is already old bottom (p is largest newly bottom so cannot be its lower second endpoint, and the position inequality excludes p as its first endpoint). This contradicts old \(x\ge u\). At each common x the old/new w fibers intersect with lower endpoint \(\max(x,R_y,R_{y+1})\): if R grows, the new minimum is legal old; if R falls, the old minimum adds at most p at the end of the new middle, permissible since p is the largest bottom point. The intersection w intervals over common x again have consecutive overlap by the singleton-middle argument. Thus each adjacent slice intersection has Euler 1. Partitioning cubes into those within a y-slice and those crossing between adjacent y-slices gives Euler 1 for every nonempty mark complex, and zero for ungriddable plots.

## Exact marked ledger

Let \(a,b,c,d,e\) be counts in BL, bottom middle, leaf, TL, top middle. A fixed count gridding is encoded by the independent strip words, with weight
\[
 \binom{a+b+c}{a,b,c}\binom{d+e}{d}\binom{a+d}{a}\binom{b+e}{b}.
\]
Thus A is its full mark series. \(R_T\) drops the top word factor. \(R_B\) replaces the bottom word factor by \(\binom{a+c_0}{a}\binom{b+c_1}{b}\), summing \(c=c_0+c_1\); all other factors stay. \(Z\) replaces the bottom word factor by \(\binom{a_0+b+c}{a_0,b,c}\), summing \(a=a_0+a_1\); all other factors stay. \(Z_T\) additionally drops the top word. \(K\) is the support BL, leaf, TL only. Each sum weights the total number of survivors by z.

Here is the entire cube table. P means the point crossed by moving x right, Q by moving w right, and V by moving y up. \(\mathtt{XP}\) means a block with the x divider immediately before P (similarly \(\mathtt{ZQ}\), \(\mathtt{YV}\)); dividers alone are X,Z,Y. In the x/y orders listed, vertical bars separate fine intervals. Symbols P or Q in the y order identify their rank positions; symbols V in the x order mark its position. The suffix column lists exactly the legal survivor fine rectangles as two digits (x-index,y-index), indices starting at 0 before the first block. Coincidence occurs only in the xy line with \(\mathtt{YP}\). Unlisted possibilities are impossible; the cube has no three-dimensional face. This table makes both the ledger and its finite scope checkable without trusting a diagram.

| Moving cuts | x blocks | y blocks | survivor rectangles | series |
|---|---|---|---|---|
| None | X\|Z | Y | 00,01,10,11,20 | A |
| x | XP\|Z | Y\|P | 00,02,10,11,20 | z R_T |
| x | XP\|Z | P\|Y | 00,02,11,12,20,21 | z R_B |
| w | X\|ZQ | Q\|Y | 00,01,02,10,12,20 | z Z |
| x,w | XP\|ZQ | P\|Q\|Y | 00,03,11,13,20,21 | z² R_B |
| x,w | XP\|ZQ | Q\|Y\|P | 00,01,03,10,12,20 | z² Z_T |
| y | V\|X\|Z | YV | 00,01,20,21,30 | z A |
| y | X\|V\|Z | YV | 00,01,10,11,30 | z A |
| x,y | XP\|V\|Z | YV\|P | 00,02,10,11,30 | z² R_T |
| x,y | XP\|V\|Z | P\|YV | 00,02,11,12,30,31 | z² R_B |
| x,y | XP\|Z | YP | 00,01,20 | z K |
| w,y | V\|X\|ZQ | Q\|YV | 00,01,02,20,22,30 | z² Z |

To independently reproduce the table, X is before Z and their respective active mover blocks follow immediately; if both are active they are distinct. Choose the y-mover either distinct or coincident with one active x-axis mover. Insert a distinct y-mover at any of the three gaps relative to the two x blocks. Permute the Y block and the remaining x-axis movers in y order. These exhaust the available orders with positive-width mover positions and weak (possibly coincident) divider gaps. At each cube corner, a divider crosses only its own mover; compute its occupied cell, reject blank cells and incompatible ordered mover pairs in a shared cell; then delete every survivor rectangle whose base cell is blank or whose ordering with any mover in any shared corner violates the cell sign. Survivors do not move between base cells. In the displayed templates, any extra refining stripe only splits one cell along one axis, so there is no compatibility restriction between occupied survivor rectangles across the two axes of a base cell. For general templates, also reject two positive survivor rectangles in one base cell whose row and column order reverses the required sign. For a fixed refined table, take a multinomial word at each fine x strip in *base row* letters (aggregate counts across refined y strips of that base row), and a multinomial word at each fine y strip in *base column* letters. Sign order uniquely matches ranks within each base cell, so the fine table determines the blocks cut off at mover coordinates; no additional sorting or binomial between fine labels is needed. This gives the weights listed above.

Taking Euler signs on table faces gives the claimed N.

## Closed forms for the marked terms

For A, summing leaf counts c first gives a factor \((1-z)^{-1}\) times the bivariate cycle gridded series with bottom weight \(x=z/(1-z)\), top weight \(y=z\). Split one top edge into two pendant edges, use a weighted path on five edges, and identify equal pendant occupancies by a constant term. The path weighted denominator is the alternating sum of products of nonadjacent edge weights (the weighted matching recurrence, as in [Bevan's thesis](https://oro.open.ac.uk/43875/1/PhDThesis.pdf)). With weights \(\sqrt y\,w,x,x,y,\sqrt y/w\), it is \(1-2x-\sqrt y(1-x-y)w-\sqrt y(1-2x)w^{-1}\). The CT is \([(1-2x)(1-2y)(1-2x-2y)]^{-1/2}\); substitution gives A.

For \(R_T\), after summing c as above, sum d,e by two closed binomial series to give \((1-z)^{-3}[1-2z/(1-z)^2]^{-1}\). For \(R_B\), summing \(c_0,c_1\) first gives \((1-z)^{-2}\), with a,b assigned \(x=z/(1-z)\). Summing a,b before d,e gives the remaining \((1-x)^{-2}[1-2z/(1-x)]^{-1}\). For \(Z_T\), sum d,e first (top word removed), giving \((1-z)^{-2}\) with \(x=z/(1-z)\) assigned to \(a_0,a_1,b\). Sum the free \(a_1\) and the multinomial in \(a_0,b,c\), yielding \((1-z)^{-2}(1-x)^{-1}(1-2x-z)^{-1}\). K is the three-edge path marked series.

For Z, after summing c first, the factor is \((1-z)^{-1}\), with \(x=z/(1-z)\) for \(a_0,b\), \(y=z\) for \(d,e\), and \(z^{a-a_0}\) for the extra BL points. Split BL into its two pendant copies of occupancies a and \(a_0\); the split retains both old endpoint word factors, albeit with these different occupancies. Use path weights \(w,y,y,x,x/w\) around the split square. The weighted denominator is \(U-Bw-C/w\), where \(U=1-2y,\ B=1-x-y,\ C=x(1-2y)\). Select \(a-a_0\ge0\) and weight it by \(z^{a-a_0}\) via the CT multiplier \(1/(1-z/w)\). Writing \(\Delta=\sqrt{U^2-4BC}\), the nonnegative Laurent coefficients in \(w\) of the inverse path denominator are \(\rho^k/\Delta\) at exponent \(k\ge0\), with \(\rho=(U-\Delta)/(2C)\) (removable limit at C=0). This follows by expanding the geometric resolvent, equivalently matching the coefficients of \(C f_{k+1}-U f_k+B f_{k-1}=0\) and the constant coefficient. The weighted CT is \(1/[\Delta(1-z\rho)]\), valid as a formal series in z (alternatively for sufficiently small positive z and an annulus around w=0). Substitute \(x=z/(1-z), y=z\), so \((1-z)\Delta=D\), simplify and obtain the stated Z.

## Verification and references

The attached dependency-free checker independently generates legal mover templates via the above corner rules, counts survivor sets by exact small multinomial sums, and checks each of the eight face-type ledgers against its separate exact BigInt power series through degree 12. The natural direct weak-cut permutation enumeration was also replayed through length nine. This is exact distinct enumeration, not just a marked unicyclic formula. Related published foundation: Bevan's thesis and [PP25 slides](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=34) on marked unicyclic classes; [Alshammari–Bevan](https://arxiv.org/abs/2408.00607) on asymptotic distinct enumeration in connected classes. No general 2×3 or unicyclic distinct claim, no conjectured basis assertion, and no historical priority claim.

## Exact dominant multiplicity corollary

The positive dominant root is \(\rho=(5-\sqrt{17})/4\) and the growth is \(1/\rho=(5+\sqrt{17})/2\). The rational terms are analytic on a disk extending past \(\rho\). Rationalizing the extra Z denominator produces \(4z(1-2z)(2-5z+z^2)\), with no nonremovable root at modulus \(\rho\) (zero is removable). Thus A and Z are the only contributing square-root poles, at the common unique singularity \(\rho\) on that circle, and \(Z/A\to2/(1+\rho)\) there. The exact leading distinct-to-gridded ratio (coefficient asymptotics) is
\[
 (1-2\rho)-\rho(1-\rho)\,\frac{2}{1+\rho}
 =\frac{1-3\rho}{1+\rho}.
\]
This is an independent consequence of the exact GF, not a separate no-overlap assumption.
