# Independent audit: the diffuse bounded-energy and small-energy laws

Internal verdict **PASS**, 2026-12-12. Not formal verification,
external peer review or a priority finding. SHA-256:

* theorem.md: c8ea7fc6aa5a738398a35fe04b5cc42ce5e1a60ffa1289bbc51181965060c5c6
* verify.py: 4aeabb39a2690fb7b8582cb7c88a90fdefe041670838be4e5bf9ab12fb7c357f
* replay.txt: f33825a2b53c2713c3eaff63db51f2f242c87a5de049aec603745e30f30aec91
* Grid dependency: 3e8c1fc106afbbf0b3379ec7908a687b2f6fa3ca73a6b94804bbf8e592ebd790

## Checks of the argument

1. **Geometry of singular pairs.** One-point marginal uniformity is
   enough for the lower bound T/n on the strip-union mass. Adding
   individual strip masses gives the upper bound dT/n, not equality.
   Equation (1) conditions on the two endpoints and counts an
   intervener in more than one axis exactly once. The number of
   possible grid displacements at scale R is polynomial. Cauchy
   controls each displaced weight sum by Q. With one endpoint in
   any prescribed short coordinate interval the permitted projection
   slices have total squared weight O_R(U), for either endpoint.
   These give (9)–(10) even for singular cell laws.

2. **Joint support process.** The graph term in (11) follows by
   charging the first pair of each connected component to Q and
   each further vertex to U. Conditional avoidance for a largest
   strip handles all positive integer shells with a summable
   exponential penalty, including the case with one-coordinate
   closeness imposed in addition to closeness of each pair.
   For disjoint endpoints, the mixed factorial moment product
   of pair measures has only the indicated falling-factorial
   correction. The crucial bound (14) follows by integrating a
   third point against its own law inside the first union: the
   mass of second pairs whose strip contains that point is O_R(U)
   uniformly in the point. Multiplying by n times the first
   union's mass costs a bounded factor, then the first and
   remaining pair measures contribute Q^(ℓ−1). This excludes all
   cross-strip contamination in the truncated integral. No
   absolute-continuity shortcut is needed. The approximation for
   bounded multinomial counts is uniform in absolute error, even
   when some means vanish.

3. **Nonlocal matches.** In the Grid argument replace the damped
   supremum by n^(d−1)U. The two anchor norms give
   (n^(d−2) Q)^c, and the anchored conditional order bound
   contributes n^(−d(m−c)). Together with the m−2c other factors
   this leaves n^(−m), which cancels the label count. Thus the
   claimed tail geometric in U and factorial in c is valid. At
   fixed c a shared gap forces the k−c common labels to avoid a
   strip of width at least T*/n in a suitable coordinate, including
   the additional separation between two starts. The resulting
   shell integral costs O_c(U Q^(c−1)). First truncating c and
   then summing shells is legitimate. Weighted tails at small
   Bernoulli layer sizes are controlled by the entropy estimate;
   replacing that with the raw binomial probability alone would
   not suffice for unbounded moments.

4. **Small-Q residual.** Two distinct nonidentity maps necessarily
   require more than two active vertices. Appending arbitrary maps
   yields the extra power needed in (17), controlling both the mass
   beyond two and its contribution under every fixed polynomial
   weight. A single map on more than two active vertices bounds
   the remaining M=2 exception. Conditional expectation gives
   (18), without assuming different single replacements independent.
   For a Lipschitz test function the pairwise minimum controls the
   telescoping error and (13) is sufficient. For negative powers
   the clipping argument uses the event L<1/4, which requires
   conditional probability greater than 1/2 of M≥3. Jensen and
   (17) bound the discarded mass. The same estimates imply the
   stated higher integrability for products of score powers.

5. **Constants and limits.** The fixed-density calculation is
   consistent with a separate derivation in which an offset vector
   of positive coordinate gaps contributes intensity 2^(d−1)I
   at scale n^(2−d). For support size s in the generic local
   limit, the d nonnegative gaps of interior ranks sum to s−2,
   giving binom(s+d−3,d−1). Absolute continuity of the integral
   of f² makes the two-strip intersection mass o(1/n). Translation
   continuity in L² permits the product replacement before taking
   the Poisson limit. At d=3, p=1/2 the mean loss constant is 8I
   and the variance constant is 16I/27. The result describes rare
   losses, not convergence of the rescaled random loss to a
   positive constant.

6. **Large-cell obstruction.** A realization using extra diagonal
   points requires the first selected exterior point to be least
   in all other exterior orders. A realization using fewer diagonal
   points leaves the same exterior subpattern after its extra
   prefix is dropped. Exterior uniqueness therefore forces a
   previously omitted point below all sampled exterior points.
   The two probabilities in Section 8 vanish by the uniform
   exterior law; one bounds the intersections with uniqueness by
   the unconditional exceptional probabilities, not by assuming
   independence from uniqueness. The limiting binomial coefficient
   equals three only at G=3 and J=1 or J=2, giving the printed
   positive mass. This is an obstruction for varying measures.

## Exact replays

The frozen checker was run with isolated Python and
assertions enabled, with byte-identical output. The separate
supports.py test compares a hypergeometric union recurrence against
a beta-product integral for 840 independent-axis support coefficients.
It also uses a genuinely singular sample supported on shifted
diagonal and antidiagonal segments. Conditional on the first two
marks' order, the three remaining mark spacings are uniform on
the simplex and strip-union mass is a linear combination of those
spacings. Exact integration agrees with direct enumeration of
294,912 labeled samples in dimensions 2, 3 and 4. Run
python3 -I -B supports.py and compare supports.txt.
