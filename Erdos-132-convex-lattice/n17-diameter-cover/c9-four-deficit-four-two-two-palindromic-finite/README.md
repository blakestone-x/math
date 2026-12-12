# C9 multiplicities (4,2,2,1): finite palindromic phases

**Proposition.** In any set of at most eight distances, the nine-point diameter-cycle supports of turn-deficit multiplicities $(4,2,2,1)$ with palindromic internal word after cutting at the singleton lie in a finite set up to similarity. They have algebraic normalized coordinates. Together with the [nonpalindromic packet](../c9-four-deficit-four-two-two-nonpalindromic-finite/README.md), this proves the same finiteness without a palindrome condition. Neither packet excludes the individual finite supports.

Normalize the diameter to one. Let $u=-e^{-iA}$, $v=-e^{-iB}$, $w=-e^{-iC}$ be the steps at the fourfold deficit $A$ and the doubled deficits $B,C$. Write $P(u,v,w)$ for the sum of the nine prefix monomials of the eight-turn word after cutting at the singleton. Normalize the first direction to 1; the directions are the prefix monomials, the vertices their partial sums, and closure is $P=0$. Because the word is a palindrome, the conjugate closure, multiplied by $u^4v^2w^2$, is the same $P$. Open physical angles satisfy $0<A<\pi/4$, $0<B,C<\pi/3$ and $4A+2B+2C<\pi$. The six words are AABCCBAA, ABACCABA, ABCAACBA, BAACCAAB, BACAACAB and BCAAAACB.

The $w^2$ coefficient of $P$ is nonzero at every physical solution. Indeed the two $C$ turns are mirrored and the directions in the final $w^2$ block number at most four. Its sum cannot vanish: for two or four unit directions cancellation requires antipodal directions; for three it requires an equilateral triple, impossible for three consecutive directions in the strict star turn arc; a one-edge block is immediate. No antipodal star directions can occur, as the deficit sum on every proper nonempty path is strictly between 0 and $\pi$.

## First collision and projected curves

Each $P$ is irreducible over $\mathbb Q$. For a given formal distance, write its square as $D/(u^4v^2w^2)$, with $D\in\mathbb Z[u,v,w]$ calculated by multiplying the prefix-vertex difference by its Laurent conjugate. Since the denominator is a monomial, all formal squared-distance comparisons can just use differences of these integer numerators. For each word the checker exhibits a modular point of $P=0$ with $uvw\ne0$ at which nine metric labels are distinct. A characteristic-zero identity between two such labels would make their integer difference divisible by the primitive polynomial $P$ over $\mathbb Z[u,v,w]$, by Gauss's lemma, contradicting the modular sample. Thus there are nine characteristic-zero formal witnesses.

At most eight labels requires a collision of two among these nine. Their 36 equality numerators have nonzero $w$-resultants with $P$ by irreducibility. The checker factors them over $\mathbb Q[u,v]$, deduplicating within each word, for 269 projected irreducible-factor occurrences. If the original degrees of numerators drop after substitution, the resultant is still necessary because every actual finite common root makes the specialized Sylvester determinant zero. Horizontal and vertical factors are included.

## Elementary curve and branch rejections

The simple factors excluded directly by the physical open arcs are $u,v,u+1,v+1,u^2+1,\Phi_3(u),\Phi_3(v),u^4+1$. Also $u-v$ would repeat a deficit, and $uv-1$, $uv+1$, $u^2v+1$ are incompatible with $uv=e^{-i(A+B)}$, $u^2v=-e^{-i(2A+B)}$ and $A+B<\pi/2$, $2A+B<\pi/2$.

The factors $uv+u+1$ and $uv+v+1$ would require $|u+1|=1$, while $|u+1|=2\sin(A/2)<1$. The two factors $u^2v+u^2+u+1$ and $u^2v+uv+v+1$ would require $|u^2+u+1|=1$, while that modulus is $2\cos A-1<1$. These give 54 direct exclusions.

On the following three additional curves, the checker verifies the full factorization of $P$ modulo $H$ as its $w^2$ coefficient times the product of the displayed linear factors:

| Word | $H$ | Possible roots of $P$ in $w$ |
| --- | --- | --- |
| ABACCABA | $u^4v^2+u^3v^2+u^3v+u^2v+uv+u+1$ | $-1$, $-u^{-2}v^{-1}$ |
| ABCAACBA | $u^4v^2+u^3v^2-u^2v+u+1$ | $-1$, $uv$ |
| BCAAAACB | $u^4v^2-u^3v-u^2v-uv+1$ | $-1$, $-u^{-4}v^{-1}$ |

The step $-1$ is nonphysical. The first other argument is $2A+B<\pi/2$, and the second other step $uv$ lies below the real axis. For the third other step, $\arg w=4A+B\in(0,\pi)$. If it is physical it forces $C=\pi-4A-B$, and then $4A+2B+2C=2\pi-4A>\pi$, impossible.

On two further curves, the checker verifies a single known forbidden root and replaces $P$ by the linear factor left after dividing out that root: $w=u$ for AABCCBAA with $H=u^4v^2+u^2v+1$, and $w=-1$ for BAACCAAB with $H=u^4v^2+u^4v+u^3v+u^2v+uv+v+1$. These divisions are by monic linear polynomials modulo $H$ and give necessary polynomial constraints throughout the physical curve. Write $Q$ for the remaining polynomial in $w$: the linear quotient in these two cases, otherwise $P$.

## A good finite-field fiber certifies every generic branch

For each of the 210 remaining ordinary quadratic occurrences and the two linear reductions, the checker finds a finite-field point $(u_0,v_0)$ on the primitive integer curve $H=0$, with $u_0v_0\ne0$, where the leading and constant coefficients of $Q$ are nonzero. The specialization of $Q$ splits in that field. It tests every root of the specialized polynomial (one for a double root), each yielding at least nine distinct metric labels. The calculation uses exact modular arithmetic, with the monomial distance denominators nonzero.

Here it is important that *every* root of the specialized polynomial is tested. To justify the certificate, suppose there were some root of $Q$ over an algebraic closure of the fraction field of $\mathbb Q[u,v]/(H)$ with at most eight labels. Localize $\mathbb Z[u,v]/(H)$ at the maximal ideal determined by the chosen finite-field point. This is a domain because $H$ is primitive and irreducible. The leading coefficient of $Q$ is a unit in that local ring, so the generic algebraic root is integral over it. By lying-over, reduction at the chosen point extends to that root, and its image is one of the tested roots in the algebraic closure of the residue field. Every equality of the generic labels is preserved by reducing their integer equality numerators. Hence the image has at most eight labels, a contradiction. Neither the existence of a lift of a given modular point nor the preservation of inequalities is used.

Finally, for every proposed partition of the 36 labels into at most eight classes, the polynomial $Q$ and all its equality numerators have gcd 1 in the fraction field of the curve. A Bezout combination, after clearing its curve denominators, gives a nonzero regular element of the curve that must vanish at each point satisfying this partition. Its zero locus is finite, including on vertical or horizontal curves. For each such point there are finitely many physical $w$ by the nonzero $w^2$ coefficient. There are finitely many partitions and finitely many projected curves, which proves the proposition. All remaining projections and steps are algebraic, hence so are the normalized metric supports.

## Replay

SymPy 1.14. Run the checker with half-open ranges 0 1, 1 2, 2 3, 3 4, 4 5 and 5 6. The receipt concatenates these six runs in order. Counts: 269 projected factors, 54 elementary rejections, 3 full monomial-branch rejections, and good modular fibers on 210 quadratic and 2 reduced linear branches.
