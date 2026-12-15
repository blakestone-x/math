# Moonshot research · 14 December 2026

**Research drafts for independent review** · [Quantum-code covers](papers/Bicycle-Covers.pdf) · [Fractional deletion bounds](papers/Deletion-Packing.pdf) · [Two-deletion lists](papers/RankLists.pdf) · [Correction to R19](papers/Erratum.pdf) · [Archive index](#research-archive)

The papers, calculations and adversarial reviews in this collection were developed with AI. Independent checks in the records refer to separate derivations or implementations within that process. External peer review and historical priority remain open. The results below are the claims of the manuscripts. Earlier notes include unsuccessful approaches.

## What changes when a quantum code gets larger?

Distance is the smallest number of qubits on which an undetectable logical error can act. A graph cover copies each local check while changing how copies connect. [Distance distortion in bivariate bicycle covers](papers/Bicycle-Covers.pdf) finds that two choices of connections on **the same enlarged lattice** can have radically different consequences.

| Construction | Physical qubits | Logical qubits | Distance |
|---|---:|---:|---:|
| Base | 9,126 | 4 | 26 |
| Seven sheets, first lift | 63,882 | 28 | 6 |
| Seven sheets, second lift | 63,882 | 4 | 182 |

Both lifts use the same projection. Only two terms in one check polynomial change. The logical dimensions differ. See the [construction and proof](distance/quantum/same.tex). The large distances come from the proof. The [replay](R2-replay.txt) checks the algebra and includes separate exact searches on smaller codes. There is no hardware or decoding-threshold claim here.

### Fixed-degree classification

Consider connected covers induced by finite abelian group quotients in binary bivariate bicycle codes. Each check polynomial has three terms mapping bijectively onto its base support. Both codes encode at least one qubit. Write $h$ for the number of sheets, $d$ for the base distance, and $d_h$ for the cover distance. The [classification](distance/quantum/classification.tex) takes extrema of $d_h/d$ over this class for each fixed $h\ge 2$.

| Degree | Infimum | Supremum | Can $d_h$ stay bounded as $d$ grows without bound? |
|---|---:|---:|---|
| Odd | 0 | $h$ | Yes |
| Even with an odd prime factor | 0 | Unbounded | Yes |
| Power of two | 0 | Unbounded | No |

* For odd degree and **equal logical dimensions**, the known interval $[1,h]$ applies. The odd-degree infimum in the table allows the dimension to change.
* For even degree both ratio extremes are approached with four logical qubits at both levels.
* Whenever bounded cover distance is possible, the paper constructs families with $d_h=6$ and $d$ of order $\sqrt n$ in the base block length. [Six is a sharp floor](distance/quantum/sharpness.tex) once $d\ge 6$.
* For powers of two the [comparison theorem](distance/quantum/subtransfer.tex) gives $(d/C)^{1/\alpha}\le d_h\le Ch d^\alpha$ for an absolute constant $C$ and $\alpha<2.935$. The optimal exponent remains open.

[Symons, Rajput and Browne](https://arxiv.org/abs/2511.13560) posed the conjecture and proved the odd-degree guarantees. [Chen-chy's counterexamples and bounds](https://github.com/Chen-chy/bb-double-cover-distance-counterexamples) already show both failures for double covers. That project's D01 studies related trinomials and its Chapter 3 supplies a method used in the comparison. The contribution proposed here is the fixed-degree classification, sharp floor, constructions and strengthened comparison. We make no claim to the first counterexample.

**Design use.** For the paper's specific trinomial family, [screen.py](distance/quantum/screen.py) computes a polynomial gcd over the binary field. Positive gcd degree signals distance six. Zero degree gives the distance $2\min(D,E)$ under the hypotheses of the exact parameter test. Arbitrary check polynomials require separate analysis.

## Deletion channels

* [Exponential accuracy of fractional packing and covering bounds](papers/Deletion-Packing.pdf) addresses [Cullina and Kiyavash, §III-B](https://arxiv.org/abs/1405.1464). For one binary deletion the proposed fractional packing estimate is $P_n=2^n/(n+1)+O((3/2)^n)$. The sharper base uses a finite rational calculation. A separate analytic bound gives $O(1.565^n)$ for the error. Exact integral code size remains open.
* [Two deletions with an unchanged binary prefix](papers/RankLists.pdf) appends $3\log_2 n+O(1)$ bits and decodes to at most two candidates in linear word-RAM time. The [codec](rank-lists/codec.py) is a reference implementation. The [test](rank-lists/test_codec.py) compares complete candidate lists for 848,340 distinct received traces summed over payload lengths 2 through 11. Worst-case **unique** decoding at this redundancy with the literal prefix remains open. The paper discusses the earlier list bound of [Guruswami and Håstad](https://arxiv.org/abs/2007.10592).
* [Circular checks](papers/Circular.pdf) and the [improved construction](papers/Exchanged-Circular-Checks.pdf) give sublinear alphabet bounds for a restricted gap check. Their scope is the singleton-flank model.
* The [earlier explicit edit-code project](../explicit-edit-codes/) includes the [R3 priority audit](../explicit-edit-codes/r3-audit/). Credit for the explicit leading coefficient $2t-1$ belongs to Eyal En Gad. R4 records further qualifications. Do not infer priority from the early drafts.

## Reproduce the lead results

Run from this directory with Python 3.10 or later, assertions enabled, and standard shell utilities. The TeX builds need pdfLaTeX with Latin Modern and the packages listed in the source.

```sh
sha256sum -c SHA256SUMS
python3 -B distance/reproduce.py
python3 -B rank-lists/test_codec.py | diff - rank-lists/codec.log
(cd distance && for paper in Bicycle-Covers Deletion-Packing; do
    pdflatex -halt-on-error "$paper.tex" && pdflatex -halt-on-error "$paper.tex"
done)
```

[Quantum manuscript source](distance/Bicycle-Covers.tex) · [Fractional packing source](distance/Deletion-Packing.tex) · [Rank-list source](rank-lists/RankLists.tex) · [Algebra review](distance/quantum/final_referee.md) · [Transfer review](distance/quantum/subcubic_review.md)

A useful independent audit would reconstruct the repeated-root steps in the even-degree examples, verify the support estimates in the power-of-two comparison, and rederive the rational block calculation in the deletion paper. Finite runs cannot establish asymptotic statements.

## Research archive

These 33 ZIP files preserve successive studies, including overlapping material, mathematical reviews, source, data and negative results. R3 is already in the repository. Later corrections take precedence over earlier drafts. In particular, [the R21 erratum](papers/Erratum.pdf) replaces a phase used in R19's secondary four-color argument. It gives a length-14 counterexample and a repair. The main five-color certificate is unaffected.

| Study | Scope |
|---|---|
| [R1](archive/R1.zip) | Explicit edit codes, growing spans, Ingleton and anytime methods |
| [R2](archive/R2.zip) | Quantum covers, fractional deletion bounds, reversible seeds and reviews |
| [R3](../explicit-edit-codes/r3-audit/) · [R4](archive/R4.zip) | Priority audit, finite constructions and evidence |
| [R5](archive/R5.zip) · [R5 capped](archive/R5c.zip) · [R6](archive/R6.zip) | Separated deletions, capped edit codes and profile hashing |
| [R7](archive/R7.zip) · [R8](archive/R8.zip) | Interval checks, mutual coloring and uniform setup |
| [R9](archive/R9.zip) · [R10](archive/R10.zip) · [R11](archive/R11.zip) | Quantiles and connectivity of Varshamov–Tenengolts classes |
| [R12](archive/R12.zip) · [R13](archive/R13.zip) | Transition checks, sharp threshold and additive obstruction |
| [R14](archive/R14.zip) · [R15](archive/R15.zip) · [R16](archive/R16.zip) | Local limits, fixed-zero cases and adaptive checks |
| [R17](archive/R17.zip) · [R18](archive/R18.zip) | Interior rigidity, physical moves and recurrence |
| [R19](archive/R19.zip) · [Erratum](papers/Erratum.pdf) | Five-color certificate and correction to secondary claim |
| [R20](archive/R20.zip) · [R21](archive/R21.zip) | Sparse transfer and spacing improvements |
| [R22](archive/R22.zip) · [R22b](archive/R22b.zip) · [R23](archive/R23.zip) | Balanced words, breakpoint failure and factorization barrier |
| [R24](archive/R24.zip) · [R25](archive/R25.zip) · [R26](archive/R26.zip) | Prefix constructions, clique grids and simultaneous deletion cliques |
| [R27](archive/R27.zip) · [R28](archive/R28.zip) · [R29](archive/R29.zip) | Rank localization, fixed profiles and linear gap bounds |
| [R30](archive/R30.zip) · [R31](archive/R31.zip) | Circular checks and improved exponent constant |
| [R32](archive/R32.zip) | Systematic list decoding, implementation, collisions and reviews |

**Archive conventions.** These are public research editions. Original directory names, draft labels and local references may reflect earlier circulation. Operational checkpoints, personal metadata, prebuilt executables, build caches and a third-party paper are omitted. Consult the cited originals for outside work. The manifests cover the distributed files. The 68 PDF entries include repeated versions. The primary manuscripts control over scratch fragments. Some inherited dependency copies require the original layout file, and the exploratory R10 file `adjacent_vt.tex` has a TeX error. Use the compiled R10 manuscript and its source under `manuscripts/`. The release checks covered archive integrity, the lead scripts and the R32 default replay. The full historical collection has not been independently rerun.
