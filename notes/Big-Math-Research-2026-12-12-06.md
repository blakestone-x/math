# Big Math Research · 12 December 2026 · Complete answers

[Research scoreboard](../SCOREBOARD.md) · [Research plan](../RESEARCH_PLAN.md) · [Previous checkpoint on Erdős problems](Big-Math-Research-2026-12-12-05.md)

## The fifth and sixth terms of greedy Sidon sets

Start with zero. Repeatedly add the least larger integer that keeps all sums of $h$ terms distinct up to order, allowing repetition. Write $\gamma_k(h)$ for the $k$th **positive** term. [Nathanson's Problems 15 and 16](https://arxiv.org/pdf/2310.18277#page=12) concern perturbations and greedy constructions. These are our proposed answers, subject to external review.

| Original question | Result |
|---|---|
| Problem 15, under the hypotheses of Theorem 18 | [Yes, for all orders simultaneously](../Sidon-perturbations/proof.pdf). Each point has its own positive tolerance. In an uncountable characteristic-zero field with nontrivial absolute value, choose algebraically independent points by transfinite recursion. The manuscript also constructs a single Borel rule in the complete separable case. |
| Problem 16, fifth term | [Exact for every positive order](../Greedy-Bh/proof.pdf). This proves O'Bryant's proposed formula, [Conjecture 9 in the journal](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=6) and [4.1 on arXiv](https://arxiv.org/pdf/2312.10910#page=6). The exceptional value is $\gamma_5(4)=153$. |
| Problem 16, quasipolynomial valid for all $h\ge5$ | [No](../Greedy-Bh/sixth/threshold.md). The sixth positive term gives a counterexample at $h=10$ to every possible period. |
| [O'Bryant §7](https://arxiv.org/pdf/2312.10910#page=12), eventual interpretation | [Yes at every fixed index](../Greedy-Bh/README.md). Each constituent has degree exactly $k-1$. The argument is independent of the two formula computations. |

### A formula beyond the fifth term

O'Bryant records Paul Voutier's first 33 values of [A369819](https://oeis.org/A369819). We obtain [the complete formula](../Greedy-Bh/sixth/proof.pdf) with a proof of the least eventual period 30. It applies from $h=11$ and the first ten values are given explicitly. In particular

$$
\gamma_6(h)=\frac{8}{45}h^5+O(h^4).
$$

It increases strictly for all $h\ge1$. On the class $27\bmod 30$, the numerator with denominator 90 is $16h^5+53h^4-17h^3-57h^2-9h-18$. Thus the nonnegative coefficients observed for earlier terms do not persist.

For a short route to the threshold obstruction, take $h=10+30m$. The polynomial valid at every positive $m$ extrapolates to 23180 at $m=0$. That value causes the collision

$$
23180+9\cdot1=3\cdot111+616+5\cdot4448+0.
$$

Both sides have ten terms. The actual sixth term is 23614. Any formula with period $P$ would agree with our polynomial for every $h=10+30Pj$, $j\ge1$. The identity of these two polynomials forces agreement at ten. The [one-class verifier](../Greedy-Bh/sixth/threshold.py) uses just the first four known terms and the Python standard library.

### Why the calculations are proofs over infinite families

A collision gives $mx=\sum d_i\gamma_i$ where the positive coefficients use at most $h$ slots and the negative coefficients at most $h-m$. In the formula proofs the candidate is expanded in the preceding weights. Signed changes of digits preserve the sum. For each smaller integer at least one listed change fits the budgets. At the target $2x>h\gamma_{k-1}$ rules out $m\ge2$, and explicit bounds reduce the remaining coefficient choices to a finite list. All inequalities after the change of digits are affine in the progression parameter and the candidate digits.

- [Fifth term](../Greedy-Bh/README.md) uses integer elimination with a separate Z3 audit. A naive search through a long initial interval would not establish the period.
- [Sixth term](../Greedy-Bh/sixth/README.md) has three ways to check coverage. Z3 tests for uncovered points, isl subtracts integer sets, and an integer-only program eliminates the digits and the progression parameter. All use the same proposed carries. A separate recursive bound in Newton coordinates verifies admissibility independently of the carry bounds. A [direct computation](../Greedy-Bh/sixth/prefix.cpp) agrees with the 33 published values.
- For arbitrary fixed $k$, a raw collision test contains the product $mx$ of unknowns. Counting multisets forces $x\ge h^{k-1}/k!$ for an admissible choice. Since $\gamma_{k-1}\le2h^{k-2}$ for $h\ge2$, one only needs $m\le2k!$ above that cutoff. The resulting finite disjunction permits the [parametric Presburger theorem of Bogart, Goodrick and Woods](https://arxiv.org/pdf/1608.08520#page=6).
- In the geometric interpretation the fourth and fifth terms cannot be Ehrhart counts of rational convex polytopes, even eventually. The fourth-term proof compares boundary counts on odd and even dilates. The fifth-term proof uses reciprocity at $-3$. More general regions remain possible.

## Four answers about lattice words

**Attribution correction, 12 December 2026.** [Bhattacharjee, §9](https://www.preprints.org/manuscript/202611.3101/v1) reports earlier results on all four questions. [Trureturing](https://www.trureturing.org/knowledge/node/ff5ea1a05b46a0b17b128836ec5e6674de2be2c9e143db87025e36ebd24f4e90/) gives a separate degree-ten certificate for the negative Stieltjes answer. We withdraw any implication of priority for Shankar 9.1, 9.2, 9.4 and 9.5.

[Shankar, §§7–9](https://arxiv.org/abs/2608.30002) studies words with $k$ copies of each of three letters, with prefix counts in decreasing weak order. The two enumeration formulas are his. We use the numbering in the text with the conjectures in §9.

- **9.1** holds in every degree. The [descent polynomial](../Shankar-lattice-words/real-roots.pdf) of the $231$-avoiding class has $k$ simple negative roots for $k\ge3$. A ballot convolution gives a quadratic differential operator. At the comparison roots its sign simplifies, giving interlacing for $k\ge12$. A rational sign table covers the remaining nontrivial degrees.
- **9.2** holds even over $\mathbb C(z)$. For $321$-avoidance, [the asymptotic](../Shankar-lattice-words/proof.pdf) is $Q_k\sim 2\cdot 8^k/(\pi k)$. The logarithmic singularity precludes an algebraic relation. The change of variables has lattice index two. Missing this factor would double the constant.
- **9.4** admits a model with three ordinary Dyck paths. Test the vertex and the two surrounding letter counts at each occurrence of the middle letter. The inverse insertion recovers all three parameters in Theorem 8.1. This answers the path alternative.
- **9.5** is false. A beta mixture represents the separated class. For the other class, an explicit square has moment functional value $-10{,}402{,}228$, impossible for any positive measure on the real line. An [independent prefix count](../Shankar-lattice-words/verify.py) checks all inputs to this counterexample. The smaller leading determinants explain why the initial test was misleading.

The two further topics in that section, 9.3 on descent log-concavity and 9.6 on four letters, remain outside these results.

## Eulerian roots, trees and prior claims

**Mao and Wang, Conjecture 4.1.** The [ordinary Eulerian square](../Eulerian-matrix-powers/all-degrees/README.md) now has a full proof proposal alongside the existing [Delannoy clause](../Delannoy-square/README.md). There is a simple zero at zero and $n-1$ distinct negative zeros in each Eulerian row of positive degree. [Xie](https://aixiv.online/pdf/2612.03519v2) already claims the result. There is a specific problem at $n=331$ with the existence assertion in Lemma 8.1(2) of that version. No geometric test point lies in the proposed window, by [exact rational comparisons](../Eulerian-matrix-powers/all-degrees/seam.py). The root conclusion itself holds in that row. The alternative proof allows a variable cut and controls the error when two transitions nearly coincide. Two programs certify 79,800 negative roots counted across rows through degree 400. The analytic proof covers $n\ge400$. The exterior for arbitrary positive weights is a stronger question.

**Trees.** [Tamura, Palacios and Petojević](https://arxiv.org/abs/2612.03860v1) ask for path maximality. [Trureturing](https://www.trureturing.org/research/tamura-palacios-petojevic-conjecture-7-2/) already reports that comparison proved. Our [sharp second maximum](../Tree-transmission/proof.pdf) gives the exact deficit among nonpaths for each transmission tail difference. Its proof tracks losses in merging positively labelled branches. Arbitrary signs cannot be merged indiscriminately. Two recurrences with different roots agree on all orders 4–51, and the analytic gap proof handles every larger order.

Among nonpath trees on $n\ge4$ vertices the [unique hitting time maximizer](../Tree-transmission/hitting-time.pdf) is the fork with arms $1,1,n-3$. Its gap from the path is $2n^2-13n+25$. For the further operation suggested in [Palacios and Petojević's concluding remarks](https://doi.org/10.3390/math14142525), [merging pendant paths](../Tree-transmission/merging.md) of lengths $a,b$ increases the hitting time index by at least $ab(n-a-b-1)$, with no length restriction.

## Four permutation questions

- [A242704](../A242704/README.md) permutes the positive integers. Complementary digit blocks give the proof and an extension to all bases. In binary the successor of $2^m$ is $p_{m+1}$ for $p_1=2$. The indexing correction is already visible at $2\to3$. Two implementations agree on all 135,453 terms used in the prime proof.
- [A245281, A369293 and A369294](../Greedy-common-factors/README.md) are permutations of their respective domains. The digit problem admits a waiting-time bound for arbitrary fixed block length and base. The polynomial proofs adapt the replacement argument of [Applegate et al.](https://arxiv.org/abs/1501.01669) to every finite field.

## Review and next problem

These are AI-assisted mathematical manuscripts and computer-assisted proofs for external scrutiny. Separate implementations and internal adversarial reviews do not establish priority, peer acceptance or formal verification. The older path and Eulerian claims above are credited explicitly. This checkpoint makes no claim to resolve a numbered Erdős problem.

**Update.** [Checkpoint 07](Big-Math-Research-2026-12-12-07.md) gives a counterexample at index seven.

**Next full question at the time of this checkpoint.** Does $\gamma_k(h+1)>\gamma_k(h)$ hold for all $h\ge1$ at every fixed $k\ge2$? Index one is constant. Start with $k=7$ by carrying in the new six-term basis. Check whether two copies of a candidate must be allowed before reusing the single-copy argument. The eventual quasipolynomial theorem by itself gives no comparison between consecutive residue classes.
