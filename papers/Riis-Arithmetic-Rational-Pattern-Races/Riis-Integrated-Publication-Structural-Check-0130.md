# Integrated Riis manuscript structural verification (23 Dec 2026)

The publication-lane source is split into three files:
- Riis-Q1-Q2-Rational-Decision-Integrated-Publication-Review-0128.tex, 21,898 bytes
- riis-rational-proof.tex, 18,501 bytes
- riis-p16-finite-proof.tex, 22,715 bytes

Complete reads (no truncation) reconstructed the 63,050-character flattened manuscript by replacing the two input commands. All 20 labels unique, every ref/eqref resolves, all citation keys present in bibliography, and LaTeX environment begin/end nesting balanced. The full rational proof body is byte-for-byte the original 0103 proof after mechanical label prefixing and citation-key normalization; the final p16 finite proof is byte-for-byte 0119 after mechanical labels, two manual formula tags P1/P2 (avoiding duplicate global equation numbers), updated heading/mean-injectivity crossreference, and a trailing newline. The arithmetic case assembly is directly preserved from 0017 with updated explicit theorem labels and precise distinction between complete authoring-lane replays and independent mathematical/code audit/reducer checks. No numerical or mathematical premise changed.

The main body explicitly uses the companion case proofs and supporting p16 lemmas, included as exact supplementary packets. Supplement manifest Riis-Integrated-Supplement-Manifest-0129.md; file manifest RIIS-SUPPLEMENT-FILES-0129.tsv, pinned 892b99e906e9cee88f24f7e66297bc489c41af81, 19 dirs / 200 files / 5,483,421 bytes. Includes nested p16 one-residual 0048, all arithmetic cases, source originals, optional local-measure packet marked not needed. Primary Riis v1 Section 14 Questions 1/2 and Theorems 6/7 checked: positive witnesses and earlier exclusions credited, Bansal cubic exclusion credited.

This is editorial structural verification by the integrating worker, not fresh independent mathematical audit, compiler run, or external review. Root should compile three source files from one directory and visually review, then arrange independent integration review. Prior component mathematical audits and exact checker outputs remain in immutable supplement. No external submission.
