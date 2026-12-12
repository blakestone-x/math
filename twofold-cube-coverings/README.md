# Multiple coverings of the binary cube

**12 December 2026 · AI-generated proofs for review.** Each closed radius-one Hamming ball must contain at least two distinct codewords. The [initial two-page manuscript](Coverings.pdf) and [source](Coverings.tex) give six lower bounds. The [antipodal extension](extensions/proof.md) improves four of those bounds and treats ten additional even lengths. All assertions concern lower bounds. The minima remain undetermined here.

For every even $n\ge8$, the extension proposes

$$
K(n,1,2)/2^n > 6/(3n+2) + 1/n^3.
$$

This would strictly improve the rounded [Yang general formula](https://severinvisionary.github.io/oeis-a004045/) for every even length from 10 onward. At length 8 the finite argument matches Yang's stronger separate bound of 61. No claim of global priority is made.

| Length | General formula | Initial manuscript | Extension |
|---:|---:|---:|---:|
| 8 | 60 | — | 61 |
| 10 | 192 | 195 | 195 |
| 12 | 647 | 649 | 653 |
| 14 | 2,235 | 2252 | 2,252 |
| 16 | 7,865 | 7880 | 7,902 |
| 18 | 28,087 | 28223 | 28,224 |
| 20 | 101,476 | 101608 | 101,788 |
| 22 | 370,086 | — | 371,322 |
| 24 | 1,360,315 | — | 1,363,255 |
| 26 | 5,033,165 | — | 5,045,398 |
| 28 | 18,728,056 | — | 18,758,028 |
| 30 | 70,026,641 | — | 70,155,979 |
| 32 | 262,957,182 | — | 263,281,443 |
| 34 | 991,146,300 | — | 992,583,933 |
| 36 | 3,748,335,095 | — | 3,752,006,258 |
| 38 | 14,217,822,773 | — | 14,234,442,833 |
| 40 | 54,074,342,350 | — | 54,117,426,638 |

The argument bounds the squared covering excess in two directions. The upper bound charges for odd and even excess separately. The lower bound uses the signed spectrum of the product of the antipode and the closed-ball operator. The [higher-multiplicity result](extensions/multiplicities.md) uses a simpler quadratic and a second parity count.

## Reproduce

Use Python 3 with assertions enabled. The following exact checks need only its standard library.

~~~sh
python reserve.py
cd extensions
python bounds.py
python direct.py
python exact.py
~~~

[Finite margins](extensions/bounds.txt) · [Higher multiplicities](extensions/checks.txt) · [First draft verification](certificate.txt)

For the separate reconstruction of the first six witnesses run check.py from the parent directory with NumPy, SciPy and SymPy. Floating point selects candidate linear inequalities, after which all multipliers are checked over the rationals. The extended argument verifies two calculations of each gap. The general estimate is an analytic argument, with no inference from the finite table. No proof assistant or external referee has certified these drafts.
