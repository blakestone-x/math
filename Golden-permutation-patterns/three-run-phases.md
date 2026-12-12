# Exact optimal scores for three increasing runs: the cyclic phases

Write the block-color word of a permutation by reading values in ascending order and recording their consecutive increasing block (numbered from left to right). Here the six cycling words are ranked exactly, and all noncycling words are excluded for \(n\ge21\). The proof is standalone in the three-run case; the accompanying eventual-cycle theorem treats any fixed number of runs.

Write \(n=3m+d\), \(0\le d<3\). The **exact optimizers for \(n\ge21\)** are the permutations represented by the following prefixes of periodic words:

| Remainder \(d\) | Optimal phase or phases |
|---:|:---|
| 0 | 321 |
| 1 | 231 |
| 2 | 213 and 321, tied |

In particular the two phases in the last row represent two distinct permutations, since each has three maximal runs. This concerns at most three consecutive increasing blocks, not unrestricted permutations.

## Counting phases exactly

For a phase \(\pi\), let \(r(i)\) be the position of color \(i\) in one period. A nonempty color word \(v\) is a subsequence of the \(n\)-letter host exactly when
\[
  \operatorname{wd}(v)+\mathbf 1_{\{r(v_{\rm last})>d\}}\le m,
\]
where \(\operatorname{wd}\) counts weak descents of the phase rank along the word. The earliest end position is \(3\operatorname{wd}(v)+r(v_{\rm last})\): each new color advances the cyclic phase by its positive distance, and the rank differences telescope.

Let \(D\) count all distinct host subsequences, including empty. It is independent of phase. Let \(B_1\) count color words lacking \(2\cdots1\), \(B_2\) those lacking \(3\cdots2\), and \(B_{12}\) their intersection. Include empty in each. Precisely the remaining words give canonical three-run patterns, one per word. Let \(R_2\) count the two-run patterns and \(L\) be the longest increasing length, so the score is \(D-B_1-B_2+B_{12}+R_2+L\).

A canonical binary run word has a 2 preceding a 1. It can lift to the three host colors by either merging colors \(2,3\) into its right run (singleton left color 1) or merging colors \(1,2\) into its left run (singleton right color 3). Within the merged run, the selected smaller host colors must come before the selected larger ones, in value order. For either merge call the singleton \(A\), and the symbol being split \(B\), with smaller and larger host colors \(b,c\), and let \(t\) denote the singleton's host color. Put \(q=\#(AA)+\#B-1\). For a lift using first type \(u\) and last type \(v\) among its \(B\)'s, its budget is
\[
 q + [\text{starts }A][r(u)<r(t)]
   +[\text{ends }A][r(t)<r(v)]
   +[\,r(\text{last lifted letter})>d\,]
   +\kappa .
\]
All-small and all-large lifts use \(u=v=b\) or \(u=v=c\) and \(\kappa=0\). A mixed lift uses \(u=b,v=c\). If its switch is across an adjacent pair \(BB\), \(\kappa=-[r(b)<r(c)]\); if across \(B A^j B\) with \(j\ge1\), \(\kappa=[r(c)<r(t)]-[r(b)<r(t)]\). This follows by inspecting edges at the switch: a same-type adjacent \(BB\) costs one weak descent, and in \(B A^j B\) the two boundary edges contribute one when both \(B\)'s have the same type. The budget thus depends on endpoints, counts of each symbol and its runs, whether there is an adjacent pair of each symbol, and whether a symbol has at least two runs. Taking the minimum over eligible lifts and both merges counts each binary word once.

For \(L\), choose the nonempty subset of colors used by an increasing word, listed in numeric order. If this list has \(s\) colors, its baseline budget \(b\) is the number of phase-rank descents between consecutive listed colors plus the terminal penalty for its last color. If \(b\le m\), it achieves maximum length \(s+m-b\), since every repeat of a color inside its group adds one weak descent. Maximizing over the seven subsets gives \(L\).

## Rational coefficient certificate

All **phase differences**, as series in \(x\) over \(m\) at fixed \(d\), have denominator dividing
\[
 Q=(1-x)^4(1-2x)P^2,\qquad P=1-3x+x^2,
\]
and numerator degree at most 21 when written over \(Q\). Here are finite-state derivations of these bounds.

* For each \(B_i\) use states consisting of the last letter and a flag for already seeing the higher color in the forbidden pair. Between flag changes there are at most two allowed colors. Two active colors have transition weights 1 and \(x\) for the opposite moves and \(x\) for either self-loop; their denominator is \((1-x)^2-x=P\). One active color gives \(1-x\). Each individual condition has two stages of two colors, hence denominator dividing \(P^2\). For \(B_{12}\) retain both flags. A valid path either sees color 2 before color 3 (three sequential one-color stages), or sees 3 while 2 is absent (one single-color stage, then a two-color stage; color 2 cannot occur later). The denominator therefore divides \((1-x)^3P\). Converting exact budgets to counts at budget at most \(m\) adds one factor \(1-x\). For the degree bound there are at most 12 states (four flag settings times three last letters); the matrix \(I-M(x)\) has degree-one entries and invertible constant term since weight-zero transitions strictly increase phase rank. Its adjugate and the degree-one terminal penalty give numerator degree at most 12 before taking the common denominator, hence at most \(12+\deg Q=21\) afterwards. The empty word causes no larger degree.
* For \(R_2\), fix the endpoints of the binary word and write its two run counts as \(s+e_1,s+e_2\) with \(s\ge1\), \(e_i\in\{0,1\}\) determined by the endpoints and at most one nonzero. The common base budget for the merges is total length minus the number of 1-runs minus one; the two bases differ by \(e_1-e_2\). The minimizing correction \(\eta\) is constant once the endpoints, existence of a longer run in each color, and whether \(s=1\) or \(s\ge2\) are fixed. It is at most four in absolute value. Weighting the lengths of the runs by their excess over one contributes a factor 1 if all runs of a color have length one, or \((1-x)^{-s-e_i}-1\) if at least one is longer. For \(s=1\) these factors have denominator dividing \((1-x)^3\). For \(s\ge2\), expand the latter factors; a choice \(J\subseteq\{1,2\}\) of the inverse-power terms has series
\[
 \sum_{s\ge2}\frac{x^{s+e_2-1+\eta}}{(1-x)^{|J|s+\sum_{i\in J}e_i}}
 =\frac{x^{1+e_2+\eta}}
 {(1-x)^{|J|+\sum_{i\in J}e_i}((1-x)^{|J|}-x)} .
\]
The denominator divides \((1-x)^3(1-2x)P\), and adds one \(1-x\) for cumulative counts. Negative exponents in the displayed split expansion cancel since the original budgets are nonnegative; the numerator degree over \(Q\) is at most 15.
* The increasing length \(L\) is affine in \(m\) from \(m=3\), with the first three values finite corrections; its denominator divides \((1-x)^2\) and its numerator over \(Q\) has degree at most 14.

These bounds let the [checker](verify_three_run_phases.js) verify full rational identities from finitely many coefficients. It independently counts the \(B_i\) by a weighted finite-state recurrence and counts the binary words by positive run compositions, checking all coefficients through \(m=24>21\).

For readability write \(A=m+1\), \(B=\binom{m+2}{2}\), \(T=2^m\), \(g_m=[x^m]P^{-1}=F_{2m+2}\), \(h_m=[x^m]P^{-2}\), let \(g=g_m,h=h_m,g^-=g_{m-1},h^-=h_{m-1}\) and set negative indices to zero. Let \(\delta\) be 1 at \(m=0\) and zero otherwise. The phase chosen in the opening table minus the indicated competing phase has the following exact coefficients; omitted tied phases have zero difference.

| \(d\) | Compared phase | Difference |
|---:|:---|:---|
| 0 | 123 | \(-2\delta+4+3A-2B-5g+g^-+2(h-h^-)\) |
| 0 | 132, 213 | \(\delta-1+2A-B-2g+h-h^-\) |
| 0 | 231, 312 | \(2A-B+2T-4g+g^-+h-h^-\) |
| 1 | 123, 312 | \(-\delta+1+2A-B+3T-5g+2g^-+h\) |
| 1 | 132, 321 | \(-2+A+g-g^-\) |
| 1 | 213 | \(-1+g\) |
| 2 | 123, 231 | \(2+A-B-3g+g^-+h\) |
| 2 | 132 | \(2A-B-2g+g^-+h\) |
| 2 | 312 | \(1+2A-B+4T-7g+3g^-+h\) |

These expressions have denominator dividing \(Q\) and numerators of degree at most 9, so the coefficient certificate proves the identities at every size.

They are all strictly positive for \(m\ge6\). Indeed \(g_j\ge(5/2)g_{j-1}\) for \(j\ge1\) by \(g_j=3g_{j-1}-g_{j-2}\) and \(g_1=3g_0\). The Fibonacci addition identity gives \(g_i g_j\ge g_{i+j}\), hence \(h_m\ge(m+1)g_m\). Also
\[
 h_m-h_{m-1}
 =g_m+\sum_{i=0}^{m-1}g_i(g_{m-i}-g_{m-i-1})
 \ \ge\ (1+3m/5)g_m.
\]
In the table these bounds absorb all negative multiples of \(g\), except when already compensated by nonnegative multiples of \(T\); in every row with a negative \(B\) term the remaining bound dominates it since \(g_m\ge2^m>B\) for \(m\ge6\). The finite checks below that cutoff show that the cyclic-phase ranking actually stabilizes from \(n=9,4,14\) for the three respective remainders \(0,1,2\).

## The bridge to all words for \(21\le n<72\)

The same checker computes the largest possible \(D\) among **noncycling** ternary words. Use the ordinary subsequence counts by last symbol; after sorting, updating a smallest component componentwise dominates any alternative. A noncycling word must first depart from a smallest update at some step; it is enough to try the smallest component *strictly bigger* than the minimum at that step, followed by greedy minimum updates. Maximizing over those finitely many possible departure steps gives the exact noncycling \(D\) upper bound. A host permutation can have no more than \(D-1\) distinct nonempty patterns. At each \(n=21,\ldots,71\) the exact winning cyclic phase score is strictly higher than that bound, with minimum margin **5,061** at \(n=21\). The following standalone tail bound covers \(n\ge40\), overlapping this exact bridge and proving the optimizer table for every \(n\ge21\).

## Direct tail exclusion in the three-color case

Let \(\alpha>1\) solve \(\alpha^3=\alpha^2+\alpha+1\), so \(\alpha>1.83\), and set \(\phi=(1+\sqrt5)/2<1.62\). A first nonminimum update in the sorted last-symbol counts loses at least \(\alpha^{n-6}\) ordinary distinct words compared with cycling, as follows. In the sorted greedy trajectory, let \(b_j\) be the newest updated count, using \(b_j=0\) at nonpositive indices. The differences \(e_j=b_j-b_{j-1}\), beginning \(1,1,2,4\), obey the homogeneous tribonacci recurrence and satisfy \(e_j\ge\alpha^{j-2}\) by direct bases and induction. A first nonminimum update at step \(j\ge4\) loses at least \(e_{j-2}\) in some sorted coordinate, because choosing the second-smallest coordinate is the least harmful nonminimum update. The best way to continue is by minimum updates. With \(r=n-j\ge1\) remaining updates, the loss reaches the newest coordinate immediately and grows there to at least \(e_r e_{j-2}\ge\alpha^{n-6}\); if \(r=0\), the initial loss is already larger. During the warm-up \(j\le3\), the initial loss is at least one and the same propagation gives at least \(e_r\ge\alpha^{n-5}\) in the sizes under consideration.

In a cycling host, a word lacking one of the two adjacent descents can be embedded by some split between the selected lower color and higher color. The prefix before the split omits the higher color, and the suffix after it omits the lower one. Since the host cycles all three colors, the two filtered parts together have at most \(2n/3+2\) letters. Binary words of length \(k\) have at most \(F_{k+3}-1\le2\phi^k\) distinct subsequences, by the two-color minimum-update rule. Taking products for the two parts, summing over the \(n+1\) splits and both missing descents, shows that the number of bad words in the cycling host is at most
\[
 8(n+1)\phi^{2n/3+2} < 21(n+1)1.38^n .
\]
The strict inequality uses \(1.38^3>1.62^2\) and \(8\cdot1.62^2<21\). The loss \(1.83^{n-6}\) exceeds this bound for all \(n\ge40\): the inequality at 40 is an exact integer check, and the ratio \(1.83/1.38\) dominates the stepwise growth of \(n+1\) thereafter. Thus even counting only canonical three-run patterns of a cycling host beats the distinct-subsequence upper bound of every noncycling word for \(n\ge40\).
