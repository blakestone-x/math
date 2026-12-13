# Independent review of the five-cell derangement equation

**13 December 2026 · AI-assisted internal mathematical review · No blocking error found**

The submitted equation has exact minimal homogeneous differential order 11 over $\mathbb C(z)$. Its primitive polynomial form yields a recurrence of shift span 725, which is a different measure of complexity. I checked the algebraic elimination, rank and independence arguments, singular-point recurrence and verification programs. The separate [span addendum](../Derangement-limits/transcendental/d-finite/equation/span-bound.md) arose during this review and proves existence of a recurrence of span at most 145. I wrote that addendum and its degree checker, so the review below concerns the main equation. The optimal shift span remains open.

## Transfer and residues

I used the earlier project verifier and automaton as the inputs specified by the manuscript. The reconstruction of the transition tables and the eight rational transfers passed. The normalized gap order gives one word per gridding, the four arm counts determine the cuts, and the canonicality test tracks the most significant change among nested prefixes or suffixes. Vertical fixed points are exactly the initial bottom run when the left arm is empty and the final top run when the right arm is empty. In each decreasing cell at most one point is fixed. Increasing position and value of fixed points force the selected cells into reverse middle-row word order. This gives the stated mark order. The displacement substitution for the triple is triangular with diagonal one. A live minimized marked state retains its phase because all accepting suffixes have the prescribed remaining mark count.

I checked the residue rules on the intermediate functions, including the division by the extracted variable. Specializing the factor list and the residual denominator at zero proves the small-root counts uniformly on the remaining unit circles for sufficiently small $|z|$. For mixed quadratics the chosen square root specializes to the linear coefficient before sign normalization. Pole collisions at exceptional auxiliary variables are handled by continuation of the summed residues from generic points. The reciprocal change of variables reverses the sign of the differential, which gives twice the small cubic residue minus the full trace. For a full small factor including multiplicity, the leading-coefficient rule follows from expansion of the reduced fraction at infinity. The two conjugate conic contributions agree after inversion with the factor $x$ in the numerator. I checked the branch choice for the small root of $K$ and the sign of the remaining integral. The rational coefficient lists printed in the manuscript and the separate input file agree after removing layout whitespace.

## Differential system and determinant

For the integral, subtracting $\partial_w(R/\sqrt{-D})$ gives the two terms $-R_w+R D_w/(2D)$ in (5). Vanishing of $R$ at both endpoints makes the boundary terms zero despite the square-root singularities. For a pole $1/(w-a)$ the derivative with respect to $z$ has double-pole coefficient $a'$, canceled by $S=-a'/(w-a)$. I checked the cubic trace adjustment and the constant in (6). At zero the three contributions to its left side tend to $-2,4,1$. Removing the last period leaves $1+4+2+4=11$ entries. The rectangular array of twelve rational rows thus has eleven columns. Appending the derivative column gives the stated $12\times12$ determinant.

I independently computed Taylor jets in the period basis $(J,zJ',VJ_2,J_3)$ using the rational system in Section 8, direct partial fractions of $H$, and a three-dimensional quotient calculation for the cubic. At three ordinary test points I obtained the following determinants of rows zero through ten. I evaluated the twelve expanded polynomials independently at each point. Their linear combination vanishes on all eleven columns in each test.

| Modulus | $z$ | Determinant in changed coordinates |
|---:|---:|---:|
| 1000000007 | 2 | 502623993 |
| 998244353 | 5 | 74269981 |
| 1000003 | 7 | 960221 |

At $z=2$, the first integral reduction has $R=w(w-4)(31-52w)/161$, obtained by reducing $R Q_w-Q_z$ modulo $Q=16w^2-24w+1$. Hence the coefficient of $J_1$ in $J'$ equals $52/161$. The coordinate change has determinant $z(52/161)V=52/23$. Multiplying the first test by this factor gives exactly $5932498$ modulo $1000000007$ in the manuscript's basis. The exact polynomial identities of the submitted expansion also replayed in full.

## Lower bound on differential order

The product of the four radicands is squarefree. The rational root candidates of the cubic have the stated monomial form. The only possible lowest-degree ties are at exponents $-2,-1,2$, all forcing the scalar multiplier to be one, in contradiction with evaluation at $z=1$. A cubic that became reducible over the multiquadratic extension would have a root there, impossible by degree divisibility. The two centered cubic coordinates are therefore independent modulo the first five entries.

At $z=1/4,w=4$ the derivatives of $Q$ are $-6$ and $-1/8$. The comparison with $\int du/\sqrt{u(u+1/4-z)}$ gives divergence with a logarithmic upper bound. This suffices to exclude algebraicity by evaluating a putative polynomial relation after division by the required power of $J$. Dependence of $J,J'$ modulo algebraic germs would then force the rational Riccati equation. Finite poles have order one and nonnegative residues, while the coefficient of $1/z$ at infinity must be $-3/2$ because $W\sim-4/z$ and $L\sim-9/(4z^2)$. This excludes the Riccati solution.

For the two remaining period coordinates I checked the derivative-stable quotient and the pole restrictions for (7). At zero the residue of $E$ is nilpotent. Elsewhere the diagonal entries of the triangular residue matrix are $0,\operatorname{res} W$ before the scalar shift. The only positive integer eigenvalue after either shift is 1 at $-5/4$. At infinity a polynomial degree above one would require an integer eigenvalue of the wrong sign or magnitude since both eigenvalues of $\lim z E$ equal $-3/2$. Thus the three functions $1,z,1/(4z+5)$ per component suffice. The submitted enlarged modular tests both have rank nine.

As an independent check, I used the **smaller** six-row source space over the rationals. For each basis function in the order just given I used its first and then second coordinate, applied (7), and appended the target. I evaluated both output components at $7,8,9$ and the first component at $10$. The two $7\times7$ determinants, with evaluation points indexing rows, were

$$
-\frac{2725500341025712}{31773656450407496279833622522925},\qquad
-\frac{788373329814818121515466185711652148859}{6992784699309396671748443385693977070990238585780224000}.
$$

Both are nonzero. Dependence between the two nonzero quotient classes would give a rational logarithmic derivative with residue $3/2$ at zero, which is impossible. This proves independence of the functions, the additional step needed after proving the rational row rank.

## Recurrence, initial terms and checks

All four submitted transcripts matched byte for byte with python-flint 0.9.0 and a fresh C++ census build. The operator expansion occupies 1,325,086 bytes and has SHA-256 digest
~~~text
baae462762d4e6b62da9d784b9bcf06ca7a8521f6937f8e87d971925fb6abb14
~~~
Its integer content and polynomial gcd are both one. Multiplication or division by a nonzero rational factor preserves the determinant identity in the field of formal Laurent series. The resulting polynomial equation acts on ordinary formal power series. At coefficient $z^k$ the three leading contributions give, after extracting the common constant and rising product, $63+25k+2k(k-1)=(k+7)(2k+9)$. The same expression works at $k=0,1$ because the unavailable terms vanish there. Thus the nine prescribed seeds give a unique solution. At the other end the degree-eleven term from $P_{11}$ at shift $-716$ cannot cancel, giving span $9+716=725$ for this equation.

For an independent initial census I generated the two projected words separately and paired them when the central counts agreed. I reconstructed permutations from their position and value lists, rejected fixed points, and deduplicated permutations directly, without the automaton. At size 11 this visits 5,592,405 projected pairs and gives 723,842 distinct derangements. The counts from zero through eleven were

$$
1,0,1,2,9,44,243,1308,6757,33302,157763,723842.
$$

Using the first nine of these counts I separately solved the expanded scalar recurrence through index 1024. All divisions were exact, all 51 direct census entries agreed and the 1,025-term digest matched the independent expansion of formula (3). These finite tests supplement the unbounded arguments. They do not constitute a formal verification or external priority check.
