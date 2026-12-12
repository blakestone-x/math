# Exact mod-four exclusion of the split F64 all-root scalar-\(\mathbb F_8\) palette

**Restricted closure.** There is no 17-point set in the split, unramified dyadic residue-\(\mathbb F_{64}\) model with eight actual squared colors, every pair at the root, and all its active product residues in one scalar \(\mathbb F_8^\times\) line. This does not cover general \(\mathbb F_{64}\) palettes, a deeper layer, or all real sextic ratio fields. No rare-color multiplicity window is used.

Write \(K\) for the unramified degree-six completion of \(\mathbb Q_2\), \(E=\mathbb F_{64}\) for its residue field, and \(k=\mathbb F_8\). The [earlier subfield norm-plane theorem](erdos132-f64-split-subfield-obstructions.md) identifies the residue sites with 17 distinct elements \(x_i\in E\), whose split digits are \((x_i,x_i^8)\) and whose product residues are \(N_{E/k}(x_i+x_j)\). All seven hues are active. With eight actual squared colors, exactly one hue has two actual colors; call it the doubled hue and normalize it to 1 by a norm scalar. The other six hues are **monochromatic**, meaning that every pair with such a hue has the same actual squared color.

## Integral split coordinates and the exact ring

In the split place choose \(\eta\in K\) with \(\eta^2=-\delta\) for the usual positive metric Gram class. The coordinates \(U=X+\eta Y,V=X-\eta Y\) express each normalized metric square as \((U_i-U_j)(V_i-V_j)\). Normalize \(U,V\) independently by translations and division by the minimum uniformizer powers of their respective difference valuations. Every coordinate is then integral. Any independent coordinate scaling multiplies all squared products by one common nonzero factor. In particular actual squared-color equalities remain exact equalities of the normalized products. The subsequent residue affine normalizations of the subfield model also have independent integral unit lifts, with the same common-product-factor property.

Use the exact presentation
\[
 R=\mathcal O_K/(4)\simeq(\mathbb Z/4)[T]/(T^6+T+1).
\]
The polynomial on the right gives the checked field \(E\) modulo 2. A residue root lifts by Hensel's lemma, since its derivative is 1 modulo 2. This gives a homomorphism from the displayed polynomial quotient to \(\mathcal O_K/(4)\). It is surjective: first match the six residue coefficients, then match the residue of the remaining error divided by 2. The domain and codomain both have \(4^6\) elements, so the map is an isomorphism.

For \(a\in E\), let \(c(a)\in R\) be its polynomial-basis lift with binary coefficients. This is a **set section**, not a ring map. Each element of \(R\) uniquely has form \(c(a)+2c(b)\). The checker multiplies, adds and subtracts coefficients modulo 4 and reduces products by \(T^6=-T-1\), thereby retaining all carries. In particular it does not conflate coefficient lifts with Teichmüller lifts or assume Teichmüller addition is componentwise. For an extra exact arithmetic check, the code also verifies the Teichmüller identities
\[
 [a][b]=[ab],\qquad [a]+[b]=[a+b]+2[(ab)^{1/2}]\pmod4.
\]
Multiplication follows from the uniqueness of the root of \(z^{64}=z\) with prescribed residue. For addition, square an identity \([x]+[y]=[x+y]+2[t]\) modulo 4 and then set \(x=a^{1/2},y=b^{1/2}\). The solver itself uses only the polynomial-basis section \(c\).

## All six mono-hue equalities give exact first-lift equations

Any putative integral split coordinates with the prescribed digits can be written modulo 4 as
\[
 U_i=c(x_i)+2c(u_i),\qquad V_i=c(x_i^8)+2c(v_i),\qquad u_i,v_i\in E .
\]
For a pair \(ij\), put \(a_{ij}=x_i+x_j\) and \(r_{ij}=N(a_{ij})\). By exact multiplication in \(R\), define \(h_{ij}\in E\) through
\[
 (c(x_i)-c(x_j))(c(x_i^8)-c(x_j^8))
       =c(r_{ij})+2c(h_{ij}).
\]
The full normalized split product modulo 4 equals \(c(r_{ij})+2c(w_{ij})\), where
\[
 w_{ij}=h_{ij}
        +a_{ij}^{8}(u_i+u_j)
        +a_{ij}(v_i+v_j).
\]
Indeed terms of order four drop out, and in the terms multiplied by 2 the remaining coefficients are computed in \(E\). The code validates both kinds of first-order coefficients on a binary basis for every low-digit pair.

For **every** hue \(r\ne1\), the checker picks the first pair of that hue and equates its \(w_{ij}\) to that of **every other pair** of hue \(r\), preserving the necessary equality of actual squared products. These are affine linear equations over \(E\). It imposes no equality, inequality, or ratio on the two actual colors of hue 1 and in particular does not assume they are distinct modulo 4. It uses all the monochromatic pair equalities; their implication is necessary for any lift, even if not sufficient for an actual metric realization.

Rows are reduced by ordinary exact Gaussian elimination over \(E\): normalize a first nonzero pivot by its field inverse, XOR off previously stored pivot rows with the corresponding multiples, and reject exactly a zero left-hand side with nonzero right-hand side. Each prefix gets an immutable copy of the relevant row-space data and the first pair of every hue already seen. Adding a point appends two initially unused columns and its new equalities. Coefficient lists of old rows need no padding in the implementation because their appended columns are zero. A consistent assignment for a full support would restrict to one on every subset, even when the choice of hue representative changes. Thus every lift rejection on a seed, on a candidate pair, or during recursion is a genuine necessary-condition rejection.

## Symmetry is valid at the lift, not just in the residue plane

For \(g(x)=u(x+b)^{2^j}\) with \(N(u)=1\), the second digit transforms to \(u^8(x^8+b^8)^{2^j}\). Residue Frobenius lifts to an automorphism \(\sigma\) of \(R\): substitute for \(T\) the Hensel lift of its conjugate residue root \(T^{2^j}\), giving an endomorphism of \(R\), and its bijective reduction implies it is bijective on \(R\). Explicitly a kernel element would first be in \(2R\), then after writing it as \(2a\) bijectivity modulo 2 forces \(a\in2R\), making the element zero. Choose arbitrary integral lifts of \(b,b^8\) and unit lifts of \(u,u^8\). Applying the two affine transformations and \(\sigma\) independently to the split coordinates lifts the prescribed digit action. Every product is transformed by the same unit factor times \(\sigma\), thus preserving all actual monochromatic product equalities modulo four. Its residue hue action is Frobenius (the multiplier has residue \(N(u)=1\)), so hue 1 remains the unique hue on which equalities are not imposed.

## Finite cover and result

The [earlier no-full-line theorem](erdos132-f64-norm-no-full-line-obstruction.md) and [forced-monochromatic-triangle theorem](erdos132-f64-norm-forced-mono-triangle.md) apply here. Pick such a triangle and normalize it to \(\{0,a,\omega a\}\) as before. The two Frobenius classes of its hue have representatives 14 and 15 in the exact binary field model. All six monochromatic triangle hues are allowed elsewhere; no bound on their number from the subsequent frequency work is needed.

The five affine planes containing the triangle's line contain every outside point in exactly one plane. The 14 other sites force some such plane to contain at least six sites. Exhaust all candidate six- through ten-site intersections containing the anchor triangle and excluding the fourth site of its line. None of size ten pass even the residue tests; thus exact intersections of sizes six through nine cover all cases. The residue tests are the earlier full-line exclusion, polarized-norm monochromatic parallelogram obstruction, and doubled-token bipartiteness. Normalize the passing seeds by the six triangle stabilizers among the lifted transformations just audited.

Now apply the mod-four equations to the seed, to each single outside candidate, to each candidate pair together with the seed, and to all recursive extensions. A pair-compatible outside graph contains the additional points of any feasible extension as a clique. Greedy independent-set colors give an upper bound on its prefix clique number; the recursion uses this bound and exact tests only. The checker visits the following complete search:

| Anchor hue | Raw residue seeds | Normalized residue seeds | Seed lifts consistent mod 4 | Recursion nodes | 17-site lifts |
|---:|---:|---:|---:|---:|---:|
| 14 | 1,479 | 286 | 186 | 186 | 0 |
| 15 | 850 | 164 | 45 | 50 | 0 |

The exact finite cover thus excludes the whole stated branch. It uses neither a ratio for the doubled hue nor any distribution of physical color frequencies.

Run \(\texttt{node verify_f64_norm_mod4_scalar_root_closure_17.js}\), standalone with no packages, input, or downloaded preprocessing. The arithmetic identities, all seed/recursion counts, and zero completions are asserted, with a hard node bound that aborts without certifying a result if exceeded.
