# Decoding all planar sites from uniformly sampled pins

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Effective rank](effective-rank.md) · [Recursive rank](recursive-rank.md) · [Checks](check_random_pins.py) · [Output](random-pins-results.txt)

## 1. A recovery statement from positive equalities

Let $P$ be $n\ge3$ distinct labeled sites in the plane. Suppose we have a list $\mathcal C$ of ordered triples of distinct sites with
$$
                             |x-y|=|x-z| \qquad ((x,y,z)\in\mathcal C).
$$
The list has no repetitions, includes the reverse $(x,z,y)$ for every $(x,y,z)$, and uses a given $y$ as first target at $x$ at most twice. At each pin assume at least $\sigma n$ different first targets each have **two** partners. We allow any fraction
$$
                  L=\log(2n),\quad U=\sqrt{L\log L},\quad 0<\sigma\le1.
$$

Take a uniform subset $T$ of $\min(n,\lceil\sigma^{-2}\exp(CU)\rceil)$ sites for a sufficiently large absolute $C$.

**Claim.** With probability at least $1-n^{-10}$,

1. among all distinct-site realizations satisfying the supplied equalities, the coordinates on $T$ uniquely determine the configuration. Additional equalities are allowed,
2. an algorithm using only $\mathcal C$, the labels and the coordinates on $T$ recovers all sites with polynomially many exact real arithmetic operations and equality tests,
3. the recovered coordinates are ratios of integer polynomials in the seed coordinates, with nonzero denominators, degree $O(n)$ and log sum of absolute coefficients $O(nL)$.

In particular the field of all real coordinates is generated over $\mathbb Q$ by those on $T$. A random permutation followed by a union bound gives $\lfloor n/|T|\rfloor$ disjoint sets of this size each having the three properties.

For example, taking $\sigma=e^{-U}$ still costs only $\exp(O(U))$ sampled sites. [Section 5](#5-a-smaller-sample-for-few-eligible-targets) saves a further factor of $\sigma^{-1}$ and recovers the same degree bounds by subsampling targets. In the direct argument for $\sigma=n^{-a}$ with fixed $0<a<1/2$, the sample size is $n^{2a+o(1)}$. If the maximum number of positive pinned distances is at most $(1/2-\sigma)n$, take both neighbors in any cyclic ordering of each distance class of size at least three. The order can be chosen from the labels alone. This supplies at least $2\sigma n-1\ge \sigma n$ first targets with two partners at each pin when $\sigma n\ge1$, since classes of size one or two account for at most twice the number of distances. Thus the theorem applies to potential counterexamples to strong [Erdős 604](https://www.erdosproblems.com/604), on a subset of $(1-o(1))n$ sites in the case of a subquadratic pin sum by [Effective rank §1](effective-rank.md). The unrestricted estimate remains open.

We use the low-eigenvalue argument of [Effective rank](effective-rank.md) (ER). We will not need the two-pass line certificates, the selection of free sites or the specific recovery instructions there. The central step is to cover almost all the comparison rows by the span of those at random pins. All matrices used to prove this covering can depend on the original geometry. The decoder uses only one linear system, with known coefficients.

## 2. The row covering

For arbitrary vectors $Y_y\in\mathbb R^3$ indexed by sites, the full comparison row for $(x,y,z)$ is
$$
                 (-2x_1,-2x_2,1)\cdot(Y_y-Y_z)=0 .                        \tag{1}
$$
The true lifts $Y_y=(y_1,y_2,|y|^2)$ solve these equations. Write $K_T$ for the kernel of (1) using just pins $x\in T$. Say a row is covered if it vanishes on $K_T$, equivalently if it belongs to the span of the sampled rows.

We will show that at most $\sigma^2 n^2/10$ rows fail to be covered with the stated high probability. In this part we may replace the coefficient $(-2x_1,-2x_2,1)$ in each row by any nonzero real vector in three dimensions which is the same for the reversed row. Even the truth of the metric equalities is used only after the covering is proved.

### Reducing the dimension separately at each target

Put $R=\exp(100U)$ and $\eta=\sigma^2/100$. Work in the nontrivial regime where the prescribed sample size is less than $n$, so for large enough $C$ we have $\eta n\ge R^2$ at large $n$.

Consider a symmetric list of at least $\delta nN$ ordered rows on $N$ targets with $\delta n$ large. Write $m=\lfloor\delta n/100\rfloor$. At each target $y$ let $d_y\le3$ be the dimension of the span of all coefficient vectors of current rows with first target $y$. By symmetry this is also the span using either target position. We need $m$ disjoint bases of this space among the rows with $y$ first whenever $d_y>0$.

If unavailable at $y$, greedily choose disjoint bases until no further basis exists. Delete all their rows **and the reverse rows** from the list. This costs at most $6m$ ordered rows and decreases $d_y$ strictly. Repeat wherever needed, recomputing dimensions after deletions. A vertex triggers at most three times, since dimensions never increase. Thus at least $(1-18/100)\delta nN$ rows remain. Take $V$ to be the targets of positive final dimension.

At $y\in V$ use as variables the $d_y$ coordinates obtained by evaluating a basis of these linear forms on $Y_y$. Every remaining row can be expressed in these variables at its two ends. Coverage in this reduced matrix implies coverage in the original columns by substitution. This step handles concentrations of pins on lines and arbitrary changes in the relevant coefficient spans from one target to another.

### A list with a small spectral subspace

Assign $m$ disjoint basis groups of rows at each $y\in V$ as above, using only rows with $y$ first, and keeping both orientations available as separate row indices. The scaling of ER §3 gives a Gram matrix $G$ of the assigned rows with diagonal blocks identity and each scaled row of squared norm at most $2/m$. Indeed the proof uses the $m$ basis terms of the Cauchy–Binet expansion for each block separately, so the sizes $d_y$ may differ.

Let $r$ count eigenvalues of $G$ at most $\tau=10^{-6}/L$. If $r\ge R$, ER (3) gives a nonempty target subset of size at most $N/\sqrt R$ and density at least $\delta/(C_1 L)$ for an absolute $C_1$. Here density counts rows with both targets in the subset divided by $n$ times its size. The proof uses the normalized Gram diagonal blocks, the bound on each row, and Gaussian projections of rank **at most** three. Different block sizes do not change the bounds. Restore all the rows of the original list internal to this subset, preserving symmetry, and repeat the preceding steps on these targets with this new density lower bound.

Once $r<R$, record $V$, the surviving rows after the basis deletions at this stage, the change of variables and the scaled system of assigned rows. Call this a terminal list. At most $2L/\log R$ target reductions can occur. These preserve at least a fraction $(C_1L)^{-2L/\log R}\ge R^{-1/1000}$ of the initial density lower bound for large $n$. In particular if that bound was at least $\eta$, then $\delta n$ is large at every step.

### Counting the terminal lists

Start with the full list of comparisons. While the number $B$ of residual rows is at least $\eta n^2$, apply the procedure to those rows on all $n$ targets with starting density $B/n^2$. Remove **only the recorded terminal list** from the residual rows. This preserves symmetry. A terminal list removes at least
$$
                \frac{B}{2n} R^{-1/1000}|V|
$$
rows. Thus while $B$ lies in any one dyadic interval $[b,2b)$ the sum of $|V|$ is at most $4n R^{1/1000}$, by the total budget $2b$. Consequently
$$
            \sum_{\rm terminal}|V|\ll n R^{1/1000} L .                    \tag{2}
$$
There are at most $2n^2$ terminal lists and fewer than $\eta n^2$ leftover rows. This construction is independent of the sample.


## 3. Two independent batches of sampled pins

Use two batches of $\lceil R^2/\eta\rceil$ independent uniform draws each, with replacement from **all** $n$ pins. The same batches serve all terminal sets.

**First batch.** For one terminal set keep the assigned scaled rows from the pins drawn, working only on the columns of its targets. While the kernel dimension $t$ is greater than $2R$, the calculation of ER §4 implies that the expected rank gain at the next draw is at least $c_3\delta t/L$. Indeed, for the projection $\Pi$ onto the current kernel we have $\operatorname{tr}(\Pi G\Pi)\ge\tau(t-r)\ge\tau t/2$. The Gram contribution of an individual pin has operator norm $O(1/(\delta n))$ because its rows use a given target at most four times. Include zero contributions for pins with no assigned rows. The compressed trace divided by that operator bound is a lower bound on the rank gain, and the mean compressed trace is at least $\tau t/(2n)$.

The nonnegative variable $t\,\mathbf 1_{t>2R}$ therefore contracts in conditional expectation by a factor at most $1-c_3\delta/L$ per draw. It starts at most $3n$. Failure to reach $t\le2R$ has probability at most $3n\exp(-c_3 R^{2-1/1000}/L)<n^{-16}$ for large $n$. Undo the scaling, which does not change any row-submatrix rank. Restore the other recorded rows from these pins. The residual dimension is still at most $2R$.

**Second batch.** Starting from this last kernel, add all recorded rows at each new sampled pin. Call a pin outstanding if some of its recorded rows does not vanish on the current kernel. The number outstanding is nonincreasing. While it exceeds $\alpha n$, $\alpha=\eta R^{-1/3}$, the next draw lowers the dimension by at least one with conditional probability at least $\alpha$. Hence the probability of still having more than $\alpha n$ outstanding pins at the end is at most
$$
    \Pr(\mathrm{Bin}(\lceil R^2/\eta\rceil,\alpha)\le 2R)<n^{-16}.
$$
For instance, use independent uniform random numbers to draw from the outstanding set when the number is below its current fraction, and from the complement otherwise. Apply the binomial lower tail bound.

Take a union bound over all terminal lists. A covered row locally is also covered in the full system on the sampled pins, by restriction of a solution and the per-target substitutions of §2. Each outstanding pin in a list contributes at most $2|V|$ rows. Thus except with probability less than $n^{-10}$ the number missed globally is at most
$$
             \eta n^2+ 2\alpha n \sum_{\rm terminal}|V|
                  \le \eta n^2(1+O(L R^{1/1000-1/3})) .                               \tag{3}
$$
Coverage is monotone on adding pins. The set of distinct draws can be enlarged uniformly without replacement to any prescribed size between $2\lceil R^2/\eta\rceil$ and $n$. The result is a uniform subset by symmetry. For large $n$ this proves the claim on row coverage. The case where all pins are taken is immediate, and includes bounded $n$ for sufficiently large $C$.

## 4. Decoding without knowing the covered rows

Compute any basis for $K_T$ by elimination. For each pin $x$ try each first target $y$ having two partners $z,w$ at this pin. Seek $q\in\mathbb R^2$ such that
$$
    (-2q_1,-2q_2,1)\cdot(Y_y-Y_b)=0
              \qquad (b=z,w,\quad Y\text{ in the basis of }K_T).           \tag{4}
$$
This is a linear system in two variables. **Every consistent test returns the true $x$.** Indeed the equations hold then on the whole kernel, including the true lifts. The three distinct sites $y,z,w$ are on one circle centered at $x$. They are noncollinear and have just one circumcenter. In particular the coefficient rank in (4) is two. If both rows are covered, the test is consistent. Accept the first consistent test for each pin.

For each pin at which no test succeeds, at least $\sigma n$ rows are uncovered, one for each eligible first target. By (3) there are at most $\sigma n/10$ such pins. For any remaining pin there is an eligible first target whose three sites have all already been decoded. In fact a missed site can disqualify at most three choices of first target, by symmetry and the partner bound. Take the ordinary circumcenter of such a triple. This finishes the algorithm.

In any other realization satisfying the given equalities with the sampled sites fixed, the new lifts also belong to $K_T$. Thus each consistent test still gives the circumcenter of the three corresponding targets. Since the sites are distinct and the prescribed equalities hold, this determines the pin uniquely. The last circumcenters use already determined sites. This proves uniqueness, allowing extra ties.

The basis computation, the consistency tests and the final intersections use polynomially many exact real arithmetic operations and equality tests. For the degree bounds, choose a kernel basis by setting one free variable at a time to one and the rest to zero. A single invertible minor of order at most $3n$ gives all its entries by Cramer's rule with one common denominator. The coefficients in (1) have bounded coefficient sums and degree one in the sampled coordinates, so the minors have degree $O(n)$ and log coefficient sum $O(nL)$. Each coordinate from (4) uses two independent equations, and the last circumcenters use only the first outputs. A bounded number of arithmetic operations on these ratios preserves the stated bounds. No signs of unsampled coordinates are used.

### A small certificate and a dimension consequence

Keep at most $3n$ sampled rows forming a basis of their span, and the two triples for each recovered pin, including the final circumcenters. These at most $5n$ positive comparisons, together with the coordinates on $T$, still force the configuration. They also force any infinitesimal motion satisfying their linearized equalities to vanish if it vanishes on $T$. Indeed for a velocity $v$ the differential lifts
$$
                        Y_y=(v_{y,1},v_{y,2},2y\cdot v_y)
$$
belong to $K_T$ since the sampled pin velocities vanish. At a consistent test, (4) therefore cancels the target terms in the differentiated equations for that pin. What remains is $v_x\cdot(y-z)=v_x\cdot(y-w)=0$, forcing $v_x=0$. The last circumcenters give the same conclusion. Thus the linearized nullity is at most $2|T|$ even for this smaller list. This extends [Recursive rank](recursive-rank.md) to the two-partner hypothesis.

## 5. A smaller sample for few eligible targets

There is a second tradeoff. For any $0<\sigma\le1$ use a uniform subset of size
$$
                    \min(n,\lceil\sigma^{-1}\exp(CU)\rceil).
$$
The conclusions and the $5n$ certificate still hold with the degree and log coefficient sum in item 3 replaced by $\exp(O(L^2))$. Thus even at $\sigma=n^{-a}$, $0<a<1$, we may sample $n^{a+o(1)}$ sites. For fixed $\sigma$ this also retains the field bounds of ER §7, since the logarithm of the polynomial degree is only $O(L^2)$.

### Covering comparisons with one unknown target

Let $F$ be a set of $M$ as yet undecoded sites. In this paragraph the sample is fresh, independent of $F$. Restrict the **columns** of all rows to the targets in $F$, keeping all $n$ pins for sampling. Drop rows meeting no unknown target. For rows meeting just one unknown target keep only the orientation with it first. This leaves rows on either one or two blocks. In the latter case the reversal is retained as usual.

Apply §§2–3 with starting target count $M$, $\eta=\sigma/100$ and density measured in units of $n$ times the current target count. The sampling is still from the original $n$ pins. We spell out the modifications.

* At one target count the span of the rows where it is first. This includes all one-block rows at that target. Deleting bases still costs at most $18m$ rows per target, omitting reversal for one-block rows. In the localization argument set the absent endpoint vector to zero. Such rows are among the discarded rows of ER §3 since their full squared contribution is in the defect. The estimates on the retained rows and their level sets are unchanged.
* With $B$ residual rows start each iteration at $\delta=B/(nM)$ while $B\ge\eta nM$. The recorded lists remove at least $B R^{-1/1000}|V|/(2M)$ rows each, so (2) becomes $O(M R^{1/1000} L)$. The minimum density remains $\eta R^{-1/1000}$ and $\eta n\ge R^2$ in the nontrivial regime for large enough $C$.
* Thus the same two batches of $\lceil R^2/\eta\rceil$ draws each give at most $2\eta nM$ uncovered restricted rows. Restoring reversed copies of one-block rows gives at most $4\eta nM$. The failure probability is at most $4n^{-14}$ by the estimates before (3).

### Iterative decoder

Take $\lceil\log_2 n\rceil+1$ independent pairs of batches. To see that they suffice, analyze a decoder adding the samples one batch pair at a time. Starting with $F=P$, in each round form the affine space of solutions of (1) at the sampled pins so far, setting the target lifts outside $F$ equal to the previously decoded lifts. No additional pins are used as coefficients. It has at least the true solution. Test (4) on one particular solution and a basis for the space of homogeneous differences. The equations then hold for every member of the affine space. As before, every consistent test returns the true pin.

A comparison with covered restriction holds on this entire affine space at its true pin. Indeed it holds on the true lifts, and differences of solutions vanish off $F$ and annihilate the new sampled rows. Thus a pin in $F$ failing every test accounts for at least $\sigma n$ uncovered ordered rows. Except on the stated failure event at most $4\eta M/\sigma<M/2$ sites remain undecoded. The bounds apply conditionally at each round, so a union bound suffices. In particular the effect of earlier samples on the choice of $F$ is harmless.

Include all draws in the uniform sample by the same augmentation as in §3. The decoder can use **all** its sampled rows from the start, repeating rounds with the growing set of fixed lifts. Inductively this only restricts the previous affine spaces, so all successful tests remain valid. Thus the decoder needs no record of the random batches. The total number of draws is absorbed in $\sigma^{-1}\exp(CU)$.

Use a single basis of the full sampled rows and two certifying triples per recovered pin. The uniqueness and velocity arguments of §4 now proceed by induction. In particular the differential lifts of velocities fixing the sample and all previously recovered sites are homogeneous differences in the current affine space. The number of comparisons remains at most $5n$. In each round the linear system has $O(n)$ columns and polynomially many rows, with entries that use a bounded number of field operations on the input and preceding coordinates. After clearing denominators in a chosen minor, Cramer's rule increases the maximum degree and log coefficient sum by a factor at most $n^{O(1)}$ per round, counting these measures as at least one. To see this, take a product of the polynomially many entry denominators, use it to clear the entire system, and expand the determinants with the factorial bound as in ER §6. The two independent equations in the final test at each pin cost only a bounded additional factor. In $O(L)$ rounds this gives the stated $\exp(O(L^2))$ bound.

### Retaining the linear degree bound

In fact one can retain **all** of §1 with the smaller sample size by increasing the absolute $C$. First improve the degree and log coefficient sum to $n\exp(O(\sqrt{L/\log L}))$.

Take $\eta=\sigma R^{-1/100}/100$ in the rounds, absorbing the extra factor $R^{1/100}$ in sample size by increasing $C$. Use three tests on the targets of each comparison.

* At any pair, allow (4) on the homogeneous kernel of the sampled rows. In particular when both targets are in $F$, the preceding proof applied only to pairs in $F$ bounds uncovered internal rows by $2\eta n M$. These are covered except for this budget even using just the sampled rows internal to $F$.
* For two decoded targets also allow their ordinary bisector.
* For $y\in F$ and $z$ decoded, write $a_q=(-2q_1,-2q_2,1)$. Look at sampled comparisons with $y$ and a decoded target. Choose a basis $a_p$ of their pin vectors, of size at most three, retaining one corresponding decoded partner $z_p$ each. In testing a candidate $q$ at $(y,z)$ allow the equations
$$
         a_q=\sum_p c_p a_p,\qquad
         \sum_p c_p (a_p\cdot Y_{z_p})=a_q\cdot Y_z .
$$
  These are linear equations in $q$ and auxiliary scalars $c_p$. They imply $a_q\cdot(Y_y-Y_z)=0$ on the true configuration by the sampled equalities. They also hold at the true pin whenever its vector lies in the span.

For each $y$ there are at most $\eta n$ pins in this last kind whose vectors remain outside the span, with high probability. Indeed apply the second-batch argument with threshold $\eta$ and at most three independent additions. The failure probability before the union bound over targets is at most $\Pr(\mathrm{Bin}(\lceil R^2/\eta\rceil,\eta)\le 3)$. Use fresh draws for the round. Each exceptional pin accounts for at most four ordered crossing rows at $y$. Thus the missed rows of the three kinds number at most $6\eta nM$ altogether.

Try the constant number of combinations of allowed tests for each two-partner choice. Every consistent joint test forces the unique true pin. Tests successful at the true pin remain available or can be replaced by an ordinary bisector when more targets are known. In the crossing test this uses preservation of span membership, independently of the chosen basis. Thus as before a decoder with the whole sample from the start does at least as well as the analysis by batches. The residual fraction is at most $6\eta/\sigma\le R^{-1/100}$ in each round with high probability, so $O(1+L/\log R)$ rounds suffice.

Each joint test uses a bounded number of previous coordinates and entries of a homogeneous kernel basis with degree and log coefficient sum $O(nL)$ in the sampled pins alone. Only a bounded number of independent equations are needed since the $c_p$ are unique given $q$. Thus each round increases the larger of the previous complexity and $O(nL)$ by at most a fixed factor. This gives the improved bound. The resulting sample requirement is at most $\sigma^{-1}\exp(C_2 U)$ for an absolute $C_2$. The failure probability for large $n$ is at most $n^{-12}$ from the per-round estimates.

Finally take a target subset $A$ of order $pn$ with $p=\exp(-U)$ such that **every pin**, even outside $A$, has at least $p^3\sigma n/18$ eligible first targets with both partners and the first target in $A$. Such a set exists with $pn/2\le |A|\le 2pn$. At each pin greedily select disjoint three-site sets from the eligible choices. Any site occurs in at most three choices, leaving at least $\sigma n/9$ disjoint triples. Include each site independently with probability $p$. Apply the binomial lower tail bound at each pin and the size bounds by concentration, then take a union bound. Here $p^3\sigma n$ exceeds every fixed power of $L$ in the nontrivial regime if we take $C$ sufficiently large.

Fix this $A$ before sampling pins. On $A$ the hypothesis holds with $\sigma_A=p^2\sigma/36$ after restricting comparisons to $A$. With high probability $T\cap A$ contains at least $\lceil\sigma_A^{-1}\exp(C_2 U)\rceil$ sites, uniform conditional on its size. Indeed the mean is at least $p|T|/2$, which dominates this requirement when $C>C_2+4$ and $n$ is large. The usual hypergeometric lower tail bound gives failure probability below $n^{-12}$. Alternatively this follows from the moment generating function bound for sampling without replacement, since the normalized elementary symmetric mean of the exponential weights is at most the corresponding power of their arithmetic mean.

Run the improved argument on $A$. Its failure probability $|A|^{-12}$ is $o(n^{-10})$. Recover all other sites by one further circumcenter each. Since $|A|\exp(O(\sqrt{L/\log L}))=O(n)$, both complexity bounds are restored. For item 3 it suffices that the formulas exist. The polynomial decoder and the $5n$ certificate already follow directly on the whole set by the preceding affine-space algorithm. Both conclusions hold together by a union bound since the earlier failure bound was $O(Ln^{-14})$.


The factor $\sigma^{-1}$ cannot in general be omitted for arbitrary supplied lists. For example, take $b$ disjoint copies of the integer square of side $h$ and supply only comparisons within each copy. Every pin has at least $c_4 h^2$ first targets with two partners for $h$ large. Indeed choose an inward quadrant containing a square of side $l=\lfloor(h-1)/2\rfloor$ from the pin. In coordinates along those rays, take $(5a,5b')$ for $1\le a\le l/10$, $1\le b'\le a/4$. The swap and the point $(3a-4b',4a+3b')$ are distinct further sites of the same radius. Use cyclic neighbors of all distance classes of size at least three in the copy. Thus one can take $\sigma=c_4/b$. A sample missing a whole copy cannot determine it, since its translate is free. This example concerns the information in the supplied comparisons. It makes no assertion of few distances between different copies.


## 6. Checks and limitations

Run [the exact diagnostic](check_random_pins.py) and compare with [the recorded output](random-pins-results.txt). It tests span coverage, the two equations on a kernel basis, the last circumcenters, the certificate and the iterative affine decoder on finite examples. It does not prove the asymptotic sampling estimates.

For fixed $\sigma$ the number of sampled sites in the theorem is still larger than any fixed power of $\log n$ asymptotically. The cost bound is for exact arithmetic. It gives neither numerical stability nor a polynomial bound on bit complexity for arbitrary real inputs. A remaining question is whether the row covering can be achieved with a polylogarithmic sample. This might give smaller fields in ER §7. A separate difficulty for strong [Erdős 604](https://www.erdosproblems.com/604) is treating configurations already determined by very few sites.
