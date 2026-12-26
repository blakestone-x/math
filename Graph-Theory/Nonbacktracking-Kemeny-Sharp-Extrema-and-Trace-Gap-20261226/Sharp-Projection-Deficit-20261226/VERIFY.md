# Verification and adversarial review

**26 December 2026.** The [paper](paper.pdf) is a proposed proof. Its lower bound uses finite exact calculations in Sections 3 and 4. Neither the numerical experiments nor Lean alone proves the expansion. The 32-slot optimization is separate from the lower bound.

## Reproduction

Use Python 3.12 with [these dependencies](requirements.txt). The programs use no external data or services. Run from this directory, keeping assertions enabled.

```bash
sha256sum -c SHA256SUMS
python3 -m venv /tmp/projection-venv
source /tmp/projection-venv/bin/activate
python3 -m pip install -r requirements.txt
./verify.sh
python3 reviews/referee-huffman.py
./build.sh
```

[Recorded output](checks.txt) uses Python 3.12.14, NetworkX 3.7, NumPy 2.3.5 and SymPy 1.14.0. The last digits of floating-point diagnostics may depend on the linear algebra library. The PDF and both diagrams were built twice with identical SHA-256 values using pdfLaTeX, TikZ, the standalone class, Latin Modern and Poppler. Other TeX releases may change PDF bytes. [Lean reproduction](lean/README.md) is separate.

## Proof-critical calculations

1. [Endpoint inequalities](endpoint_certificate.py) clear denominators and expand over the integers after substituting nonnegative variables for degree and multiplicity increments. These are polynomial identities covering unbounded degrees. [The second calculation](independent_polynomial.py) constructs the expressions from the underlying resistances in a rational polynomial ring. Both give 135 positive coefficients at each of four single-link corners, then 209, 204 and 2151 for the parallel cases. Neither calculation found a negative coefficient. Section 3 handles limiting zero denominators separately.
2. [The first enumeration](terminals.py) uses only the Python standard library. It works on the suppressed multigraph with a grounded rational inverse. It checks 33,991 cases after ordering nonroot degrees, retaining ties. [The second](independent_terminals.py) uses the graph atlas for simple supports, automorphisms to handle multiplicities and roots, and a fraction-free inverse after inserting the required subdivision vertices. It finds 4,972 rooted isomorphism classes. The expanded check also compares to actual weighted tree enumeration for core orders two and three.
3. Both computations give the same six rational minima and counts after weighting the cases to recover labeled rooted configurations. The label includes the choice of the unique attachment vertex. These totals do not count graphs of the final walk's order. The parameters come from the analytic cutoff. Arbitrary extra subdivisions are handled by the monotonicity argument in Section 4.

| Core order | Maximum extra links | Ordered computation | Rooted classes | Labeled rooted configurations | Minimum |
|---:|---:|---:|---:|---:|---:|
| 2 | 6 | 5 | 5 | 10 | 121/100 |
| 3 | 5 | 36 | 36 | 180 | 28/25 |
| 4 | 4 | 272 | 182 | 3624 | 1677/1444 |
| 5 | 3 | 2194 | 822 | 77410 | 7817/5292 |
| 6 | 2 | 18495 | 3149 | 1696188 | 15996860/8537907 |
| 7 | 0 | 12989 | 778 | 1994272 | 7291/3380 |
| **Total** | | **33991** | **4972** | **3771684** | **28/25** |

The minimizing core has one link from the attachment to each other vertex and two links between those vertices. Equation (9) requires only $5/6$ before the strict margin. The calculation uses the exact value $28/25$ to keep the separation explicit.

## Additional exact calculations and diagnostics

* [Integer partitions](prefix_partitions.py) check 43,787 partitions across sizes up to 32, including 8,348 at the root. [Forest recursion](prefix_forest.py) instead peels off one child at a time. [Huffman minimization](huffman.py) uses the 5,604 partitions of 30 and Goubko's theorem. All give $31601/8448$ for the prefix cost. The first reports three rooted shapes that are rerootings of one tree. The comparison with $49/8$ is independent of optimality.
* [Direct arc equations](refinement_check.py) give the exact tree identity on the 47 unlabeled trees of orders two through eight after completing their leaves to triangles. [A second test](prefix_forest.py) and [the examples](examples.py) each solve seven explicit instances. They use rational hitting systems and centered arc inverses. The examples also evaluate the recursive cut sum at orders $10^3$ through $10^{12}$, using floating point to display residuals and logarithms. These are constructed graphs. No exhaustive search of all large graphs is claimed.
* [Huffman checks](huffman.py) compare both weighted distance objectives against exact all-pairs distances on all 13,187 unlabeled trees of orders two through fifteen, covering 373 degree multisets. The [reviewer's program](reviews/referee-huffman.py) sums cut products independently for the 13,186 trees of orders three through fifteen.
* [A floating-point diagnostic](atlas.py) compares killed arc equations, the projected inverse and both minimum-energy systems for 3,960 targets on 578 eligible atlas graphs through order seven. The maximum discrepancy was below $1.1\cdot10^{-15}$. The comparison tests normalization.

## Who checked what

The reviews are internal AI-assisted mathematical audits. Three reviewers also contributed arguments or independent programs. A fourth reader started without the development history, assessed the assembled lower and upper bounds, and subsequently reviewed the refinements.

| Review | Focus |
|---|---|
| [Network](reviews/network-integrated.md) · [refinement](reviews/network-refinement.md) | Ranked quotient, extra leaves, dense-core charges, logarithmic term, an independent triangle-target argument and restricted edge contractions |
| [Walk](reviews/walk-integrated.md) · [refinement](reviews/walk-refinement.md) | Poisson boundary, component accounting, leaf and depth estimates, constant-order terms and the improving grouping |
| [Inequalities and sources](reviews/prior-integrated.md) | Incidence inequalities, finite cutoffs, metric theorem normalizations and reconstruction of the polynomial test |
| [Fresh review](reviews/fresh-referee.md) · [prefix](reviews/fresh-prefix.md) · [Wiener reduction](reviews/wiener.md) | End-to-end challenge, independent arc diagnostics, alternate derivation of the constant term, prefix partitions and Huffman transfer |

The reviews found no outstanding proof gap. The original code comment on a split link had the direction reversed. The comment now agrees with its unchanged formula. The text now explicitly handles loops in the metric identity and the root in the first distance layer. A shorter chord estimate replaces the equivalent convexity argument in one review.

Additional derivations include a [finite proof of the bridgeless tau inequality](reviews/tau-finite.md), [metric identity and credit](reviews/tau-identity.md), [endpoint algebra](reviews/endpoint.md), [alternative switching argument](reviews/bridges.md) and [tree count](reviews/branch-kraft.md). These notes use local notation. The manuscript specifies the exact argument relied on, including which charges are reserved.
