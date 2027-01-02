# Verification

**Status:** All three domain obstructions have complete prose proofs, independently internally audited; external review and originality priority remain provisional. No Lean or formal certificate claimed.

## Exact mathematical audit

Frozen complete proof note 11,729 bytes, January 2, 2027 UTC. Three independent full mathematical checks:
- Root: FULL PASS, covering quantum/Weyl domains, exact trace-one element and coefficient-center recovery, modular Casimir p-power deformation, and localization contraction of the derivation-stable specialization ideal.
- Jordan lane: FULL PASS. Verified all characteristics including characteristic two, trace one, approximate projector, exact scalar center and trace ring, stable sP contraction. Independently identified a different discriminant-specialization obstruction.
- Matroid lane: FULL PASS, as independently reported to root.

The manuscript preserves the exact frozen mathematical proof. The third case explicitly does not assert a globally symplectic bracket on the enlarged center. No automatic domain-transfer Poisson compatibility is used.

## Source and originality

- Braun–Brown–Yakimov context: Brown–Yakimov 2018 arXiv:1702.04305v4 Section 3.8(a) and BY2024 arXiv:2211.11660 (Poisson trace orders), Theorems 3.2 and 4.2. Classical Azumaya quantum/Weyl families and Poisson-derivation mechanisms are credited, not claimed novel.
- Kaledin, arXiv:math/0310173v1, Theorem 1.5 (published 2009): characteristic-zero normalization preserves Poisson structures. The new normal-center obstruction concerns positive characteristic only.
- Exact internal predecessor split-order manuscript at immutable main 3faae229205e9dcc3f3d2e005f859240c7128e9e, research entry 1364 companion Poisson-Trace-Ring-Contraction-Exact-Derivation-Invariance-Lifting-Obstructions. That manuscript is explicit that its counterexamples are split prime orders, not domains.
- Previous full untruncated live Algebra tree checked at f56fbb5871c46190e6f3f52fe47d5babb39d2586 (3,887 entries), with separate final direct parent folder check at 3faae229205e9dcc3f3d2e005f859240c7128e9e. The final listing showed only the predecessor split Poisson companion; no domain Poisson companion. Root independently confirmed latest main and nonduplication.
- Fresh targeted rolling 90-day and older primary literature searches for Poisson trace rings, lift obstructions, PI domains and normalization found the adjacent results above, not these coordinated domain constructions. Priority provisional; not a claim of resolution of an explicitly stated numbered conjecture.

## Exact artifact build

paper.tex 15,957 bytes, SHA256 7ead8f8cc4b2819881413c9d5f51f37459b237d0672816b5da9493253cab9b5f.
paper.pdf SHA256 ef838bc62194f42024e33db95d79224b6a5d39addd7f0973390a8d5c40f7d5a7.

Two successful pdfTeX 1.40.26 passes using TeX Live 2025 prebuilt format. Five letter pages; final run reports no warnings, overfull or underfull boxes. All rendered pages visually inspected. Initial font-map problem from section-sign was corrected editorially by spelling Section. Standard rebuild:
```sh
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
pdflatex -interaction=nonstopmode -halt-on-error paper.tex
```
