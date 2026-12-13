# Independent review of rational lines and tree ties

13 December 2026 · Internal adversarial review of the [manuscript](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/proof.pdf)

**PASS.** I found no blocking error in the proposed finite census, the pointwise score bound, the uniform estimates on relations and rational lines, or the obstruction to fixed rational quadratic projections on the stated real branches. The conclusions leave the existence of a later tie open.

## The graph score and the finite range

The independent build of the thirteen-page PDF matched the submitted text exactly. I checked the localization against the [previous score-gap paper](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/proof.pdf), pp. 2–3. The strict endpoint bounds on $3D/k$ at the crossing are $-59/8$ and $5/2$, leaving room for $|D|<\sqrt n/100$. Thus $K>\sqrt n$, and a candidate in the pointwise range has $2^{128}\le i<2^{50\,000\,000}$.

I recomputed transmission differences along the arms by adding $n-2s$ toward a subtree of size $s$, then summed the sorted differences by rank. For all 261,120 pairs through order 1,024 I compared the graph score with the radical formula for $12D$ and the expanded shifted cubic for $9D$. The only ties were $(27,4)$ and $(86,7)$, with common scores 21,246 and 2,267,292. An independent replay of the older [exact search](../Tree-transmission/ties/arithmetic/search.cpp) through block 512 gave 3,593 and 3,527 retained candidates with no ties on $1024\le n\le 2^{1024}$. This already overlaps the new interval.

### The sieve

I expanded the completed squares and the radical offsets. The two offsets around $si$ differ by $1/s$. The small perturbations leave their difference in $(0,1)$, so the difference of the two cutoff floors can be recovered modulo two. The identity $b_*(k)-n=2(\theta i+\gamma_e-b)$ gives $KL=-6xy-3ey/M_0$. The bounds on $P,u_0,c$ give $|M|<2^{14}$ and the error on page 11 is below $2^{-90}$. Thus $y<5$ for a candidate.

The unimodular changes of frame preserve the integer pairs. Writing the representatives as fractional parts plus chosen integer translations gives the origin update in the earlier paper, pp. 10–11. The inverse coordinates are $u=\Delta x-\Sigma y+R_Q$ and $v=-\delta x+\sigma y-R_q$. I checked both determinant signs, truncation of the loop endpoints and the extra integer at either end. The bound $2D_*/2^{45}<1/1024$ holds with room for the checked ranges of $u,v,\widehat\Delta$. The signed products fit within the stated $2^{125}$. Unsigned wrap retains the necessary low bits.

The frame and phase accuracy estimates from the prior paper suffice for the $2^{34}$ guard at 80 fractional bits. Removing 32 bits then leaves less than five units of phase error. At scale $2^{48}$ the two errors in the estimate of $3|D|/K$ are bounded by $2048 D_*$ and 256 units. For the latter I get $6\cdot 8\cdot2+20(17/4+21/8)+14<256$. The bypass uses the lower bound after subtracting its allowance.

The supplied diagnostic matched under undefined-behaviour instrumentation for all 39,841 retained points through block 4,096. I also ran a variant with leaf length 128, matrix precision 44 bits, tolerance $1/512$, an additional 64 bits of precision reserve, 82 phase bits and 46 residue bits. I widened the endpoint loops, used a single floor for the odd translation and regrouped the modular score. It reconstructed 81,053 candidates through block 8,192 and checked both estimates against integer arithmetic. An earlier trial with 82 fractional bits and 48 residue bits exceeded the 128-bit capacity and correctly tripped the cutoff assertion. The submitted representation fits in 128 bits.

I compiled the submitted C++17 source and ran the entire sieve. Every output line matched. The checker also reproduced its results against the new transcript.

| Parity | Tested | Retained | Refined | Zero residues | Lower bound |
|---|---:|---:|---:|---:|---:|
| Even | 4,927,234,196 | 250,605,794 | 10 | 0 | 62,768,497 |
| Odd | 4,928,346,889 | 250,572,666 | 14 | 0 | 7,455,843 |

Both bounds exceed $3\cdot 2^{21}=6{,}291{,}456$ at the scale $2^{48}\cdot3|D|/K$. The odd bound would fail a test with twice the threshold. Since $K>\sqrt n$, a score satisfying $|D|\le2^{-27}\sqrt n$ is impossible for $2^{260}\le n\le2^{100\,000\,000}$. Combined with the smaller checks this leaves only $(27,4)$ and $(86,7)$ through the finite cutoff.

## Fixed rational projections

The open intervals on page 2 exist even at the endpoint shifts. For $d=0$ the largest distance to $h_0$ is below 10.31, and for $d=1$ it is below 11.31. Both fit the allowed radii. On a fixed interior offset the implicit function gives $L\sim-Q(P,0)/(2K)$ and $C=-M/K$ at score zero. To test the possible cancellation at weight $-1$, I evaluated $Q(P,0), P Q(P,0), M(P,0)$ at $P=0,1,2,3$ modulo 97, 193 and 241. Each prime gave rank three on every shift. This independently checks the pseudo-remainders. At every weight the nonzero leading polynomials of a fixed basis have only finitely many exceptional offsets in total.

Each conjugate pair gives opposite gradings because $p_i(L_j)=\zeta_i-\zeta_j\ne0$. For a rational subspace, conjugation identifies its maximum exterior weight with the negative of its minimum for this pair. Thus the original weight is nonnegative. The correction enlarges just the level $-1$ by one dimension. A negative corrected weight forces original weight zero and requires a vector with $J^2$ coefficient $3r-8s/3\ne0$ after normalization.

At equality each pair acts diagonally on the exterior line with weight zero. Differentiating yields the six displayed maps. I computed the eight-row minor with the actual shifts retained, including the two commutators. For every $h=-19,\ldots,3$ its values were 1, 6 and 169 modulo 97, 193 and 241 respectively, taking the smaller positive square roots. These eight independent maps span the trace-zero maps killing $T$ and landing in $\langle K,V,T\rangle$. Applying $Z\partial_J$ twice, once and then using the original vector recovers all ten quadratics. This contradicts properness. The full corrected basis has total weight $-1$.

This covers fixed nonzero proper rational subspaces with any fixed basis after extension to the complex numbers. The finite exceptional offsets may depend on the basis. It leaves open the arithmetic of individual integral points, varying projections and higher degrees.

## Integral scores on rational lines

For direction $(1:0:0)$ I solved the two equations for the constant coordinates. They give $p=(-54d+33h+182)/120$ and $u=(-27d+9h+56)/45$, with nonintegral $F/9$ in all 88 cases. The other directions with middle entry zero require $3v^2=1$. In the remaining chart $w=1/2$ gives $v^2=3/4$, $w=4/3$ is impossible and $v=0$ requires $w^3=2$.

I reproduced both Python transcripts. I independently expanded the line substitution and constructed the five-by-five Sylvester determinant by summing signed column subsets row by row. I reduced even and odd powers of $v$ separately and checked the removal of $(3w-4)^6(w^3-2)^2$. All 88 primitive polynomials had bidegree $(27,4)$ and the two stated leading factors. The maximum absolute coefficient sums were

| Polynomial | Maximum |
|---|---:|
| $\mathcal P$ | 346645022251008486905232076578242151 |
| $h_4/B$ | 166001186071769760239616 |
| $h_3/(a^3 b_*^2)$ | 2524416246063574070888097792 |

For each shift I found a fresh witness modulo 101 or 103. The degrees of $h_0,h_4$ survive reduction and their gcd is one. A specialization $w=w_0$ preserves degree four in $D$ and has gcd one with $D^{p^2}-D$. This excludes every factor of degree one or two. The coprimality excludes a factor in $w$ alone. The proof needs only the implication from a line to an incidence root.

The two coefficient systems have respectively 2,961 and 2,171 rows with surpluses 111 and 99. The bit comparisons are $358281<358530$ and $320806<321750$. I checked the first auxiliary cannot have $Q_1=0$ by degree, and the second cannot have all $A_i=0$ by the first nonzero $Z_i$. The multipliers in the second system are polynomial by the two leading factors for $j=0,1$ and the increments of $\lceil 3i/2\rceil$ for $j\ge2$. Residual orders 26 through 29 give the factor $|D|^{-6}$ after multiplication by $D^{20}$. The lower bound $2^{-26x}$ for a nonzero evaluation uses integrality of $D$. For a common zero both Sylvester norms on page 6 fit the claimed bounds, including when a polynomial is constant in one variable.

I checked the corrected outer bound carefully. At $w=4$ the value $g(4)=47$ is smaller than $4^3$. The derivative of $g/w^3$ equals $(8w^2-28w+27)/w^4$, positive away from zero. On $w\ge4$ the ratio is at least $47/64$, and on $w\le-4$ it exceeds two. Hence $|g|\ge |w|^3/2$ and $|h_4|\ge2^{-6}|w|^{27}$, sufficient for the comparison at $y>512$. The neighborhoods of $1/2$ and $4/3$ give the two stated strict lower bounds for $|g|$ by Taylor expansion. The two height inequalities away from the exceptional common zeros imply $8x\le119440$ and then $y\le65530$. Including the common zeros gives $\operatorname{ht}(w)<2^{15699}$ and $|D|<2^{93000}$.

## Effective implications

I used the degree split and interpolation lemmas of the [previous paper](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/proof.pdf), pp. 3–9. In degree five the primitive ratio loses at most a factor of two, giving $W<2^{15700}$. The inverse Jacobian after normalizing the second equation has rows $(sB',3W)/\Delta$ and $(-rA',4W)/\Delta$. At each embedding $N_0\le(24W)^4\eta^2$, so $|\tau_*|\le1/M_*$ gives $B_0\le 2^{-60}\eta^2$. This suffices for the contraction. The rescaling clears the series denominators at all conjugates. The octic estimate with exponent 30 gives $2^{2630}H^{30}W^{90} U^{10}$.

For the sextic I summed the numbers and weights of monomials by degree in the local parameter. The matrix size is 1,868,813,417 with $n_f=1864839680$, $n_g=2472240$, $w=977739$ and gain 82,467. The exponents of $H,U$ are $25614/833$ and $8339/1309$, the latter below $32/5$. The binary cost per unit of gain is $3891521215/35343<110108$. In degree five the binary cost is at most $1415630+(10-32/5)93000=1750430$ after absorbing the extra score power. Thus the joint estimate is $K\le2^{1750430}H^{25614/833}U^{32/5}$.

Retaining the separate estimates gives the following strictly positive margins below one in the two inequalities of page 10 at $K>2^{50\,000\,000}$.

| $H\le K^{1/a}$, $a$ | $\lvert D\rvert>K^{1/b}$, $b$ | Sextic margin | Quintic margin |
|---:|---:|---:|---:|
| 31 | 2600 | $14392513627/4196237500000$ | $200111/2015000000$ |
| 32 | 180 | $124911331/93712500000$ | $77937/5000000$ |
| 100 | 10 | $523820009/10412500000$ | $3265437/5000000$ |

At a later tie the previous zero-score bound $W\le2^{120}$ still applies. The sextic margins for the two tests are $474/833$ bits and $1577383869/16045662500000$ respectively. The quintic margins are 1,293,510 bits and $125043/4815625$. Thus every relation must satisfy both $H>2^{1622483}$ and $H>K^{50/1541}$. A trial increase of the binary threshold to 1,622,484 fails the sextic arithmetic check.

This review checks the new reasoning and its use of the earlier papers. It does not independently reprove every preceding lemma. No argument forces a relation of the requisite small height at every putative later tie. The global last tie remains open. External specialist review, formal verification and priority assessment remain outstanding.
