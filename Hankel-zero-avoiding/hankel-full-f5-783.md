# Exact finite Hankel cutoffs over F5 and on four symbols over F7

**Theorem.** A word over $\mathbb F_5$ with every shifted Hankel determinant nonzero has length at most **22**. There are exactly **32** words attaining 22; they form one orbit under reversal and the transformations $w_t\mapsto a b^t w_t$, $a,b\in\mathbb F_5^\times$. A representative is **1121123133434434331321**. In particular any 23 consecutive terms of any integer sequence have a shifted Hankel determinant divisible by 5. This is a finite-field obstruction, not an integer-zero assertion.

Order one excludes zero, so the exhaustive alphabet is $\{1,2,3,4\}$. Start with the empty word and extend every surviving prefix by each letter. Only factors ending at the newly appended letter can be new. If $E_n(t)$ is the order-$n$ determinant ending at $t$, Desnanot–Jacobi gives
$$
E_0=1,\qquad E_1(t)=w_t,\qquad
E_n(t)=\frac{E_{n-1}(t-2)E_{n-1}(t)-E_{n-1}(t-1)^2}{E_{n-2}(t-2)}.
$$
The denominator comes from the earlier admissible prefix or equals 1. A second implementation constructs the suffix matrices and checks them by direct pivoted Gaussian elimination. Both agree on all counts and the entire set of longest words. There are 40,036 nonempty prefixes in total, with counts at length 0 through 23 given by
$$
1,4,16,48,144,320,720,1312,2400,3232,4560,4656,4928,4368,4064,3040,2656,1744,1184,352,192,64,32,0.
$$
The verifier fails rather than making an exclusion if either search hits its resource guard.

For the orbit computation, replacing $w_t$ by $a b^t w_t$ multiplies the order-$n$ determinant at shift $i$ by $a^n b^{ni+n(n-1)}$: factor $ab^i b^r$ from row $r$ and $b^s$ from column $s$. Reversing a word reverses the corresponding row and column order in each factor. All these operations preserve admissibility, and the 32 transforms of the sample word are distinct. The exact enumeration confirms that this is the complete extremal set.

## Four-letter alphabets over F7

There are 15 nonzero four-element subsets of $\mathbb F_7$. Nonzero scalar multiplication preserves all determinant tests and partitions them into the following three classes, verified by explicit coverage:

| Representative | Scaling orbit size | Maximum length | Words at the maximum | Nonempty admissible words |
|---|---:|---:|---:|---:|
| $\{1,2,3,4\}$ | 6 | 36 | 1 | 467004 |
| $\{1,2,3,5\}$ | 6 | 33 | 2 | 2084116 |
| $\{2,3,4,5\}$ | 3 | 34 | 4 | 1912976 |

Both exhaustive evaluators agree on every depth and every longest word. The unique length-36 word on the first representative is **443121232443114143341411344232121344**. Since zero cannot occur and any smaller allowed alphabet embeds in a nonzero four-element subset, this rules out every length-37 four-symbol word in $\mathbb F_7$. It does not rule out five- or six-symbol alphabets there.

Run the [standalone verifier](verify-hankel-full-f5-783.cjs) with Node.js; the [output](hankel-full-f5-783.out) includes the complete depth counts. Compare the three-symbol result in [batch 782](https://github.com/blakestone-x/math/blob/63def638f11d585034db0522e598aeff81dbd974/notes/Fathom-proof-batch-2026-12-10-782utc.md).
