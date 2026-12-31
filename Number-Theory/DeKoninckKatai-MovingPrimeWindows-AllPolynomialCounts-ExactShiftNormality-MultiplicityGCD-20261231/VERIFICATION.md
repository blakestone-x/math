# Verification

Full analytic proof in manuscript. Independent mathematical audits covered the labelled CRT model, uniform fundamental-lemma remainder aggregation, complete-period and logarithmic averaging, polynomial-root Mertens formula, Hensel square-power discrepancy, shared-factor Poisson law, exact finite group character criterion, Laurent convolution and multiplicity gcd, positive affine biorder/stabilizer argument, and explicit nonproportional affine parity obstruction with actual reindexed windows.

Reproduce finite diagnostics with `python3 verify.py`: exact complete-period polynomial shared-root distributions, weighted orbit convolution, and both distinct/multiplicity affine triangle parity checks. These check finite structural identities, not asymptotic numerical evidence.

## Prior and dependencies

- De Koninck–Kátai 2015 [DOI 10.5802/pmb.10](https://doi.org/10.5802/pmb.10), final remarks, original moving-window conjecture; earlier logarithmic phase criterion and counterexample in the immutable companion commit caf82807c03536d9d62b5762dfc16a672f83b980.
- [Mangerel arXiv:1612.09544](https://arxiv.org/pdf/1612.09544), Section 2, Lemmas 2.6 and 2.8, already gives the bivariate labelled Kubilius and Poisson models. This is a direct prior, not a new generic construction.
- [Gorodetsky 2026, DOI:10.1007/s10476-026-00178-w](https://doi.org/10.1007/s10476-026-00178-w), general sieve-theoretic unlabelled Kubilius model.
- [Ford's lecture notes](https://ford126.web.illinois.edu/sieve2023.pdf), actual Theorem 3.6(a,b) p.38 and condition Omega0 p.18 provide the precise uniform weighted sieve bound used here.
- [Garcia–Lee arXiv:2007.10313](https://arxiv.org/pdf/2007.10313) actual Theorem 1 (B1),(B2), reciprocal prime ideal Mertens.
- [De Koninck–Kátai 2023, DOI:10.2478/udt-2023-0010](https://doi.org/10.2478/udt-2023-0010), actual Theorems 2.1–2.3 concatenate inside-integer prime labels, a separate kind of digit construction.
- Uzdavinis (1960) joint additive polynomial distributions, and classical Poisson comparison are credited background.

Scoped historical/current searches and direct live WRS (14,045 entries) yielded no matching moving-window polynomial factor-incidence normality and gcd classification. No first generic sieve/Poisson model claim.
