# Every real number in the unit interval is a limiting derangement proportion

**[A finitely based rational class with a transcendental limit](transcendental/README.md).** A proper class with 92 six-letter basis elements and a rational ordinary generating function has derangement limit
\[
\frac{243}{400}+\frac{3\arcsin(1/3)}{200\pi}.
\]
Both the limit and its derangement generating function are transcendental. This answers the project's finite-basis rational-series refinement; Vatter's general convergence classification remains open.

**Research manuscript · 12 December 2026 · proposed proof for review**

## Statement and scope

A permutation class is a family closed under taking subsequences and replacing their entries by their relative ranks. Write $\mathcal C_n$ for the permutations of length $n$ in a class $\mathcal C$ and $\mathcal C_n^\circ$ for those with no fixed point. In the published version of [Vatter's survey](https://dmtcs.episciences.org/en/articles/17543/download), the paragraph immediately after Question 4.3 on page 18 asks which limits of $|\mathcal C_n^\circ|/|\mathcal C_n|$ are achievable. The update on page 32 credits Wenlin Zhang and Haobo Ma with examples with limits $k/(k+1)$.

**Theorem.** There is a single algebraic number $\lambda$ with $4<\lambda<10$ such that for each real $\alpha\in[0,1]$ there is an infinite permutation class $\mathcal C$ satisfying

$$
\lim_{n\to\infty}|\mathcal C_n|^{1/n}=\lambda,
\qquad
\lim_{n\to\infty}\frac{|\mathcal C_n^\circ|}{|\mathcal C_n|}=\alpha.
$$

Thus the full set of achievable limits is $[0,1]$. The question of characterizing which classes have a limit, numbered 4.3, is separate. We allow infinite bases, as the achievable-values question permits. Finitely based classes alone can yield at most countably many limits.

**Idea.** A long left part consists of small direct-sum blocks. Placing $i$ smaller entries to its right raises every value in the left part by $i$. Above a fixed threshold this prevents all fixed points there. Below the threshold one particular block almost surely creates a fixed point. We tune the distribution of $i$ with a family of independently selectable permutations. A second family supplies arbitrarily many permutations with fixed points at the same exponential growth rate.

## 1. Blocks and two types of concatenation

The direct sum $\sigma\oplus\tau$ puts $\sigma$ on the left, below $\tau$. The skew sum $\sigma\ominus\tau$ puts $\sigma$ on the left, above $\tau$. The empty permutation is an identity for both. We use these operations on classes by taking all pairs. Each operation preserves closure under patterns because a subsequence splits into subsequences of the two parts.

A nonempty permutation is **sum indecomposable** if it has no nontrivial direct-sum cut. Cutting wherever the first $j$ entries form the set $\{1,\ldots,j\}$ gives the unique factorization into sum indecomposables. The analogous statement for skew cuts uses the $j$ largest values. A permutation with a nontrivial direct-sum cut cannot have a nontrivial skew cut, since the first entry would have to be both below and above the last.

The inversion graph joins positions $i<j$ when $\pi(i)>\pi(j)$. Taking a pattern takes an induced subgraph. Sum indecomposability is equivalent to connectedness. Indeed a direct-sum cut disconnects the graph. Conversely, if $i<j<k$ and $ik$ is an edge, then at least one of $ij,jk$ is an edge. Applying this to the edges of a path shows that each connected component is an interval of positions. Earlier components have smaller values, so the components form a direct sum.

An alphabet $\mathcal L$ of sum indecomposables is admissible if it contains every sum-indecomposable pattern of each of its members. Let $\operatorname{Seq}(\mathcal L)$ consist of all finite direct sums of letters, including the empty sum. This is a class by decomposing each selected subpattern into its own sum blocks. If $L(z)$ counts the letters by length, unique factorization gives the ordinary generating function $1/(1-L(z))$.

## 2. Ten independent choices at every large size

For $n\ge 50$ and $2\le j\le 11$, form a tree $T_{n,j}$ from a path on $n-24$ vertices by attaching $j$ leaves to its first vertex and $24-j$ leaves to its last.

Each tree is an inversion graph. In the infinite sequence whose entry at odd $i$ is $i+3$ and at even $i$ is $i-1$, the inversion edges run from odd $i$ to $i+1$ and $i+3$. Thus the graph is a path in the order $2,1,4,3,6,5,\ldots$. Take the first $n-22$ vertices in this path order and read their entries in the original position order, standardizing the values. Replace the two terminal entries of the path by increasing blocks of lengths $j$ and $24-j$, with each block occupying consecutive positions and consecutive ranks and preserving all comparisons outside the block. Each terminal vertex becomes that many independent leaves at its former neighbor. This gives a permutation $\rho_{n,j}$ of length $n$ with graph $T_{n,j}$.

These trees form an antichain under induced subgraphs. The only two vertices of degree at least three in any host must both remain to obtain a target. Connectedness forces the entire path between them to remain. The target also requires 24 leaves, so every leaf remains. The unordered pair of leaf counts determines $j$ in our range. In particular any proper connected induced subgraph of one of these trees avoids all of them.

Let $\mathcal A$ be the union of the following sets of nonempty sum indecomposables.

- All those of length at most 12.
- All decreasing permutations.
- All those whose inversion graph is a tree containing none of the $T_{n,j}$ as an induced subgraph.

This alphabet is admissible. It contains none of the $\rho_{n,j}$, yet contains every proper sum-indecomposable pattern of each. Consequently **any subset** of these additional letters may be adjoined while preserving admissibility.

Let $A(z)=\sum_{n\ge1}a_nz^n$ count $\mathcal A$. For $n>12$, a tree has $n-1$ inversions. Recording at position $i$ the number of earlier entries larger than the current one determines the permutation, since one can recover each successive relative rank. The number of nonnegative vectors of length $n$ summing to $n-1$ is $\binom{2n-2}{n-1}$. Thus

$$
a_n\le 1+\binom{2n-2}{n-1}\le 1+4^{n-1}\quad(n>12).
$$

The series is analytic for $|z|<1/4$. Also

$$
A(1/10)+10^{-50}
\le\sum_{n=1}^{12}\frac{n!}{10^n}
 +\sum_{n\ge13}\frac{1+4^{n-1}}{10^n}+10^{-50}<1.
$$

At the other end, the degree-12 term alone at $1/4$ is at least $11!/4^{12}>1$, by permutations beginning with 12.

## 3. Fixing the growth rate

Write $A_{\le b}$ for the truncation through degree $b$. For $b\ge50$ set

$$
B_b(z)=A_{\le b}(z)+z^{50}.
$$

This counts the alphabet comprising $\mathcal A$ through size $b$ and $\rho_{50,2}$. It is admissible. The bounds above give a unique positive root $r_b$ of $B_b(r_b)=1$ in $(1/10,1/4)$. In fact $r_b<t=6/25$, since $11!t^{12}>1$. Fix $b=4096$. By the coefficient bound,

$$
A(r_b)-A_{\le b}(r_b)
\le \frac{t^{b+1}}{1-t}+\frac{t(4t)^b}{1-4t}
<10^{-50}<r_b^{50}.
$$

The numerical inequalities follow by clearing denominators. Thus $A(r_b)<1$. Write $r=r_b$, $B=B_b$ and $\lambda=1/r$. This $\lambda$ is algebraic and $4<\lambda<10$.

Let $\mathcal D$ be the direct-sum class of this finite alphabet, with $d_n=|\mathcal D_n|$. Then

$$
D(z)=\frac1{1-B(z)},\qquad
d_n\sim c r^{-n},\qquad c=\frac1{rB'(r)}>0.
$$

Indeed $r$ is a simple pole. For $|z|\le r$, the equation $B(z)=1$ requires equality in the triangle inequality and $|z|=r$. Since a singleton letter occurs, equality forces $z=r$. Subtracting $c/(1-z/r)$ leaves a function analytic on a larger disk, giving the estimate by coefficient extraction.

Avoiding any specified letter of length $h$ has generating function $1/(1-B(z)+z^h)$, analytic on a disk of radius greater than $r$ because the remaining letter weights at $r$ sum to $1-r^h<1$. Thus the fraction of length-$n$ members of $\mathcal D$ missing this letter tends to zero. In particular the derangement proportion in $\mathcal D$ tends to zero, since each singleton block fixes a point.

## 4. Counting the two parts of the class

Choose digits $e_n\in\{0,1,\ldots,10\}$ for $n\ge50$. At size $n$ add to $\mathcal A$ the first $e_n$ of the ten letters $\rho_{n,j}$ in order of $j$. Denote the direct-sum class so obtained by $\mathcal X$. Write

$$
G(z)=A(z)+\sum_{n\ge50}e_n z^n,\qquad
X(z)=\sum_{i\ge0}x_i z^i=\frac1{1-G(z)}.
$$

For now assume $g=G(r)<1$. Then $X$ is analytic on a disk larger than $|z|\le r$ because $G$ has nonnegative coefficients, is analytic near $r$, and remains less than 1 at some positive point larger than $r$.

Let $\mathcal Z_M$ be all permutations of size at most $M$, where $M$ is a nonnegative integer. Consider the class

$$
\mathcal C=(\mathcal D\ominus\mathcal X)\ \cup\ (\mathcal D\oplus\mathcal Z_M).
$$

First examine $\sigma\ominus\tau$ with $\sigma\in\mathcal D$, $|\sigma|>b$, $\tau\in\mathcal X$, and $i=|\tau|>0$. The left part is sum decomposable, hence skew indecomposable. In the unique skew decomposition it is exactly the first block. Thus all these pairs give distinct permutations. The whole permutation is skew decomposable, hence sum indecomposable. For $n>M$ it cannot be in $\mathcal D\oplus\mathcal Z_M$, because a nonempty suffix there would force a nontrivial sum cut and an empty suffix would put it in $\mathcal D$ with size greater than $b$ and just one block. The case $\tau$ empty already belongs to $\mathcal D$. Pairs with $|\sigma|\le b$ contribute at most $\sum_{j=0}^b d_j x_{n-j}=o(d_n)$.

For fixed $i>0$, these distinct pairs have count $d_{n-i}x_i$, asymptotic after division by $d_n$ to $r^i x_i$. When $n-i>i$ no entry in the right part can be fixed, since all its values are at most $i$. In the left part every displacement $\sigma(j)-j$ is at least $-(b-1)$ by the block length bound, and the skew sum adds $i$ to all these displacements. Therefore for $i\ge b$ the pairs are eventually all derangements. For $1\le i<b$, a decreasing block of length $i+1$ has displacement $-i$ at its last position. This letter is available, and almost every long left part contains it by Section 3. The fraction of derangements for this $i$ tends to zero.

These limits sum over $i$, since $d_{n-i}/d_n\le K r^i$ for $0\le i\le n$ with a constant $K$ by the asymptotic for $d_n$, and $\sum x_i r^i<\infty$. Thus the nonempty right parts of the skew branch contribute limiting counts, normalized by $d_n$, of $X(r)-1$ in total and $\sum_{i\ge b}x_i r^i$ derangements.

For the direct-sum branch, let $\mathcal W_M$ consist of the nonempty permutations of length at most $M$ whose first sum block lies outside the alphabet of $\mathcal D$. Write $w=W_M(r)=\sum_{\omega\in\mathcal W_M}r^{|\omega|}$. Taking the longest initial sequence of allowed blocks shows that the branch consists uniquely of a member of $\mathcal D$ followed by either an empty suffix or one member of $\mathcal W_M$. The residual suffix has length at most $M$ because an initial representation with a suffix of length at most $M$ exists. This gives a limiting count of $1+w$ after division by $d_n$. Its derangements contribute zero in the limit, since the prefix must itself be a derangement and the suffix ranges over a fixed finite set.

Combining the counts gives $|\mathcal C_n|\sim (X(r)+w)d_n$ and derangement limit

$$
F_M(e)=\frac{\sum_{i\ge b}x_i r^i}{X(r)+w}
=\frac{P(e)}{1+w(1-g)},\qquad
P(e)=1-(1-g)\sum_{i=0}^{b-1}x_i r^i. \tag{1}
$$

In particular the growth rate is the same $\lambda$ for every such choice.

## 5. Filling all gaps between digit choices

For the argument in this section **define** $F_M(e)=P(e)=1$ when $g\ge1$. This convention concerns a function on digit sequences only. Equation (1) was proved for $g<1$, which will suffice.

Both functions are continuous in the digits. Indeed $g$ has a uniformly small tail and $x_i$ for $i<b$ depend on only finitely many digits. In (1) the term subtracted from 1 vanishes as $g$ approaches 1 from below.

There is a useful probability interpretation for $g<1$. At each independent trial, stop with probability $1-g$, or choose a length $h\ge1$ with probability $[z^h]G(z)\,r^h$. The sum of the lengths chosen before stopping is $i$ with probability $(1-g)x_i r^i$, by expanding $X(z)$ in powers of $G(z)$. Hence $P(e)$ is the probability of reaching total length at least $b$ before stopping.

It follows that $P$ can only increase if some stopping probability is moved to positive lengths, or some probability is moved to greater lengths. Couple each trial by keeping the old outcome except for those moves. A realization reaching the threshold before the moves still reaches it afterwards. In these comparisons $g$ does not decrease, so $F_M$ also cannot decrease. This conclusion extends to a comparison crossing $g=1$ by the definition above. In particular both functions are nondecreasing in each digit.

For a fixed finite prefix of digits take the closed interval between the $F_M$ values for the all-zero and all-ten continuations. The intervals for consecutive choices $d$ and $d+1$ of the next digit, at position $n$, overlap. Indeed compare $d+1$ followed by zeros with $d$ followed by tens. The latter loses mass $r^n$ at length $n$ and gains mass

$$
\sum_{k>n}10r^k=\frac{10r^{n+1}}{1-r}\ \ge\ r^n
$$

at strictly greater lengths, since $r>1/10$. This is exactly the comparison above, moving the lost mass to longer lengths and using stopping probability for any excess when both sequences have $g<1$. Thus the upper endpoint of the interval for $d$ is at least the lower endpoint for $d+1$.

The child intervals therefore cover the entire parent interval. Given a target in the initial interval, recursively choose a child interval containing it. Both extremal continuations at each stage converge to the same infinite digit sequence, so continuity gives the target exactly.

The all-ten sequence has $g\ge A(r)+10r^{50}\ge1$ since $A_{\le b}(r)+r^{50}=1$. The all-zero sequence satisfies $g=A(r)<1$, independently of $M$. Its $F_M$ value tends to zero as $M\to\infty$, because $w\ge (M-1)!\,r^M$ for $M>b$. Indeed every length-$M$ permutation starting with $M$ is sum indecomposable and too long for the alphabet of $\mathcal D$. For any $0<\alpha<1$, choose a finite $M$ so that the lower endpoint is below $\alpha$ and use the interval argument. A sequence yielding $\alpha<1$ necessarily satisfies $g<1$, so the counting argument applies.

## 6. Endpoints

For $\alpha=0$ take $\mathcal D$ itself. For $\alpha=1$ take $\mathcal D\ominus\mathcal D$. Pairs with both sizes greater than $b$ are distinct by the skew decomposition argument and are all derangements. Indeed the left displacements increase by the right size and the right displacements decrease by the left size, while their original absolute values are at most $b-1$. The number of such pairs is $\Theta(nr^{-n})$ since $d_j$ is bounded above and below by positive constants times $r^{-j}$. Pairs with either size at most $b$ number $O(r^{-n})$. The derangement proportion therefore tends to 1 and the growth rate is again $\lambda$. This proves the theorem.

## 7. Effective choices and a finite basis for rational limits

**Computable targets.** For every computable real $\alpha\in(0,1)$ there is a class in the theorem with decidable membership. This is an existence statement about algorithms. The finite enumerations can be very large.

Take $b=4096$ as above. For each length the alphabet is decidable by finite enumeration, including the test for an induced tree from the forbidden family. The series tails in Section 2 are effective at $r<6/25$. Thus for each endpoint used in Section 5 we can compute $g$, the finitely many $x_i$ needed there and $w$ to arbitrary precision. In (1) replace $1-g$ in both places by $\max(1-g,0)$, which evaluates the continuous extension even if equality to one cannot be decided.

Adjacent child intervals overlap strictly whenever the lower endpoint of the right child is below one. The tail gain in Section 5 strictly exceeds the mass lost. When both $g$ values are below one, use part of that excess at lengths at least $b$, transferring it from stopping. This gives a positive probability of a new success on the first trial alone. If the larger $g$ reaches one, strictness follows from the assumed lower endpoint. Hence every interior target below one belongs to the interior of some child interval. Search in parallel for strict containment using approximations, first over $M$ and then over the children at each stage. These searches terminate. To decide membership for length $n$ one needs only the digits through $n$ and a finite search over cuts. The endpoint classes in Section 6 also have decidable membership.

**Rational targets.** If a common growth rate is dropped, all rational limits admit a much simpler construction with finitely many forbidden patterns. Write $\mathcal I$ for the increasing permutations and $\mathcal L_j$ for decreasing permutations of length at most $j$. For integers $0\le p<q$ take

$$
(\mathcal I\ominus\mathcal L_p)\ \cup\
(\mathcal I\oplus\mathcal L_{q-p}).
$$

For $n>2q$ the first class has the identity and $p$ derangements, as in Zhang and Ma's example. The second has $q-p$ members, because suffix lengths zero and one both give the identity. They all have a fixed point, and only the identity belongs to both classes. Thus the fraction is exactly $p/q$.

Write $\delta_j$ for the decreasing permutation of size $j$. The two branches have respective forbidden lists

$$
\{213,312,132,\delta_{p+2}\},\qquad
\{213,312,231,\delta_{q-p+1}\}.
$$

In either branch the first two three-letter restrictions force an increasing prefix before the maximum and a decreasing suffix after it. The third puts the prefix above or below the suffix, respectively. The decreasing restriction then gives exactly the required length bound. Conversely these forms avoid all the listed patterns. For a union, any excluded permutation contains one forbidden occurrence for each branch. Their union witnesses exclusion at bounded length, so the union has a finite basis. For limit one take $\mathcal I\ominus\mathcal I$, which consists at positive length $n$ of the $n$ cyclic shifts, exactly one with fixed points. It avoids $213,321,132$, and splitting at the maximum again gives the converse.

## Context and references

Zhang and Ma's construction, also discussed in the [cofinality proof](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S1/Words/Patterns/DerangementLimitsCofinal.html), settles the separate question about a largest limit below one. The theorem here prescribes any real limit and fixes one growth rate for all of them.

The method of selecting indecomposable permutations independently via inflated oscillations, and the use of overlapping digit intervals for permutation classes, have precedents in work on growth rates by Vatter and Bevan. Here the quantity varied is a probability at a fixed growth rate. The comparison in Section 5 accounts for the effect of changing a digit on both the length distribution and its normalization.

1. Vincent Vatter, [An assortment of problems in permutation patterns. Unimodality, equivalence, derangements, and sorting](https://doi.org/10.46298/dmtcs.17543), *Discrete Mathematics & Theoretical Computer Science* **28**(1), 2026. See [page 18](https://dmtcs.episciences.org/en/articles/17543/download#page=18) and the update on page 32.
2. Vincent Vatter, [Permutation classes of every growth rate above 2.48188](https://arxiv.org/abs/0807.2815), *Mathematika* **56** (2010), 182–192.
3. David Bevan, [Intervals of permutation class growth rates](https://arxiv.org/abs/1410.3679), *Combinatorica* (2018).



## Verification

Run `python3 check_derangement_limits.py` with Python 3.10 or later. The script checks the numerical inequalities with rational arithmetic, constructs 510 of the additional permutations, and checks the counting and fixed-point arguments on a small model. It also tests the finite forbidden lists. The proof covers the full interval independently of these checks. External review and priority confirmation are pending.
