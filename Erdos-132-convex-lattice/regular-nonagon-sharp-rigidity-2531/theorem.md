# Rigidity at fourteen sites over a regular nonagon

**Theorem.** Suppose a planar set of \(n\ge14\) distinct sites contains a complete regular nonagon \(R\). It determines at most nine positive distances if and only if it is contained in the regular 18-gon obtained by adjoining the arc midpoints to \(R\), together with the optional common center. In particular \(14\le n\le19\), there are exactly nine distances and at least eight occur on at most \(n\) pairs. The cutoff fourteen is best possible.

This is a specified-core result, not an assumption that high circular occupancy can always be forced. For comparison, earlier [seventeen on a circle](../n19-nine-circle17-1016/theorem.md) and [ten on a semicircle](../n19-nine-ten-semicircle-1021/theorem.md) tests use different hypotheses. Neither is used here.

## 1. Reduction to signed radii

Use squared distances throughout. Normalize \(R=\{w^j:0\le j<9\}\) with \(w=\exp(2\pi i/9)\), and write
\[
 C_j=w^j+w^{-j}\quad (0\le j\le4),\qquad O_j=2-C_j\quad(1\le j\le4).
\]
Write \(C,O\) for the corresponding sets. All entries of \(C\) are nonzero, and \(1\notin O\). Our elementary finite tests run in \(\mathbb Q[\theta]\), where \(\theta=C_1\) satisfies the irreducible cubic \(x^3-3x+1=0\) by the triple-angle identity and rational root test. In the real plane basis \(1,w\), use \(w^{j+2}=\theta w^{j+1}-w^j\) and the twice-dot-product matrix with diagonal 2, off-diagonal \(\theta\).

If an added point \(Y\) has nine different squared distances to the anchors \(R\), those must exhaust the palette, hence include all four old labels \(O\). Rotate to put the \(O_1\) contact at 1. For the \(O_2,O_3\) contacts try the 56 ordered pairs of distinct remaining anchors. The two equations
\[
 2\langle Y,w^j-1\rangle=O_1-O_i,\qquad i=2,3
\]
are independent (no three anchors collinear). The unique solution is tested for squared distance \(O_1\) at 1, all nine contacts distinct, and inclusion of \(O\). There are zero successes.

Thus every added point except the center is on a bisector of two anchors. Each bisector is the line through 0 and one of the anchors: the reflection \(z\mapsto w^{2k}\overline z\) interchanges anchors \(i,j\) when \(2k=i+j\bmod9\). We have a unique representation \(Y=t w^k\), with **signed** real \(t\notin\{0,1\}\) since no anchors are opposite. Its anchor labels are
\[
 L_t=\{1+t^2-tc:c\in C\},\qquad N_t=L_t\setminus O.
\]
There are five labels in \(L_t\); call \(|L_t\cap O|\) the hit count. All added sites together have room for just five labels outside \(O\).

## 2. Finite tests for an exceptional signed radius

For three distinct entries of \(C\), the only affine map of nonzero slope taking all three into \(C\) is the identity. This uses \(10(60-1)=590\) exact nonvanishings in the cubic: for sorted indices \(i,j,k\) and pairwise different indices \(a,b,c\) not giving the identical triple, compare
\[
 (C_i-C_j)(C_a-C_c)\ne(C_i-C_k)(C_a-C_b).
\]
Consequently distinct signed radii give at most two common labels in their two sets \(L_t\), by equating the corresponding affine images of \(C\). Also \(|t^2 O\cap L_t|\le2\): an overlap \(t^2(2-C_i)=1+t^2-tC_j\) gives \(C_j=(1-t^2)/t+tC_i\), whose slope is not 1.

For a finite test set \(A\) in the cubic, the routine **chosen** recovers all admissible signed radii having two or more contacts in \(A\). Choose \(i<j\), and distinct ordered \(x,y\in A\), set \(s=(y-x)/(C_i-C_j)\), test \(s\ne0,1\) and \(1+s^2-sC_i=x\). In particular this procedure does not presume that the real radius is algebraic.

With \(A=O\) the results are exactly \(-C_1,-C_2,-C_4\), each having precisely two hits. Suppose \(s\) is one of these three and occurs. No zero-hit radius can also occur: it would have to share all three labels of \(N_s\), contrary to the preceding affine test. A one-hit radius would have to share at least two of these labels since \(3+4-5=2\). Running **chosen** with \(A=N_s\) and testing for one hit and joint budget gives none.

Thus the noncentral extras come from just 27 positions. Pin \(s\cdot1\) by rotation, and enumerate all increasing subsets of the other 26 positions. Track the union of their new anchor labels and all their mutual squared distances outside \(O\), including pairs to the pin. Drop a branch at more than five new values, a monotone obstruction. At each accepted subset also test adjoining the center, which requires 1 and all squared radii. For **each** of the three pins, the exact counts by number of noncentral extras (including the pin) are

| extras | 1 | 2 | 3 | 4 | more |
|---|---:|---:|---:|---:|---:|
| without center | 1 | 16 | 37 | 12 | 0 |
| with center | 1 | 2 | 0 | 0 | 0 |

In particular \(n\le13\) here. For sharpness take \(R\) together with \(-\theta w^j\) for \(j=0,1,2,3\). Its nine labels have multiplicities \(1,3,4,8,8,9,9,17,19\). These four extras have squared radius \(\theta^2\ne1\) and are not central. Even allowing a new similarity cannot help, since at least eight of the original anchors would have to be on the putative containing circle and determine it uniquely.

## 3. The common-radius case

We may assume all signed radii have at most one hit. Each contributes at least four new labels and hence any two have at least three shared new labels. By §2 there is a single signed radius \(t\); there must be noncentral extras by size.

If the center occurs, let \(A=O\cup\{1\}\). We need
\[
 |A\cup L_t\cup\{t^2\}|\le9 .
\]
In particular \(A\cap L_t\ne\varnothing\). Two or more common labels are handled by **chosen**. With just one common label \(a\), \(t^2\) already belongs to \(A\cup L_t\). If it equals \(v\in A\), try \(t=(1+v-a)/C_i\) at the hit. If it belongs to \(L_t\), try \(t=1/C_i\). Testing the union bound on this finite list with at most one old hit leaves only \(-1\).

Without the center, there are at least five occupied indices on \(tR\). This index set intersects every translate in \(\mathbb Z/9\) by size. Hence each nonzero index difference occurs and **all four** scaled chord labels \(t^2O\) occur, including the longest one. There is no missing antipodal case: indices in a common phase have even differences in the doubled 18-step indexing, never 9.

If there is no hit, \(O\cup L_t\) already uses nine values. At least two of the four scaled chord labels are then in \(O\), since at most two are in \(L_t\). All twelve ratios of unequal ordered elements of \(O\) are distinct by direct cubic comparison. Thus \(t^2=1\), giving \(t=-1\).

With one hit the union instead uses eight values. At least one scaled chord must still be in \(O\) (at most one spare and at most two in \(L_t\)). Therefore \(z=t^2\in O/O\); the old hit \(o\) gives \(t=(1+z-o)/C_i\). The \(16\cdot4\cdot5\) tests with \(t^2=z,\ t\ne0,1\), and \(|O\cup L_t\cup zO|\le9\) leave no possibility.

Finally \(R\cup(-R)\) is the regular 18-gon, whose radius is its three-step chord. This proves sufficiency as well. With at least thirteen rim sites every nonzero shift occurs by the same intersection argument modulo 18, giving all nine chords. Each chord occurs at most once per rim site when counted by a fixed oriented shift, with the antipodal shift counting each pair twice. Only the radius label can gain pairs from the center. This proves the rarity assertion.

## Reproduction

Run `python3 -IB verify.py` (Python 3.10+; assertions enabled) and compare the output with `replay.txt`. Products are reduced by the cubic, inverses by exact rational linear systems. No ordering or floating-point separation of algebraic roots is used. The proof tests identities and nonidentities, valid under every embedding.
