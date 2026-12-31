# Full projective circuit-partition classification

The complete theorem `CircuitCertificate.projective_all_iff` is now proved in [AllHamilton.lean](AllHamilton.lean), for every finite field extension with explicit prime scalar structures and every circuit size k≥3. The precise statement, dependencies and build commands are in [README-Hamilton.md](README-Hamilton.md). The 184-report independent baseline and 45 added source/fresh-import reports match under the pinned toolchain; see [incremental replay receipt](replay229-incremental.log).

## Exact closure of every non-Hamilton exception

The additional finite-certificate modules formalize the original manuscript's explicit polynomial witnesses, rather than relying on a separate unverified checker. A generic irreducibility theorem proves that a polynomial is irreducible if it is coprime to each lower-degree Frobenius polynomial; each concrete coprimality equality is certified by exact polynomial identities in a monic quotient ring, including its integer multiples of the characteristic. Actual finite-field isomorphisms transport the witnesses to an arbitrary input field. A Gaussian left inverse proves linear independence in the quotient power basis; exact modular exponent identities give injective coset labels. The q=4 case uses a fourth-power ratio obstruction to linear dependence over the four-element subfield. The projective quotient is then tiled by the kernel of the power homomorphism, with the coefficient relation space verified exactly.

The largest remaining case (dimension 16, field size 3, circuit size 16) instead follows from the sharp triple-cover bound in `SharpTriple`, `SharpGlue`, and `SharpPartition`: use the full density lower bound L/k−√Q and require its square to exceed √Q·L. This independently completes the case without a large explicit witness.

The theorem `nonHamilton_all_iff` is the actual unconditional projective circuit-partition classification for **all** finite field extensions when 3≤k≤n, not only the previously screened values.

## Hamilton arithmetic reduction

The exact squared sharp triple estimate and the hyperplane-union estimate are screened in `HamiltonScreen`. The theorem `hamilton_outside_exceptions_iff` gives the complete Hamilton endpoint for every finite field extension outside the following 18 bounded integer pairs (dimension, field size):

```
(4,2),(4,3),(4,4),(6,2),(6,3),(6,4),(6,5),(6,6),(8,8),
(10,2),(10,3),(10,4),(10,5),(12,2),(12,3),(16,2),(18,2),(22,2).
```

The integer screen intentionally includes q=6 even though it is not a field size. Rank two is handled directly by projective character transversals and rescaling the basis; rank three is impossible by divisibility. The 17 genuine Hamilton finite exceptions in this screen are now closed by the individual polynomial-witness modules and combined in `AllHamilton.lean`. The combined theorem `all_sizes_except_hamilton_cases_iff` was the intermediate screened classification, now superseded by `projective_all_iff`. The affine all-size theorem remains separately fully formalized.
