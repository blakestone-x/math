# Search decisions for circulants · 23 December 2026

## Scope and prior work

I kept the numerical undirected degree–diameter question and discarded the directed leading coefficient. I checked arXiv for “degree diameter”, “circulant” with “diameter”, “symmetric bases” and “cyclic” with “postage”. I also checked Crossref, Semantic Scholar, OpenCitations, DataCite, the AIRR catalogue and GitHub issues, pull requests and repositories. The [source audit](fixed-audit.md) names the closest matches. All priority conclusions are provisional.

- [BEL, Theorems 7–8](https://arxiv.org/abs/1506.04962v3) use signed labels with distinct directions. For diameter three they give $7/125$ for the lower limit and $57/1000$ for the upper limit.
- [CSLib #15282](https://github.com/cslib-community/cslib-frontier/pull/15282) treats general directed orders. Its label count already uses the $k^2\log k$ scale. [Madrigal](https://airr.science/papers/ARR-2026-2QBTAXJ71M8D2RG4/versions/v1/) treats directed orders and proposes the symmetric extension. [Jia and Shen](https://arxiv.org/abs/2612.35261v1), building on Davis with Codex, determine the directed coefficient. Their witnesses have sparse mixed sums, so simply adding their negatives offers no matching argument.
- A second search in PR titles and bodies changed the assessment. [Truth Mines #236, 12 December](https://github.com/tomato414941/truth-mines/pull/236) already gives the large-diameter exponential rate $e$ for **both** versions. Its proof already uses polynomial directions, collision counting and greedy translates. [#892, 20 December](https://github.com/tomato414941/truth-mines/pull/892) proves existence of the fixed-diameter undirected limit and identifies a supremum over signed covers. This supersedes the initial inference from arXiv and AIRR alone.
- [CSLib #15698, 12 December](https://github.com/cslib-community/cslib-frontier/pull/15698) has a seven-label construction modulo 168 and an eight-label construction modulo 255. The latter combined with #892 sets the comparison at $255/4096$. It would be misleading to compare only to BEL or only to the earlier odd-degree bound.

## Experiments

**FAILED.** First I tested small signed covers with $h+2$ labels, including zero and an involution, trying to violate the proposed size benchmarks by direct construction. I tried directed triples as a control and obtained covers of 17 and 18 residues with six labels. The directed case had already been overtaken by stronger results.

**FAILED.** Six-label triples modulo 100 and 101 passed the arithmetic tests and a first Lean implementation. Their coefficients $100/1728$ and $101/1728$ fall short of the later benchmark. Straight swap searches that stopped at the first infeasible modulus also missed sparse successes.

**LEAN-VERIFIED.** A solution must hit zero. I fixed the signed relation $1+b-(b+1)=0$ and searched for four further positive representatives. The first profitable modulus for seven labels must exceed $14^3\cdot255/4096=170.830078125$. The search found a witness at 171. The restriction can miss solutions. I make no maximality claim. [seeds.py](seeds.py) reorders the search to start near $w/6$ and independently counts every representation. It also tests the carry formulas, including negative intermediate values. [Exact.lean](Exact.lean) proves the first family for both degree parities.

After finding the list, I repeated searches with “171/2744”, “255/4096” and “circulant”, “symmetric triple” and “cyclic”, “signed triple” and “diameter”, and checked the CSLib and Truth Mines results separately. I found no previous stronger guarantee in these searches. Failure to find a PR by a coefficient alone is weak evidence because the same number may be written in a different form.

**Next test.** Investigate larger moduli with no unit in any signed zero triple. The search fixing the label 1 need not find them.

## Extending the gain to odd degrees

**FAILED** · Keeping order $171q^3$ with $q=360t+1$ cannot give odd degree. On an odd-order cyclic group every nonzero step pairs with a different inverse. Choosing $q$ even breaks the first digit formula since 360 ceases to be a unit.

**LEAN-VERIFIED** · To avoid using the external convergence theorem, change one radix to $q+1$. The last interpolation weight has to be integral without multiplying by a denominator. I searched sets of positive integers up to 300 in increasing order, retaining a candidate $y$ only if $y-x$ divides $x$ for every earlier $x$. The first six-entry list was $210,216,220,224,225,240$. Zero can be prepended. [mixed.py](mixed.py) and an independent test of 19,075 cases checked the new formulas before the Lean proof. [Mixed.lean](Mixed.lean) gives a finite bound with a large explicit additive loss. [Comparison.lean](Comparison.lean) gives the uniform asymptotic theorem and an explicit threshold for strict improvement.

I repeated the priority check after this change, including the coefficient, its decimal expansion, the signed labels, and undirected degree–diameter constructions in DataCite and GitHub. Queries with isolated integers often returned issues with those numbers, so I gave more weight to topic searches and the actual statements of #236, #892 and #15698. Some DataCite requests timed out. GitHub rejected one search syntax, so I reran the queries with the pull request filter. No retrieved source gave this coefficient or a stronger undirected result at diameter three. The priority assessment remains provisional.
