# Multiple coverings of the binary cube

**12 December 2026 · AI-generated proofs for review.** Each closed radius-one Hamming ball must contain at least two distinct codewords. The [initial two-page manuscript](Coverings.pdf) and [source](Coverings.tex) give six lower bounds. The [antipodal extension](extensions/proof.md) improves four of those bounds and treats ten additional even lengths. All assertions concern lower bounds. The minima remain undetermined here.

**Weighted extension.** The [new three-page note](weighted/Weighted.pdf) improves the two guaranteed asymptotic gain coefficients from $8/3$ and $32/9$ to $4$ and $16/3$ for lengths congruent to zero and two modulo four respectively. Gains are measured in units of $2^n/n^3$ above the real-valued parity formula. The [proof and checks](weighted/README.md) treat all fixed even multiplicities, with 54 exact finite calculations. The weighted test improves 14 of the 17 earlier twofold entries through length 40. The strongest bounds at 8 and 12 still come from the earlier test.

For every even $n\ge8$, the extension proposes

$$
K(n,1,2)/2^n > 6/(3n+2) + 1/n^3.
$$

This would strictly improve the rounded [Yang general formula](https://severinvisionary.github.io/oeis-a004045/) for every even length from 10 onward. At length 8 the finite argument matches Yang's stronger separate bound of 61. No claim of global priority is made.

| Length | General formula | Initial manuscript | Extension | Weighted | Best here |
|---:|---:|---:|---:|---:|---:|
| 8 | 60 | — | 61 | 60 | **61** |
| 10 | 192 | 195 | 195 | 195 | **195** |
| 12 | 647 | 649 | 653 | 652 | **653** |
| 14 | 2,235 | 2252 | 2,252 | 2,254 | **2,254** |
| 16 | 7,865 | 7880 | 7,902 | 7,903 | **7,903** |
| 18 | 28,087 | 28223 | 28,224 | 28,252 | **28,252** |
| 20 | 101,476 | 101608 | 101,788 | 101,822 | **101,822** |
| 22 | 370,086 | — | 371,322 | 371,631 | **371,631** |
| 24 | 1,360,315 | — | 1,363,255 | 1,363,736 | **1,363,736** |
| 26 | 5,033,165 | — | 5,045,398 | 5,048,857 | **5,048,857** |
| 28 | 18,728,056 | — | 18,758,028 | 18,764,183 | **18,764,183** |
| 30 | 70,026,641 | — | 70,155,979 | 70,195,804 | **70,195,804** |
| 32 | 262,957,182 | — | 263,281,443 | 263,358,567 | **263,358,567** |
| 34 | 991,146,300 | — | 992,583,933 | 993,055,366 | **993,055,366** |
| 36 | 3,748,335,095 | — | 3,752,006,258 | 3,752,974,893 | **3,752,974,893** |
| 38 | 14,217,822,773 | — | 14,234,442,833 | 14,240,163,637 | **14,240,163,637** |
| 40 | 54,074,342,350 | — | 54,117,426,638 | 54,129,711,491 | **54,129,711,491** |
| 42 | 206,158,430,208 | — | — | 206,427,694,706 | **206,427,694,706** |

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
