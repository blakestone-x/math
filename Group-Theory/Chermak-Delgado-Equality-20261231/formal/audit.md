# Proof audit and prior work

**January 1, 2027 · Checks by the AI-assisted research project. Independent review remains open.**

The [published questions](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14) concern individual subgroups of a finite group. The [prior-work table](../submission/novelty.md) addresses the five questions separately. This update compares the formal statements with the text and records attempts to refute them.

## The most consequential checks

1. A group of order eight does not automatically violate the divisor bound. The quaternion group alone violates it. The earlier [literal statement](../submission/Statement.lean) expands the two centralizers element by element. It counts strict competitors and checks the quaternion failure. The earlier [transfer test](../submission/adversarial.txt) finds 128 pairs at order 32 and 4,096 at order 128 that pass a weaker test and fail a required twist. The proof retains the stronger hypotheses. The same run tests the disjoint counts in eight ambient groups, including distinct choices of kernel in order 4,536.
2. For [Questions 2 and 3](../submission/More.lean), inspect the quantifiers. An arbitrarily large deficit occurs already with total prime multiplicity two. The subgroup bound reads $k\le\delta(G)$ or $p=2$, $G\cong Q_8$ and $k\le\delta(G)+2$. Taking the whole quaternion group gives equality in the loss of two.
3. A nonsolvable group with deficit exactly 57 defeats the weak inequality. [Controls](Controls.lean) records this as a proved negation. The lower-bound proof counts subgroups in a simple **section**. It does not assume that the original group is simple or that every maximizer is normal. Omissions lift from that section by the proper normal overgroup test. In a simple group distinct Sylow normalizers can have the same order. [Sieve](Sieve.lean) charges each order only once, even for a shared normalizer.
4. [stress.py](stress.py) independently enumerates all 13,824 divisors of $18!/2$ using Python integers and a Cartesian product. Before the special arguments, the only survivors have orders 60 and 168. Their provisional counts of nontrivial proper subgroups are 47 and 51. The local arguments raise these to at least 57 and 58. At order 60 adding ten order-six subgroups would double-count an order already charged. Instead [Six](Six.lean) forces at least fifteen involution subgroups by excluding the normalizer of order twelve. At 168 a normalizer of order 24 supplies order-six subgroups, a new order in that branch.
5. The printed Question 5 asks for a group of deficit $m$ for every $k\ge m$. It does not require the deficit to vary. Both that wording and the stronger variable target are checked. [Controls](Controls.lean) formally excludes 3, excludes 4 with only 2 allowed and excludes 1 with only 3 allowed. The conditions restrict the primes that may occur. Requiring each witness to use both primes would already fail at 1.
6. The [second arithmetic test](stress.txt) reconstructs counts in each branch through $10^6$. It reaches all five exceptional values and eleven uses of the block for powers of two. The exceptional counts in that script are inputs. Lean verifies the group laws, completeness of the subgroup lists and exact maxima independently. A proved negative control excludes **every** certificate with just 14 rows for the 15-subgroup example. The central direct factor of order three in the block shares its prime with the first factor. The Lean proof uses the subgroup recurrence before applying any coprime product formula.

The [transfer and lift](../submission/adversarial.g), [spectrum](../submission/spectrum.g) and [fixed-prime](../submission/two-primes.g) GAP scripts were rerun with GAP 4.14.0 and SmallGrp 1.5.4. Their stdout matched the three published outputs byte for byte. The separate [permutation code](../submission/two-primes.py) checks the three order-64 counts. These tests do not enter the proof. To compare the independent arithmetic run, use Python 3 with assertions enabled.

```sh
python3 stress.py | diff -u stress.txt -
```

## Priority and publication

A renewed search covered the published Section 6, paper-title variants, the authors' names, web and arXiv full text for subgroup counts outside the lattice, proper divisors, minimality, realizability, metacyclic groups, nonabelian spectrum, solvability, non-subnormal subgroups and simple group subgroup counts. Relevant comparisons include the following.

* [Burrell, Cocke and McCulloch](https://doi.org/10.1007/s40598-023-00237-2) already classify low deficits. The forced prime divisors at 1 and 4 should receive that credit. [Liu and Qu](https://doi.org/10.15672/hujms.1936953) classify $p$-groups with at most $p^2+p$ omissions. These results overlap the low range and do not impose a uniform cap on the exponent in the divisor question.
* [Brewster and Wilcox](https://doi.org/10.1017/S0004972712000196) and [Zarrin](https://doi.org/10.1016/j.jpaa.2012.09.006) already imply the solvability direction in Question 4. See also the 59-subgroup bound discussed in [Group Structure from Subgroup and Cyclic Subgroup Counts](https://arxiv.org/abs/2604.08040). The Lean proof is a direct verification. No claim of priority for the solvability criterion or for the simple-group minimum is intended.
* [Lu, Huang, Lian and Meng](https://arxiv.org/abs/2504.14347) count conjugacy classes. The count in the present questions includes every conjugate. Prior formulas for metacyclic groups are listed in the [earlier comparison](../submission/novelty.md).

I did not locate a prior statement of the unrestricted cyclic bound with unique exception, the complete nonabelian spectrum, or the exact allowed-prime criterion. This is a qualified literature finding. No comprehensive subscription MathSciNet review, private manuscript search or independent human referee report is available. The second and third questions are short consequences or examples. An announcement should say that the project answers five listed questions. It should not advertise five original conjectures.

## Next question

Can one impose **both** the metacyclic condition and the fixed prime set $\{2,3\}$ for every admissible value? The formal construction allows arbitrary two-prime groups, and the paper allows the primes to vary with the target. Neither statement gives their conjunction. First determine the metacyclic realizability of the remaining power-of-two branch $k=2^u-6$. The present $512$-subgroup block has a rank-three elementary abelian quotient, which is incompatible with metacyclicity.
