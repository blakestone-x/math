# Exact Fourier triple covering on prime-field vector spaces

This Lean module proves the complete Fourier-convolution step in the projective geometry circuit decomposition argument. It builds the genuine additive characters on any prime-field vector space (Fin s → ZMod p) from a primitive complex p-th root of unity; no character existence or orthogonality assumption is left in the specialized theorem.

The proof establishes:
- the root-of-unity character law, conjugation, unit norm and nontriviality;
- additive dual orthogonality by translation of the frequency index;
- exact Fourier expansion of the triple count;
- Parseval for the indicator of any finite set;
- the Cauchy–Schwarz covering criterion.

For a finite prime-vector space G, let A,B,C be finite subsets, each of cardinality at least r>0, and suppose the nontrivial Fourier coefficients of C have norm at most δ≥0. If δ|G|<r², then every x∈G is a sum a+b+c with a∈A,b∈B,c∈C. This is the actual theorem `FourierTriple.prime_dense_triple_cover`, with exact finite sums, and a companion generalized criterion uses squared cardinalities directly.

For the paper's codimension-two subgroup, r=|G|/(2k) and δ=√Q. The above threshold is exactly the one used in the projective proof. The subsequent finite-field multiplicative-character estimates establishing those size/Fourier hypotheses, the selection of a rainbow basis, and the complete projective classification are not asserted by this module.

The source reports every named theorem/definition and the fresh-import checking module repeats the reports after recompilation with only the standard Lean axioms. Pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and Lean 4.30.0-rc1.

```bash
MATHLIB_ROOT=/path/to/pinned/built/mathlib LEAN_BIN=/path/to/lean bash build.sh
```

## Gauss magnitudes and actual coset Fourier coefficients

The second module `GaussBounds.lean` proves the exact complex Gauss magnitude from Mathlib's classical Gauss product identity, including the nontriviality-to-primitivity conversion for additive characters on a field and the conjugation identity for multiplicative and additive characters. It handles the exceptional trivial-multiplicative and trivial-additive cases explicitly.

For a multiplicative character χ with χ^k=1, a nonzero representative c, an additive quotient π:F→Q and an affine label b∈Q, the theorem `coset_weight_expansion` proves the exact double character expansion of the Fourier coefficient of {x≠0:χ(x)=χ(c),π(x)=b}. If an additive query character is nontrivial on ker π, every character in the affine indicator expansion remains nontrivial after multiplication by that query. The theorem `coset_fourier_bound` then derives norm ≤√|F| by the triangle inequality. The additive quotient dual may be instantiated by `primeDual` in the first module.

This supplies the nontrivial-Fourier-coefficient estimate in the projective construction. The character extension and finite-field character existence are proved in the fourth module; the rainbow-basis glue and finite witnesses remain separate. The density estimate is proved below.

## Exact coset density main term

The third module `CosetDensity.lean` proves the exact finite-set density bound for χ of order k and a nonzero affine quotient label b. Its theorem `coset_density_bound` bounds the absolute deviation between k times the intersection cardinality and the affine fiber cardinality by (k−1)√|F|. The proof explicitly separates the trivial power term, and bounds every other term by the Gauss magnitude after expanding the affine indicator.

For a surjective additive quotient π, the affine fiber is exactly a translate of the kernel; `fiber_card_eq_kernel` constructs that equivalence and proves the equality of cardinalities. Consequently `coset_density_near_uniform` gives

```
||A| − |ker π|/k| ≤ √|F|.
```

The theorem `coset_dense_threshold` deduces the exact density condition |A|>|ker π|/(2k) when √|F|<|ker π|/(2k). The theorem `cosetWeight_eq_sum` also identifies the analytic coset weight with the sum of the query character over the actual intersection finite set. This supplies both the size and nontrivial-Fourier estimates, as well as the actual covering criterion, used in the projective proof.

## Actual affine-coset completion and existence of characters

The fourth module `AffineCompletion.lean` proves `triple_coset_completion`: given a split additive quotient π of a finite field with prime-coordinate kernel, three prescribed nonzero quotient fibers whose base vectors sum to zero, exact-order multiplicative character χ, and the quantitative large-field threshold, it constructs actual representatives of the three prescribed multiplicative cosets with sum any designated kernel vector. It derives the Fourier query extension from the additive retraction, proves nontriviality on kernel, and identifies the translated finite sets and their Fourier coefficients with the physical coset intersections. No size, character or Fourier estimates remain assumed.

For actual prime-field subspaces, `exists_prime_split` constructs the requisite split quotient, kernel embedding and retraction using Mathlib's vector-space bases and a left inverse for the subspace inclusion. `exists_mulChar_exact` constructs an exact-order complex multiplicative character from finite-field cyclicity and a primitive root of unity for every admissible order dividing |F|−1. The full projective theorem remains separate because the greedy rainbow basis, projective translation and finite certificates are not yet formalized here.

## Rainbow representatives, circuit relations and group tiling

The fifth module `Rainbow.lean` supplies the generic algebraic glue:

* For any finite-dimensional vector space, every list of spanning subsets of length at most the dimension has independent representatives (`exists_independent_representatives`).
* In a finite field extension, a multiplication-closed subset H containing 1 and satisfying |H|²>|F| spans the field over its base field. The proof constructs inverses in the additive span by finite injective multiplication, and embeds S×S into F if the span S is proper. Every nonzero multiplicative translate also spans; `coset_rainbow` applies greedy selection to all specified translates. 
* Extending independent representatives by two vectors whose quotient images are independent preserves linear independence; adjoining their total negative sum gives exactly the constant-coefficient dependence space. These are `extend_two_independent` and `circuit_dependence`.
* A complete transversal of a group homomorphism's target gives a tiling of the group by multiplying the transversal by the kernel (`transversalTiling`). 

The field-character kernel's precise cardinality, descent to projective points, assembling these individual modules into one complete projective theorem, the Jacobi alternative and finite exception certificates are not yet formalized. The 89 reports cover the exact individual modules listed here, not a single complete projective theorem.

## Assembled high-rank rainbow-circuit existence

The sixth module `ProjectiveGlue.lean` proves the exact multiplicative character kernel cardinality (Q−1)/k, constructs a codimension-two K-linear quotient annihilating chosen independent vectors, proves the actual kernel has cardinal Q/q² (q=|K|, Q=|F|), and combines all previously established character, Gauss, Fourier, and rainbow-basis modules in `high_rank_rainbow_circuit`. For every r with r+2≤dim_K F, exact-order character of order k, and thresholds (Q−1)²>Qk² and 4q²k²√Q<Q, it constructs r+2 independent representatives in r+2 designated character cosets with their negative sum in the last designated nonzero coset. No character size, Fourier decay, or greedy/generic geometric existence hypotheses remain assumed beyond the exact-order character and the stated prime scalar tower. `quotient_character` proves that for any multiplicative subgroup S of F× with index divisible by k, such a character can be chosen trivial on S with a complete list of k unit representatives of all labels.

The full finite projective circuit-partition classification is not yet a single Lean theorem. Actual quotient tiling and formal projective descent, smaller-parameter Jacobi estimates, and finite exception certificates remain separate.

## Complete projective classification in every dimension at least 28

The seventh module `ProjectiveTiling.lean` defines projective points as the multiplicative quotient F×/K×, proves that two points coincide exactly when their nonzero vectors differ by a nonzero base-field scalar, and obtains the exact point count (Q−1)/(q−1). A partition is represented by an equivalence Fin m × Fin k ≃ F×/K×. For each block, the construction gives nonzero representatives v_i and proves that a coefficient dependence ∑ a_i v_i=0 holds exactly when all a_i coincide. For k≥3 this is precisely a circuit: the all-one dependence holds and no proper nonempty subfamily is dependent. The converse derives divisibility from the cardinality of the equivalence and the rank bound by deleting one point and using the dependence characterization.

The assembled statement `high_rank_projective_iff` proves the paper's exact iff under the quantitative threshold 4q²k²<√Q. It constructs the actual complete quotient transversal and uses multiplication by each character kernel element to tile all projective points; scalar shifts preserve circuit relations. `dimension28_threshold` proves the paper's numerical cutoff using an exact natural-number induction for 16(n+1)^4<2^(n−4), and `dimension28_projective_iff` proves without a further size hypothesis:

> For a finite field extension K⊂F with the stated prime-field scalar tower and dim_K F≥28, a partition of all projective points into circuits of size k=r+3 exists iff k divides (|F|−1)/(|K|−1) and k−1≤dim_K F.

This is the complete high-dimension branch, not only an analytic lemma or conditional proof. The lower-dimensional Jacobi alternatives and finite certificates, and the Hamilton endpoint outside this high-dimension branch, remain separate. The affine all-size theorem is formalized in its separate companion.

## Complete Jacobi branch for smaller dimensions

The eighth module `JacobiBranch.lean` proves the exact density deviation in the zero additive fiber after removing its zero element. It uses Mathlib's classical Jacobi sum product formula (from Michael Stoll and Alexander Spahl's Lean development) to derive the complete bound ‖J(α,β)‖≤√Q unless both are trivial, including the trivial and inverse exceptions explicitly. It expands the actual pair count as a double character sum with main term (Q−2)/k² and error at most √Q. The theorem `jacobi_pair_completion` produces y outside a specified additive kernel, with y and s−y in designated multiplicative cosets, under either of the manuscript's exact sufficient strict inequalities.

The ninth module `JacobiProjective.lean` uses r+1 greedy independent representatives (k=r+3), takes their negative sum as the nonzero target, and excludes their complete K-linear span from the next representative. It proves the span's exact cardinality w=q^(r+1), constructs the prime-coordinate quotient and applies the pair completion. It also proves the final full partition and exact iff under either criterion:

> Q−2−k²w > k²√Q, or Q−2−kw > 2k²√Q.

The theorem `jacobi_projective_iff` discharges the large-kernel condition automatically from either inequality and gives divisibility plus the rank bound as necessary and sufficient. Combined with the preceding high-dimension branch, all analytic arguments for the non-Hamilton projective cases are now formalized. The remaining work is the finite arithmetic screening of dimensions below 28 and its exceptional certificate construction, and the separate Hamilton endpoint.

## Exact arithmetic screening of all non-Hamilton sizes

Modules `ArithmeticDefs`, `FastScreen`, `LargeQ`, `Conversion`, `ArithmeticGlue` and `ScreenedTheorem` close the complete arithmetic reduction for all dimensions and fields with circuit size k≤n. The finite screen is checked by ordinary Lean kernel `decide` over every integer n<28, q<54, k<28, not just prime powers. The exact twelve triples (n,q,k) requiring independent finite certificates are

```
(3,4,3), (4,2,3), (4,3,4), (4,5,4), (6,2,3), (8,2,5),
(8,3,8), (9,2,7), (12,2,7), (12,2,9), (16,2,15), (16,3,16).
```

The theorem `nonHamilton_outside_exceptions_iff` is the actual geometric partition iff outside precisely this list, including the unbounded dimension and unbounded field-size regimes. It also proves that field size q≥2n always satisfies the Jacobi inequality (for 3≤k≤n). The exceptional witness construction remains separate; the twelve triples are not classified by this statement.

## Hamilton endpoint via coordinate hyperplane avoidance

`HamiltonLarge` proves the zero-fiber Gauss bound for arbitrary K-linear maps F→K and, by a genuine finite union count over the basis coordinates, constructs a full-rank rainbow circuit under the sufficient threshold Q−1>n q^(n−1)+n(n+1)√Q. The construction chooses an independent rainbow basis, selects a final coset representative with every basis coordinate nonzero, rescales the basis by those coordinates (which preserves the multiplicative labels), and translates the resulting circuit by the projective character kernel. The theorem `hamilton_large_q_iff` proves the full Hamilton divisibility iff for n≥4 and q≥2n. Together with the high-dimension branch, this covers both unbounded regimes. The remaining bounded Hamilton cases and the twelve non-Hamilton witness certificates are not asserted as formally verified.
