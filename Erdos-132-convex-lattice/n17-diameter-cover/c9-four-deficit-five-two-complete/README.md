# No diameter C9 core of multiplicities (5,2,1,1) with at most eight distances

**Theorem.** Nine planar points forming a cycle of Euclidean diameter edges cannot have exactly four distinct diameter-star turn deficits of multiplicities $(5,2,1,1)$ and determine at most eight distances. The theorem concerns the nine-point core; there is no assumption on the size or diameter degrees of an ambient set.

This completes the earlier [finite phase reduction](../c9-four-deficit-five-two-finite/README.md), using the exact projected-collision method from the [$(4,3,1,1)$ exclusion](../c9-four-deficit-four-three-complete/README.md).

## Two-block phases and norm factors

Normalize the diameter to one. Let $A$ be the fivefold deficit and $B$ the doubled deficit. The two singleton deficits cut the nine directed edges into two blocks with binary internal words $x,y$. Start with the shorter block, at most four edges; quotient its word pair by simultaneous reversal. There are 48 charts. Their step variables are $u=-e^{-iA}$ and $v=-e^{-iB}$, where
$$
0<A<\pi/5,\qquad 0<B<\pi/3,\qquad 5A+2B<\pi.
$$
For both phases the open star arc is above the real axis. The strict constraints use that all nine deficits are positive and have total $\pi$.

Let $S,T$ be the two prefix sums and $a,b$ their last monomials. The shorter block has nonzero displacement: a cancellation of two or four unit steps would require an antipodal pair, while three consecutive unit steps could sum to zero only with an equilateral triple. The strict consecutive star turn angles forbid that triple, and any two proper star directions differ by a multiple of $\pi$ minus a cumulative deficit strictly between 0 and $\pi$, forbidding antipodal directions. Thus both block displacements are nonzero by closure. Rotate the first block to start in direction 1. The second block begins at $p=-S/T$, and the singleton step values are $p/a$ and $1/(pb)$. The torus norm equation is $SS^*-TT^*=0$, where $L^*(u,v)=L(1/u,1/v)$. The norm expression is never identically zero: at $(1,1)$ the block lengths have unequal squared counts, since the two counts sum to nine.

The 48 charts give 65 irreducible norm-factor occurrences. There are 11 vertical factors, all $\Phi_3(u)$ or $\Phi_5(u)$, both excluded by $0<A<\pi/5$ and the strict arc. The sole horizontal factor is $\Phi_3(v)$, excluded by $0<B<\pi/3$. Exact characteristic-zero quotient calculations rule out 24 further factors with an identically repeated step, three with a zero deficit, and two with a coincident pair or a noncycle unit chord. A noncycle unit chord creates an even simple diameter cycle, impossible by the planar diameter crossing rule. On the remaining 24 factors, there are at least nine formally distinct squared distances.

## Projection and exact eliminations

For each remaining irreducible curve $H(u,v)$, the exact quotient field $\mathbb Q(u)[v]/(H)$ supplies representatives for the formally distinct chord labels. If the common scale is $TT^*$, use scaled prefix edges equal to their monomials times $T$ in the first block and times $-S$ in the second. For their partial sums $V_i$, every actual squared distance equals $(V_i-V_j)(V_i^*-V_j^*)/(TT^*)$. Its pairwise equality numerators are thus integer polynomials after clearing monomial factors. All actual equality denominators are nonzero, and any formal identity holds at all physical fibers away from the original denominators by primitivity and Gauss divisibility.

At most eight labels forces one collision among the first nine formal representatives. Project each of these 36 equality numerators against $H$ by a resultant in $v$. Each nonzero resultant gives candidate irreducible factors $P(u)$; record which selected collisions can occur for each $P$. A physical $u$ has unit modulus and is nonreal. Its irreducible minimal polynomial is even-degree and reciprocal, because $1/u=\overline u$ is another root; anti-reciprocal or odd-degree reciprocal irreducibles would have a real root $1$ or $-1$. Divide by the middle power of $u$ and substitute $q=u+u^{-1}$ by the standard recurrence. The verifier keeps only trace polynomials with a real root in the conservative closed interval $[-2,-8/5]$: indeed $q=-2\cos A$ and $2\cos(\pi/5)=(1+\sqrt5)/2>8/5$.

For every candidate $P$, the exact univariate test first takes the squarefree specialized $H$ in $v$, then takes the union of its gcds with the projected equality numerators associated to $P$. Any physical root must be in this union. As each distance representative is added, split the remaining root polynomials by gcd with the equality numerator for each previous representative. Quotient roots differ from every prior representative and require a new class. Branches reaching nine classes are rejected. This is an exhaustive algebraic partition of roots by equality, not numerical approximation.

Most candidates are eliminated over a good finite-field residue. Take a prime $p$ not dividing the leading coefficient of $P$, and a root $\alpha$ of $P\bmod p$ at which the leading coefficient of $H$ in $v$ stays nonzero. For a hypothetical actual algebraic $u$ of minimal polynomial $P$, the localization of $\mathbb Z_{(p)}[u]$ at the ideal reducing $u$ to $\alpha$ is available since $u$ is integral over $\mathbb Z_{(p)}$. On this localization $H$ has unit leading coefficient, so any corresponding $v$ is integral. Lying-over extends the chosen residue place to $v$. All equality numerators which vanish at the actual phases continue to vanish upon reduction. In particular any representatives declared pairwise distinct by the modular partition must belong to distinct physical distance classes. This does not require the modular equality tests to be transitive. Therefore an empty modular partition of the necessary collision roots rigorously excludes the actual phases. The modular proof does not use preservation of distinctness, nonvanishing of metric denominators, or positivity. If the code finds no good modular rejection it makes no assumption from that fact.

The other candidates are checked in characteristic zero over $\mathbb Q[u]/(P)$, with the same gcd partitions and exact removal of roots making a denominator vanish, making two steps equal, or making a step equal to $1$ or $-1$. The checker verifies the coefficient-field modulus. If the exact power test gives a finite order $m$ for $u$, omit roots $v=\pm u^j$ only when no embedding is compatible with the open angular budget. Write $\arg u=2\pi k/m$, $\arg v=2\pi l/(2m)$ with $l=(2kj+\mathbf 1_{\mathrm{negative}}m)\bmod2m$ and primitive $k$. The three necessary inequalities used are
$$
2m<5k,\quad 2k<m,\qquad
2m<3l<3m,\qquad 10k+2l>6m.
$$
These are exactly the two individual aperture bounds and the strict repeated-angle budget above.

The 24 nontrivial curve factors produce 446 projected candidate occurrences. There are 384 modular rejections, 12 exact denominator or step obstructions, 32 exact no-collision rejections, 8 exact palette rejections, and 10 cyclotomic aperture rejections. No residual polynomial branch remains. Hence the $(5,2,1,1)$ nine-point core itself is impossible; no extension analysis is needed.

## Replay

The standalone SymPy 1.14 checker accepts the half-open ranges 0 8, 8 16, 16 24, 24 32, 32 40 and 40 48. Run all six in order and concatenate their stdout to obtain the accompanying receipt. It recomputes the exact factors, candidate projections, field partitions and good modular residues. Every shard checks that no undischarged root polynomial remains. Other deficit multiplicity types and the overall 17-point problem are not claimed here.
