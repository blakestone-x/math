# Experiments, limits and reproducibility

23 December 2026 · [Statement](README.md) · [Proof](proof.md)

## The small-case attack

**FAILED** Before proving the bound we allowed the diagonal in the [previous column search](../2026-12-23-odd-sums/columns.md). For each $p$ we tried odd functions on $\mathbb Z_{2p-1}$ with $f(0)=0$. The test requires coverage of every even label in every nonzero row by pairs, including a repeated entry, with the special slots $f(s)\pm a$. A sign pair may coincide. It does not add a separate singleton slot $f(s)$. Thus this finite test is narrower than the theorem. It asks if the projected pairs alone can supply every whole fiber.

[diag.cpp](search/diag.cpp) builds $f$ by opposite pairs. In each row there are $p+1$ unordered slots with the diagonal. Two repetitions beyond the first occurrences already prevent full coverage. Keep one representative of each pair of opposite rows. Multiplication by a unit modulo $p$ carries $a$ to $\gcd(a,p)$, so $a$ can run through the divisors of $p$, with $p$ representing zero. For the scaling assertion, invert $a/\gcd(a,p)$ modulo $p/\gcd(a,p)$ and choose the lift to be 1 modulo any remaining prime factors. We do not identify functions under column symmetries.

[Output](search/diag.txt) gives respectively 2, 5 and 6 successful assignments at $p=2,3,4$ and none at $5\le p\le14$. We stopped the longer run at $p=15$. A successful assignment is a projection only. For instance, $p=4,a=1,(f(1),f(2),f(3))=(0,0,2)$ uses a necessary diagonal. Its nominal ratio is below the target. [check.py](search/check.py) independently constructs all the rows directly through $p=6$ and samples larger orders with short multiplicative cycles. Its [output](search/check.txt) agrees at small orders.

**LEAN-VERIFIED** The obstruction uses no enumeration. A nonzero row can use one single jump and the same jump twice. The argument tolerates both possibilities. It also includes the cases $2a=0$ and composite $p$. The restriction to one even label per nonzero column matters in both the increment identity and the count of labels available outside a prescribed subset. The proof does not give an upper bound for all circulants or for all lifts of a fixed small template.

## Sources and novelty check

* [Bevan, Erskine and Lewis](https://arxiv.org/abs/1506.04962) give the ordinary definition and constructions. [Lewis](https://arxiv.org/abs/1506.02844) gives upper bounds within other construction classes.
* [Jia and Shen](https://arxiv.org/abs/2612.32407) and the [signed parity construction](../2026-12-23-parity/README.md) motivate the separation by parity. The [earlier repo obstruction](../2026-12-23-odd-sums/lean/NoColumn.lean) assumes no repeated columns. The new proof localizes that sum identity, counts its failures and accounts for the size of each repeated-column sumset.
* The 2026 searches included AI-assisted work, in particular [Solved Conjectures 51](https://github.com/vincentkoc/solved-conjectures/pull/51), [678](https://github.com/vincentkoc/solved-conjectures/pull/678) and [Truth Mines 892](https://github.com/tomato414941/truth-mines/pull/892). These address limits or exact extremal budgets. The [directed asymptotics](https://arxiv.org/abs/2612.35261) use generators without imposing symmetry.
* A second pass through arXiv, GitHub pull requests and DataCite used “circulant”, “undirected”, “diameter two”, “transversal”, “repeated column”, “parity”, “4/9”, “0.39956”, “relative difference sets”, “reversible”, “symmetric” and “two-basis”. We did not locate the quantitative loss or the repeated-column bound in the material examined. One DataCite query timed out. Terminology and indexing vary. Priority is unconfirmed.

**Next question.** Can two or more columns of odd labels cover a positive proportion of the missing even labels? The proof only charges diagonal and singleton representations because the sum of two odd labels always has column zero in this model.

## Reproduction

The transcript builds 15 modules including eight here with Lean 4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. [Replay.lean](Replay.lean) rejects local axioms and duplicate declarations and replays 217 declarations in Lean's kernel, checking six names. Only `propext`, `Classical.choice` and `Quot.sound` appear in the compiler dependency reports. Both checks use Lean's kernel. The experiments are separate. The $p=14$ search can take several minutes.

```sh
./verify.sh
./kernel.sh
cd search
python3 check.py | cmp - check.txt
work=$(mktemp -d)
g++ -O3 -std=c++17 -Wall -Wextra -pedantic diag.cpp -o "$work/diag"
"$work/diag" 14 | cmp - diag.txt
```
