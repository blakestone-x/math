# Independent review of the nine quadratic minima

14 December 2026 · Internal mathematical review of the [proof](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/spectrum/proof.pdf), [source](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/spectrum/proof.tex) and [checks](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/spectrum/check.py)

**PASS.** I found no mathematical blocker. The two groups of minima, the five-coordinate minimum, its dual and the subpower gcd bound follow in the stated uniform ranges. These results are ineffective. The last tie and the spectrum for ordinary degree three or higher remain open here.

I checked [Evertse, Theorem 7.1, p. 138](https://pub.math.leidenuniv.nl/~evertsejh/dio19-7.pdf) and [Zhao, Theorem 7.9.4, p. 257](https://ocw.mit.edu/courses/18-225-graph-theory-and-additive-combinatorics-fall-2023/mit18_225_f23_lec22-25.pdf). I flagged a page-number typo in the draft source list for the latter. The statement and theorem number used in the proof are correct.

## Fixed algebraic relations

Consider the flag on linear forms with lowest step the line spanned by $L_i$ and middle step the forms vanishing at $p_i=(1,r_i,s_i,0)$. An adapted basis gives the same degree-$g$ filtration as the indicated basis because both transition matrices preserve the filtration. For two embeddings the line $\langle L_j\rangle$ pairs with $p_i$ to give $\zeta_i-\zeta_j\ne0$. Thus the two lines and the intersection of the middle steps form a direct sum of dimensions $1,2,1$. The two weight assignments on it are opposite.

If a rational form has weight at most zero, conjugating gives this bound for every embedding. In each common basis its support is therefore entirely in weight zero. On the linear summands $L_j\partial_{p_i}+L_i\partial_{p_j}$ acts by $-(\zeta_i-\zeta_j),0,\zeta_i-\zeta_j$. On products the eigenvalues add. Divide the resulting identities by $L_iL_j$ in the function field. The four ratios $(\partial_{p_i} f)/L_i$ sum to zero in every pair, forcing all four to vanish in characteristic zero. Differences of sign choices and their sum span the three coordinate directions at $T=0$. This leaves only the multiple of $T^g$. No numerical nonvanishing of any $L_i$ is needed.

For a fixed nonzero equation in $K,J$, the substitution $J=rK+P$ is invertible over the field, so the top coefficient in $K$ is a nonzero polynomial in $P$. All other coefficients are bounded at the strip points. Thus the leading coefficient is $O(1/K)$ there, even if the degree in $K$ is zero. A nonzero constant is impossible. For degree $m>0$ in $P$, factoring gives a fixed algebraic root within $O(K^{-1/m})$ on a subsequence. It must be real. The rows $K,P-\xi T,L,T$ have determinant of absolute value three. Their product is $O(K^{-1/m})$, so Schmidt gives a rational affine relation. Division by $K$ kills all nonconstant coefficients by independence of $1,r,s$, and a nonzero constant cannot vanish.

For a general fixed equation, pass to an irreducible factor of exact affine degree $g\ge1$ and homogenize. At degree $g$ the quotient in the manuscript deletes just its leading term of weight at least one. The surviving product is $O(K^{-1})$. The second equation from Schmidt is outside the rational span of the first. Specializing $T=1$ is injective on forms of one degree. Since the first dehomogenization still has degree $g$, the second cannot be its multiple. If the first involves $N$, it is primitive in $N$ and remains irreducible over $\mathbb Q(K,J)$. Coprimality there gives a nonzero eliminant after clearing denominators. If it omits $N$, the preceding argument already applies. This proves that any infinite subsequence is Zariski dense over the rationals before the moving argument discards any gcd.

## Moving equations and the Subspace Theorem

Three potential failures are choosing forms depending on the point, retaining a spurious rational dependence in the quotient, or obtaining a new row proportional to the old one.

- Fix the shift and pass to a rational subspace of minimum dimension containing infinitely many coefficient vectors. Projection onto independent coordinate positions preserves integrality and the height bound. The inverse is fixed rational. Another constant relation on infinitely many projected vectors would contradict minimal dimension.
- At fixed degree $d$, order terms by weight, lexicographic exponents and index. This is compatible with each common monomial multiplier. Thus $E=\binom{d-g+3}{3}$ replacements have distinct pivots and a triangular change of basis. The original weights sum to zero and the removed weights sum to $wE$ by interchanging $K,L$. In the quotient, a rational basis can be chosen from ordinary terms. The surviving weighted terms form a basis after scalar extension, hence independent algebraic linear forms in these integer evaluation coordinates. Evaluation factors through the quotient on the chosen subsequence. The integer vector cannot vanish since the classes of the $b_jT^d$ recover the $b_j$. A rational equation in the chosen coordinates lifts to a row outside the subspace of polynomial multiples.
- Minimize support over all fixed degrees and infinite subsequences. Support one contradicts the fixed-surface result and absence of fixed linear dependencies. Divide by the homogeneous gcd, which is nonzero eventually by the same surface result. A constant primitive row is excluded by the projection step. For the remaining row, proportionality over the rational function field would make a reduced denominator divide every entry. The multiplier would then be polynomial and, by homogeneity, of degree $d-g$. This contradicts the quotient conclusion. A nonzero two-row minor survives elimination of one participating coordinate. The resulting equation has smaller support, even if its degree is higher.

For $D=\binom{d+3}{3}$ the quotient exponent divided by $D$ has limiting upper bound $(1/4-\varepsilon)(l-1)-1$, strictly negative even for support $l=5$. In the small-value argument every nonzero rational combination of the five homogenized entries has weight one by expansion and the scalar result above. The full product is bounded by $H^{tD-5E}K^{-\delta E}$. Its exponent in $K$ is at most $5(D-E)/4-\delta E$ even when $tD-5E<0$, since $H\ge1$. In each application one large degree is fixed before applying Schmidt. All linear forms are then fixed. The dimension exceeds one, the norm of the integer vector is $O(K^{d+1})$ and a negative power of $K$ suffices. The argument makes no assertion at $\varepsilon=0$.

## Heights, duality and the lattice

The upper estimate for $m(H)$ follows by sorting the $(\lfloor H\rfloor+1)^5$ sums in an interval of length $O(HK)$. For the dual bound the four-coordinate box has strictly more than $q$ members even at fourth powers. A residue collision gives a nonzero $b$ and an integer first coordinate $-b\cdot p/q$. The height is at most $C q^{1/4}$ since $\theta$ is bounded. For $q\le K^{1-\varepsilon}$ this fits the primal range with $\varepsilon/8$ eventually. Comparing $K^{1-o(1)}/q$ with $4Kq^{-3/4}\rho$ gives $\rho\ge K^{-o(1)}q^{-1/4}$. The reverse pigeonhole estimate also holds for real cutoffs. The least exact denominator of $\theta$ is $K/\gcd(K,J,N)$, since the remaining entries of $Y$ are divisible by that gcd. This proves only a subpower gcd bound.

After dividing a degree-two relation by $K^2$, its leading part at $(1,r,s)$ has absolute value $O(H/K)$. The other three embeddings cost $O(H)$ each. Integrality forces the norm to vanish for $H\le K^{1/4-\varepsilon}$. The four independent basis elements $1,r,s,rs$ remove the three mixed terms and fix the $K^2$ coefficient. The expansion of $(z,a)$ into the ten coefficients has an identity minor, so the rank-five kernel in the resulting span is saturated. A height below $K^{1/5-\eta}$ would violate $H\ge m(H)$ for sufficiently large $K$.

Both kernel normals begin with 1. The unrestricted rank-nine kernel has squared covolume equal to the sum of squares of all ten monomial values. For the expanded rank-five kernel I get the exact squared covolume

$$
14(1+\|Y\|_2^2)-(2Y_4+3Y_5)^2
$$

from the two rank-one additions to the identity Gram matrix. This lies between $1+\|Y\|_2^2$ and fourteen times that quantity. The two covolumes therefore have orders $K^2$ and $K$, regardless of the gcd. In their respective spans the sup-norm sections contain Euclidean unit balls. Minkowski bounds the fifth minimum by $O(K/\lambda_1^4)$ and the ninth by $O(K^2/(\lambda_1^5\lambda_6^3))$. Using the height lower bounds gives exponents $1/5$ and $2-5/5-3/4=1/4$. Monotonicity fills the two groups.

## Reproduction and graph scope

I rebuilt the seven-page PDF and matched the extracted text. The supplied check transcript reproduced exactly. In independent calculations I used the six pair derivations directly modulo 193 at shifts $0$ and $97+r-111s+7rs$. Their joint ranks in degrees 1 through 8 were $3,9,19,34,55,83,119,164$, each one below full dimension.

Using separate 39-decimal integer enclosures for the radicals and testing the nearest parity intervals, I recovered 181 sample points. The gcd multiplicities at $1,2,3,4,6,8$ were $140,30,6,3,1,1$. I verified the expanded Gram determinant, first exact denominator and congruence witnesses through $q=100$ at each point. Independently splitting the eight coefficients other than the constant and $K$ into two groups of four, filtering by the residual interval and reconstructing the remaining two coefficients gave the following exact ranks by height.

| $(n,K,J,N)$ | Successive minima | Nonzero rows at the last height alone |
|---|---|---:|
| $(186,20,28,34)$ | $1,1,1,1,1,2,2,2,2$ | 1,504 |
| $(31365,251,355,434)$ | $2,2,2,2,2,3,3,3,3$ | 154 |
| $(874465,1323,1871,2291)$ | $2,4,4,4,4,4,4,4,5$ | 348 |

In those three searches the final cutoff was below $K/2$, so at most one coefficient of $K$ can leave a constant in range. Ranks were computed by exact integer elimination. These finite tests are diagnostics.

I checked the graph substitution against the [earlier rational-lines paper](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/proof.pdf), pp. 2 and 5. The residual is exactly $3(n-b_*(k))/2$ and $h$ is integral by parity. The fixed-shift score has nonzero cubic part. Recomputing transmissions by arm increments and sorted ranks through order 512 matched this cubic in all 65,024 comparisons. Only $(27,4)$ and $(86,7)$ tied in that range. The first is outside the one-sided strip. The [arithmetic paper](../Tree-transmission/ties/arithmetic/proof.pdf), p. 5, gives infinitely many visits of each parity by the interval of length $1/q$ in a complete residue grid. Its error is below $2/q$ before doubling.

The prior census through $2^{100\,000\,000}$ and the effective criterion $H\le K^{50/1541}$ at any remaining tie are inherited. I did not rerun the large census. The new theorem does not locate its finite exceptional set or show that the exact score forces a short relation there. Auxiliary powers are taken in a proof about quadratic coefficient lattices. A spectrum for arbitrary relation degree would need a separate argument. External specialist review, formal verification and priority assessment remain outstanding.
