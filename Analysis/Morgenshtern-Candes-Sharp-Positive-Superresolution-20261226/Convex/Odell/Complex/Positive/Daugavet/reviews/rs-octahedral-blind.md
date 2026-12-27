# Independent test of the isolated point conjecture

27 December 2026. Before looking at any supplied proof I get both directions, with a stronger sufficient condition on real \(L^1\)-preduals. The only facts about \(F=\mathrm{FBL}[E]\) used are its lattice expression approximation and the norm formula
\[
        \|f\|=\sup\sum_i|f(\lambda_i)|,\quad
        \sup_{x\in B_E}\sum_i|\lambda_i(x)|\le1.
\]
The latter constraint is equivalent to \(\|\sum_i\epsilon_i\lambda_i\|\le1\) for all signs.

## Three isolated points obstruct octahedrality

If \(E=\ell_\infty^3\oplus_\infty Z\) with any \(Z\), take the sign columns \(\sigma_0=(1,1,1)\) and \(\sigma_1,\sigma_2,\sigma_3\) obtained by flipping one sign. At \(\lambda=(b,\rho)\in E^*\) write \(a_j=|b(\sigma_j)|\). For each \(k=0,1,2,3\) put
\[
 H_k=\tfrac13\sum_{j\ne k}a_j,\qquad
 f_k=(H_k-a_k-\min_{j\ne k}a_j)_+ .
\]
Each \(f_k\) has norm one. The upper bound is by \(H_k\). For \(k=3\) test the three rows \((e_1+e_3)/4,(e_2+e_3)/4,(e_1-e_2)/4\) in the first summand alone. At each row the missing reading vanishes and at least one other reading vanishes. Summing each of \(a_0,a_1,a_2\) gives one, proving admissibility and equality. A coordinate sign change gives every \(k\).

Suppose a unit \(g\) works simultaneously for all four tests with \(\|f_k+g\|>2-\varepsilon\). For each \(k\) choose an admissible list nearly attaining it. On that list \(\sum f_k>1-\varepsilon\), \(\sum|g|>1-\varepsilon\). Consequently \(\sum_i a_{i,j}\le1\) for each sign column and \(\sum_{j\ne k}(1-\sum_i a_{i,j})<3\varepsilon\). Since \(a_k\le3H_k\) by the linear relation of the four sign columns, and the minimum is at most \(H_k\), the sum of \(a_k+\min_{j\ne k}a_j\) is less than \(4\varepsilon\). For every \(y\in B_Z\), averaging the inequalities at \((\sigma_j,\pm y)\) gives
\[
     \sum_i\max(a_{i,j},|\rho_i(y)|)\le1.
\]
This implies
\(\sum_i|\rho_i(y)|\le\sum_i\min_{j\ne k}a_{i,j}
 +\sum_{j\ne k}(1-\sum_i a_{i,j})<7\varepsilon.\)
Concatenate the four lists. Its weak-\(\ell_1\) cost is at most \(3+4\varepsilon+28\varepsilon\) by testing the first three coordinates at the sign vertices and using the previous estimate on the remainder. The sum of absolute readings of \(g\) exceeds \(4-4\varepsilon\), impossible for \(\varepsilon<1/36\). This part needs only a three-coordinate \(\ell_\infty\) direct summand and covers all \(K\) with three isolated points, including infinite perfect remainders.

## Sufficient criterion for the Daugavet property

Suppose \(E\) is a real \(L^1\)-predual with \(\dim E\ge2\) and at most two antipodal pairs of weak-star isolated extreme points of \(B_{E^*}\). For \(E=C(K)\) these are exactly the isolated points of \(K\). I use the usual local structure theorem that an \(L^1\)-predual is an \(\mathcal L_{\infty,1+}\)-space, and the principle of local reflexivity with finite constraints and identity on the intersection with \(E\). The \(C(K)\) case can instead be done by finite partitions of unity as below.

Let \(f\in S_F\) and let \(g_0\in B_F\) be a finite lattice expression. It suffices to approximate \(g_0\) by averages of elements of \(B_F\) forming sums with \(f\) of norm arbitrarily close to two, by the closed convex hull criterion. Let \(\eta>0\) be small.

**Envelope.** There is a finite average with weights \(\gamma_j\) summing to one such that
\[
       |g_0|\le(1+\eta)\sum_j\gamma_j|\delta_{x_j}|,\qquad
       x_j\in B_E.
\]
Take a finite-dimensional block \(D\subset E\) containing the generators of \(g_0\), and \(A:D\to\ell_\infty^m\) with \(\|A\|\le1,\|A^{-1}\|\le1+\eta\). Extend \(A\) contractively to \(E\) by Hahn–Banach on coordinates. The lattice expression on the images under \(A\) has norm at most one. It is dominated by a convex combination of the absolute evaluations of the \(2^m\) sign vectors. Indeed every nonnegative linear combination of finitely many pointwise domination constraints is feasible by the free norm and homogeneity, so the conclusion follows by finite separation and compactness. Pull back by \(A^{-1}\) and divide the test vectors by \(1+\eta\). For \(C(K)\) one may instead apply a finite-rank norm-one operator obtained by evaluation at finitely many points followed by a partition of unity, approximating the finitely many generators. This gives the same conclusion for a replacement of \(g_0\) arbitrarily close in norm.

**Near norming rows for \(f\).** Take an admissible tuple with sum of absolute readings \(>1-\eta\). In \(E^*=L^1\) approximate its members by simple functions on a common finite partition. After a dilation arbitrarily close to one, the rows can be written as \(\sum_l c_{il}u_l\) with disjoint unit vectors \(u_l\) and
\(\max_\epsilon\sum_l|\sum_i\epsilon_i c_{il}|\le1.\)
Replace each \(u_l\) weak-star approximately by a convex combination of extreme points of the dual ball. Readings are continuous in this topology on bounded balls. Extreme points of the \(L^1\) ball are unit atoms and distinct atoms modulo signs are disjoint. Group repetitions and pad the list by all the isolated pairs if omitted. This yields a finite distinct list of atoms with the same cost bound. For \(C(K)\) this step is also obtained by pushing the measures onto a finite set using a partition of unity. Maintain sum of absolute readings \(>1-2\eta\).

On the finite atom coordinates, the weak-\(\ell_1\) cost is the maximum over all sign vectors \(z\) of \(\sum_i|\sum_l c_{il}z_l|\). Prescribe signs on the isolated atoms alone and maximize over the other signs. There are at most two prescriptions modulo global sign. Pad the rows until the maximum equals one for every prescription. For zero or one isolated atom there is just one maximum, corrected by a single additional row on any atom. For two isolated atoms use multiples of \((1,1)/2\) and \((1,-1)/2\) on those two coordinates to supply the two deficits separately. Keep all padded rows, even if they give zero readings of \(f\).

**Replicas.** Suppose infinitely many extreme pairs exist. Repeat the finite atom list \(M\) times, keeping the isolated coordinates fixed and moving every other atom slightly in the weak-star topology so the new atoms across all replicas are distinct up to sign. A nonisolated atom has arbitrarily many nearby points outside any given finite set. The sum for \(f\) remains \(>1-2\eta\) on each replica. Add to each replicated row a tag \(\theta e_{ni}^*\) on its own entirely fresh atom. The signs of the readings of \(f\) may be chosen after this perturbation. Take \(\theta\) small enough that the sums exceed \(1-3\eta\) and \(r\theta<\eta\) where \(r\) is the fixed row count. Denote the tagged rows by \(\lambda_{ni}\). Their weak-\(\ell_1\) cost is at most \(1+\eta\).

In \(E^{**}\) first split each \(x_j\) into a convex combination of unit-ball vectors having signs at the isolated atoms and unchanged elsewhere. This is possible by the \(L^\infty\) representation. The average of the absolute evaluations still dominates by convexity. Denote the new vectors by \(X_j\), reusing the weights. For replica \(n\), change \(X_j\) on the fresh moved coordinates of that replica to maximizing signs for its prescribed isolated signs, and set its tag coordinates in that replica to zero. Call it \(X_{jn}\). Then \(\|X_{jn}\|\le1\), and \(\sum_i|\lambda_{ni}(X_{jn})|=1\). The differences \(X_{jn}-X_j\) have norm at most two and disjoint supports as \(n\) varies for fixed \(j\). Let \(B_n\) be the signed tag indicator, chosen so that \(\lambda_{ni}(B_n)=\theta\,\operatorname{sign} f(\lambda_{ni})\), with an arbitrary sign at zero. These too have disjoint supports over \(n\).

Use one map \(R\) of local reflexivity of norm \(\le1+\eta\) for all these finitely many vectors, fixing the original \(x_j\) and preserving the pairings with every tagged row. Put
\[
 H_n=\sum_j\gamma_j|\delta_{R X_{jn}}|,\quad
 H=\sum_j\gamma_j|\delta_{R X_j}|,\quad
 g_n=\operatorname{clip}_{[-H_n,H_n]}
       \left(g_0/(1+\eta)+(4/\theta)\delta_{R B_n}\right).
\]
Then \(H\ge |g_0|/(1+\eta)\), \(\|g_n\|\le1+\eta\), and the values on the tagged rows are at the desired signed envelope, since each row has norm \(\le1+\eta\). Hence
\[
 \|f+g_n/(1+\eta)\|\ge
      \frac{1-3\eta+1/(1+\eta)}{1+\eta}.
\]
The average of the \(g_n\) is close to \(g_0/(1+\eta)\), because the pointwise error is bounded by
\(\sum_j\gamma_j|\delta_{R(X_{jn}-X_j)}|+(4/\theta)|\delta_{R B_n}|\).
For disjointly supported \(w_n\in L^\infty\) of norms at most \(D\), the norm of \(\sum_n|\delta_{R w_n}|\) is at most \(D(1+\eta)\sqrt{3M}\). Indeed for any admissible tuple sum Cauchy–Schwarz over \(n\), then the first-moment Khintchine bound, and use \(\|\sum_n\pm Rw_n\|\le D(1+\eta)\). Thus for fixed \(\eta,\theta\) the average error tends to zero. Normalization and the limit \(\eta\downarrow0\) give the criterion.

**Two-dimensional exception.** If there are finitely many extreme pairs under the hypothesis, Kreĭn–Milman and \(\dim E\ge2\) force exactly two, so \(E=\ell_\infty^2\). Keep the padded norming tuple and the exact dominating envelope on the two sign classes. On the dual unit sphere the tuple has finitely many ray directions. Perturb the directions by arbitrarily little, within each of \(M\) replicas, so that all are distinct throughout. Omit zero rows. The weak-\(\ell_1\) cost stays close to one and both the sum for \(f\) and the sum for the envelope stay close to one. Within disjoint small spherical neighborhoods of the perturbed points, continuously interpolate \(g_0\) to the desired signed envelope, remaining dominated by the envelope, and leave \(g_0\) unchanged outside. These continuous functions on the sphere represent elements of the free lattice by lattice Stone–Weierstrass and norm equivalence in fixed finite dimension. The average pointwise error is at most \(2/M\) times the common envelope, which finishes the proof.

The general predual extension proves in particular the desired result whenever the dual ball has no weak-star isolated extremes. A weak-star isolated extreme is strongly exposed by an element of \(E\) with a strict uniform gap over the remaining extreme points, by the converse to Kreĭn–Milman applied to their closed convex hull. Indeed isolation and extremality put the point outside that hull, as is seen also by the barycenter argument. Separation then gives the uniform gap and the dual \(L^1\) decomposition gives strong exposure. This precludes the Daugavet property of \(E\) by the dual slice diameter condition. Thus the sufficient condition covers every \(L^1\)-predual with the Daugavet property. For general preduals I do not assert necessity from three isolated extreme pairs alone. An isolated atom need not split off an \(\ell_\infty\) summand of the predual.

## Literature status so far

Dantas, Martínez-Cervantes, Rodríguez Abellán and Rueda Zoca, [Octahedral norms in free Banach lattices](https://arxiv.org/abs/2007.05288v1), §§3–5, Theorems 3.1, 3.3, 4.1 and Questions 5.1, 5.3, 5.4, give precise benchmarks. They cover the infinite-dimensional Cunningham algebra of the even-dual limit and almost-square duals. Their Proposition 5.2 treats positive test elements of certain preduals. Question 5.1 asks about arbitrary \(L^1\)-preduals with the Daugavet property, 5.3 about existence of a free lattice with the Daugavet property and 5.4 about the finite-dimensional octahedrality assertion. The above argument gives a positive answer to 5.1 and the existence reading of 5.3, and a negative answer to the universal assertion in 5.4. This is a comparison with their questions, pending a current-literature check. The journal version is Rev. R. Acad. Cienc. Exactas Fís. Nat. Ser. A Mat. RACSAM 115 (2021), article 6.
