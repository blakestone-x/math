# The ninth greedy Sidon term has least period 54,000

**[Finite completion](finite/README.md).** Every remaining order is now determined. All decreases are the five eventual rays plus 433 explicit finite orders, and the eventual sign rule starts sharply at 19,709. Review found and corrected an inward-rounding error before publication.

[Eight-page proof](proof.pdf) · [LaTeX](proof.tex) · [Calculator](ninth.py) · [Initial rows](terms.txt) · [Replay](replay.sh)

**13 December 2026 · AI-assisted, computer-assisted proof proposal for external review**

Start at zero and repeatedly append the least larger integer preserving uniqueness of sums of $h$ members up to order, allowing repetitions. Write $\gamma_j(h)$ for the $j$th positive term. [Nathanson and O'Bryant, p. 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) ask about strict increase with $h$ and the values or asymptotics at higher indices. The [seventh](../seventh/README.md) and [eighth](../eighth/cutoff/README.md) columns already disprove universal monotonicity. The [general theorem](../README.md) already gives eventual quasipolynomiality at each fixed index.

## Sharp threshold and eventual signs

The ninth term agrees with a degree-eight quasipolynomial $F$ **from $h=23{,}324$, sharply**. Its least period is **54,000**. The signs have least eventual period **30**. For every $h\ge23{,}324$,

$$
\gamma_9(h)>\gamma_9(h+1)\quad\Longleftrightarrow\quad h\bmod30\in\{1,5,11,15,21\}.
$$

All other steps in this range increase strictly. Decreases have density $1/6$.

| Order modulo 30 | Leading coefficient of $\gamma_9$ | Fewest copies sufficient to reject every integer skipped after $\gamma_8$ |
|---|---:|---:|
| 1, 5, 11, 15, 21 | $5{,}025{,}937/546{,}750{,}000$ | 1 |
| Other classes | $84{,}539/10{,}546{,}875$ | 2 |

Here copies means uncancelled copies of the candidate in a collision. Admissibility of $F$ itself requires checking up to **three** copies. The final failure of admissibility and of the value formula occurs at the same order. With $w=(\gamma_1,\ldots,\gamma_8)$ at $h=23{,}323$,

$$
F(23{,}323)=702112360398852937470246542703218
=w\cdot(-4108,8757,6777,-3780,568,-6333,-5421,7220).
$$

The positive coefficients sum to at most $h$ and the magnitudes of the negative coefficients sum to at most $h-1$. The signed test follows by cancellation as in [O'Bryant, Lemma 4, equation (2)](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=3). The exclusion check finds 3,985 distinct orders from 4,124 with collisions at the continuation. Admissibility alone cannot determine the correct earlier term.

**[The last exception is evaluated exactly](last.md).** The actual value at order 23,323 is 702209592521304758986104727797236. The step into the formula range is an increase. The [separate checker](last.py) proves this with a second integer minimum and another 5,923,407 boxes. It also proves the one-copy criterion at this order.

## First decrease

| Order | Eighth term | Ninth term |
|---:|---:|---:|
| 110 | 5,282,984,703,381 | 197,483,943,345,744 |
| 111 | 5,137,673,453,922 | **218,551,529,924,845** |
| 112 | 6,004,871,181,722 | **218,279,646,001,937** |

The first decrease in column nine is $111\to112$, a loss of **271,883,922,908**. All 110 earlier steps in this column increase strictly. The finite calculation starts from zero and one. It is independent of the earlier formula proofs.

## Reproduction

Use Python 3.10 or later, Bash and a C++17 compiler. Run from this directory in a checkout with the [sixth](../sixth/README.md), [seventh](../seventh/README.md) and [eighth](../eighth/tail/README.md) files. The infinite theorem uses their formulas, including the [eighth-term sharp threshold](../eighth/cutoff/README.md). Their proof replays remain separate. No third-party Python packages or external solvers are needed. Build the paper with Tectonic.

~~~sh
python3 -B ninth.py 23324 23325 54000 1000000000000
bash replay.sh --pair
bash replay.sh --quick
bash replay.sh --tail
python3 -B last.py | diff -u last.txt -
bash replay.sh
~~~

The calculator accepts orders from 23,324. The pair replay checks just orders 111 and 112, including all terms through the ninth. Quick mode runs arithmetic, infinite exclusion and point checks. Tail mode adds uniform coverage. Full replay also proves the prefix and independently reconstructs its ninth column. The last-exception supplement runs separately. Allow several minutes for a full run.

1. [Formula](ninth.py) · [Model summary](models.txt). Eight inequalities per model force a lexicographic minimum. The last row of a scaled inverse bounds the weighted slack by 4 or 17 at the initial lower bound on the highest digit. The minimizing slack gives an integral solution on all 4,300 progressions. To reconstruct the expanded coefficient vectors, use [arithmetic.py](arithmetic.py), function `constituents()`. They are in increasing degree, scaled by 218,700,000,000.
2. [Coverage](cover.cpp) · [Counts](coverage.txt). Across 37,329,861 boxes every earlier integer either collides directly or would have to satisfy the eight inequalities. In the latter case it cannot precede the minimum. This extends the [eighth-term method](../eighth/tail/proof.pdf) with a negative-row test and interpolation in $23{,}324/h$.
3. [Exclusion](exclude.py) · [Transcript](exclusion.txt). An inverse-norm estimate bounds every carry. Enlarging the two limiting budgets gives a complete list of shifts to evaluate on each progression. An affine subset bound then leaves at most a finite interval to check pointwise. A second pass rules out one-copy collisions at a smaller witness in the four models where two copies are necessary.
4. [Arithmetic](arithmetic.py) · [Transcript](arithmetic.txt). Forward differences prove the digits canonical. Expanded coefficients and exact Horner bounds give the periods and step signs. [Point checks](points.py) · [Transcript](points.txt). Direct signed recursion with the earlier ordinary polynomial tables checks the 4,300 starting targets, 8,600 nearby skipped integers, 2,500 two-copy witnesses, the last collision and all 896 prefix choices after one.
5. [Offset verification](direct.cpp) · [Transcript](direct.txt). Every proposed row is checked directly as in the manuscript. [Balanced generator](balanced.cpp) · [Transcript](balanced.txt). A separate search receives just the first eight columns and produces the ninth. These programs adapt the [eighth-term finite checks](../eighth/README.md).

### Balanced search details

At each weight round the quotient to the nearest integer, breaking ties upward. The residual at weight $w_i$ after rounding at $w_{i+1}$ has magnitude at most $\lfloor w_{i+1}/2\rfloor$. Rounding the two extremes divided by $w_i$ bounds the digit. At $w_8$, use top digits from 1 to $\lceil 2h/5\rceil+3$ and set the provisional upper limit equal to this last number times $w_8$. The program requires an admissible integer strictly below that limit. As the best value falls, monotonicity of rounding lets the search reduce the highest digit to the one for the best value minus one.

For a shift $z$ of checked dot product zero, a box $l\le d\le u$ is rejected if $P(mu+z)\le h$ and $N(ml+z)\le h-m$. Here $P$ and $N$ are sums of positive and negative parts. The shift search and pruning can miss useful shifts. Any region left over is subdivided until direct point tests decide it. At weight $w_i$ with residual $t$ and remaining budgets $p,n$, signed recursion includes every $k\in[-n,p]$ satisfying $t-pw_{i-1}\le kw_i\le t+nw_{i-1}$. At one the answer is forced. Every multiplicity with $mx\le hw_8$ is considered if needed. The two finite checks visit 180,971,211 and 183,332,507 boxes respectively.

## Failed approaches and next question

Numerical optimization of a limiting lattice suggested the digit increments. It did not predict the integer choices by itself. A single interval hull of all errors at the sharp threshold left unresolved boxes, especially in model 13. Testing two endpoints with unrelated collisions cannot justify coverage between them. Keeping each residue's errors together and subdividing the reciprocal-order interval into sixteenths certifies coverage.

**Which steps decrease for $113\le h\le23{,}322$?** The first decrease and the sharp value threshold leave this finite classification open. In particular, determine the exact earliest onset of the sign rule and whether any skipped integer there requires three copies. The paper makes no claim of formal verification or priority.
