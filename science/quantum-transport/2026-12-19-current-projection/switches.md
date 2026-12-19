# A bound of 510 switching energies for four one-mode terminals

Use the notation and projection in [the main paper](README.md). The following argument avoids any face restrictions. With four one-mode terminals and the ten involutions, **510 switching energies suffice**. The improvement uses additivity of a new auxiliary objective and a compactness argument that permits perturbing inverse temperatures. This is an upper bound with no optimality claim.

## Replacing the multiplier argument by quadratic penalization

Let $F_a=(j^a,E j^a)$ be the integrable moment vector of each of finitely many actions. Fix a target $z$ attained by a measurable mixture. For any integrable auxiliary payoffs $H_a$ define
$$
M(p)=\int\sum_a p_a F_a,\qquad R(p)=\int\sum_a p_a H_a .
$$
On the compact convex space of simplex-valued mixtures, maximize
$$
R(p)-k\|M(p)-z\|^2.
$$
Compactness here is weak-star compactness in a finite product of $L^\infty$ unit balls. Both integrals are weak-star continuous, and the probability constraints are weak-star closed. Comparing a maximizer $p_k$ to any mixture attaining $z$ gives $k\|M(p_k)-z\|^2\le2\int\max_a |H_a|$. The directional derivative towards each other mixture is nonpositive. Hence $p_k$ maximizes the integral with scores
$$
H_a+\lambda_k\cdot F_a,\qquad \lambda_k=-2k(M(p_k)-z).
$$
A pointwise maximizing selector is measurable by finite tie breaking. Any optimum uses only pointwise maximizing actions almost everywhere, since the integral of the nonnegative difference from the maximum must vanish.

Suppose every multiplier leads to an almost everywhere unique maximizing action with at most $B$ switching energies. Then $M(p_k)\to z$. A subsequence of the piecewise constant maximizing actions has a fixed list of at most $B+1$ labels, with each ordered endpoint converging in the extended real line. The limit selector converges pointwise off the finitely many finite limiting endpoints, ignoring collapsed intervals. Dominated convergence of the integrable moment vectors gives the target exactly, with at most $B$ switches. No multiplier bound is needed.

Using the original auxiliary payoff $H_a=c_a\exp(\tau E)/\prod_i(1+\exp x_i)$ reproduces the proposed $\binom L2\,2(2^n-2)$ bound. We next choose an additive one.

## A payoff on individual swaps

It suffices to work first with inverse temperatures whose subset sums are all different. They form a dense set, since equality between any two distinct subset sums is a proper linear constraint. The finite list of patterns is fixed. For arbitrary positive inverse temperatures, approximate them by such generic choices, retaining chemical potentials and the original target mixture. Its new moment vectors tend to the desired vector by dominated convergence. In fact the logits have bounded intercepts and slopes uniformly bounded away from zero along this sequence. Thus the occupation differences times $1+|E|$ have a common integrable exponential envelope. Each new target has a pure selector with the same uniform switch bound derived below. Take the compact endpoint subsequence once more, using the same envelope. This realizes the original vector exactly at the original states.

With $m^a_{ij}$ the number of transpositions between terminals $i,j$ in pattern $a$, take
$$
H_a=\sum_{i<j}m^a_{ij}\,[f_i(1-f_j)+f_j(1-f_i)].
$$
The summands are integrable at both tails. Each score is additive over swaps. For two different terminal swap-count patterns put $b_{ij}=m^a_{ij}-m^{a'}_{ij}$ and restrict to the $r$ terminals incident to nonzero differences. Let $P_i(E)$ be the affine coefficient of the terminal current in $\lambda\cdot F$. Set
$$
C_i(E)=\sum_{j\ne i} b_{ij}(P_i-P_j).
$$
Write $x_i=\beta_i(E-\mu_i)$ and $X_S=\sum_{i\in S}x_i$. Multiplying the score difference by the positive denominator $\prod_{i=1}^r(1+\exp x_i)$ yields
$$
\sum_{\emptyset\ne S\subsetneq[r]}\exp X_S
\left[\sum_{i\in S,j\notin S} b_{ij}-\sum_{i\in S} C_i(E)\right].\tag{1}
$$
Indeed $\sum_i C_i=0$, so the coefficient of the moment term from $\sum_i C_i f_i$ is $-\sum_{i\in S}C_i$. The auxiliary term counts exactly the edges crossing the subset. Its coefficients are invariant under complementation, whereas the moment coefficients change sign. Therefore (1) cannot vanish identically. Otherwise distinct subset exponents force all bracket polynomials to vanish. Adding the brackets for complementary subsets gives every cut sum zero, which forces every $b_{ij}=0$ by combining the cuts $\{i\},\{j\},\{i,j\}$.

## Counting roots

If there are at most $K$ possible nonzero brackets in (1), closed under complementation, the number of real roots is at most $2K-2$ for $K\ge2$. The usual exponential-polynomial bound is the sum of one plus each nonzero polynomial's degree, minus one, counting multiplicities. To see it directly, divide by the lowest exponential and differentiate one more time than the degree of its polynomial. The remaining exponents are distinct and nonzero, their polynomial degrees preserved. Repeated Rolle's theorem with multiplicities and induction give the result, starting with a single polynomial. This proof applies on any finite interval, hence globally.

That bound already gives $2K-2$ if any possible bracket vanishes or is constant. Otherwise all $K$ brackets are affine of exact degree one. The lowest and highest exponents are complementary because $S\mapsto S^c$ reverses the subset order by exponent. Their leading polynomial coefficients have opposite signs by (1), and the factors $\exp(-\sum_{i\in S}\beta_i\mu_i)$ are positive. Therefore the two tails have the same sign. The total multiplicity of real roots is even and is at most $2K-2$.

For general pattern counts one may use $K=2^r-2^c$, where $c$ is the number of nonempty connected components of the difference graph. All subsets that are unions of components have zero brackets. In particular $\binom L2(2(2^n-2)-2)$ is always sufficient.

## Four terminals, one mode each

A pattern is a matching of four vertices. At any change of maximizing pattern the two neighboring maximizers are tied. Their symmetric difference is a union of alternating paths and even cycles. Exchanging a single component still gives a matching. Its change in additive score must be zero, because otherwise one direction of the exchange would improve one of the two maximizers. Common edges cancel. Thus we need count each connected alternating comparison only once, irrespective of the common matching elsewhere.

| Connected comparison | Distinct comparisons | Possible brackets $K$ | Roots per comparison | Total |
|---|---:|---:|---:|---:|
| Add or drop a single swap | 6 | 2 | 2 | 12 |
| Two adjacent single swaps | 12 | 6 | 10 | 120 |
| Single swap versus two on a length-three path | 12 | 14 | 26 | 312 |
| Two perfect matchings on a four-cycle | 3 | 12 | 22 | 66 |
| Total | 33 | | | 510 |

For the four-cycle, take the comparison $12+34-13-24$. The two subsets $\{1,4\}$ and $\{2,3\}$ have zero cut difference and zero current coefficient sum for every choice of $P_i$. For instance $C_1=P_3-P_2=-C_4$. They remove two brackets in addition to the empty and full sets. The counts of unoriented paths follow by choosing the two endpoints for length one, the center and two neighbors for length two, and ordering four distinct vertices up to reversal for length three. The three four-cycles correspond to the three pairs of distinct perfect matchings.

The endpoint compactness argument now proves the claimed 510-switch bound. This concerns the integrals of particle and energy currents. It gives no bandwidth, circuit complexity or experimental tolerance guarantee.
