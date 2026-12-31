# Two corollaries of the unary inverse Kostka complexity theorem

The author's final OPAC-layout survey, Igor Pak, *What is a combinatorial interpretation?*, https://math.ucla.edu/~pak/papers/Polemic6-OPAC.pdf, printed p.47, §13.4(7), retains both exact conjectures answered by the companion graph-polynomial construction. It also has the following distinct conjecture in §7.5, printed p.22, Conjecture 7.10: the absolute value of an inverse Kostka entry does not belong to #P. The survey's Theorem 8.1 gives the analogous conditional non-membership for the square of a symmetric-group character.

## 1. Conditional non-membership for absolute values

Let \(k(\mu,\lambda)=(K^{-1})_{\mu\lambda}\) be the ordinary inverse Kostka entry with unary input. The companion theorem proves that its zero test is C_=P-complete under polynomial-time many-one reductions. Thus:

**Corollary.** If the function \(|k(\mu,\lambda)|\) belongs to #P, then C_=P \(=\mathrm{coNP}\) and the polynomial hierarchy collapses to \(\Sigma_2^p\). In particular, under the standard assumption that PH does not collapse to its second level, the absolute-value function is **not** in #P. The same conditional consequence holds for \(k(\mu,\lambda)^2\).

**Proof.** A #P function is zero exactly on those inputs on which none of its polynomial-length nondeterministic certificates accepts. Its zero test is therefore in coNP. Absolute value and square have exactly the same zero set as the original signed coefficient. The many-one hardness implies C_=P \(\subseteq\mathrm{coNP}\). Conversely, every coNP language is the zero set of a #P function (count accepting witnesses for its NP complement), so coNP \(\subseteq\mathrm{C_=P}\).

By Toda's theorem PH \(\subseteq {\rm P}^{\#P}\). Also \({\rm P}^{\#P}\subseteq{\rm NP}^{\mathrm{C_=P}}\): guess the complete polynomial-length transcript of a deterministic #P-oracle computation, including all oracle answers in binary, verify that the transcript leads to acceptance, and check each claimed count against its exact #P value. The equality check belongs to C_=P because the difference between a #P value and a claimed nonnegative integer has a GapP expression; the integer can be represented as the number of binary witnesses less than it. There are only polynomially many queries and answer bits. Under the equality C_=P \(=\mathrm{coNP}\) this yields PH \(\subseteq{\rm NP}^{\mathrm{coNP}}=\Sigma_2^p\). The reverse containment is definitional. This proves the corollary.

This supplies the same type of **conditional** resolution of Pak Conjecture 7.10 as his Theorem 8.1 for symmetric-group characters. It does not assert an unconditional separation of standard complexity classes.

## 2. Positivity with exact output sign (optional)

The signed-permanent-to-inverse-Kostka reduction of the companion theorem has a particularly convenient overall sign. Let \(D\in\{-1,0,1\}^{s\times s}\) have no zero row or column, and let the number of its nonzero entries be \(E_0\). In the graph construction tag the row vertices by \(i\), the column vertices by \(s+j\) and the private internal vertices of positive-edge subdivisions by distinct remaining tags. The final sign factor that relates the inverse Kostka entry to \(\operatorname{per}(D)\) is
\[
(-1)^{\sum_{D_{ij}\ne0}(i+s+j)-E_0}.
\tag{1}
\]
In particular it is independent of the signs of individual nonzero entries.

To verify (1), the row-to-column reference permutation of the Jacobi–Trudi construction lists the gap columns increasingly followed by all active columns increasingly. Its parity is the parity of the sum of all active positions minus the sum of their ranks among active positions: each active position \(p\) of active rank \(k\) has \(p-k\) gap columns below it, and the total number of active-gap pairs is \(2E\,d\), which is even. If the graph edges have tag pairs \(u<v\) and active positions \(p,p+u+v\), the sum of the active positions is congruent to \(\sum_{\rm graph\,edges}(u+v)\) modulo two. The active rank sum is \(2E(2E+1)/2\equiv E\pmod2\), where \(E\) is the graph edge count. Hence the reference-permutation sign is \((-1)^{\sum_{\rm graph\,edges}(u+v)-E}\).

The oriented factors used in the signed-permanent reduction agree with sorted endpoint order except for the second edge of each positive-edge subdivision: the internal tag is greater than the column tag. Thus there is an extra sign \((-1)^{E_+}\) where \(E_+\) is the number of positive entries. Each positive entry supplies two graph edges and contributes its private internal tag twice to the edge-tag sum, while each negative entry supplies one graph edge and no internal vertex. Consequently \(E=E_0+E_+\) and the total edge-tag sum has parity \(\sum_{D_{ij}\ne0}(i+s+j)\). Combining the two signs gives (1).

If (1) equals \(-1\), negate all entries of any one row of \(D\) before performing the graph reduction. This flips its permanent and leaves its support and the factor (1) unchanged. Therefore the reduction can produce an inverse Kostka entry whose value is **exactly** \(\operatorname{per}(D)\), with no external sign correction. It can equally produce the negative of that value if desired. If a row or column is zero, use a fixed zero coefficient; the empty matrix case is also trivial.

The arbitrary-binary-integer-to-unit-entry permanent network of the companion theorem is exact, so every integer permanent can likewise be represented by an inverse Kostka coefficient with either prescribed overall sign. The established GapP-hardness of integer permanent under nonzero computable-factor product reductions (Saluja 1992) now transfers not only vanishing but sign: the positive and nonnegative tests for an arbitrary GapP function can both be reduced to the corresponding inverse Kostka sign test by choosing the normalization sign from the known factor. Consequently deciding strict positivity of a unary inverse Kostka entry is PP-complete (and so is nonnegativity), since the entry itself belongs to GapP. This uses only the standard GapP sign characterization of PP; strict versus weak comparison is immaterial since the integer-valued gap can be shifted by one.

No claim of a parsimonious GapP reduction from every GapP function is made: the established permanent antecedent uses a nonzero product factor. The exact sign-only normalization here applies to the reduction from integer permanent onward.
