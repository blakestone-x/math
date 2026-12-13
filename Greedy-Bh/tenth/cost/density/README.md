# Counting two-copy skips in the tenth greedy gap

**13 December 2026 · AI-assisted, computer-assisted proof proposal**

[Manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact count](count.py) · [Replay](replay.py)

At order $h$, the greedy $B_h$-set starts at zero and takes the least larger integer preserving uniqueness of unordered sums of $h$ members, with repetition. For a skipped integer $\gamma_9(h)<x<\gamma_{10}(h)$, its cost is the least number of copies of $x$ left in a collision after cancellation. Write $N_2(h)$ for the number of skips of cost exactly two.

## Same limiting share on all 25 classes

The [maximum-cost theorem](../README.md) finds a two-copy skip eventually on 25 classes modulo 30. On **each** of those classes the fraction of skips requiring two copies tends to

$$
\rho=\frac{379419642840052466110916467576270914409}
{8056867684185347281884830321025157693440000000000000000000}
\approx4.70926987649\times10^{-20}.
$$

Thus about one skip in $2.12\times10^{19}$ needs two copies in the limit. On the other five classes $1,5,11,15,21\pmod{30}$ the count is eventually zero.

The count has degree nine and **least eventual quasipolynomial period 298,378,080,000**. On every one of the 25 classes separately, $n\mapsto N_2(30n+r)$ has least eventual quasipolynomial period **9,945,936,000**. The exact formula here is proved for $h\ge10^{30}$. This is a conservative sufficient threshold.

Off the five zero classes,

$$
N_2(h)=\frac{1075251541}{379687500000}\rho\,h^9+O(h^8).
$$

## Proof and checks

1. Restoring the signed coefficient of zero permits permutations of the collision coordinates. Four of the earlier relation matrices become one common limiting lattice.
2. Two covers using 10,638,788 real boxes reprove tenth-term minimality in the stated range from the [ninth-term result](../../../ninth/README.md). Every one-copy escape below the accepted point obeys thirteen inequalities. One fixed two-copy shift covers that entire region.
3. The exact count sums the lattice points of a nine-dimensional polytope with 100 vertices and a truncated top layer with 122 vertices. The two coordinate descriptions count distinct integers. Pulling triangulations of 3,292 and 5,981 simplices reproduce the volume calculations from the vertex cones.
4. Brion's formula yields a compact quasipolynomial evaluator. A set of 175 nonzero polynomial differences proves the least periods on the 25 progressions. Testing only the progression origins missed nine differences, each recovered within two further steps.

From this directory in the repository, with Python 3.10 or later and a C++17 compiler, run

```sh
python3 -B replay.py
python3 -B count.py 1000000000000000000000000000000
```

The calculator uses only the Python standard library and the earlier project inputs. Its `constituent(r,x)` evaluates the eventual polynomial for residue $r$ at $x$. Below the proved range a formal value can be negative.

| Verification | Source | Transcript |
|---|---|---|
| Real covers | [C++](cover.cpp), [integer inputs](geometry.py) | [Coverage](coverage.txt) |
| Permutations, signs, vertices, two volume methods | [Geometry checks](verify.py) | [Geometry](geometry.txt) |
| Exact quasipolynomial and least periods | [Calculator](count.py), [period tests](periodic.py) | [175 witnesses](periodic.txt) |
| Independent signed recursion on 30 accepted values and 50 two-copy skips, four alternate evaluations | [Point audit](audit.py) | [Audit](audit.txt) |

## Dependencies and limits

The prior [tenth-term tail](../../tail/README.md) supplied the starting directions, the relation assembly and the method of real covers. The present proof independently handles the tenth step for large orders. It assumes the earlier terms through index nine. The independent point checks supplement the infinite argument. No formal proof assistant verification, external peer review or priority claim is implied.

Two pitfalls affect the population count. The nine contacts at the earlier secondary witness leave two unbounded slack directions, so their volume cannot give the answer. Counting the whole top layer would also include points above the actual endpoint.

For context see Kevin O'Bryant, [Bounds for Greedy $B_h$-sets](https://arxiv.org/pdf/2312.10910v3#page=5), Lemma 3.1, and Beck, Haase and Sottile on [Brion's formula](https://franksottile.github.io/research/pdf/brion.pdf).

**Next question.** What is the first permanent order of the exact count quasipolynomial? The answer could precede stabilization of all the geometric data.
