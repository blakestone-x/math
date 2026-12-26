# Irreducible all-power inverse M matrices are exponential mean-hitting-time kernels up to a positive diagonal gauge

Mathematical appendix, December 26, 2026; two independent internal cold mathematical audits passed. Same program, not a separate open-question count. Exact dependency: the [directed all-positive-power characterization](../paper.md), frozen SHA256 4c44849cafc4633461548cea13c4c8e6afaa0abaeb567848febc72f496311144. DMS 2012/2014 full texts remain unverified. The mean hitting time group-inverse formula is classical; the connection to all-positive-power inverse-M structure is the distinct application.

## Statement

For an entrywise positive n by n real inverse nonsingular M matrix U, n>=2, let R_ij=U_ij/U_ii and D_ij=−log R_ij. Then the following are equivalent:

1. Every positive Hadamard power U^{∘t}, t>0, is inverse M.
2. There exists a strongly connected finite continuous-time Markov chain on exactly the same n states, whose stationary distribution is uniform, with mean hitting times m_ij (m_ii=0), and a positive diagonal S, such that
R = S (exp(−m_ij/n)) S^{-1}
where the exponential is entrywise.

The chain is uniquely determined by R; S is unique up to scalar. In the converse, the hypothesis that U already inverse M is redundant: any such exponential hitting-time matrix, positively diagonal-similar and multiplied on the left by any positive diagonal, has every Hadamard power inverse M.

Indeed H=I−11^T/n, B=−HDH, and the chain's generator is −L with L=B^+ (the contrast inverse). For a symmetric R, this L is half the electrical conductance Laplacian whose resistance matrix is D. The symmetrized mean hitting relation is (m_ij+m_ji)/(2n)=D_ij in that symmetric gauge.

## Proof

By the directed theorem in the dependency, condition 1 yields a rank n−1 balanced Z Laplacian L=B^+ with connected directed graph and zero row and column sums. The generator −L is that of a finite irreducible CTMC with uniform stationary law. In particular all hitting times have finite means: a bounded path of positive jump probabilities and finite exponential holding times gives a uniform positive probability to hit a fixed state by a sufficiently long fixed time, and the Markov property gives geometric tails.

Let m_.j denote the mean hitting times of j. They solve m_jj=0 and (L m_.j)_i=1 for i!=j by conditioning on the first holding and jump. The solution is unique: if the difference is zero at j and harmonic elsewhere, its maximum principle on the strongly connected graph forces every component zero. Explicitly the classical group-inverse formula here gives
m_ij=n(B_jj−B_ij):
the right-hand vector is zero at j and L m_.j=−n L B_.j=1−n e_j since LB=H. Thus M=(m_ij)/n is hollow and −H M H=B (because the columnwise constant term B_jj is killed on the left). Also −H D H=B by definition. Thus E=D−M satisfies H E H=0 and E_ii=0. Expanding using I−H=11^T/n shows E=1 b^T+c1^T; the diagonal zero forces c=−b. Consequently D_ij=M_ij+a_i−a_j for some real a. Taking S_ii=e^{−a_i} gives the asserted diagonal similarity. A second balanced generator would give the same B by double centering and the same L=B^+, and then a is unique up to constants by the difference formula, proving uniqueness.

Conversely let L be any balanced strongly connected directed Laplacian (generator −L), with uniform stationary law and B=L^+ its inverse on contrasts. Formula m_ij=n(B_jj−B_ij) follows as above. The proposed R has positive entries, diagonal1 and strict pairwise products R_ij R_ji=exp(−(m_ij+m_ji)/n)<1 for i!=j, since hitting time between distinct states has positive expectation. Its D has −HDH=B. The sufficiency proof of the dependency Theorem2 uses only these strict pair minors, positive entries and the balanced contrast inverse hypothesis, not the assumption that R was initially inverse M. Indeed the strict perturbation and Chen argument gives inverse M for every exponent via the positive-limit closure lemma, including exponent 1. Thus no circularity. Positive diagonal multiplications and diagonal similarity preserve inverse-M signs and all powers.

For symmetric R, D_ij=D_ji and either the symmetric companion or the group inverse formula gives 2D_ij=M_ij+M_ji. The electrical Laplacian from the symmetric theorem is 2L, because its centered Gram is B/2. This is the correct factor for continuous-time hitting times with uniform stationary distribution.

## Prior scope

Group-inverse hitting times and their electrical commute-time relations are classical. Direct searches for mean hitting time exponential kernels preserving inverse M Hadamard powers, including resistance metrics, did not identify the exact iff upper result in accessible sources. Bendito–Carmona–Encinas–Gesto, Characterization of symmetric M-matrices as resistive inverses, https://upcommons.upc.edu/bitstream/handle/2117/1168/Inv-matrices.pdf , is relevant prior for a different question: resistive representations of irreducible Stieltjes matrices using weighted/Schrödinger resistances, not the exponential normalized all-positive-power property. DMS2012 and their 2014 monograph may contain related log-potential results; no priority guarantee. No additional source question or independent named solve claim.
