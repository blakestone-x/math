# PrimeFactorialExpansion: exact finite factorial-product expansion and bad-spectrum compression

## Mathematical scope

This Lean 4/Mathlib proof concerns the distinct factorial product spectra in Rossi, *Multinomial coefficients and prime numbers*, Hexagon arXiv:2612.00750v1, §8 Question 3, together with the fixed factorial-shift extension. The exact companion proofs and independent source/mathematics audit are separately preserved. The module proves the actual finite arithmetic and additive-combinatorial part, including an alternative to the geometric Brunn–Minkowski step via the classical Plünnecke–Ruzsa inequality. It does not prove the full asymptotic point-mass theorem or claim new priority for classical Plünnecke.

For each nonnegative integer shift j and budget n, Mathlib's `Composition n` is the finite type of ordered positive-part lists summing to n. Taking a distinct image of all compositions therefore gives precisely the set of factorial products (ordering does not change the product; every ordinary partition is represented). For part b, the normalized valuation vector is
[
 g_j(b)=v((b+j)!)-b\,v((j+1)!).
]
A composition signature is the sum of its normalized vectors. The raw spectrum is the image of the actual natural-valued products `rawProd j`. For fixed total budget n, equality of signatures is equivalent to equality of actual products by injectivity of prime factorization on positive natural numbers. Their finite cardinalities are exactly equal. Appending compositions gives sumset inclusion, and padding by ones establishes nesting because g_j(1)=0. All shifts including j=0 are allowed.

For a finite prime set P with p>j+1, take g_p=g_j(p-j). The self coordinate is 1 and all higher prime coordinates zero. The largest nonzero coefficient proves injectivity of the signed integer linear-combination map, not merely binary independence. The actual digit cube with digits 0,...,m has (m+1)^|P| distinct signatures and is contained in the m-fold sumset of the binary cube. The latter belongs to spectrum of the precise finite budget ∑_{p∈P}(p−j). Thus for k+budget≤n, Mathlib's classical Plünnecke–Ruzsa theorem directly yields
[
 (m+1)^{|P|}\le (v_j(n)/v_j(k))^m v_j(k),
]
first over nonnegative rationals and then reals, where v_j(n) is the number of actual distinct factorial products. Logarithmic conversion and the exact quantitative coefficient are proved:
[
 \frac{c\log(m+1)-C}{m}Y\le \log v_j(n)-\log v_j(k)
]
whenever m>0, log v_j(k)≤CY, cY≤|P|, and the same budget hypotheses. This is a self-contained alternate finite expansion mechanism, avoiding a lattice embedding, fullness, primitivity, or coset-count hypothesis. The later prime-distribution selection of P, asymptotic v_j estimates, and choice of a fixed m establishing a positive rate are applications in the manuscript, not formalized here.

The final exact lemma addresses the **all representations** quantifier. For arbitrary Boolean small/large part tests, `badSpectrum` consists of signatures of all compositions with middle-part budget at most k. The complement tests define an exhaustive disjoint partition even if the supplied predicates overlap; small takes precedence. The signature splits into small, middle, and effective-large filtered signatures. Each filtered list is itself a composition of its own sum and has total budget at most n. Padding the middle signature to budget k gives
[
 |B_j(n,k)|\le |S_j(n)|\,v_j(k)\,|L_j(n)|.
]
The set bound is on distinct signatures arising from **any** bad representation; no canonical-choice assumption or multiplicity factor appears. Prime valuations are unbounded functions ℕ→ℤ with finite support for every actual signature, so no dimension or coordinate truncation is assumed. Analytic estimates proving the small and large factors subexponential and the ensuing exponential concentration and moment convergence remain prose.

## Key checked declarations

- `signature_formula`, `signature_eq_iff`, `spectrum_card`
- `spectrum_add_subset`, `spectrum_mono`
- `prime_factorial_self_val`, `prime_factor_diag`, `prime_factor_upper_zero`
- `linComb_eq_zero`, `linComb_injective`
- `digitCube_card`, `digitCube_subset_nsmul`, `digitCube_one_subset_spectrum`
- `finite_expansion_nnrat`, `finite_expansion`, `log_expansion`, `quantitative_log_growth`
- `signature_split`, `filterComp`, `filter_mem_partialSpectrum`
- `badSpectrum_subset`, `badSpectrum_card_bound`

## Exact isolated build

Rename the three exact supplied files to `PrimeFactorialExpansion.lean`, `Check.lean`, `build.sh` in one directory. Use Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and a prebuilt set of pinned Mathlib dependencies at the exact revisions recorded and enforced in the shell wrapper. Mathlib is a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run

```sh
LEAN_BIN=/path/to/lean PRIMEFACTORIALEXPANSION_DEPS=/path/to/.lake/packages bash build.sh
```

The dependencies must already contain their corresponding compiled libraries. The wrapper checks compiler and all nine dependency commits, builds a fresh proof object outside the source directory, and checks a separate importer. No public CI is claimed.

Exact SHA-256:
- PrimeFactorialExpansion.lean 22016 B: 57f9d4aef6105a4edd87b6d5d143c8cd3dcdc565bf0bc0c35089f6b1fdacdaa8
- Check.lean 5347 B: fd615af37cc6759981b1206648b6df43fa541f9b0f496b9f8b161eff2c909ed8
- build.sh 1672 B: 027e0bda60df757faf98bc12650b584792face92911e06b2de6680520d713d59

Author local isolated module + importer replay EXIT0/EXIT0, 106 axiom lines for 53 distinct declarations: 49 standard [propext, Classical.choice, Quot.sound]; 1 [propext, Quot.sound]; 1 [propext]; 2 axiom-free. No warnings, errors, admits, sorry, native_decide or custom axioms. Log SHA-256 186b9c6bd9d7d31e9a8dd9c9fc8039f774752597f1866ebb3298f4faab295b4e. Independent root replay is separate and pending at author freeze.

Independent fresh root replay module and importer passed 106 axiom reports (98 standard,2 propext/Quot.sound,2 propext,4 axiom-free), no warnings/errors. [Replay log](root-replay.log), SHA256 `10db5fc3c3e6c6369200e289e675168309409a7b9f5b8a3943da73127d9363b9`.
