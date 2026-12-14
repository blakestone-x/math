# Proof audit and limits

14 December 2026 · Author's verification record for the [manuscript](proof.pdf)

## The two uses of minimality

1. Fix one shift $\tau$ on an infinite counterexample sequence. Choose a rational subspace of the five coefficient coordinates of least dimension containing infinitely many counterexamples. Restrict to that subsequence. A coordinate projection onto its dimension is invertible there over $\mathbb Q$. Its output $b$ is integral and of height at most $H$. The inverse is fixed. No fixed nonzero rational linear form on $b$ vanishes on another infinite subsequence.
2. In Lemma 4, minimize the **number of nonzero entries** of a polynomial row against $b$ among all degrees and infinite subsequences. Use only those entries afterwards. The earlier fixed-surface argument rules out support one. Division by the row's homogeneous gcd removes only finitely many points. A row of degree zero after division would violate the first minimality condition.
3. On the remaining support of size $l$, the quotient construction supplies a second row of degree $d$ outside the degree-$d$ polynomial multiples of the chosen row $f$. Primitivity is essential. If the new row were $(A/B)f$ with $A,B$ coprime polynomials, $B$ would divide every entry of $f$ and would be constant. Homogeneity then forces a multiplier of degree $d-\deg f$. Consequently a nonzero two-row minor exists. Eliminating one coordinate creates a smaller support equation allowed by the second minimization, even if its degree increases.

## Fixed equations and weights

- Both conjugate filtrations in a pair are realized in one basis because $\zeta_i-\zeta_j\ne0$. The rank argument here needs only the scalar case. Dividing the pairwise derivative identities by $L_iL_j$ is an operation in a rational function field, never a division by a potentially zero value at a point.
- The upper weight is an upper bound on evaluation. No assertion of generic leading coefficient at a moving offset is needed.
- For a nonzero fixed relation in $K,J$, the leading coefficient of $A(K,rK+P)$ in $K$ is a nonzero polynomial in $P$ because the substitution is invertible. Bounded $P$ then forces a power-saving approximation to one algebraic number. The four forms $K,P-\xi T,L,T$ have determinant of magnitude three. Their small product gives an impossible affine relation.
- For a fixed irreducible relation of degree $g$ involving $N$, the quotient at degree $g$ has codimension one. The second equation is independent of the first even after dehomogenization, since evaluation at $T=1$ is injective on forms of a fixed degree as a map to affine polynomials. The first has full degree $g$ after dehomogenization. Coprimality therefore gives a nonzero eliminant in $K,J$. This proves that every infinite subsequence is Zariski dense, before any common factor is discarded in Lemma 4.

## Product estimates

- The substitution of $FM$ for its leading term is triangular even in ties. The weight order is refined by lexicographic order and coordinate index. Multiplication by the same monomial preserves the order. Different multipliers give different pivots.
- At degree $d$ the $tD$ ordinary monomial coordinates are integral. In the quotient use a subset giving a rational basis modulo $F S_{d-g}$. The surviving weighted terms are an independent algebraic basis there. The linear forms for Schmidt are fixed before evaluation. The value vector is nonzero because it represents all $b_j T^d$.
- For exact vanishing the limiting exponent per $D$ is at most $(1/4-\varepsilon)(l-1)-1$. This is negative even at $l=5$. At the endpoint $\varepsilon=0$ it need not be negative.
- For small values the bound is $H^{tD-5E}K^{-\delta E}$. Since $1\le H\le K^{1/4}$, this is at most $K^{(5/4)(D-E)-\delta E}$ whether the exponent on $H$ is positive or negative. The ratio $E/D$ tends to one. One chooses a large **fixed** degree and then applies Schmidt. A degree depending on the individual point would not justify that step.

## Lattices and dual approximation

The normals of the two kernel lattices both start with 1. Their bases have Gram matrices $I+vv^{\mathsf T}$. The expansion of $z+a\cdot Y$ adds one coefficient $-2a_4-3a_5$, keeping the identity minor in the columns of $K,J,N,J^2,N^2$. Thus the rank-five lattice is saturated in its rational span. Its squared covolume lies between $1+\lVert Y\rVert_2^2$ and $14(1+\lVert Y\rVert_2^2)$. The upper factor follows by adding the rank-one Gram term with vector $(0,0,0,2,3)$ of squared length 13. For both kernels the volume in the sup-norm section is bounded below by the Euclidean unit ball volume in that dimension. Only the upper product inequality of Minkowski is used.

The dual inequality uses a direct congruence modulo $q$. The pigeonhole box has $(\lfloor q^{1/4}\rfloor+1)^4>q$ entries even when $q$ is a fourth power. Its nonzero difference gives the last four coordinates of $a$. Bounded $\theta$ controls the first coordinate as well. The height factor $C$ is absorbed by using $\varepsilon/8$ in the primal result. There is no assumption that the denominator $K$ is reduced. At $(n,i)=(186,10)$ one has $Y=(20,28,34,-16,-44)$ of gcd two.

## Computational stress tests

[check.py](check.py) and its [transcript](check.txt) are supplementary. The proof is independent of these finite tests.

- Evaluate the four conjugates modulo 97 for $h=-19,-7,0,3$ at degrees 1 through 7. The joint positive-weight map has kernel of dimension one at each tested degree and shift. Test 5,805 multiples of rows with tied leading terms, and exact exponent budgets down to $\varepsilon=\delta=1/1000$.
- For $8\le K\le100000$ take only the greatest order of the required parity below $b_*(K/2)$, retaining it in the one-sided strip. Directed bounds for the three radicals at 112 fractional bits certify all comparisons. This samples 181 points, of which 41 have nonprimitive $Y$. Verify both Gram identities, the embedding minor and congruence witnesses for every $q=1,\ldots,64$ per point.
- For three points, enumerate the full ten-coefficient cube at each integer height up to the ninth minimum. Split it into two five-coordinate boxes and match exact opposite inner products. The exact rational rank of all matched rows determines how many successive minima are at most each height. No numerical lattice reduction or rounding of a real rank is used.

## Failed generalizations and the remaining gap

An argument based only on the product of minima would allow all nine exponents to equal $2/9$. The rank-five sublattice rules that out. Replacing weighted degree by ordinary degree in the pivot argument would incorrectly assign weight three to $K(J^2-2K^2)$, which has weight two. The proof uses arbitrarily high *auxiliary* degrees while analyzing only the specified five entries and the full degree-two lattice. It makes no claim of a spectrum in general ordinary degree.

The previous finite census, height inequality at actual ties and localization are inherited. No computation here replays or enlarges the census. Schmidt's theorem does not supply the exceptional points or an effective threshold. Finiteness was already known. Deciding whether 86 is the last tie remains open. No formal proof, external peer review or priority determination is claimed.
