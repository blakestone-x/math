# Fibonacci return counts are strictly Stieltjes moments; two exact biased spectral thresholds

Answers Andrew Elvey Price's explicit Permutation Patterns 2023 question, p. 78, for OEIS A305573 (the p. 75 overview appears to contain an incorrect sequence ID). For labeled random Fibonacci-tree returns, all biases admit compactly supported, Hamburger-determinate Stieltjes measures. All interior biases have strictly totally positive Hankel matrices. The fair-count law has support `[0,27/4]`. In the biased probability model with plus probability `p`, the continuous interval is `[0,27*p*(1-p)^2/4]`, with exactly one extra atom for `p<1/3` or `p>2/3`, no atom at either threshold. The manuscript gives the exact density and atom positions and masses.

- [Manuscript (PDF)](manuscript.pdf) and [LaTeX source](manuscript.tex)
- [Exact checker](verify.py) and [output](verification.log). Run `python3 verify.py` (Python 3 standard library only). The checker independently counts labeled branches with integer weights for seven rational biases, including both critical biases and endpoints, and verifies 112 exact first-return and full-return identities through index 8 plus eight beta moment ratios. The proof is analytical and does not rely on those finite checks.
- Primary question: https://2023.permutationpatterns.com/p/elvey_price.pdf#page=78 ; sequence: https://oeis.org/A305573 ; source enumeration: https://arxiv.org/abs/1608.03522 ; Raney law: https://arxiv.org/abs/1211.7259 ; prior Hankel observations: https://arxiv.org/abs/2104.01644 .

The enumeration, fair generating function, Raney distribution, classical operator tools and previously studied escape threshold are explicitly credited as prior. The distinct result is the moment representation and full biased measure classification. Independently internally audited; external priority remains provisional, no external peer review or formal Lean claim. Developed with substantial AI assistance.

- [Lean finite positive-block and spectral-pole algebra](lean/README.md): 10 independently compiled declarations with exact threshold/pole/residue formulas. Infinite-dimensional spectral proof and renewal remain audited prose.


**Sharp converse:** [Root-only positivity for all target arrival sequences](AllTargetsRootOnlyMoments/README.md); every nonroot target has arbitrarily many negative Hankel directions even after shifting.


**Genuine returns from the first-triangle children:** [Exact positivity threshold for walks started at (1,2) or (2,1)](GenuineFirstChildReturns/README.md). Unlike root-to-target arrivals, these are Stieltjes/Hamburger exactly when p(1-p)≤1/9; fair leading 7×7 Hankel determinant of labelled counts is −246751836. No assertion about farther starts.


**Prior-art clarification:** Kalmár-Nagy’s 2006 paper (DOI 10.1088/0305-4470/39/20/L05) and 2010 MTNS proceedings paper ([PDF](https://www.conferences.hu/mtns2010/proceedings/Papers/359_404.pdf)) establish directed Husimi-cactus and rooted generating-function geometry. See the corrected genuine-first-child manuscript and its explicit attribution; these underlying structures are not new.
