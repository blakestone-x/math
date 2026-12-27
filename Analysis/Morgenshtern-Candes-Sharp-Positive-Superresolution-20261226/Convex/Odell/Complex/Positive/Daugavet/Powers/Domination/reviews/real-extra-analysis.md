# Review of the real positive interval, bounded sign degree and derivative barrier

The three mathematical statements pass this review. The constants can be chosen uniformly over the ambient dimension and the list length. The Walsh argument as written pays an exponential factor in the sign degree. The final example proves sharpness of a particular analytic transfer step, leaving open the sharp unrestricted polynomial bound.

## Checked versions

- real-positive.tex 26d5be4bcad4e02a04aec7cafea76da9773c9887586123c228c7b66055942289
- real-walsh.tex c58e50c7e9a740a293ae29545bbe61cd84b807aa38530a3177db098d4034c64a
- real-barrier.tex 85f3c0e7c5bfc5069c812d029150806d31943f9491d9b7349a421ef5dd9d6faa

The relevant selector is the one in real-triples.tex, with SHA-256 0b9c55672158f6c749c9a67f110c20bcba0b7fea9a765c421b7d766d8b32f2de. It is important to keep that version of the selector when integrating the text.

## Positive interval

**Lines 6–38.** If \(\alpha=\sin(\pi/(2k'))\) and \(\theta=\arcsin(\alpha\sqrt t)\), the selector on \([0,1]\) equals \(\alpha\sin(k'\theta)/\sin\theta\). Its logarithmic derivative in \(\theta\) is \(k'\cot(k'\theta)-\cot\theta\le0\) because \(u\cot u\) decreases to zero on \((0,\pi/2]\). Its value at one is one, and continuity takes care of zero. Thus the inverse is applied only to a uniformly positive element of the unitization. The product with \(a_i\) belongs to A even for nonunital algebras. Functional calculus gives \(0\le\widetilde a_i\le a_i\), and sandwiching by the self-adjoint \(Q_d(B)\) preserves this order after summation, even if it is not positive or does not commute with the individual summands. It does commute with B. The inequality \(tQ_d(t)^2\le1\) holds throughout \([0,d]\). No commutativity among the positive input contractions is used. At one active site the two inverse factors cancel, and the empty sum is zero. The denominators are constants with respect to the activation variables. The degree bound is twice the selector degree plus one, uniformly \(O(\sqrt d)\).

**Lines 40–57.** Every indicator monomial has mean \(p^a\) for its number a of distinct labels. Thus degree drops or stays fixed under averaging. The constant value at the empty pattern vanishes and the derivative at zero consists of the singletons. The Markov factor on \([0,1]\) is \(2D^2\) for degree D. For complex scalars rotate the derivative to the positive real axis and take real parts. Four sublists, separated by signs of the real and imaginary parts, cost an absolute factor. The order bound persists on sublists by positivity. For weights satisfying \(\|\sum\mu_i a_i\|\le1\), rational approximation from below and repetition with common denominator d give the same inequality after dividing by d. Scaling the weights gives the unrestricted inequality, with a zero denominator forcing all entries of positive weight to vanish.

The weak-star compact convex test set can always be taken to be the symmetric positive dual ball, including for real algebras. On each positive a its supremum equals \(\|a\|\), as can also be seen by taking real parts of restrictions of complex states on the complexification. Finite separation with the nonnegative orthant gives a single test functional for all a. It can be divided by its norm if nonzero, or replaced by an arbitrary state if it is zero. This gives the claimed state and avoids any convention on skew-adjoint components of real positive functionals. The Chebyshev example has \(Q(0)=0\), norm two and right derivative \(2k^2\) at zero. Evaluating the proposed bound on a small positive scalar proves the lower order \(k^2\).

**Lines 60–71.** Squaring covers the positive contractive ball by the positive square root in A. Homogeneity supplies the norm power upon scaling. In the finite cube, action by any coordinate sign kills precisely odd powers of that coordinate after averaging. Hence an invariant homogeneous polynomial of degree \(2k\) is a k-homogeneous polynomial in the coordinate squares. The earlier real lower example has only even powers in even degrees, including the power remaining in each denominator-cleared leading variable. It does provide the asserted homogeneous sharpness.

## Walsh lifting

**Lines 4–42.** The sign degree is a property of the monomial. At a fixed modulus vector with zero entries a term may disappear, which does not cause a problem. It would be slightly more precise to say that the associated sign character has that Walsh degree, or specify positive moduli in the introductory sentence. Evenness under the global sign forces an even number of odd exponents. The degree of the matrix expression is exactly half the total degree of the monomial, including the empty matching. Substitution of \(xx^{\mathsf t}\) recovers every term. Positive semidefiniteness forces a zero row when its diagonal is zero, so normalized Gram entries there may be chosen arbitrarily.

**Lines 44–64.** For real Gaussian signs of unit vectors the mismatch probability is the angle divided by \(\pi\), also at the two degenerate angles by direct evaluation. The sign vector has zero coordinate means. Coordinatewise products of j independent copies have pair moments \(a_{st}^j\) and zero coordinate means for \(j\ge1\). The signed Taylor sum is absolutely convergent in total variation with bound \(\sinh(\pi/2)\) and mass \(\sin(\pi/2)=1\). Subtracting the independent fair-sign law gives mass and first moments zero and leaves the desired off-diagonal second moments. Thus a valid total variation bound, using \(|\lambda|(\Omega)\), is
\[
                 T=1+\sinh(\pi/2).
\]
The diagonal moments are necessarily zero for this signed measure. They are never used as correlations in the construction.

**Lines 65–81.** The total variation of the m-fold signed product is \(T^m\) or less, and pushforward and averaging cannot increase it. In a moment of \(2m\) distinct indices each absent color kills the contribution by zero mass and each singleton by its zero first moment. Thus only two occurrences per color can survive. There are \((2m)!/2^m\) favorable assignments and \(m^{2m}\) possible assignments. All matchings have \(m!\) favorable colorings. The elementary factorial bound \((2m)!\ge(2m/e)^{2m}\) yields \(p_m\ge(2/e^2)^m\). Hence
\[
           \|\mu_m\|_{\mathrm{TV}}\le (e^2T/2)^m.
\]
The resulting \(\mu_m\) is still a signed measure. All probabilities used in the coloring calculation are for the positive distribution on colorings. The inequality and the moment statement remain valid when \(2m>|S|\), in which case there are no distinct-coordinate moments of that size to verify.

**Lines 83–97.** For the new independent signs of mean t, \(\mathbb E\epsilon_s^j\) is one for even j and t for odd j. The coefficient at \(t^{2m}\) therefore uses exactly the distinct-coordinate moments just computed. The square-root diagonal factors combine into the prescribed matrix monomials, with zero diagonal entries contributing zero where appropriate. For a polynomial H of degree at most r, the Chebyshev coefficients have absolute values at most \(2\|H\|_{[-1,1]}\) by cosine orthogonality, also for complex coefficients. The sum of the absolute power coefficients of \(T_j\) is at most \(3^j\) by induction from the three-term recurrence. Thus each power coefficient of H costs at most \(3^{r+1}\|H\|_{[-1,1]}\). An explicit adequate upper bound for the lift norm, before any later absolute factors, is
\[
   1+3^{r+1}\sum_{m=1}^{\lfloor r/2\rfloor}(e^2T/2)^m .
\]
This is bounded by \(C^{r+1}\) for an absolute C, with no dimension or total-degree factor. The sign-degree-zero part is bounded by the original norm using independent signs. No uniform-in-r bound is claimed by this proof.

**Lines 99–122.** The Gram vectors may be taken to have coordinates \(\sqrt{\eta_i}Q_d(a_s)v_i(s)\), one vector per s. This representation is needed only on Boolean arguments. The matrix entries themselves are polynomials in the indicators of degree at most twice the selector degree plus one, and the diagonal is bounded by \(a_sQ_d(a_s)^2\). The singleton reproduces the rank-one matrix exactly. Composition, Bernoulli averaging and the Markov estimate give degree \(O(n\sqrt d)\) and derivative bound \(C^{r+1}n^2 d\|P\|\). The sublist and repetition arguments preserve the normalized square constraint. Separation uses the probability simplex on S, whose support function on nonnegative vectors is the coordinate maximum. The resulting \(\nu\) works simultaneously for the entire unit ball. Homogeneity gives the stated scaling where applicable. Global evenness and vanishing at zero suffice for the nonhomogeneous assertion.

## Limitation on the analytic argument

**Lines 10–25.** For \(n=2^J\), the factor count is \(n\sum_{j=1}^J2^{-j}=n-1\), while the minimal nonzero exponent of the product is \(\sum_j 2^j n/2^j=nJ=m\). The upper radial bound \(u\le1/n\) implies \(|w^{2^j}|\le e\). The identity in the text then gives \(\log|2v-v^2|\le |1-v|^2\le C\min(1,4^j(u+|\theta|)^2)\), with a zero factor harmless. Below the first dyadic scale crossing one, the sum is bounded by \(C(u+|\theta|)^2\sum 2^j\le C'(u+|\theta|)\). Above it the geometric tail has the same bound. For arguments larger than one the whole sum is absolutely bounded. This exactly matches the stated form of the circle estimates up to absolute constants.

**Lines 27–45.** With \(N=m^2\), the Chebyshev argument stays in \([-1,1]\) on every Boolean input. Its degree is m and every nonzero coefficient in w has index at least m. The singleton at \(w=1\) has value \(\sin^2(m\arcsin(1/m))\). Since \(m\ge2\) and \(1\le m\arcsin(1/m)\le\pi/2\), this is at least \(\sin^2(1)\). Empty value zero and the parameter derivative give
\[
          \partial_z^2F(1,0)\ge \tfrac12 m^2\sin^2(1).
\]
The relation \(J=\log_2 n\) proves the stated order. Width here refers to the logarithmic radius u, as in the preceding argument. This construction verifies the limitation for a derivative estimate based only on the Fourier degree condition and indicated circle bounds with absolute constants. It does not give a realizable list for an original homogeneous P, or rule out an improvement that exploits additional structure of the activation polynomials.

## Added lower bound for the matching extension

I also checked the updated real-walsh.tex, SHA-256 2b26117b6473590622bbceeea72edda22f9ad92785c7f145db6a7fe8da376114, through line 194.

The new argument passes. \(U^m T_m(1-2V/U)\) is polynomial by expansion, homogeneous of degree \(2m\), and bounded by one by \(V\le U\). At the all-ones input it has modulus one. For sufficiently large d and l its sign degree is exactly \(2m\), since the leading term in \(V^m\) contributes products of \(2m\) distinct coordinates and every term involving U has lower sign degree. The Gram vectors equal the row basis vectors, hence \(G_{ss}=1\). Multiplying any monomial by a square leaves its matching evaluation unchanged. Thus the U powers genuinely disappear under the lift. Distinct rows for the k factors of V and distinct columns within each of their pairs occur with probability \((d)_k d^{-k}(1-1/l)^k\to1\) for fixed k. On that event the unique contributing matching has value one. All other summands are bounded between zero and one, giving the limit \(1/(2k-1)!!\). The passage to a fixed Chebyshev polynomial uses only finitely many k and requires no uniformity as m grows.

The elementary identity
\[
 \sum_{m\ge0} T_m(1-2t)z^m
 =\tfrac12+\frac{1+z}{2(1-z)}
               \left(1+\frac{4tz}{(1-z)^2}\right)^{-1}
\]
gives the displayed generating function formally. Expansion of the integral for B is justified by entire convergence and \(\int_0^1(1-s^2)^j ds=(2j)!!/(2j+1)!!\). The right side is analytic for \(|z|<1\), giving the actual power series there. The direction \(z=(1-\epsilon)e^{2i\epsilon}\) satisfies \(\epsilon^2w\to-4/(1-2i)^2=(12-16i)/25\), whose real part is three fifths of its modulus. Thus the sector estimate on the tail of the Gaussian integral has uniform error \(O(1)\) after multiplication by \(w e^{w/2}\). The main term has exponential modulus \(\exp((6/25+o(1))/\epsilon^2)\) up to polynomial factors. The rational prefactor does not cancel it. If the proposed eventual upper bound held, optimizing over \(m\ge0\) gives
\[
                 \delta m^{2/3}-\epsilon m/2
                 \le \frac{16\delta^3}{27\epsilon^2}.
\]
Summing the remaining geometric series proves the contradiction for any sufficiently small fixed \(\delta>0\). One may then take finite d and l separately for each successful m and reduce the final absolute exponent constant to absorb the finite approximation error. This proves stretched exponential growth for this extension on infinitely many degrees. It does not establish necessity of a full exponential cost, nor the same obstruction to all Gram-matrix extensions.
