# Nine is the least field size for an infinite three-letter Hankel word

For a finite word $w$ over a field, call it admissible if every matrix
$$
(w_{i+r+s})_{0\le r,s<n}
$$
whose defining factor lies in the word has nonzero determinant. For infinite words require this for every $i\ge0$ and $n\ge1$.

**Theorem.** The least size of a finite field admitting an infinite admissible word on at most three symbols is **9**. Over $\mathbb F_9$, the only three-letter alphabets that admit such a word are the **eight affine $\mathbb F_3$-lines not containing zero**. The greatest admissible length on at most three symbols over $\mathbb F_8$ is **35**; over a nonaffine nonzero triple in $\mathbb F_9$ it is at most **40**, with equality attained. The exclusions and minimum are assembled here; the infinite-word construction is credited below. There is no claim about the three-integer-letter problem.

## Exhaustion in smaller fields

Order one prohibits the letter zero. Any word using fewer nonzero letters can be viewed as a word over an enlarged alphabet when the field has enough letters. The complete list of field sizes below 9 is $2,3,4,5,7,8$. Their maximum lengths for words on at most three symbols are:

| Field size | 2 | 3 | 4 | 5 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|
| Maximum | 2 | 4 | 15 | 17 | 27 | 35 |

The small cutoffs through 7 are replayed in the [standalone verifier](verify-hankel-minimum-field-782.cjs); compare [batch 778](https://github.com/blakestone-x/math/blob/e66b343c8d6ae6e7584e9976971555e112823fbe/notes/Fathom-proof-batch-2026-12-10-778utc.md). Multiplying every letter by a nonzero scalar $b$ multiplies each order-$n$ determinant by $b^n$ and preserves admissibility. In $\mathbb F_8=\mathbb F_2[x]/(x^3+x+1)$, encode $u+vx+wx^2$ by $u+2v+4w$. The $35$ nonzero triples split into five scaling orbits, each of size 7. The complete classification is:

| Representative | Max length | Words at max | Nonempty admissible words |
|---|---:|---:|---:|
| 1,2,3 | 35 | 12 | 207879 |
| 1,2,4 | 30 | 1 | 45554 |
| 1,2,6 | 30 | 1 | 45554 |
| 1,2,7 | 31 | 6 | 167520 |
| 1,3,7 | 30 | 1 | 45554 |

For $\{1,2,3\}$, a length-35 word is **11312122121311313231311312122121311** in the field encoding.

## The seven scaling classes in the field of size nine

Use $\mathbb F_9=\mathbb F_3[i]/(i^2+1)$ and encode $u+vi$ by $u+3v$. The 56 nonzero triples split into seven scaling orbits of eight. An affine $\mathbb F_3$-line is precisely a triple of distinct elements with sum zero: the line through $a,b$ has third point $2b-a=-a-b$ in characteristic three, and conversely. The representative $\{1,3,8\}$ has sum zero. All such triples disjoint from zero form one orbit: there are four directions, with two affine lines disjoint from zero in each direction, and all eight are nonzero scalar multiples of one. More explicitly, if a line is $b(t+\mathbb F_3)$ with $b\ne0$ and $t\notin\mathbb F_3$, the quotient $\mathbb F_9/\mathbb F_3$ has two nonzero cosets, interchanged by multiplication by $-1$.

**Existence and credit.** [Claudemir Cavalcante’s certified Dakota number wall](https://zenodo.org/records/22253667), using [Fred Lunnon’s Dakota sequence](https://oeis.org/A301850), supplies an infinite word on one affine line $t+\mathbb F_3$ with $t\notin\mathbb F_3$. A number wall uses Toeplitz determinants; reversing the columns identifies their nonvanishing with shifted Hankel nonvanishing. Scaling sends that word to each of the eight lines. We use Cavalcante’s published certificate for existence; the verifier here does not search indefinitely or re-prove the Dakota construction.

The six remaining classes exhaust as follows:

| Representative | Max length | Words at max | Nonempty admissible words |
|---|---:|---:|---:|
| 1,2,3 | 34 | 2 | 44950 |
| 1,2,4 | 32 | 4 | 93569 |
| 1,2,5 | 32 | 4 | 93569 |
| 1,3,4 | 40 | 2 | 253254 |
| 1,3,5 | 34 | 3 | 55481 |
| 1,3,7 | 34 | 3 | 55481 |

A length-40 word for $\{1,3,4\}$ is **1311434433114144141133434434331144143313**. A word with at most two nonzero symbols cannot evade this classification by belonging only to the affine case: its alphabet can be enlarged to a nonaffine nonzero triple, by choosing a third nonzero point off the unique line through the selected pair. Thus any successful word over a three-element set uses all its letters, and sets containing zero give no extra infinite alphabets.

## Exact verification

Starting at the empty word, extend every admissible prefix by each letter. Only suffixes of odd length are newly formed defining factors. Let $E_n(t)$ be the order-$n$ determinant ending at $t$. Then $E_0=1,E_1(t)=w_t$, and Desnanot–Jacobi gives
$$
E_n(t)=\frac{E_{n-1}(t-2)E_{n-1}(t)-E_{n-1}(t-1)^2}{E_{n-2}(t-2)}.
$$
The divisor belongs to the certified prefix, or equals 1, so the exact search can prune at the first zero. A separate evaluator constructs each suffix matrix directly and uses pivoted Gaussian elimination over the field; memoizing by the exact encoded suffix does not impose an extra pruning rule. Both evaluators agree on the full depth profiles and the first longest witnesses. The implementation checks the field arithmetic and complete scaling orbit coverage, and throws if a resource guard is ever reached. Encountering an empty next level, not reaching a guard, certifies the upper bound. In the verified cases, Gaussian elimination independently performed 1,209,957 eliminations over F8 and 1,670,120 over nonaffine F9; these counts exclude hits in the short-suffix cache.

Run the [standalone verifier](verify-hankel-minimum-field-782.cjs) with Node.js and compare to the [exact output](hankel-minimum-field-782.out). No floating point is used for field arithmetic or determinant tests. For the general problem see [Cora and Jeffrey Shallit](https://arxiv.org/html/2612.10148v1).
