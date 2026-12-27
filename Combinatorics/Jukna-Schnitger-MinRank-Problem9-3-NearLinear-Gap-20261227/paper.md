# Near-linear gap in Jukna–Schnitger Problem 9.3: partial binary min-rank versus robust row and column independence

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. This establishes an almost linear gap (rather than the previously exhibited logarithmic gap), and the precise order of the gap for a simple random model. It does not determine the optimal universal constant or rule out a linear worst-case gap. No claim to resolve the separate min-rank conjecture about semi-linear circuit solution sets.

## Source and prior

S. Jukna and G. Schnitger, Min-Rank Conjecture for Log-Depth Circuits, Journal of Computer and System Sciences 77(6) (2011) 1023–1038, DOI10.1016/j.jcss.2009.09.003, https://arxiv.org/abs/1005.1009 , https://arxiv.org/pdf/1005.1009 , Section4 and Problem9.3 (preprint p19). The authors ask how large the ratio mr(A)/max(mr_col(A),mr_row(A)) can be. Their Lemma8.4 exhibits a logarithmic gap using code matrices. Same problem as Problem1 in earlier ECCC technical report 2009/008 https://eccc.weizmann.ac.il/report/2009/008/download/ .

Exact current repo gate for arXiv1005.1009 returned zero; no duplicate found before work. Targeted conventional queries for Jukna–Schnitger row/column min-rank gap, random partial matrices, Problem9.3 and later author results returned the original paper/report and unrelated usages, no exact near-linear construction. Specialist direct coverage incomplete. The counting, binomial concentration and elementary GF(2) argument below are standard tools; no claim of first discovery.

## Definitions (literal source)

A partial binary matrix A has entries 0,1,*; each star can independently be completed to 0 or1. Its min-rank mr(A) is the minimum ordinary rank over GF(2) of any completion. A set of rows is robustly independent when it remains linearly independent under EVERY completion; mr_row(A) is the maximum size of such a set. The column quantity is analogous, or mr_col(A)=mr_row(A^T). The source calls these “independent” rows/columns; they are not the minimum possible row-rank across completions (that would simply equal mr).

For any specified nonempty subset of rows S, a binary coefficient vector x supported on S can be made a dependence in some completion iff no column witnesses a fixed odd sum on its support. Explicitly, if a column contains a star in the support of x then it can be filled to make the parity sum zero; otherwise its parity is fixed. The columns are independently completable, so the sole obstruction is a fully specified odd parity column. This elementary characterization is already in source §4, credited.

## Theorem

For each n let A_n be an n by n random partial binary matrix, entries independent with P(*)=1/2 and P(0)=P(1)=1/4. There exist absolute c,C>0 such that with probability tending to one,
  c n <= mr(A_n) <= n,
  c log n <= mr_row(A_n),mr_col(A_n) <= C log n.
Consequently the ratio in Problem9.3 is Theta(n/log n) with high probability for this model. In particular for every sufficiently large n there exists a square partial binary matrix attaining gap at least c' n/log n. The worst-case universal trivial upper is n (for positive minrank); the theorem is within a logarithmic factor of that and establishes exponent one for the worst-case gap. It is not a matching general upper.

## 1. Linear minimum completion rank

For a fixed n by n binary matrix M, probability M completes A_n is (3/4)^{n²}, since a cell either star or specified equal to the fixed bit (independent). Every matrix of rank at most r factors M=XY with X n by r and Y r by n over GF(2), by padding a lower rank factorization with zeros. Thus number of such matrices is at most 2^{2nr}. Union bound:
  P(mr(A_n)<=r) <=2^{2nr}(3/4)^{n²}.
Take r=floor(n/10). This is exp(-c_0 n²) since 0.2 ln2+ln(3/4)<0. Hence mr is linear with overwhelmingly high probability. The upper n is trivial.

## 2. Robust row min-rank upper bound

Let k=ceil(128 ln n) with natural log, l=ceil(k/8); for large n, k<=n. A column is called heavy for a fixed k-subset S of rows if more than 3k/4 of its entries in S are specified. For fixed S and a fixed column, specified count is Bin(k,1/2), so Hoeffding gives heavy probability <=exp(-k/8). For a fixed set of l columns these events are independent because involved entries are disjoint. Union bound over row sets S and l column sets L gives
  P(exists S of size k with >=l heavy columns)
  <= C(n,k) C(n,l) exp(-kl/8)
  <= exp((k+l)ln n-kl/8).
Since l>=k/8 and l<=k/8+1, exponent <=(9k/8+1)ln n-k²/64, tending to -infinity using k>=128 ln n. Thus simultaneously for every k-set S, fewer than l columns are heavy, with probability 1-o(1). This is a uniform assertion over ALL S, not analysis of a predetermined row set.

On this event, fix any k-set S. Work in GF(2)^S. For each heavy column, fill its stars with zero (on S) to give a fixed vector; impose the linear equation that its inner product with x is zero. This gives a subspace W of coefficient vectors of dimension at least k-(l-1)>=7k/8. The equations are only used to construct x, not a promise to complete all other columns by zero.

For each light column j let T_j be its set of specified positions in S. If a nonzero coefficient x were to have a forced odd sum in column j, its support would necessarily be a subset of T_j. There are at most 2^{|T_j|}<=2^{3k/4} binary vectors with this support restriction, whether or not the parity is actually odd. Exclude all such vectors, for all light columns. The union excludes at most n 2^{3k/4} vectors. For sufficiently large n,
  2^{7k/8} > n 2^{3k/4}+1,
since 2^{k/8}>=n^{16 ln2}. Hence W contains some nonzero x not excluded. In every light column, at least one selected row is a star, so its parity can be filled to zero. In every heavy column, completing its stars by zero realizes the imposed parity equation. Consequently one can complete each column independently (and fill irrelevant stars arbitrarily) to make the nonempty combination of rows indicated by x identically zero. Thus S is not robustly independent. Since S arbitrary, no k rows are robustly independent, and no larger set can be (hereditary under subsets). Hence mr_row(A_n)<k.

The transpose has the same random law. Applying the same result and union bound gives mr_col(A_n)<k as well with probability 1-o(1). No independence between these two high-probability events is needed.

## 3. Matching random-model logarithmic lower bounds

Let b=floor((log_2 n)/2), and fix the first b rows. A column has all b entries specified with probability 2^{-b}>=n^{-1/2}. Such complete columns are independent across columns, so their number N is Bin(n,2^{-b}) with mean at least sqrt n. Standard binomial lower-tail bound gives N>=2b with probability 1-o(1). Conditional on the set of complete columns, their b specified bits are independently uniform in GF(2)^b. Their span has dimension b with high probability: with at least 2b independent samples, each nonzero linear functional is orthogonal to all with probability <=2^{-2b}, and union bound over 2^b-1 nonzero functionals gives <=2^{-b}. Thus some b columns in these fixed b rows give an invertible fully specified b by b submatrix. Those b rows and those b columns are therefore robustly independent under every completion. This proves simultaneously mr_row,mr_col>=b with probability 1-o(1).

Combining with the first two sections proves every claimed bound. This establishes a strong partial answer to source Problem9.3, not the exact worst-case extremum.

## Scope

No deterministic explicit polynomial-time construction claimed (the sampling distribution succeeds with high probability but min-rank verification itself is not claimed efficient). No conclusion about the separate linearization/min-rank conjectures, arbitrary GF(q), or universal upper beyond trivial n. Independent reviewers should verify the exact forced parity criterion, the uniform high-column union bound, and the subspace-minus-union count. Priority beyond the identified original logarithmic lower remains provisional.
