# Prior work and scope of the contribution

Screened on 1 January 2027. This is a targeted search for antecedents to a correction. It gives no assurance of priority. Theorem numbers below refer to our draft.

## What the search found

**Theorem 1.** The cyclic question and the exact-zero count are due to Logvinovich and Perez. We found no earlier statement of the corrected modular count in their sign model, including simultaneous moduli. Compare [Addendum v2.3, Theorem 2.2](https://github.com/Dr-Logvinovich/klein-v4-mirror-primes/blob/bf1880225beaeed783a319d158c704a8a99c9edd/platonic_mirror_addendum/platonic_mirror_bicone_addendum_v2_3.tex#L161-L180) with [the equality test](https://github.com/Dr-Logvinovich/klein-v4-mirror-primes/blob/bf1880225beaeed783a319d158c704a8a99c9edd/platonic_mirror_addendum/platonic_mirror_omni_v2_3.py#L1326-L1334).

**Strip paths.** The enumeration is classical after the reduction. The useful specialization is summing over reflected endpoints with a fixed initial sign and the least odd modulus. Christian Krattenthaler, [Lattice Path Enumeration, Theorem 10.3.3](https://www.mat.univie.ac.at/~kratt/artikel/encylatt.pdf#page=8), gives the iterated-reflection binomial formula between parallel boundaries. See also Johann Cigler, [Lattice paths in strips](https://arxiv.org/abs/1501.04750).

**Theorem 2.** Regularity, rationality and linear recurrences are standard consequences of finite automata. Our two-sided construction tracks both directions, works for nonunits and counts each labelled path once. Galina Jirásková and Alexander Okhotin, [State complexity of cyclic shift](https://www.numdam.org/item/ITA_2008__42_2_335_0/), RAIRO 42 (2008), 335–360, discuss closure under cyclic shifts. Taking the complement of the cyclic shifts of the rejected language recognizes all-rotation acceptance. See also the [transfer-matrix method](https://mathworld.wolfram.com/Transfer-MatrixMethod.html).

**Theorem 3.** The characters, the low-weight table and the shift by 60 occur in [items 11 and 12](https://github.com/Dr-Logvinovich/klein-v4-mirror-primes/blob/bf1880225beaeed783a319d158c704a8a99c9edd/platonic_mirror_addendum/platonic_mirror_bicone_addendum_v2_3.tex#L299-L352). We did not locate the exact arbitrary-weight equivalence in the material searched. Its ingredients are elementary congruences.

**Theorem 4 and Corollary 2.** The strongest candidate contribution is the exact joint count with the cyclic restriction, including the first reversal at weight 37. The limit 4/25 follows from mixing on a five-cycle. It concerns a specific sampling model. We found no direct antecedent for these two sequences together, their comparison or this conditional count. The general techniques of roots-of-unity filtering, linear recurrences and finite random walks are classical.

**Minimum weight for 127.** The value 7 follows from established work. See Clokie, Lidbetter, Molina Lovett, Shallit and Witzman, [Computational Aspects of Sturdy and Flimsy Numbers, Corollary 7](https://arxiv.org/pdf/2002.02731#page=4), with base 2, exponent 7 and divisor 1. Its use here corrects [the published value](https://github.com/Dr-Logvinovich/klein-v4-mirror-primes/blob/bf1880225beaeed783a319d158c704a8a99c9edd/platonic_mirror_addendum/platonic_mirror_bicone_addendum_v2_3.tex#L435).

**Density of the mandatory ties.** This is a direct application of Pieter Moree, [On primes p for which d divides ord_p(g), Theorem 2](https://arxiv.org/pdf/math/0407421#page=2). With g=2 and d=6 the density is 17/64. These primes tie, so strict wins have upper density at most 47/64. The weak inequality has a different interpretation.

## How we searched

We checked the pinned paper, program, public repository history and issue titles, searched the open web and arXiv full text, and tried web searches restricted to OEIS. Search families included cyclic shifts of sign words, prefix products and modular zero sums, reflected strip walks, binary digit reversal and character labels, and the source authors' names and terminology. We also tested short numerical fingerprints, including 2, 8, 56, 400, 2944. A failed sequence search is weak evidence because shifts of index, scaling and equivalent closed forms can hide a match.

Two nearby analytic papers study the distribution of reversed primes. See Bhowmik and Suzuki, [On Telhcirid’s theorem on arithmetic progressions](https://arxiv.org/abs/2406.13334), and Dartyge, Rivat and Swaenepoel, [Prime numbers with an almost prime reverse](https://arxiv.org/abs/2506.21642). Their questions differ from counting finite parity and residue patterns at fixed weight.

We did not exhaust MathSciNet, zbMATH, inaccessible manuscripts or results stated in different encodings. The finite examples and historical claims have different evidentiary status. A Lean proof establishes a proposition in the stated model and cannot establish historical priority.

## What to investigate next

The natural extension fixes both the exact leading exponent and the number of gaps. Conditioning on an exact total assigns different numbers of positive lifts to different residue vectors. Determine a uniform limit for that weighted model, including any dependence on the ratio of weight to length. Estimating how often several actual primes occur together is a separate problem.
