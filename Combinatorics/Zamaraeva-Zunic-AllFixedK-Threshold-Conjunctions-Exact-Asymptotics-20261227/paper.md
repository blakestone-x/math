# Planar threshold conjunctions for all fixed k: exact leading count from convex-position probabilities

Candidate for independent mathematical and source audit, 2026-12-27. No claim of settled priority or external validation.

## Source, scope and result

E. Zamaraeva and J. Žunić, *Asymptotics of the number of 2-threshold functions*, Information and Computation (2021), DOI 10.1016/j.ic.2021.104742, arXiv:2007.03984v4, https://arxiv.org/pdf/2007.03984, defines a k-threshold function on the rectangular integer grid as a conjunction of k threshold functions (allowing repetitions, so at most k). Section 6 addresses the higher-k enumeration with upper bounds; Theorem 1 establishes the exact leading coefficient in the two-factor case. This note answers the corresponding general fixed-k enumeration, not a numbered conjecture. The related paper *A characterization of 2-threshold functions via pairs of prime segments*, Theoretical Computer Science 919 (2022), 1–17, DOI 10.1016/j.tcs.2022.03.025, arXiv:2007.03986v3, https://arxiv.org/pdf/2007.03986, Definition 3.1 and Theorems 7–8 gives the prime-segment characterization for threshold and two-threshold functions. We use the same oriented prime-segment convention but establish an asymptotic, rather than unrestricted finite, uniqueness theorem for arbitrary fixed k.

Write \(t_k(m,n)\) for the number of Boolean functions on
\[
G_{m,n}=\{0,\ldots,m-1\}\times\{0,\ldots,n-1\}
\]
that are conjunctions of at most k strict affine half-plane dichotomies. A threshold dichotomy is strict on a finite set after moving the separating line if necessary. The two constant functions are allowed; conventions at k=0 are immaterial.

**Theorem.** For every fixed positive integer k, independently as \(m,n\to\infty\) (with no condition on their ratio),
\[
t_k(m,n)\sim C_k(mn)^{2k},\qquad
C_k=\frac{(6/\pi^2)^k}{k(2k-1)!}
\left(\frac{\binom{4k-2}{2k-1}}{(2k)!}\right)^2.
\tag{1}
\]
The identical equivalent holds for the number of functions requiring exactly k factors. The formula gives the known \(C_1=6/\pi^2\) and \(C_2=25/(12\pi^4)\). The cases \(k\ge3\) are the extension considered here.

The geometric mechanism is that, away from a negligible degeneracy region, representations correspond uniquely up to order to k oriented prime segments whose endpoints form adjacent oriented pairs in a strictly convex \(2k\)-gon. Valtr's classical convex-position theorem evaluates this count exactly at leading order.

## 1. The canonical segment on a lattice-convex set

Let \(P\) be a nonempty finite lattice-convex subset of \(\mathbb Z^2\), meaning \(P=\operatorname{conv}(P)\cap\mathbb Z^2\). Let nonempty disjoint sets \(A,B\) partition it and be strictly linearly separable, A positive. A directed prime segment \(a\to b\) joins distinct lattice points with no other lattice point in the open segment. Its threshold function is positive for points strictly left of its directed line; on that line it is positive if closer to a than b. (No lattice point on the open segment, in particular at the midpoint, exists.) On a finite set containing a,b this is a threshold dichotomy: rotation about the midpoint by a sufficiently small positive angle of the left unit normal gives strict separation, preserving all off-line signs and obtaining precisely the indicated labels on the line.

**Lemma 1.** There is exactly one ordered prime pair \(a\in A,b\in B\), both in P, whose threshold function restricts to the given dichotomy.

Indeed the feasible unit normals
\[
\mathcal C=\{u\in S^1:u\cdot(a-b)>0\;\text{for every }a\in A,b\in B\}
\]
form one nonempty open angular interval of length at most \(\pi\). To see connectedness, the defining inequalities specify a convex cone contained in the open half-plane associated with any one pair, so its intersection with the circle is an interval there. Choose its counterclockwise starting endpoint \(u_0\). At this boundary normal weak separation holds, and some pair attains equality; equivalently
\[
h=\min_{a\in A}u_0\cdot a=\max_{b\in B}u_0\cdot b.
\]
Let d be the directed unit vector with \(R_{\pi/2}d=u_0\). Every A contact at the line \(u_0\cdot x=h\) precedes every B contact along d: for each contact pair, differentiation in the counterclockwise normal direction into \(\mathcal C\) shows \((R_{\pi/2}u_0)\cdot(a-b)=-d\cdot(a-b)>0\). The derivative cannot vanish because the distinct contact points have difference a nonzero multiple of d. Choose the last A contact a, then the first B contact b. They are unique. Any integer point between them belongs to P by lattice-convexity and would contradict one of these extrema, so the pair is prime. Its induced threshold exactly agrees with the dichotomy.

Conversely a prime pair inducing the dichotomy has its left normal at the same boundary: small counterclockwise rotations make all comparisons strict, whereas clockwise rotations violate the comparison of its two endpoints. The boundary contacts must be the last A and first B along d, since the pair is prime and all additional collinear lattice points lie outside its open segment. This proves uniqueness. The proof also covers collinear P; the feasible arc can then be an open semicircle. On the whole rectangle this is the usual oriented-prime representation, here used on arbitrary lattice-convex restrictions.

Every conjunction of threshold positives is lattice-convex as a subset of the rectangle: use strict affine inequalities for the factors; convex combinations of positive points satisfy them all, and lie in the rectangle. This also applies to intersections of such sets from several representations.

## 2. Normalize and remove a vanishing exceptional region

Use the positive diagonal affine normalization \(x\mapsto x/(m-1), y\mapsto y/(n-1)\) to the fixed square \(S=[0,1]^2\). For each directed line, left-side signs are unchanged, and distances along the line all have the same multiplicative scaling, so the prime-pair threshold convention is unchanged. Primality is still in the original integer coordinates.

An ordered k-tuple of prime segments gives points
\[
\omega=(a_1,b_1,\ldots,a_k,b_k)\in S^{2k}.
\]
Denote by \(H_i\) the closed left half-plane for its i-th line. We distinguish the continuum intersection \(Q=S\cap\bigcap_i H_i\) from the discrete conjunction, because the latter has the prime-pair convention on the line. Call a tuple *strictly cross-positive* if both endpoints of every segment lie strictly left of every other line. This is an open condition \(\mathcal P\) in the endpoint space.

Let D be the union of the following closed degeneracy conditions in \(S^{2k}\): endpoint on the square boundary; length-zero segment; any two segment lines parallel or a segment line parallel to a box side; any three distinct lines among the segment lines and the four square supporting lines concurrent, with at least one segment line (the algebraic determinant criterion suffices); any endpoint of one segment on another segment's line. All are zero sets of nonzero polynomials in endpoint coordinates, except possible redundant conditions that can be omitted. E.g. a square line triple with opposite parallel sides and a segment line nonparallel to them poses no extra condition. Thus D has Lebesgue measure zero and is closed, and is invariant under all factor permutations. Use Euclidean distance in endpoint space and put
\[
G_\delta=\{\operatorname{dist}(\omega,D)>\delta\},\quad
B_\delta=\{\operatorname{dist}(\omega,D)\le\delta\}.
\]
The closure of \(G_\delta\) lies compactly outside D, so segment lengths have a positive minimum; the distinct segment normals are uniformly separated; the endpoints have uniform nonzero signed distances to every other segment line. All these bounds depend on k,δ but not m,n. The Lebesgue measure of \(B_\delta\) tends to zero as δ decreases to zero.

Call a digital function proper if its minimum number of factors is k. For fixed δ we establish three uniform facts as the normalized grid mesh tends to zero.

**Fact (i):** In any convergent sequence of δ-good tuples representing proper functions, the limiting closed polygon is full-dimensional, and each of its k segment lines contains a nondegenerate facet in the interior of S.

The endpoint limit is outside D. The limiting polygon Q is nonempty: proper functions are nonzero (for k≥2; for k=1 we use only nonconstant functions), and a subsequential limit of true grid points lies in Q. At a point of Q, at most two constraints are active; if two intersect, their normals are not parallel. A short movement strictly inward from both active walls (or the sole active wall), leaving remaining inequalities satisfied, gives interior points. If a segment line meets Q, move a short distance along it from a contact point, strictly inward from the sole other possible active wall, or either direction if none. This yields a positive-length part of a genuine facet in the interior of S, with all other constraints strict. If the i-th line does not meet Q, its inequality must be strictly satisfied throughout \(Q_{-i}=S\cap\bigcap_{j\ne i}H_j\). Otherwise connect a strictly interior point of Q to an offending point of \(Q_{-i}\), obtaining contact with Q on that line. Compactness gives positive slack on \(Q_{-i}\). Every limit of grid points satisfying the other k−1 discrete factors lies in \(Q_{-i}\). Positive slack then guarantees that for all sufficiently large grids no such point violates factor i, contradicting properness. For k=1 the empty or full function is excluded explicitly, reducing the same argument to a single essential line.

**Fact (ii):** Any second k-factor representation of the same proper function, even if its pair tuple is not δ-good, has oriented normalized line parameters uniformly o(1)-close to those of an initial δ-good tuple, up to permutation.

If not, take a sequence with a fixed positive discrepancy, and by compactness pass to a limit of the good tuples outside D. For the other tuples pass to a subsequential limit of each unit left normal and offset. These parameters lie in a compact space since the segment lines cross S; endpoint collision in the other tuples is harmless. Every interior point of the limiting Q is approximated by grid points that satisfy all initial factors strictly, hence also all alternate factors, so belongs to the alternate limit \(Q'\). Taking closures of interior gives \(Q\subseteq Q'\). In particular \(Q'\) has interior, and at an interior point every alternate inequality and every box inequality is strict (unit normals are nonzero); nearest grid points eventually satisfy these inequalities strictly, hence all initial factors, so lie in the limit Q. Consequently \(Q'=Q\). A relative interior point of each original segment facet in the interior of S belongs to the boundary of \(Q'\). If none of the other k lines coincide with that facet line, some point of this interval avoids all of them, hence must belong to the interior of \(Q'\), a contradiction. All k distinct original lines must occur among the k alternate lines, and their orientations must match because there is full interior on the appropriate side. This contradicts the alleged discrepancy. The compactness argument establishes uniform convergence of the matching error, by contradiction for any sequence of grids with both dimensions diverging. Uniform separation of good normals makes the matching unique eventually. If one factor is replaced while all others remain unchanged, its matching index is preserved. More explicitly, every successive tuple admits the unique alignment to the same initial tuple, since its unchanged factors are already in their disjoint neighborhoods and only one index remains.

**Fact (iii):** Every δ-good strictly cross-positive tuple represents a proper function for sufficiently large grids, uniformly.

A counterexample sequence has a generic cross-positive limit; strictness persists by the uniform endpoint-line margins. For every segment its midpoint is interior to S, satisfies all other inequalities strictly, and lies on its own line. Thus each has a genuine nonbox facet and Q has interior by a small inward motion. A representation using fewer than k factors would have a subsequence with fixed number and limiting oriented lines after ignoring constant-positive factors; a constant-negative factor is impossible since the digital function is nonzero for all sufficiently large grids (an interior disk persists). The same interior-grid and facet argument in (ii) rules it out: each of the k genuine facets would need one of the fewer lines. For k=1 this says the good tuple gives a nonconstant threshold.

These proofs only use mesh tending to zero, not a comparison between the two mesh sizes.

## 3. The asymptotic representation theorem

For k≥2 a proper function has a tuple of k nonconstant factors, since otherwise it needs fewer factors or is zero. For k=1 separate the constant functions, which contribute O(1). There are at most \(2+(mn)^2\) threshold functions by Lemma 1, hence at most \(O((mn)^{2(k-1)})\) functions requiring fewer than k factors (and constants separately for k=1).

Let \(Q_\delta\) be the number of ordered k-tuples of prime pairs lying in \(G_\delta\cap\mathcal P\), and \(E_\delta\) the number of ordered k-tuples of prime pairs in \(B_\delta\).

**Existence outside the exceptional count.** Every proper nonconstant function either has some bad tuple representation or has a good strictly cross-positive representation. The total number of functions with some bad tuple is at most \(E_\delta\), as each ordered tuple defines one function. For a proper function without bad representations begin with any k-factor representation. For \(i=1,\ldots,k\), restrict to \(P_i\), the grid subset where every other current factor is positive. This is lattice-convex. On \(P_i\) the i-th dichotomy is nonconstant: some positive point exists (the function is not zero), and if none were negative the factor could be removed by properness. Lemma 1 chooses its unique oriented prime pair on \(P_i\). Extend this threshold to the whole rectangle and replace factor i; the conjunction remains precisely the same digital function. Both new endpoints belong to \(P_i\), so they are positive for all other current factors. Every new tuple is good by hypothesis. The endpoint-line distances are uniformly bounded below, so these endpoints lie strictly left of the other lines with positive uniform margin. Later replacements preserve these strict inequalities: by Fact (ii), every successive representation can be aligned to the original one with the unique index alignment, and all oriented line parameters in each such slot change by o(1) uniformly. Consequently after k replacements every endpoint still lies strictly left of every other final line. This gives the desired good strictly cross-positive tuple. Equivalently one may stop the process at the first bad representation and charge that function to the exceptional count.

**Uniqueness of good cross-positive tuples.** Suppose two such tuples give the same function. It is proper by Fact (iii). Align their lines as in Fact (ii). For each i form the lattice-convex set \(P_i^*\) satisfying the other k−1 factors of *both* tuples. Every endpoint of their two i-th segments belongs to \(P_i^*\): it has a uniform margin from all the other lines in its own tuple, and the counterpart lines differ by o(1). On \(P_i^*\) the two i-th thresholds coincide, since each equals the common conjunction there. They are nonconstant by their own opposite-labeled endpoints. Their two pairs are prime in the original lattice, hence Lemma 1 implies equality as ordered pairs. This holds for each i. This is uniqueness only for sufficiently good tuples at fine grids; it is not a claim of a finite global canonical representation for all k-threshold functions.

Since every good strictly cross-positive tuple represents a proper function, uniqueness and symmetry under permutation give exactly \(Q_\delta/k!\) such functions for sufficiently large m,n. There are no repeated factors in a good tuple. Combining existence and uniqueness,
\[
\frac{Q_\delta}{k!}\le t_k(m,n)\le
\frac{Q_\delta}{k!}+ E_\delta+O((mn)^{2(k-1)}).
\tag{2}
\]

## 4. Uniform aspect-ratio primitive-segment equidistribution

On \(S\times S\) put the empirical measure
\[
\nu_{m,n}=(mn)^{-2}\sum_{(a,b)\ {\rm ordered,\ prime}}\delta_{(a,b)}.
\]
Then \(\nu_{m,n}\Rightarrow (6/\pi^2)\operatorname{Leb}_{S\times S}\), independently as m,n tend to infinity.

Proof: It suffices to test a bounded continuous function. Pairs with equal x or y coordinate constitute \(O(1/m+1/n)\) of all ordered pairs even without primality; omit them. For the remaining pairs, the prime indicator is
\(\sum_{d\mid(a_x-b_x),\,d\mid(a_y-b_y)}\mu(d)\), with original integer coordinates and the Möbius function. For fixed d, both congruences constrain the two points to share one of \(d^2\) pairs of residue classes; each fixed class in the original grid normalized to the square is Riemann-equidistributed with asymptotic proportion \(d^{-2}\). Thus the fixed-d contribution before multiplication by \(\mu(d)\) is \(d^{-2}\int g\). The tail beyond D is uniformly bounded in absolute value by \(C\|g\|_\infty\sum_{d>D}d^{-2}\): for each first point and each d, the two nonzero coordinate differences have at most \(2(m-1)/d\) and \(2(n-1)/d\) possible values (zero choices if d exceeds a respective dimension minus one). Multiplying and summing over first points proves the bound without any aspect-ratio restriction. Now let D tend to infinity, giving the Euler sum \(1/\zeta(2)=6/\pi^2\).

Fixed-k product weak convergence follows, including full mass. The boundary of \(\mathcal P\) is contained in D, and all but countably many δ>0 have \(\operatorname{Leb}(\{\operatorname{dist}(\omega,D)=\delta\})=0\) by disjointness of level sets. For such δ,
\[
\frac{Q_\delta}{(mn)^{2k}}\longrightarrow
(6/\pi^2)^k\operatorname{Leb}(\mathcal P\cap G_\delta),\quad
\frac{E_\delta}{(mn)^{2k}}\longrightarrow
(6/\pi^2)^k\operatorname{Leb}(B_\delta).
\]
Take limits in (2), then let legitimate δ decrease to zero. Since D is null, this gives
\[
\lim_{m,n\to\infty}\frac{t_k(m,n)}{(mn)^{2k}}
=\frac{(6/\pi^2)^k}{k!}\,\mathbb P(\text{strictly cross-positive}),
\tag{3}
\]
where all \(2k\) endpoints are independent uniform square points.

## 5. Exact convex-position constant

For k≥2 the endpoints are distinct with no three collinear almost surely. Strict cross-positivity is equivalent to all endpoints being vertices of the convex hull and each directed pair \(a_i\to b_i\) being one counterclockwise hull edge. In one direction each pair's line supports the convex hull of endpoints with only its own two contacts, hence is an edge and both endpoints extreme; in the other direction a counterclockwise oriented adjacent edge has all other hull vertices strictly to its left. On the conditional event of convex position, the cyclic counterclockwise order of the distinct labels is uniform over \((2k-1)!\) cyclic orders by exchangeability. There are \((k-1)!\) admissible ones: regard each fixed ordered adjacent pair as a single block and arrange the k blocks cyclically. Thus
\[
\mathbb P(\mathcal P)=\frac{(k-1)!}{(2k-1)!}\,
\mathbb P(2k\text{ independent uniform square points in convex position}).
\]
P. Valtr, *Probability that n random points are in convex position*, Discrete & Computational Geometry 13 (1995), 637–643, proves that for a parallelogram this probability is
\[
\left[\frac{\binom{2N-2}{N-1}}{N!}\right]^2.
\]
The primary author's technical-report abstract is at https://www.inf.fu-berlin.de/inst/pubs/tr-b-94-01.abstract.html; also author seminar abstract https://archive.dimacs.rutgers.edu/Events/1996/Titles/1996/Valtr.html. Applying it at \(N=2k\) in (3) gives (1). For k=1 use the trivial cross-positive event, which has probability one and agrees with the displayed formula. As a consistency check at k=2 the convex-position probability is \(25/36\) and the cyclic-order fraction is \(1/6\); insertion in (3) yields \(25/(12\pi^4)\), the exact Zamaraeva–Žunić coefficient. Subtracting the O lower-factor count proves the proper-k equivalent.

## 6. Prior and exact boundary

The 2021 2-threshold asymptotic and 2022 prime-segment representation papers are essential direct prior, and Valtr's exact formula is completely prior. The thesis *Combinatorial and learning properties of threshold and related functions*, Warwick 2020, https://wrap.warwick.ac.uk/id/eprint/157949/, treats the same family. Focused current title, author, conjunction and higher-order enumeration searches retrieved these and related teaching-set papers, not a later direct all-k asymptotic. The author's current institutional publication list https://www.liverpool.ac.uk/people/elena-zamaraeva/research-outputs and the coauthor's DBLP https://dblp.org/pid/44/2058.html were consulted. Live public project code searches before work and immediately before freeze for 2007.03984, 2007.03986, author pair, and threshold conjunction prime segments returned no hits. Negative searches are provisional, not settled priority, and no inaccessible archive has been bypassed. All k is fixed; there is no uniform growing-k rate, no claim of exact finite arbitrary-k pair representation, and no claim that source §6 explicitly labels a conjecture. The new candidate mechanism is the asymptotic generic-facet matching and lattice-convex restriction that upgrades the previous two-factor counting to all fixed k.
