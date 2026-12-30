# Verification (30 December 2026)

Two independent mathematical audits passed both frozen derivations (12,798 and 10,735 bytes). They independently checked:
- Source regular monomial patterns, commuting permutations and simultaneous diagonal normalizer; polynomial coefficient-field descent and the block-scaling linear assembly.
- Generic independent pairs via Grassmann incidence dimensions, nonzero minor polynomial descent, unique high-multiplicity eigenvalue in the base field, transverse rank space and scalar-complement splitting, and independent triangular diagonalizable trace-prescribed summands.
- Coprime block induction over nonsplitting fields; high-characteristic finite bad-locus Nullstellensatz and noncommutator pentadiagonal Fiedler partition with explicit cyclic spacing.
- The distinction between arbitrary characteristic zero, sufficiently large positive characteristic noncommutator branch, and commutator branch with characteristic greater than matrix size.

No Lean formalization or external referee review is claimed.

## Exact prior/source audit

- [Vitas arXiv:2612.07291v1](https://arxiv.org/html/2612.07291v1): Theorem 1.1 gives the full asymptotic complex result; Propositions 2.1–2.3 give block assembly and complex regular witnesses. Lemma 3.1 explicitly uses Jordan normal form. These mechanisms are directly credited; the new arguments are monomial field descent and nonsplitting-field rational block partition.
- [Vitas arXiv:2108.00539v1](https://arxiv.org/html/2108.00539v1): Corollary 1.2 includes all trace-zero finitary matrices over arbitrary infinite fields; the remaining noncommutator case was explicitly left open there. The later complex theorem already settles the complex finitary case.
- [He WRS-P006112-v1](https://worldresearchstate.com/research/papers/WRS-P006112/v/1/): actual summary and Theorems 1–2 give sharp grouped cyclotomic exception count and the smaller explicit complex cutoff, not the arbitrary-field descent. The cutoff is credited, not claimed here.
- [Fiedler, Linear Algebra Appl. 372 (2003), 325–331](https://doi.org/10.1016/S0024-3795(03)00548-2): arbitrary-field pentadiagonal companion similarity, used for the positive-characteristic noncommutator case.

Earlier exact own-repository source-ID and title searches returned no matching work. Live WRS returned the aforementioned He complex cutoff paper; its exact scope was reviewed. Focused historical/current searches for asymptotic L'vov–Kaplansky over arbitrary nonsplitting fields returned the complex source and standard companion machinery, not the new arbitrary-field theorem. These results establish scope distinction in the sources checked, not exhaustive bibliographic priority.

Rebuilt with two pdfLaTeX passes, six pages, no warnings or overfull boxes; all pages visually inspected.

**Priority correction (December 30, 2026).** Qiyue Tang’s [November 8 preprint, Theorem 1.1](https://hexagonmath.org/2611.00206v2) already reports the broader all-field asymptotic image classification, even on traceless inputs. The present result is an independent proof via rational block splitting and monomial descent for the stated field class. The explicit degree-dependent cutoff is under separate comparison with Tang’s threshold; no priority or improvement claim is made for the classification itself.

