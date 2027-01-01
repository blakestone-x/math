# Deterministic super-uniform dispersion in all dimensions at the optimal power-law exponent

## Abstract

Adiceam's survey asks for deterministic sequences whose fractional parts remain uniformly dense under every linear drift and at every starting index. We give a deterministic rational sequence in every dimension d≥1 with super-uniform dispersion

O_d( [ (log N)² (1+log log N) (1+log log log N)² / N ]^{1/d} ).

Equivalently, for each η>0 the bound is O_{d,η}((N^{-1}(log N)²(log log N)^{1+η})^{1/d}) as N tends to infinity. The power N^{-1/d} is optimal by volume; the logarithmic factors have not been proved necessary. The same sequence works at all scales, all starting indices, and all linear drifts. It is evaluated deterministically at integer index n with a number of bit operations polynomial in the numerical value of n for each fixed d (not claimed polynomial in log n). We construct finite periodic words by an exact conditional-expectation elimination over rational grids, and place them on a prefix-free family of low-bit residue classes with an explicit index activation rule. The result gives nearly optimal power-law visibility for deterministic forests of Peres type in every ambient dimension. It does not improve the best general deterministic dense-forest constructions of Tsokanos which use a different geometric arrangement.

## 1. Source question and scope

F. Adiceam, Around the Danzer problem and the construction of dense forests, L'Enseign. Math. 68 (2022), 25–60, arXiv:2010.06756v4, https://arxiv.org/pdf/2010.06756 , Definition 2 and Equation (15), defines super-uniform dispersion of a sequence of d-dimensional torus points by taking a supremum over all starting indices and all linear trends. Problem 17 asks for the optimal possible decay, in particular O(N^{-1/d}); Problem 18 asks for the best decay achievable by deterministic sequences. The older deterministic planar Peres-type result of Tsokanos is reported as Theorem 9 in this survey.

The precise subsequent primary source is I. Tsokanos, Danzer's Problem, Effective Constructions of Dense Forests and Digital Sequences, arXiv:2111.02773, https://arxiv.org/pdf/2111.02773 , published Mathematika (2022), DOI 10.1112/mtk.12153. Its digital super-uniform sequence theorem (Theorem 1.0.3 in the arXiv PDF, Theorem 1.4 in the journal presentation) gives a deterministic planar Peres-type forest of visibility ε^{-2} exp(O(√log(1/ε))). Its different, general curtain-based dense-forest construction (Corollary 1.0.1 in the arXiv PDF) gives better visibility in all dimensions, approximately ε^{-(ambient dimension−1)} log(1/ε)(log log(1/ε))^{1+η}. Tsokanos's journal §4, Lemma 4.1 and Equations (17)–(18), also supplies the direct antecedent for placing periodic finite blocks on dyadic residue classes. Our near-optimal finite words obtained by rational conditional expectation and the slower self-delimiting allocation refine that mechanism. Its §5, Question 2, explicitly asks for deterministic planar Peres visibility of order ε^{-2}; the bound below is stronger in its power. The present work concerns the sequence-specific Peres requirement and does not claim a better bound for unrestricted deterministic dense forests.

The finite-block method below is classical conditional-expectation derandomization of a finite union bound, not a new general derandomization principle. The additional step is to combine a more slowly decaying explicit residue allocation with the near-optimal finite-word cover, so that every scale occurs in one infinite rational sequence with uniformity over arbitrarily translated windows, linear trends, and a polynomial numerical-index computation. We credit the prior dyadic periodic-block construction described above. Independent random infinite sequences do not satisfy the uniform-in-start condition: almost surely they have arbitrarily bad long translated windows. Our construction does not rely on such a sequence.

We work on T^d=(R/Z)^d with the distance

||x||_T = max_{1≤i≤d} min_{m∈Z}|x_i−m|.

For a sequence v=(v_n)_{n≥0} in T^d define exactly the super-uniform covering radius

δhat_v(N) =
sup_{m≥0 integer} sup_{ξ,a∈T^d} min_{0≤k<N}
 ||v_{m+k}−(m+k)ξ−a||_T.                        (1)

Trends and targets may be reduced modulo Z coordinatewise, because each index is an integer. The offset mξ may alternatively be absorbed into the target. This agrees with Adiceam's definition up to the harmless norm convention.

Define \(\ell_1(N)=1+\log N\), \(\ell_2(N)=1+\log(1+\log N)\), and \(\ell_3(N)=1+\log(1+\log(1+\log N))\), using natural logarithms. The exact global form of our bound is

δhat_v(N) ≤ C_d [ \ell_1(N)^2 \ell_2(N) \ell_3(N)^2 / N ]^{1/d}      (2)

for all integers N≥1.

## 2. Finite periodic words which cover all drifts

**Lemma 1.** For every power of two L=2^j, j≥1, there is a deterministic rational word w_0,...,w_{L−1}∈T^d such that, for every cyclic offset s∈{0,...,L−1}, every ξ,a∈T^d,

min_{0≤k<L} ||w_{(s+k) mod L}−kξ−a||_T
 ≤ C_d (j/L)^{1/d}.                             (3)

Such a word can be computed in time polynomial in L for fixed d, with exact rational arithmetic.

**Proof.** Let C=4^d(8d+8). Put b=max(1, floor((L/(Cj))^{1/d})); the floor can be computed using integer comparisons b^d Cj≤L. If b=1, take the constant zero word; the covering radius is at most 1/2, and (3) holds with a fixed larger constant because L/(Cj)<2^d. Assume henceforth b≥2.

Set q=8b. Use the discrete rational grid

G=(q^{-1}Z/Z)^d,

of size q^d, for word values and for target values. Use slope grid

H=((qL)^{-1}Z/Z)^d

of size (qL)^d. We first seek a finite word such that for *each* triple of discrete data

(s, ξ', a') ∈ {0,...,L−1} × H × G

there exists k, 0≤k<L, with

||w_{(s+k) mod L}−kξ'−a'||_T≤1/(4b).             (4)

The number E of such events is

E=L(qL)^d q^d=8^{2d} L^{d+1} b^{2d}
 ≤8^{2d} L^{d+3},

because b^d≤L.

For the existence estimate only, choose the L word positions mutually independently and uniformly from G. For fixed discrete data, as k runs over the length-L block, every word position occurs once; their values remain independent despite the cyclic change of order. At any position the probability of falling within the torus max-norm cube of radius 1/(4b) about the desired point is at least (1/(4b))^d. To verify this elementary grid estimate, in each coordinate the interval of length 1/(2b)=4/q contains at least two distinct residues of q^{-1}Z/Z, even if it wraps around the torus or its endpoints are not grid points. Therefore its relative count is at least 2/q=1/(4b); multiply the coordinate estimates.

Consequently the probability of failure for one triple is at most

(1−(4b)^{-d})^L ≤ exp(−L/(4b)^d)
 ≤ exp(−(8d+8)j),

using b^d≤L/(Cj). The expected number of failing triples is at most

8^{2d} L^{d+3} exp(−(8d+8)j)<1.                 (5)

Indeed the logarithm of the prefactor is (6d+(d+3)j) log2 ≤(7d+3)j log2 <(8d+8)j.

Here is a wholly deterministic construction, rather than a random search or an appeal to an unknown successful sample. Assign word positions in order w_0,...,w_{L−1}. Given their already assigned values, for each candidate grid value for the next position calculate the exact conditional expected number of failing discrete triples when the remaining positions are still independent uniform on G. For a fixed triple, this number is zero if a hit has already occurred; otherwise its conditional failure probability is the product over the unassigned positions of the ratios

(number of grid points at that position failing the relevant rational torus-ball test)/|G|.

The ratios are computed by finite enumeration of G and rational coordinate comparisons, including the periodic distances. All denominators are powers of |G|. Choose the lexicographically first value attaining the smallest conditional expectation. The average of these expectations over the |G| candidates is the current conditional expectation, so the selected value never increases it. Starting from (5), after all L positions have been assigned, the number of failing triples is a nonnegative integer strictly less than one. It is zero. Thus the deterministic word meets (4).

For arbitrary ξ,a∈T^d choose nearest ξ'∈H and a'∈G in each torus coordinate, with ||ξ−ξ'||_T≤1/(2qL) and ||a−a'||_T≤1/(2q). Multiplication by k on the torus is k-Lipschitz for this metric, so for 0≤k<L the total added error is at most 1/q=1/(8b). A hit in (4) therefore gives error at most 3/(8b)<1/b. Since b≥2 implies b≥(1/2)(L/(Cj))^{1/d}, this proves (3).

For the complexity assertion, |G|≤8^d L and E≤8^{2d}L^{d+3}, while the slope/target grid denominators have O_d(log L) bits. One deliberately simple implementation at each of the L assignment steps evaluates all |G| candidate values, scans all E triples, and for each triple scans at most L positions and enumerates |G| points when necessary to obtain exact conditional probabilities. This is a polynomial number of rational tests in L for fixed d. Products and sums of these probabilities can be computed via integer arithmetic with common denominators |G|^{number of unassigned positions}, using O_d(L log L) bits plus O(log E) for the sum numerator. Ordinary exact integer arithmetic is polynomial in those bit sizes. Thus the bit time is polynomial in L for each fixed d. We make no claim of an efficient practical implementation or of a uniform polynomial exponent in d. □

The cyclic offsets in the event list are important: a periodic repetition of a word verified only at offset zero would not immediately yield the uniform translated-window guarantee under arbitrary drift.

## 3. A disjoint family of residue classes with slow density decay

We give an explicit self-delimiting binary code for all positive integers j. For a positive integer a, its Elias-gamma code consists of floor(log₂ a) zeros followed by the usual binary representation of a; it has length 2 floor(log₂ a)+1. These codes are prefix-free, and the integer a can be recovered from the code.

For j≥1 put k=floor(log₂ j) and h=floor(log₂(k+1)). Construct a binary string P_j as follows:

1. write the Elias-gamma code of h+1;
2. append the lower h binary digits of k+1, i.e. its binary expansion after removing the initial 1;
3. append the lower k binary digits of j, i.e. the binary expansion of j−2^k padded to length k.

Empty suffixes are allowed when h or k is zero. The first segment determines h, then the second determines k, then the third determines j. Hence the strings P_j form a prefix-free family. Their lengths are

ell_j=k+h+2 floor(log₂(h+1))+1.

Set q_j=2^{ell_j}, and interpret the bits of P_j as the successive low-order binary bits of an integer residue a_j modulo q_j (the first bit of the string is the least significant bit). Define

A_j={n≥0 integer: n≡a_j mod q_j}.

These residue classes are pairwise disjoint: membership in two classes would mean their defining bit strings agree up to the end of the shorter one, making it a prefix of the other.

The elementary length formula gives

q_j ≤ C j (1+log j)(1+log(1+log j))²
    = C j \ell_1(j)\ell_2(j)^2.                  (6)

Indeed 2^k≤j, 2^h≤k+1, 2^{2 floor(log₂(h+1))}≤(h+1)², and h≤log₂(k+1). Absolute constants absorb the changes of logarithm basis. Moreover q_j is nondecreasing in j, and

q_{j+1}≤16 q_j.                                  (7)

When j increases by one, k either stays fixed or increases by one. In the latter case h increases by at most one, and floor(log₂(h+1)) increases by at most one. Thus ell_j increases by at most four.

Refining Tsokanos's prior geometric dyadic allocation, the use of a self-delimiting code with three segments is an explicit way of allocating densities 1/q_j of order 1/[j log j (log log j)^2]. A less tight but still sufficient choice is any computable disjoint family with dyadic moduli of order j(log j)^2; the present allocation saves one iterated logarithm. No probability of assigning a position to a scale is involved.

## 4. The infinite sequence and its uniform windows

Let L_j=2^j. Construct for each j the word w^{(j)} of length L_j by Lemma 1. Define the infinite rational sequence v_n, n≥0, by the following deterministic rule:

If n belongs to A_j for one of the (unique) possible j **and** n≥L_j, let

v_n = w^{(j)}_{((n−a_j)/q_j) mod L_j}.            (8)

In all other cases put v_n=0∈T^d.

The activation condition n≥L_j is needed for the numerical-index complexity statement. A residue class of very high index j can contain a small nonnegative integer; without this condition checking or constructing its enormous word could defeat a polynomial-in-n evaluation. To compute v_n under (8), it suffices to check j≤floor(log₂ n) (for n≥1), compute the explicit q_j,a_j, and check the residue. At most one matches. Its word has length L_j≤n and is computed by the deterministic polynomial algorithm of Lemma 1. The residue and word-index arithmetic uses O(log n) bits times a fixed polynomial in log n; even using all j in the given range and re-computing words, the total evaluation time is polynomial in the numerical value of n for each fixed d. The output is a rational vector with O_d(log n) bits.

**Theorem 2.** The sequence (8) satisfies (2).

**Proof.** Fix a scale j. Any block of N consecutive nonnegative integer indices with N≥(q_j+1)L_j contains at least L_j consecutive hits of the progression A_j at indices n≥L_j. Indeed at most L_j indices of the block can precede the activation threshold; the remaining consecutive suffix has length at least q_j L_j. A residue class modulo q_j has at least L_j members in any integer block of that length. Those progression members are consecutive in its own counter.

Given a block starting at m, a trend ξ∈T^d and a target a∈T^d as in (1), let n_0=a_j+q_j t_0 be the first of such L_j active progression members. For the selected indices n=n_0+q_j k, 0≤k<L_j, the difference in (1) is

v_n−nξ−a =
w^{(j)}_{(t_0+k) mod L_j}−k(q_j ξ)−(n_0 ξ+a).

The slope q_j ξ and the target n_0 ξ+a are arbitrary torus vectors. Lemma 1 applies uniformly to this slope, target, and the cyclic offset t_0 mod L_j. Thus

δhat_v(N)≤C_d (j/L_j)^{1/d} whenever N≥(q_j+1)L_j.       (9)

For sufficiently large N choose the largest j≥1 meeting this inequality on the block length. Such j exists and tends to infinity with N; the thresholds are increasing. By maximality, (7) and L_{j+1}=2L_j,

N <(q_{j+1}+1)L_{j+1}≤32(q_j+1)L_j.

Consequently (9) and (6) give

δhat_v(N)^d ≤C_d j(q_j+1)/N
 ≤C_d j² \ell_1(j)\ell_2(j)²/N.

Finally L_j=2^j≤N implies j≤log₂ N, whence j²≤C \ell_1(N)², \ell_1(j)≤C \ell_2(N), and \ell_2(j)≤C \ell_3(N), with absolute constants. This proves (2) for large N. For the finitely many smaller N increase C_d, using the trivial covering radius bound 1/2. All suprema in (1) are handled by the same word and block argument for their respective m,ξ,a. □

In asymptotic notation (2) is

δhat_v(N)=O_d(N^{-1/d} (log N)^{2/d}
                         (log log N)^{1/d}(log log log N)^{2/d}).

In particular, for every η>0 it is

O_{d,η}(N^{-1/d}(log N)^{2/d}(log log N)^{(1+η)/d}).

This improves the power-law exponent in the deterministic Peres-type sequence theorem reported in the above primary sources. It does not remove the logarithmic losses. For every sequence and every m,ξ its length-N set of torus points has covering radius at least 1/(2N^{1/d}), because the N cubes of side twice the covering radius must cover a torus of volume one. Therefore the power N^{-1/d} itself is optimal in all dimensions, and (2) attains it up to logarithmic factors. We do not claim the full O(N^{-1/d}) answer to Problem 17.

## 5. Consequence for Peres-type dense forests

Use the equivalence in Adiceam Theorem 8 (arXiv:2010.06756v4, §3.3.3). For a deterministic super-uniformly dispersed sequence in T^d there is a deterministic dense forest of finite upper uniform density in R^{d+1}, with visibility controlled by the inverse of its dispersion estimate. We recall the elementary construction for completeness.

Extend v to all integer indices by v_{−n}=v_n. Let

F_1={(n, v_n+z): n∈Z, z∈Z^d}⊂R^{d+1},

and take the union of its d+1 rotations/interchanges bringing the first coordinate direction to each coordinate direction. F_1 has at most a constant times T^{d+1} points in any translate of a ball of radius T≥1, because its first coordinate is integral and each slice is a translate of the fixed lattice Z^d. So the finite union has bounded upper uniform density.

For any line segment, at least one coordinate of its unit direction has absolute value at least 1/√(d+1). In the corresponding rotated family, crossing the integer levels of that coordinate produces consecutive integer indices in a number comparable to the segment length. The remaining coordinates of the line at those levels are affine functions nξ+a. If the indices cross zero, at least half lie on a single sign; on reversing the negative indices the reflected sequence has the same dispersion bound with the drift sign reversed. A hit of dispersion ≤ε/√d thus gives a point of the forest at Euclidean distance at most ε from the segment. Inverting (2) yields, as ε↓0 and for fixed d,

V(ε) = O_d( ε^{-d} (log(1/ε))²
                      (log log(1/ε)) (log log log(1/ε))² ).

For example the substitution N equal to a sufficiently large constant times the displayed expression makes the right-hand side of (2) at most ε/√d, since log N is bounded by a constant depending on d times log(1/ε), and the iterated logarithms likewise; the fixed scaling constant controls the remainder. This is a deterministic rational Peres-type dense forest nearly attaining the optimal power ε^{-d}. The union need not be uniformly discrete; each individual curtain family is uniformly discrete, but points from different orientations may approach each other. We make no claim to resolve the stronger question of optimal or near-optimal visibility with uniform discreteness.

The general deterministic forests of Tsokanos have stronger logarithmic factors by a different curtain-density construction. The distinction and novelty sought here are the strong sequence-level uniformity (all affine trends on every translated interval), the common one-point-per-layer Peres structure, and explicit polynomial-in-n evaluation. This is a quantitative partial answer to Adiceam Problems 17–18, not a proof of the original Danzer finite-density question.

## References

- F. Adiceam, Around the Danzer problem and the construction of dense forests, L'Enseign. Math. 68 (2022), 25–60, arXiv:2010.06756v4, Definition 2, Eq. (15), Theorem 8, Problems 17–18.
- I. Tsokanos, Danzer's Problem, Effective Constructions of Dense Forests and Digital Sequences, Mathematika (2022), DOI 10.1112/mtk.12153, arXiv:2111.02773, Theorem 1.0.3 and Corollary 1.0.1 (arXiv numbering).
- F. Adiceam, Y. Solomon, B. Weiss, Uniformly Diophantine sets of vectors and dense forests; the probabilistic construction is credited by Adiceam's survey §3.4, Theorem 10.
- D. Haussler, E. Welzl, epsilon-nets and simplex range queries, Discrete Comput. Geom. 2 (1987), 127–151; J. Matoušek, Approximations and optimal geometric divide-and-conquer, J. Comput. System Sci. 50 (1995), 203–208. Classical epsilon-net probabilistic and deterministic methods, for context; our finite rational covering lemma is separately proved.
