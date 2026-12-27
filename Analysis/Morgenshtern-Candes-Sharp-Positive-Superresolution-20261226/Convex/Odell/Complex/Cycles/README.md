# Exact complex subquotients of continuous functions on scattered compacta

**27 December 2026 · proposed characterization and applications**

[45-page manuscript](paper.pdf) · [Editable source](paper.tex) · [Proof guide and continuation](HANDOFF.md) · [Reviews](reviews) · [Geometry of finite-dimensional norms](../README.md) · [Real representation theorem](../../README.md)

**27 December extension** · [Bochner spaces](cycles-bochner.tex) · [Absolute sums](bochner-sums.tex) · [Musielak–Orlicz transfer](bochner-musielak.tex) · [Exact Borel class over \(c_0\)](cycles-c0-borel.tex) · [Finite polydisks and norm attainment](../Polydisks/README.md)

For which spaces \(Y\) does the space of \(Y\)-valued functions on the unit interval with integrable \(p\)-th power of the norm remain representable? Throughout, \(1<p<\infty\) and the spaces are separable.

* **Theorems 12 and 19, Corollary 20.** A quadratic lower bound on the modulus of convexity suffices, as does such a bound on the dual together with strict convexity and the Kadec property. [Local phase potentials](bochner-adaptive.tex) give another sufficient test. For twice continuously differentiable complex planes off zero, representation of the function space is equivalent to representation of the plane itself.
* **Corollary 18 and Theorem 21.** The square root of \(2-\|b+d\|\) is a cost for moving between unit dual vectors. Take the infimum of summed costs along chains. In the presence of a normalized 1-unconditional basis require representability of \(Y\), and in the nonnegative dual sphere require positive distance from \(B\) to the set where coordinate \(j\) vanishes whenever its limiting norming weight at \(B\) is positive. [This test is exact](bochner-absolute.tex). A [countable norm-attaining boundary](bochner-path.tex) on any subquotient of dimension at least two obstructs representability of the function space.
* **Theorem 22.** There is a [strictly convex absolute plane](bochner-singular.tex) with strictly convex dual, both with locally Hölder derivatives of every exponent below one off zero, both occurring over \(c_0\), yet neither function space is representable. The example can also retain any prescribed positive nondecreasing lower modulus \(o(t^2)\) up to a constant.
* **Theorems 23 and 25.** For an absolute sum with a finite or countable normalized 1-unconditional basis, the test for the function space separates exactly into the test for the coefficients and those for all nonzero summands. Replacing the outer power norm by a Luxemburg norm with \(s\Phi_{ss}/\Phi_s\) bounded above and below by positive constants preserves representability. This includes measurable variable exponents bounded away from one and infinity.
* **Theorem 26.** The norms in any fixed complex dimension at least two occurring isometrically as subquotients of \(c_0\) form a \(\Pi^0_3\)-complete set in the topology of uniform convergence on the Euclidean sphere.

A Banach space is **representable** here when it can be obtained, preserving every length exactly, by taking a closed subspace of complex \(C(K)\) and then dividing by another closed subspace. We require \(K\) compact Hausdorff and scattered, meaning every nonempty subset has a relatively isolated point. For a separable target this permits a countable compact metric model. The intermediate subspace matters, and the quotient norm is the infimum over all representatives.

## A test with no unknown compact space

In the real case separability of the dual suffices for a separable target. Complex measurements have a continuously varying angle. When two measurements are nearly maximal on the same vector, compare their angles there. Follow a finite loop of measurements, using a different vector for each comparison. If the angles come from consistent choices at the individual measurements, they cancel around the loop. The theorem quantifies exactly how much failure of cancellation is allowed.

**Theorem 1.** Let \(X\) be a separable complex Banach space. Write \(g(b,x)=1-|b(x)|\) for a unit functional and an open unit ball input. For every \(\epsilon>0\) require a countable cover of the dual sphere by sets of norm diameter at most \(1/10\). Each set has its own threshold \(0<\gamma\le1/4\). For every finite cycle \(b_1,\ldots,b_l,b_{l+1}=b_1\) inside the set, and inputs \(x_i\) with both incident gaps below that threshold, require

\[
\left|\sum_i\operatorname{Arg}\frac{b_{i+1}(x_i)}{b_i(x_i)}\right|
\le \epsilon\sum_i \left(\sqrt{g(b_i,x_i)}+\sqrt{g(b_{i+1},x_i)}\right).
\]

The angles are principal and the sum is taken in the real numbers, including any full turns. **This condition is equivalent to representability.** For finite-dimensional \(X\), replacing countable covers by finite covers characterizes the isometric subquotients of \(c_0\). Using finite covers in infinite dimension would already contradict the diameter condition.

## Consequences

* **Theorem 5.** Given any positive nondecreasing \(\mu(t)=o(t^2)\), in complex dimension two a norm and its dual can both have modulus of convexity at least \(c\mu(t)\) while both fail to be representable. This dimension is minimal. The [directed polygon construction](application.tex) makes motion in one cyclic direction much less costly than the reverse motion. It improves the dimension-five result in the [preceding draft](../contact-kernel.tex).
* **Theorem 6.** For a space with a normalized 1-unconditional basis, the exact test is shrinking of the basis and uniqueness of the limiting coordinate weights along all positive sequences nearly norming each positive unit functional. An absolute sum of nonzero separable spaces is representable exactly when the coefficient space and all summands are. This includes countable \(\ell_p\)-sums for \(1<p<\infty\). [Proof](cycles-sums.tex)
* **Theorems 7–10.** The [rank of a closed cover](cycles-rank.tex) controls the ordinal height needed for representation. For height at most \(\lambda+1\), with \(\lambda\) a countable power of omega, the optimal general growth is of order \(\epsilon^{-2}\) blocks of length \(\lambda\). For \(\ell_p\)-sums of finite-dimensional isometric subquotients of \(c_0\), the [sharp growth](sharp-sums.tex) is instead \(\epsilon^{-p/(p-1)}\), with constants depending only on \(p\). The least endpoint is \(\omega^\omega\) for infinite sums of nonzero blocks. A criterion for models [vanishing at the last point](cycles-c0.tex) holds in finite dimensions and fails even for small changes to Hilbert norm in infinite dimensions.
* **Theorem 11.** Representability of \(L_p([0,1];Y)\) is independent of \(1<p<\infty\) for each separable complex \(Y\). A [change of density powers](bochner.tex) preserves gaps up to constants and changes the angles by at most a constant times the gap.

The [companion paper](../paper.pdf) applies Theorem 1 to smooth norms. It gives a segment criterion in complex dimension two, realizes every countable compact ordinal type as the least possible infinite type, and identifies the full descriptive complexity of representation.

These are mathematical proofs under review. No Lean verification or external peer review of the complex results is claimed.
