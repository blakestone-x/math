# Verification and corrections

Dated 26 December 2026. The paper is an internally reviewed research draft. Priority is provisional. Neither external peer review nor a formal verification of the complete theorem has taken place.

## How to replay

Run from this project directory with assertions enabled. The exact main test and graph tool use only Python's standard library. The independent oracle uses SymPy, and the numerical experiments use NumPy. The recorded run used Python 3.12.14, SymPy 1.14.0 and NumPy 2.3.5.

```sh
sha256sum -c SHA256SUMS
python -B cutoff.py
python -B check.py
python -B independent.py
OPENBLAS_NUM_THREADS=1 python -B experiments.py
(cd formal && lake build)
mkdir -p build
pdflatex -halt-on-error -output-directory=build paper.tex
pdflatex -halt-on-error -output-directory=build paper.tex
```

See [Lean scope](formal/README.md) for dependency details. The PDF was built twice with pdfLaTeX. A rebuild may have different PDF metadata. The supplied checksum identifies the committed PDF.

## Finite tests

| Check | Results and limitations |
|---|---|
| [Exact suite](check.py) and [output](check.txt) | All 771 connected labelled supports on two through five total vertices, root fixed. The graph comparisons used explicit edge reachability, brute cycle sets and their full binary closure. 7,177 comparisons cover unit budgets, sampled integer prices including zeros, and irregular families. We did not enumerate all price schedules or all weights. |
| Adaptive exact decoder | 3,107 fits with 32,797 predictions at the unmeasured load $7/3$. Several small systems were fully checked on all allowed subsets, plus sampled larger systems. Magnitudes and signs are sampled or specified. The 12-sensor dense demonstration used 78 groups out of 4,095. Each queried group used two scalar readings. |
| Universal root | All labelled sensor graphs on 3, 4 and 5 sensors, at $k=n-1$. Exact recovery always holds. Positive limiting ambiguity matched direct Hamiltonian path enumeration on 4 of 8, 34 of 64 and 633 of 1,024 graphs. The reduction in Corollary 6.2 is the general proof. |
| [Independent oracle](independent.py) and [output](independent.txt) | A separate implementation uses exact SymPy inverses of regularized Gram matrices. 110 of the 120 systems fail row diagonal dominance. All 1,920 additional predictions passed. Another 120 cases compare weighted and irregular families with subset and ordered path enumeration. |
| [Numerical experiments](experiments.py) and [output](experiments.txt) | 35 folded pairs, 15,732 proper-subset comparisons and 76 block-moment comparisons. For the folds, local differences and errors in the sharp inverse gap were below $10^{-12}$. The three-cluster example keeps the full gap $1/4$ while its maximal zero-load local discrepancies decay with the predicted powers. Double precision and finitely many loads do not establish a universal inequality. |
| [Lean](formal/README.md) | Six scalar inversion statements and three propagation statements passed the Lean kernel. The bridge from the graph to the formal hypotheses and the extremal construction are mathematical arguments in the paper. |

## Adversarial review record

Three independent research agents challenged the mathematical arguments and comparison with existing work. These are internal checks, with shared access to the parent project's definitions.

* The reconstruction reviewer rederived both surviving obstructions, the chord splitting and candidate-sign algorithm, checked the asymptotic argument and ran the second exact oracle. The reviewer also checked the polynomial sweep against explicit panels.
* The extremal reviewer checked the path and cycle folding, including the one-central-site limit, exact support restoration, the union of limiting supports, both Markov estimates, and the grouped lower bound. This reviewer independently replayed the Lean files.
* The literature reviewer compared the draft to prior scalar network measurements, sparse edits, principal minors and established moment duality. The reviewer also checked the growing-size proof, the graph reduction and the numerical constants used in the approximation formula's source.

### Corrections adopted

1. An earlier change-of-root illustration used a triangle with an attached two-edge path and $k=2$. At the off-cycle root the opposite triangle edge was invisible. That failed to isolate a purely sign-based obstruction. Example 5.3 now uses a square and a three-edge path. The checker explicitly verifies visibility of every edge at both roots.
2. Recovery after one load on triangle-free supports is only up to switching and normalization. The tied-profile obstruction concerns the two parameters of a known ratio. Both qualifications are explicit in the manuscript. The unrestricted one-level assertion is false, with exact counterexamples in Section 3.
3. The decoder yields a polynomial-size representation for evaluating a requested entry. Printing an exponential transcript would take exponential output time. The auxiliary Hamiltonian circuit reduction starts with at least three vertices.
4. The moment-duality citation now points to [Wu and Yang (2.9) and Theorem 2.2.1](https://arxiv.org/abs/2104.07317v2), which state the factor two and the weights explicitly. The proof and constants in the manuscript did not depend on a normalization from a different source.

The final round examined the three TeX files at the pre-clarification SHA-256 values below. After that round the ratio wording, graph reduction's input size, output-size convention, a scope qualifier and the prior-art references were clarified. The independent script was reformatted for replay. The source hashes in [SHA256SUMS](SHA256SUMS) identify the released versions. [Follow-up bounds](extensions.md) are separate from the manuscript audits.

```text
36400a45ba89faa3737ab2e79bbe2308c647dfeabca352ef1e4e865eb8f55323  paper.tex
dab24cc2b388b8b2c36fd665d30c0ccf24dd851b3557a839fd6403ffa8b04a13  decoding.tex
bd6d0718548e193aa7cf92f076be57d3e7060c54920b50aced661c9b436e5299  robustness.tex
```
