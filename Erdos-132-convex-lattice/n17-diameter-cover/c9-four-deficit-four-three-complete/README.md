# No diameter C9 core with defect multiplicities (4,3,1,1) and at most eight distances

**Theorem.** Nine planar points forming a cycle of Euclidean diameter edges cannot determine at most eight distances and have exactly four distinct diameter-star turn deficits of multiplicities $(4,3,1,1)$. No additional assumptions on the ambient graph or point count are needed.

Use the 76 binary block charts and 95 irreducible factors from the [finite phase reduction](../c9-four-deficit-four-three-finite/README.md). The present certificate completes that finite projection.

## Exact projected phase candidates

For each of the 51 nonexcluded irreducible factors $H(u,v)$, retain one representative for every formally distinct distance, stripping the common physical denominator. More explicitly, with $S,T$ the two block sums, take the scaled edge directions to be the first block's prefix monomials times $T$, then the second block's prefix monomials times $-S$. Their starts are $T$ and $-S$, and $V_i$ are their partial sums. Each squared distance has numerator
$$
D_{ij}=(V_i-V_j)(V_i^*-V_j^*),
$$
and denominator $TT^*$. The equality of two selected metric labels therefore requires $N(u,v)=0$, where $N$ is the ordinary integer polynomial obtained from the difference of their two Laurent numerators by clearing monomials and integer denominators. All physical phases are nonzero. This implication continues to hold after any good reduction in which the denominator itself is not necessarily a unit.

Among the first nine formal labels a collision is mandatory. The verifier evaluates all 36 nonzero resultants in $v$ of $H$ against their equality numerators $N$. The minimal polynomial $P(u)$ of any physical first phase is one of their irreducible rational factors. Conversely these projected factors only describe necessary candidates, since they can include a root at a degenerate fiber or roots with nonphysical $v$.

A physical $u=-e^{-iA}$ is nonreal of unit modulus and $0<A<\pi/4$. Its irreducible polynomial is reciprocal because $1/u=\overline u$ is another root. It cannot be antireciprocal (then it would have the rational root 1), or palindromic of odd degree (then it would have the rational root -1). For a palindromic polynomial of even degree $2n$, divide by $u^n$ and write the resulting symmetric Laurent polynomial as a polynomial in $q=u+u^{-1}$, using the recurrence for $u^j+u^{-j}$. A physical $q=-2\cos A$ lies in $(-2,-\sqrt2)$; a root count in the closed rational overcover $[-2,-7/5]$ is necessary. These are the only trace requirements used.

For each candidate $P$, keep the list $E$ of pairs whose resultant contains $P$, since one of those selected collisions must occur. We will need some root $v$ of the specialized $H$ which satisfies at least one of the equalities in $E$, and which has at most eight distinct labels among the formally distinct representatives. The following two checks are alternatives: the cheaper modular certificate may reject $P$, and otherwise we check the characteristic-zero specialization.

## Univariate root partitions

Over any field in the tests below, keep the squarefree part of the nonzero specialized $H$. Compute the gcd for each candidate collision in $E$ and take the lcm of these gcds. This represents the union of all potential collision roots. A constant polynomial proves there is no selected collision at a root of $H$.

Partition these roots as labels are added. Each branch consists of a squarefree univariate polynomial $J$, together with a list of representatives already known to have distinct values at each of its roots. For a new label and each representative, compute the gcd of $J$ with the corresponding equality numerator, send that factor to a branch retaining the same representatives, and continue on the exact quotient. On the final complementary factor the new label differs from every representative, so a new representative is required. Discard that factor if this would be the ninth distinct value. This exhausts all roots over the algebraic closure without any numerical root guesses.

After a characteristic-zero specialization, we also remove roots which make an original denominator vanish, make two step values identical, or make a step $1$ or $-1$. Each is an exact necessary-condition rejection, implemented by dividing out the gcd with its polynomial numerator. We never assume that such strict conditions survive a modular reduction.

## Why a single good modular residue can certify exclusion

Clear rational denominators in $P,H,N$ throughout this paragraph. Suppose a prime $p$ does not divide the leading coefficient of $P$, and choose a root $\alpha\in\mathbb F_p$ of its reduction. Suppose also that the leading coefficient of $H$ as polynomial in $v$ does not vanish after setting $u=\alpha$. A hypothetical characteristic-zero root $u$ of $P$ is integral over $\mathbb Z_{(p)}$ (divide by the $p$-unit leading coefficient). There is a maximal ideal of $\mathbb Z_{(p)}[u]$ giving reduction to $\alpha$, since the minimal polynomial is monic over this ring. Localize at that ideal. The leading coefficient of $H(u,v)$ is now a unit, so the hypothetical $v$ is integral over the local ring. By lying-over there is an extension of the residue place to $v$, whose image lies in the algebraic closure of $\mathbb F_p$ and is a root of the specialized $H$. All numerators for pairs in the same physical distance class vanish after this reduction. Reduced equalities can be gained but not lost. More explicitly, any representatives declared pairwise distinct by the modular partition have all their pairwise equality numerators nonzero, so they must belong to distinct original distance classes. This does not require reduced denominators to be nonzero or the reduced equality tests to be transitive. A hypothetical physical solution therefore survives every eight-class cutoff and has at least one selected collision in $E$ after reduction. An empty modular partition is a rigorous rejection of $P$.

The checker searches small primes and valid linear residues for this certificate; failure to find one never causes rejection. Without a modular certificate it uses the same root partitions in $\mathbb Q[u]/(P)$, represented with a fresh formal root for each distinct minimal polynomial, and removes the exact degeneracies stated above. The program checks the actual normalized coefficient modulus of the formal field against $P$.

One further exact aperture check is useful in characteristic zero. If $P=\Phi_m$ for a finite order $m\le72$ detected by reducing powers of $u$, remove roots with $v=\pm u^j$ only when no primitive embedding of $u$ makes both phases and the strict weighted angle budget admissible. Explicitly, write $\arg u=2\pi k/m$, and $\arg v=2\pi l/(2m)$ with $l=(2kj+\mathbf1_{\mathrm{negative}}m)\bmod 2m$. Then $3m<8k<4m$, $2m<3l<3m$, and $8k+3l>6m$ are necessary for $0<A<\pi/4$, $0<B<\pi/3$, and $4A+3B<\pi$, respectively. Each forbidden exact ratio is removed by a gcd, not by approximate root matching.

In particular, no sample of concrete complex roots or denominator admissibility in finite characteristic is being treated as a proof.

## Completion: two nonphysical residues

For 51 nontrivial curve factors the six replay shards yield 1,061 candidate occurrences $(H,P)$. Counts are occurrences rather than globally distinct polynomials. Of these, 926 reject by modular palette partition, 4 by characteristic-zero denominator or step constraints, 105 for having no selected collision after admissibility filters, 19 by characteristic-zero palette partition, and 5 by the cyclotomic aperture. Exactly two polynomial residues are left. Here the formal root denoted alpha in the replay is the first step $u$.

- **Chart with first internal word empty and second AABABAB.** Here $P=\Phi_5$ and the univariate branch is $v^2-uv+u^2=0$. The only physical embedding of $u$ for $0<A<\pi/4$ has argument $4\pi/5$. The two possible arguments for $v$ are $4\pi/5-\pi/3=7\pi/15$ and $4\pi/5+\pi/3=17\pi/15$. Neither lies in the required $(2\pi/3,\pi)$.
- **Chart with first internal word AB and second ABABA.** Here $P=7u^2+13u+7$ and the branch is $v=-u-13/7$. The polynomial for $u$ gives $v=1/u=\overline u$. Since $u$ is strictly above the real axis, $v$ is strictly below, impossible for a physical turn step.

This excludes every chart in the $(4,3,1,1)$ multiplicity type. The other four-deficit multiplicities and the overall 17-point problem are not claimed here.

## Replay

SymPy 1.14. Run the standalone checker with chart-index arguments 0 13, 13 26, 26 39, 39 51, 51 63 and 63 76, in order; the receipt is their concatenated output. The coverage is half-open in each range. The 51 formal rows, every candidate projection, admissible good residue, gcd decision, and the two remaining exact polynomial branches are recomputed. The final two arc obstructions are the preceding analytic calculations.
