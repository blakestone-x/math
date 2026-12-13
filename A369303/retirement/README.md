# Earlier singleton-8 tests in A369303

**13 December 2026 · AI-assisted proof proposal · The leading-8 bit remains open**

[Seven-page paper](proof.pdf) · [Editable source](proof.tex) · [Exact counts](verification.txt) · [Second count](checks.txt) · [Actual-seed replay](replay.txt)

Scott R. Shannon’s [A369303](https://oeis.org/A369303) starts with $1,2$. Every new output is the least unused positive integer containing the decimal word for the last digit two steps back joined to the previous leading digit. An initial zero drops out. See [OEIS revision 11](https://github.com/oeis/oeisdata/blob/main/seq/A369/A369303.seq).

Put $B=8T$. Use the eighth [boundary trial](../boundary/README.md) at $T=10^{29}$ with the exact holes inherited from the previous seven trials, or a sufficiently large true scale $T=10^k$. The transition begins at the first output at least $B$ and stops at the first output equal to $B$. For each $p$ from 1 through 7 let $\tau_p$ be the first single-digit request for 8 answered at or above $pT$ in this transition. These tests can coincide.

At the crossing every member of the following set $A$ is unused. In the interval

$$[B-95{,}045{,}658{,}763{,}195{,}997{,}638{,}984,B)$$

take all integers without any adjacent pair $r7$ for $1\le r\le9$. Let $X$ consist of the members also lacking 8.

## Two tests before the previous threshold

If all eight members of $X$ in the last ten disappear by the stop, the counts of members already used **strictly before** each test must meet these lower bounds.

| Event | Used in $A$ | Used in $X$ |
|---|---:|---:|
| $\tau_5$ | 3,543,448,163,854,419,891,939 | 0 |
| $\tau_6$ | 7,880,985,694,159,978,768,575 | 486,876,886,768,632,858,362 |
| Entire sets | 10,866,939,237,259,914,118,047 | 762,499,536,049,318,910,019 |

Thus **over 32.60%** of the protected band must disappear before $\tau_5$. Before $\tau_6$ this rises to **over 72.52%** of the band and **over 63.85%** of the no-8 subset. Failure of any bound leaves a specific kind of survivor in the last ten and forces the [sparse leading-8 alternative](../stabilization/README.md).

Once the answer to a singleton 8 reaches $pT$, every remaining earlier hole lacks digits $p$ through 8. There can be no return below $pT$ before the stop. A count of the two preceding outputs now limits singleton 7 answers in the last ten. Attaining that limit forces consecutive answers starting with $B-10$. The immediately preceding output ends in zero. The other nine values of its aligned ten must have appeared even earlier through requests it could not answer.

In particular, this equality case requires a request $r9$ with $r\in\{1,2,3,4,5,6,8\}$ to reach the last hundred before $\tau_1$. It forces at least **2,546,350,762,624,227,796,206** members of $A$ to have disappeared by that early deadline. If fewer have gone, the necessary no-8 counts rise to 292,928,710,989,526,849,594 before $\tau_5$ and 611,103,148,438,666,970,952 before $\tau_6$.

## A simultaneous test from $3T$ through $7T$

Suppose none of the four requests shared by the entire band, namely $7,9,79,99$, takes an answer in the last hundred between the crossing and $\tau_7$, excluding that test. This holds in particular if any member of $A$ outside the last hundred remains unused just before $\tau_7$.

Then clearing all 65 members of $X$ in the final hundred requires **all five** of the following bounds. The percentages are rounded down. The [paper](proof.pdf) gives exact integers.

| Before | Minimum of $A$ used | Minimum of $X$ used |
|---|---:|---:|
| $\tau_3$ | 32.60% | 38.41% |
| $\tau_4$ | 56.03% | 63.85% |
| $\tau_5$ | 72.52% | 80.14% |
| $\tau_6$ | 83.82% | 90.15% |
| $\tau_7$ | 91.32% | 95.96% |

The final row holds even without the shared-request condition and recovers the [previous necessary threshold](../clearance/README.md). If a common request does reach the last hundred by that deadline, every member of $A$ outside the final hundred must already be gone.

## Verification and limitations

Use Python 3.10 or later with assertions enabled and LaTeX. Run in this directory.

~~~sh
python3 -B verify.py | diff -u verification.txt -
python3 -B check.py | diff -u checks.txt -
python3 -B replay.py | diff -u replay.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
~~~

[Forward enumeration](verify.py) computes the exact union of the forced request classes. A [second digit count](check.py) ranks complete 30-digit words and verifies all 1,852 comparisons plus the 35 residual cases for a previous output ending in 80. [Literal replay](replay.py) starts from $1,2$, checks all 66 OEIS source terms and logs all seven tests at three scales.

**Small scales can violate the test.** At $B=8000$, six of the seven relevant targets still remain at $\tau_6$ and all six subsequently disappear, exceeding the large-scale capacity of five. There are 36 later outputs below 6000. At $B=800000$ all eight final targets survive. Neither observation extrapolates to the true decision scale.

The [exact cutoff representation](../windows/README.md) retains each hole's identity. The [artificial clearances](../recurrence/proof.tex) explain why changing the earlier history could give a misleading answer. The large-scale test states have yet to be evaluated. The next question is whether the actual first singleton 8 reaching $5T$ can be delayed long enough for 3,543,448,163,854,419,891,939 protected holes to disappear. The results await external review and formal verification.
