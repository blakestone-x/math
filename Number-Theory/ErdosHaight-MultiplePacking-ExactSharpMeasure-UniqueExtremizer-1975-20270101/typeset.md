# Exact sharp measure and unique extremizer for the Erdős–Haight multiple-packing problem

## Abstract

Erdős asked in 1975 whether a measurable set S of positive real numbers containing at most one positive integer multiple of each x>1 must have measure at most 3/2. We disprove this even when S is restricted to (1,∞), and determine the sharp bound in that nontrivial normalized problem:

\[
\sup |S|=\frac{1141}{720}=1.584722\ldots.
\]

A five-interval extremizer attains the bound. It is unique up to null sets. For the literal formulation allowing all positive numbers, the sharp measure is 1861/720, since points in (0,1] have no effect on the packing constraint. The proof gives an explicit nonnegative dual weight on (1,2), verifies its pointwise covering condition by just 208 exact rational cells plus an elementary harmonic-tail inequality, and recovers the equality structure from the support of the dual weight. All interval checks are reproducible by elementary integer arithmetic.

## 1. Historical problem and statement

In *Problems and results on diophantine approximations (II)* [E], printed p. 94, the passage directly after the question on eventual integer dilations attributes to Haight the bound |S|<9 for sets of positive numbers with at most one multiple of each x>1, and asks whether |S|≤3/2, giving (3/2,3) as a sharpness example. The original printed page was inspected directly, not merely via OCR: the hypothesis x>1, fraction 3/2, preceding bound 9 and example (3/2,3) are all unambiguous. The number 3/2 is the conjectured bound, not a product or different fraction.

The literal allowance of positive S makes the interval (0,1] irrelevant to the constraint. Since Erdős's proposed extremizer lies strictly above 1, there is also a natural substantive reading excluding this irrelevant interval. We solve both formulations. In particular the conclusion does not depend on taking advantage of that literal endpoint issue.

Call a measurable set S admissible if for every real x>1,

\[
 \sum_{n\ge1}{\bf1}_S(nx)\le1. \tag{1}
\]

All measures below are Lebesgue measures. Let

\[
S_*=
 (27/16,20/9)\ \cup\
 (5/2,8/3)\ \cup\
 (27/10,3)\ \cup\
 (9/2,5)\ \cup\
 (20/3,27/4). \tag{2}
\]

**Theorem 1.** Every admissible measurable set S⊂(1,∞) satisfies

\[
 |S|\le1141/720. \tag{3}
\]

The set S_* is admissible and attains equality. Every admissible S having equality in (3) agrees with S_* up to a null set.

For arbitrary admissible S⊂(0,∞),

\[
 |S|\le1861/720, \tag{4}
\]

with equality attained by (0,1]∪S_* and unique up to null sets. More generally replacing x>1 by x>a>0 multiplies each sharp bound by a in the corresponding normalized and literal formulations.

The original threshold 3/2 is strictly false even in the normalized formulation: the excess is 61/720. The result is a sharp replacement of the historic bound rather than a counterexample based solely on the irrelevant region below 1.

## 2. Primal admissibility and exact measure

It suffices to show that the sets n^{-1}S_* intersected with (1,∞), for distinct positive integers n, are pairwise disjoint. Since sup S_*=27/4<7, there are only six potentially nonempty sets. They are the following open intervals (the left endpoint 1 is excluded):

| n | (n^{-1}S_*)∩(1,∞) |
|---:|---|
| 1 | (27/16,20/9), (5/2,8/3), (27/10,3), (9/2,5), (20/3,27/4) |
| 2 | (1,10/9), (5/4,4/3), (27/20,3/2), (9/4,5/2), (10/3,27/8) |
| 3 | (3/2,5/3), (20/9,9/4) |
| 4 | (9/8,5/4), (5/3,27/16) |
| 5 | (4/3,27/20) |
| 6 | (10/9,9/8) |

In increasing order over all rows, these intervals are

\[
\begin{gathered}
(1,10/9),\ (10/9,9/8),\ (9/8,5/4),\ (5/4,4/3),\\
(4/3,27/20),\ (27/20,3/2),\ (3/2,5/3),\
(5/3,27/16),\ (27/16,20/9),\\
(20/9,9/4),\ (9/4,5/2),\ (5/2,8/3),\
(27/10,3),\ (10/3,27/8),\\
(9/2,5),\ (20/3,27/4).
\end{gathered}
\]

They are disjoint, with consecutive endpoints allowed because the intervals are open. Hence (1) holds literally for every x>1, not just almost everywhere.

In particular the union of these inverse images covers (1,2) up to finitely many endpoints. The measure of S_* is

\[
 (20/9-27/16)+(8/3-5/2)+(3-27/10)+(5-9/2)
      +(27/4-20/3)=1141/720. \tag{5}
\]

One way to find this set is to start with the proposed interval (3/2,3), add (9/2,5), and remove the overlapping half- and third-images. Then add (20/3,27/4), removing the overlapping third-, fourth-, and two-fifths-images. The first step gains 1/12; the second gains 1/720. The exact table above, rather than any heuristic exchange argument, verifies the resulting construction.

## 3. A dual measure bound

For any nonnegative measurable weight \(\eta\) supported in (1,∞) and integrable there, define its covering profile

\[
 D_\eta(s)=\sum_{n\ge1}\frac{\eta(s/n)}{n}. \tag{6}
\]

Multiplying (1) by \(\eta(x)\), integrating over x>1, and substituting s=nx separately in each nonnegative summand gives, by Tonelli,

\[
 \int_S D_\eta(s)\,ds
 =\int_1^\infty \eta(x)\sum_{n\ge1}{\bf1}_S(nx)\,dx
 \le \int_1^\infty\eta(x)\,dx. \tag{7}
\]

Thus a weight with \(D_\eta(s)\ge1\) for almost every s>1 provides a bound on |S| for every admissible measurable S⊂(1,∞), including unbounded sets.

Use the following step function; its values at breakpoints can be set to zero and play no role in the integral or almost-everywhere inequality:

| x interval | η(x) |
|---|---:|
| (1,10/9) | 2 |
| (10/9,9/8) | 21/10 |
| (9/8,5/4) | 7/3 |
| (5/4,3/2) | 2 |
| (3/2,5/3) | 5/4 |
| (5/3,2) | 1 |
| elsewhere | 0 |

Its integral is exactly

\[
 \int_1^\infty\eta(x)\,dx
 =\frac{6846}{4320}=\frac{1141}{720}. \tag{8}
\]

We verify both the covering inequality and the equality locus.

### 3.1. Analytic tail

For almost every x the chosen weight dominates 2 on (1,3/2) and 1 on (3/2,2), vanishing elsewhere. Consequently, away from countably many scaled breakpoints,

\[
 D_\eta(s)
 \ge 2\sum_{2s/3<n<s}\frac1n+\sum_{s/2<n<2s/3}\frac1n .
\]

If B>A+1>1 then

\[
 \sum_{A<n<B}\frac1n\ge\log\frac{B}{A+1}.
\]

Indeed the first integer in the sum is at most A+1 and the last integer plus one is at least B, and the integral of 1/t on each unit interval starting at an integer is at most the inverse of that integer. In our application at s≥60 all intervals have length greater than one. Using \(\log(1+u)\le u\), we obtain

\[
\begin{aligned}
 D_\eta(s)&\ge 2\log\frac{s}{2s/3+1}+\log\frac{2s/3}{s/2+1}\\
 &\ge 2\log(3/2)+\log(4/3)-5/s\\
 &=\log3-5/s>1\qquad(s\ge60),
\end{aligned} \tag{9}
\]

where the last inequality follows from \(\log 3=2\,\operatorname{arctanh}(1/2)>1+1/12=13/12\) by its convergent positive-term power series. Thus the cover is strictly greater than one on this tail except at an irrelevant countable set.

### 3.2. Finite exact covering certificate

On 1<s<60 only n≤59 can contribute. All breakpoints of (6) in this range are integer multiples of the listed rational breakpoints of \(\eta\). The function is constant between consecutive breakpoints. We give the entire finite check in integer form, so no numerical approximation to the profile or to transcendental functions is involved.

Use common breakpoint denominator 72 and common weight denominator 60. Write

\[
 \mathbf b=(72,80,81,90,108,120,144),\quad
 \mathbf w=(120,126,140,120,75,60).
\]

Form the sorted list L of distinct integers \(n b_j\le4320\) for \(1\le n\le60\), together with 72 and 4320. For consecutive values \(a,b\) in L, the real midpoint of the corresponding interval is \(s=(a+b)/144\). The only contributing pair (n,j) satisfies

\[
 2n b_j<a+b<2n b_{j+1}.
\]

Take \(N=60!\). This profile's numerator over common denominator \(60N\) on the whole open cell is exactly the integer

\[
 T(a,b)=\sum_{\substack{1\le n\le60,\ 0\le j\le5\\
           2n b_j<a+b<2n b_{j+1}}}w_j (N/n). \tag{10}
\]

Hence checking \(T(a,b)\ge60N\) for each cell is an exact rational comparison. There are 208 cells. The check verifies all 208 comparisons, and the consecutive equality cells merge to precisely the following intervals, with endpoints divided by 72:

\[
 [120,160],\quad [180,216],\quad [324,360],\quad [480,486].
\]

Brackets in this report indicate the merged endpoints, not the values at those endpoints. The almost-everywhere equality locus is therefore

\[
 E_*=(5/3,20/9)\cup(5/2,3)\cup(9/2,5)\cup(20/3,27/4). \tag{11}
\]

Here is a complete short pseudocode verification of (10), in ordinary arbitrary-precision integer arithmetic:

    B = [72,80,81,90,108,120,144]
    W = [120,126,140,120,75,60]
    L = sorted({72,4320} union
               {n*b : 1<=n<=60, b in B, n*b<=4320})
    N = factorial(60)
    equality = []
    for a,b in consecutive_pairs(L):
        T = sum(W[j]*(N//n)
                for n in 1..60 for j in 0..5
                if 2*n*B[j] < a+b < 2*n*B[j+1])
        assert T >= 60*N
        if T == 60*N: append_and_merge(equality,[a,b])
    assert length(L)-1 == 208
    assert equality == [[120,160],[180,216],[324,360],[480,486]]

The accompanying runnable JavaScript certificate implements exactly this loop, as well as 375 distinct-multiplier interval comparisons independently verifying the primal table and the rational sums in (5) and (8). Its exact replay outputs:

    PRIMAL PASS 375 exact distinct-multiplier interval comparisons.
    PRIMAL measure 1141/720; dual integral 6846/4320 = 1141/720.
    DUAL PASS 208 open rational cells on (1,60).
    DUAL equality intervals, endpoints /72: [[120,160],[180,216],[324,360],[480,486]]
    Analytic tail for s>=60: log(3) - 5/s > 1.
    PASS sharp value and equality-locus certificate.

The analytic tail (9) and this finite certificate exhaust the whole half-line, except for a countable set which cannot affect the integration in (7). In particular \(D_\eta(s)\ge1\) for almost every s>1. Combining (7) and (8) proves (3), and (5) proves sharpness.

## 4. Equality and uniqueness up to null sets

Suppose S⊂(1,∞) is admissible and has measure 1141/720. Both inequalities in

\[
 |S|\le \int_S D_\eta(s)\,ds
       \le \int_1^\infty\eta(x)\,dx=1141/720
\]

are equalities. Therefore \(D_\eta(s)=1\) for almost every s in S. By the complete equality-locus certificate (11) and strict tail (9), S is contained in \(E_*\) up to a null set. Removing the null exceptional set and scaling it by reciprocal integers does not change any of the following almost-everywhere assertions.

Equality in (7), together with the strict positivity of \(\eta(x)\) on (1,2) outside finitely many breakpoints, gives

\[
 \sum_{n\ge1}{\bf1}_S(nx)=1
 \quad\hbox{for almost every }1<x<2. \tag{12}
\]

We recover S from these compulsory choices. All possibilities below are obtained by intersecting the fixed set \(E_*\) with the multiples of x; its endpoint 27/4 means only n=1,…,6 are relevant.

* For \(1<x<10/9\), the only multiple in \(E_*\) is 2x, so this forces \((2,20/9)\subset S\) up to null sets.
* For \(10/9<x<9/8\), the only multiple in \(E_*\) is 6x. Thus the whole interval \(I=(20/3,27/4)\) is forced.
* For \(9/8<x<5/4\), the only multiple in \(E_*\) is 4x, forcing \(J=(9/2,5)\).
* For \(5/4<x<3/2\), the possible multiples are 2x and, precisely for \(4/3<x<27/20\), also 5x in I. Since I is already forced, those latter 2x are prohibited by (1). For all other x in this range, (12) forces 2x. This gives exactly the two intervals \((5/2,8/3)\) and \((27/10,3)\) from this range.
* For \(3/2<x<5/3\), the only multiple in \(E_*\) is 3x in the already forced J.
* For \(5/3<x<2\), the possible multiples are x and, precisely when \(5/3<x<27/16\), 4x in I. The latter are already forced. Therefore x is prohibited on \((5/3,27/16)\) and forced on \((27/16,2)\).

All assertions here are modulo null sets; a fixed integer scaling preserves null sets. The resulting forced subsets fill exactly (2), and their measure equals the upper bound. This establishes uniqueness up to null sets without asserting that arbitrary null-set modifications preserve the literal pointwise constraint (1).

## 5. Literal positive-number formulation and scaling

For x>1 every positive integer multiple nx is strictly greater than 1. Hence (1) places no restriction on S∩(0,1]. Its measure is at most 1, attained by the entire interval. Applying (3) to S∩(1,∞) proves (4); equality requires the full measure-one initial interval and the preceding extremizer up to null sets. Conversely their union is admissible pointwise, as checked in Section 2. The scaling statement follows by dividing all elements of S and all x by the positive cutoff a.

## 6. References and scope

[E] P. Erdős, *Problems and results on diophantine approximations (II)*, in Répartition modulo 1 (Actes du Colloque de Marseille-Luminy 1974), Lecture Notes in Mathematics 475, Springer, 1975, pp. 89–99, DOI 10.1007/BFb0074258, printed p. 94, Section 5. Direct primary PDF https://www.renyi.hu/~p_erdos/1975-31.pdf , sixth PDF page. The printed source was rendered and inspected: Haight's bound 9 and Erdős's question at 3/2 are literally stated, with the interval (3/2,3) as example.

[H] J. A. Haight, *A linear set of infinite measure with no two points having integral ratio*, Mathematika 17 (1970), 133–138. This is the author's related antecedent cited by Erdős on the following page. The bound 9 is credited according to Erdős's actual historical report, not asserted as independently checked in Haight's full paper. The present at-most-one-multiple problem is not the infinite-measure primitive-ratio problem or the eventual-dilation problem (separate Erdős questions #1195 and #1197, both with prior modern resolutions).

Current exact source searches located the 1975 paper and its modern source-library record, but no conflicting sharp value or primal-dual proof. Independent raw searches over WRS 14,045 and AIRR 5,212 records and the existing 86,168-path own tree found zero exact Haight multiple-packing, 1141/720, 1861/720, or source matches. A fresh untruncated own-tree query at a2913e6c (86,278 paths) also found no related match. The proof is unconditional, with an explicit finite integer certificate and analytic global tail. Independent full cold mathematical reconstruction checked the primal intervals, Tonelli dual, exact profile and strict harmonic tail, and uniqueness. A separate Node replay independently reproduced all 375 primal comparisons, all 208 rational dual cells and the exact equality locus. These are internal proof and source checks, not a claim of external refereeing.
