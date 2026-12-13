# Big Math Research checkpoint 10

**12 December 2026 · three complete answers and three quantitative advances · external review pending**

Six GPT-6.3 Astra/xhigh research agents pursued the sharp questions left by checkpoint 09, then cross-reviewed one another's final packages. Every published item has editable source and reproducible checks. The Shankar referee found an off-by-one conversion in the first draft; the author corrected it and both independent finite reconstructions were rerun before publication.

## Complete answer: every eighth greedy term and every decrease

The [all-orders theorem](../Greedy-Bh/eighth/cutoff/README.md) completes the index-eight problem.

- The eventual quasipolynomial target is admissible from (h=146), sharply.
- The step signs obey their eventual period from (h=3{,}209), sharply.
- The value formula holds from (h=4{,}124), sharply; (4{,}123) is the final exception.
- There are exactly 1,735 exceptional positive orders.
- Every decrease belongs to one of sixteen explicit arithmetic progressions: five of step 30 and eleven of step 300.
- Every skipped integer needs at most two uncancelled copies in its collision certificate. Exactly the previously listed 27 orders have complete one-copy coverage.

The finite bridge covers orders 96 through 14,999 using 11,754,273 shared boxes and 2,076,164,998 order-specific boxes. A separate referee replayed all 35 batches and independently checked the three cutoffs and all decrease rays.

## Complete answer: Shankar Conjecture 9.3

The [fourteen-page proof proposal](../Shankar-lattice-words/log-concavity/complete/README.md) proves strict ordinary log-concavity

[
Q_j^2>Q_{j-1}Q_{j+1}
]

at every interior index of every three-letter (321)-avoiding descent row. This is a proposed positive answer to Shankar's Conjecture 9.3 for all (kge1).

The proof combines an averaged cut inequality for the region (muge75), complete rows through (k=285), and positive Newton-coefficient certificates for the two edge regions. The first draft incorrectly wrote (L=(r+4)/2); the corrected relation is (L=(r+2)/2). The remaining range still has (t,Lge97), so the analytic coverage closes. Independent regeneration matched all 285 full and 586 truncated rows, and a separate 1.2-million-cell interval audit passed.

The stronger log-concavity of (Q_j/inom Dj) remains open.

## Complete answer: D-finiteness of the transcendental derangement series

The [new diagonal theorem](../Derangement-limits/transcendental/d-finite/README.md) proves that the derangement generating function of the checkpoint-09 five-cell class is both transcendental and D-finite. It is the complete diagonal of a rational function in three variables, and three is minimal.

More generally, the generating function for permutations with exactly (k) fixed points is transcendental D-finite for (k=0,1,2,3) and algebraic for every fixed (kge4). The joint fixed-point enumerator is also a three-variable rational diagonal. Independent enumeration reproduced all 153 fixed-point counts through length 16.

## A369303: the leading-8 choice stabilizes

The [stabilization theorem](../A369303/stabilization/README.md) rules out infinite switching between sparse and dense leading-8 blocks. For every fixed finite seed list, the same seed-independent eventual bit occurs. Consequently the cluster interval is eventually one of

[
[1/81,1/9]qquad	ext{or}qquad[1/36,2/9].
]

Which bit occurs remains unresolved. The proof gives a finite but enormous prescription using (L=10^{5000}); the small diagnostic tests only the transition mechanism and does not determine the bit.

## Tree ties are exceptionally sparse

For the centered double-leaf tree (B_n) and all unit-arm tripods, the [tie theorem](../Tree-transmission/ties/README.md) proves:

- the only ties through (2^{4096}) occur at (n=27) and (n=86);
- the number of ties through (N) is (O_arepsilon(N^arepsilon)) for every (arepsilon>0);
- an elementary effective bound is (O(N^{1/4})).

Three independent exact searches agree. Further ties beyond (2^{4096}) are not excluded; the sparse Diophantine approximation remains open.

## Erdős #614: a larger second-order saving

For (g(n)=inom n2-f(n,13)), the [prefix-pair theorem](../Erdos-614-fifteen-vertices/prefix-pairs/README.md) improves the negative (n^{14/15}) term by the factor (4(4/15)^{2/3}=1.65719ldots):

[
g(n)le(n/2)^{6/5}+rac{11}{20}n
-4(4/15)^{2/3}rac{2^{1/15}}{10}n^{14/15}
+O(n^{13/15}).
]

A projective-plane family shows that the local single-prefix estimate can be asymptotically sharp. The limsup linear-coefficient interval remains ([2/5,11/20]).

## Sharp next questions

1. Extend the exact greedy analysis to the ninth positive term.
2. Decide the stronger binomially normalized form of Shankar 9.3.
3. Evaluate the seed-independent A369303 leading-8 bit.
4. Decide whether the tree ties at 27 and 86 are the only ties at all orders.
5. Extract a compact differential equation for the derangement series.
6. Improve the (11/20) linear coefficient in Erdős #614 using compatibility across prefixes.

No external submission or correspondence was made in this run.
