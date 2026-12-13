# Independent review of the quadratic fixed-point series

**13 December 2026 · Internal mathematical review · No blocking error found**

I reviewed the seven-file package for the five-cell class and the claim for all fixed-point counts $k\ge4$. Both supplied Python transcripts reproduced exactly in a clean working copy. A fresh PDF build had identical extracted text, including page breaks. The all-order identity depends on the exact transfer and residue calculation. The finite checks below provide separate tests of that calculation.

## Counting and canonical cuts

The initial and terminal fixed runs of a nonidentity permutation leave a unique nonempty core. Deleting both runs from one gridding enforces the two empty-arm conditions simultaneously. Restoring a positive run uses the increasing bottom or top cell. After removal of the fixed ends, a fixed point in either increasing cell would force a fixed endpoint. Thus the three decreasing cells bound the core count by three, and one missing arm lowers the bound to two. If both arms are missing, there are $k-j-1$ positive splits about a core with $j$ fixed points. This gives (3) for $k\ge4$ and explains why the same decomposition does not settle $D_0$.

For the middle column alone, an initial top letter and final bottom letter certify maximal cuts. A central mark matches the count of earlier central and top letters to the count of later central and bottom letters. This gives $H_1=z^3/((1-3z)(1+z))$, so $H+(z^{-1}-1)H_1=2z^2/((1+z)(1-3z))$. The sign and the power of $z$ in (2) follow after restoring the factor $z^{k+1}$.

For one empty arm, the guessed second gridding enforces the position and value cuts by pairwise comparisons. The right suffix and the extreme bottom and top value intervals are nested with their alternative versions, so their first differing membership in priority order has an unambiguous sign. I separately generated all **349,524** words of lengths 1 through 9 over the four letters, imposing the gap syntax, sorting the two coordinates, discarding fixed endpoints, and maximizing the three sizes within each equal permutation. I checked that the supplied transition table accepts exactly one word attaining the maximum. The counts by length were $0,1,3,14,61,247,954,3573,13103$.

## Elimination and independent coefficient calculation

The forward and backward linear systems compute an initial row and terminal column of the resolvent, respectively. The swaps of matrix indices in the forward system are necessary. For a right mark, $d_R$ is the earlier right and central count plus all top letters minus later right letters. For a central mark, $d_C$ is the earlier central and top count minus later right, central and bottom letters. The right mark precedes the central mark in word order when both are fixed. Neither contributes to the other's displacement in this order. These formulas reproduce every exponent in the three displayed transfers.

A separate dynamic program used the printed transition table and the two raw integer displacements, with no change of variables or residues. It allowed a mark exactly once per requested cell, kept the marked cells in order, and read off zero displacement at acceptance. I computed all four series through core length 44. To test the printed fractions, I read their four coefficient lists directly from the manuscript source and used

$$
[z^m]\Delta^{-1/2}
=\sum_{j=0}^{\lfloor m/2\rfloor}
\binom{2j}{j}\binom{m+j+1}{3j+1}.
$$

This follows by the binomial expansion of $(1-z)^{-2}(1-4z^2/(1-z)^3)^{-1/2}$. Inserting the dynamic counts into (3) and (4) matched (1) in all **172 comparisons** with $0\le m=n-k\le42$ and $k=4,5,19,119$.

The exact verifier gives four small linear poles among the ten factors of the first pair extraction. Their monomial specializations keep all poles away from the unit circles for sufficiently small nonzero $z$. Individual residues may be computed at generic parameters and then summed as rational functions. The final factor counts agree. In the mixed quadratic $K=ax^2+bx-z$ the large root has derivative $-\sqrt{\Delta}$. For the reduced numerator $h_0+h_1x$, subtracting its residue from the finite residue sum changes the rational coefficient by $-h_1/(2a)$ and adds $(h_0-bh_1/(2a))/\sqrt\Delta$. This verifies the sign of the square-root term.

## Degree, order, diagonal, and singularities

The radical coefficient cannot vanish identically since $A(0)=2$. The simple zero of $\Delta$ precludes a rational square. The rational summand also survives since $(P+kQ)(0)=-1$ for every $k$. A first-order homogeneous equation would give the same logarithmic derivative for both conjugates, whose ratio is nonconstant. This also excludes $W=0$ in the factored second-order operator. For the diagonal, substituting $u=x$, $v=z/x$ gives the constant term of the kernel before its rescaling in Section 5. One variable could only yield a rational function, proving minimality.

I checked the independent positive obstruction as well. In the construction from $G_1$ the new terminal bottom letter precedes the right suffix in position and is smaller than its first value, so the suffix cannot extend. Its first point is fixed because the new right count exceeds the top count by one. With a nonempty fixed right suffix, enlarging either extreme value interval by two would absorb two decreasing central points. The right values prevent absorbing points from the opposite extreme. This justifies the bound of four preimages. The factors $v,v^2$ in (5) are positive at the limiting real argument. Positivity here is a real-variable argument, and does not require positivity of their Laurent coefficients.

Finally I factored both printed denominators and checked the strict constant-term bounds at radius $3/10$ for the other factors. At $r=1-1/\sqrt2$, the direct expression
$$
-\frac{P_1(r)}{rP_2'(r)}
-\frac{A_1(r)}{rA_2'(r)\sqrt{\Delta(r)}}
=\frac{18-8\sqrt2}{7}
$$
gives the dominant coefficient. Both $A_1$ and $A_2$ have gcd one with $(1-z)^3-4z^2$. The coefficient of the inverse square root in the local expansion at $\rho$ is $A(\rho)/\sqrt{-\rho\Delta'(\rho)}\approx3.42622389372769$. It is nonzero and gives the stated $1/\sqrt{\pi m}$ term. The order-two conclusion and the two-term asymptotic apply to each fixed $k\ge4$. No compact scalar equation for the derangement series is established here.
