# Independent review of effective tree score gaps

**PASS after the page 9 correction · 13 December 2026 · AI-assisted internal review**

I verified the submitted effective implications and replayed the full census through order $2^{50\,000\,000}$. The only ties in that range are $(27,4)$ and $(86,7)$. The proof still requires an additional argument to exclude all higher orders. I found no remaining blocking error in the revised package.

## Correction made during review

Page 9 originally inferred that $x^2=2$ forces $y^2=3$ on the plane cubic. That inference omitted $y=0$. I raised the issue and the author replaced the argument. In degree five the residual line is rational, so its direction is rational. Removing it and the four simple conjugates from the full intersection at infinity leaves one degree-one point on the quintic. Since $k\ne0$ there, $x=p/k$ is rational and $x^2-2$ is nonzero. This proves the required independence. I checked the textual change, the updated audit notes, and the revised thirteen-page PDF against an independent build.

## Graph reduction and the census

I computed the vertex transmissions up to a common translation by adding $n-2s$ on each edge pointing toward a subtree of size $s$. Sorting them gives the score by weighting rank $j$ with $2j-1-n$. For all 261,120 admissible pairs through order 1,024, the result agrees both with the rounded-radical formula for $12D$ and the expanded shifted cubic for $9D$. The two equal scores are 21,246 and 2,267,292.

I checked the inherited localization hypotheses in the [unit-arm proof](https://github.com/blakestone-x/math/blob/7af6e305b0d6a90be98c52f366cc082f97c020fb/Tree-transmission/ties/proof.pdf), pp. 3–5. For $n\ge2^{48}$ the far placements have margins exceeding $n$ in absolute value. At the two crossing tests the bounds on $3D/k$ are $-59/8$ and $5/2$, leaving room for the entire range $|D|<\sqrt n/100$. The strip gives $n<K^2$, $i<\sqrt{2n/3}$ and $0<\theta i+\gamma_e-j<10/i$. I also ran the previous [exact arithmetic sieve](https://github.com/blakestone-x/math/blob/7af6e305b0d6a90be98c52f366cc082f97c020fb/Tree-transmission/ties/arithmetic/search.cpp) to block 512, covering the range from order 1,024 through $2^{1024}$, with 3,593 and 3,527 retained points and no ties. This already overlaps the new sieve. Every tie thereafter up to the claimed limit must have $2^{128}\le i<2^{25\,000\,000}$.

The new full run matched the submitted transcript line for line. Its 5,231,579,875 trials left 550,308,825 points, including possible extra points admitted by the outer rectangle. No residue of $12D$ vanished modulo $2^{48}$.

| Parity | Trials | Retained | Zero |
|---|---:|---:|---:|
| Even | 2,616,814,349 | 275,167,181 | 0 |
| Odd | 2,614,765,526 | 275,141,644 | 0 |

The submitted 600,000-block prefix and direct reconstruction through block 4,096 also matched, including 87,489 point checks under undefined-behaviour instrumentation.

### Sieve completeness

For the frame with determinant $\epsilon=Qp-qP$, I expanded the origin under $T'=CT+b$. Its increment in row $j$ is $\epsilon\det(C)(b_0C_{1j}-b_1C_{0j})$ times the old basis vector. This gives the update used at a split and the simpler signed carry update in a leaf. Different choices of carries still represent all integer pairs.

The child scale satisfies $B-B'\ge2j+64$. The propagation coefficient $16(1+2^{2j+44})$ therefore costs less than 15 new units in the last place before flooring. In a leaf the cumulative origin bound follows by substituting $b=CR-R'$ in the same determinant identity with the computed representatives in $[0,1)$. Thus the cumulative error after changing block scale is below $2^{-200}$. No identification of an exact continued-fraction digit is needed.

The inverse coordinates are $u=\Delta x-\Sigma y+R_Q$ and $v=-\delta x+\sigma y-R_q$. With matrix error $2/S$ and $S=2^{44}$, the bound $2(2^{28}+2^{26}+80)/S<1/4096$ covers both coordinates. I checked the direction of the inequalities after multiplying by either determinant sign, and the extra endpoint on each side after truncation. The signed accumulations fit in 128 bits. The low 64 bits of frame coordinates and the unsigned phases retain the bits needed for the score. The three shifted floors have error below the checked distance $2^{30}$ in units of $2^{-80}$, including the $7/k$ perturbation.

### Alternative arithmetic and damage tests

I changed the matrix precision to 42 bits, phase precision to 84 bits, score modulus to $2^{44}$, leaf size to 128 and the additive precision reserve from 256 to 352 bits. I formed the odd offset with a single floor, rewrote the score in nested form and widened the second-coordinate interval to $[0,12]$ with tolerance $1/2048$ and extra endpoint checks. The first-coordinate error remains below that tolerance. The instrumented diagnostic reconstructed 193,743 retained points through block 8,192, with no discrepancy.

I separately damaged the determinant update, the score residue, the origin coordinate and the fractional cutoff guard. Each short run stopped at the corresponding assertion. Reversing the leading-coefficient prime test also failed. Strengthening the height check from 809,787 to 809,788 failed at the intended arithmetic inequality.

## Uniform geometry in the score

I reproduced the geometry, numerical inequality and graph-example transcripts. I also rederived the two intercept equations directly, using the expansion with $p=mZ+n$, $u=lZ+c$, $k=vZ+b$. The linear coefficient of $b$ in the quadratic term is $24v(-4m+3l)$. I formed separate Sylvester determinants by a subset expansion on rows, using exact polynomial rings. This avoids the submitted pre-expanded resultant.

- All 88 candidates with direction $O$ give nonintegral scores.
- For all 88 finite-slope eliminations, the degree-37 primitive resultant has no rational root. I used a fresh prime between 2,003 and 2,203 each time, checking both its surviving leading coefficient and every residue. The submitted primes were below 2,000.
- The two infinite-direction remainders have nonzero resultant in the score for every shift. The same holds for the two highest slope coefficients of each single-line polynomial. I recovered bidegree $(27,4)$ and maximum absolute coefficient row sum 78,185,794,523,793,046,869,505,398,613,608,960, below $2^{119}$.
- The rational root bound survives a zero constant coefficient by stripping powers of the slope and survives a leading degree drop by the last coprimality test. This gives $W\le2^{120}U^4$, allowing for cancellation by two in $-2B'/A'$.

The four conjugates at infinity are simple, and the two additional directions either coincide at $O$ or form the indicated opposite pair. A residual conic would force a line through $O$ by taking the cubic section in its plane. The line exclusions therefore give degree at least five. In degree five the residual line contributes once by the degree count. In degree six all components through the distinguished points are generically reduced. In both cases the complete intersection has no embedded components. The determinant of the two-by-two coefficient matrix of the line generators vanishes on the quintic and is generically nonzero on the line. Reducing the syzygy modulo one generator gives the claimed additional kernel of dimension $m-2$ and Hilbert polynomial $5m-1$.

## Analytic localization and determinant bounds

Dividing the local equations by the branch parameter leaves a new score contribution $-162Dt^2$. With radius $2^{-30}\xi U^{-1/2}$ its displacement after applying the inverse is bounded by $16\cdot162\cdot48\cdot2^{-60}$. The remaining displacement is at most $16\cdot2^{-10}$, so the actual point with deviation coordinates below 12 lies on the same analytic branch through the distinguished point. The normalized determinant perturbation divided by $\xi$ is below $32/256+96/256^2<1/2$. This places the rational point on the specified component and makes the local parameter unramified. In particular the integral projective curve has rational constant field. The hypotheses of [Stacks, Lemma 53.22.4](https://stacks.math.columbia.edu/tag/0E3D) hold with jet lengths $4\ell+q$ and degrees $6m$ or $5m$, also for the sextic or quintic with singularities elsewhere.

In the jet matrix the shifted term does not affect the affine tangent derivation, since it becomes a constant after clearing the denominator. The factor in its action on $t$ is $-81K\mathcal J$. The local replacement of global multiples of the quadric is justified at every initial power by $4(\ell-1-a)>3(m-2-a)$ and the smooth cubic at infinity. The total weight of the removed local columns is exactly $w_{m-2}$. Scaling by $64U^{1/3}$ controls the cubic coefficient, while the derivative rows charge the separate factor $U^{1/2}$. I recomputed the counts and weights by summing separately over the powers of $t$ and the two other variables.

| Degree | Matrix size | Weight | Gain | Exponent of $H$ | Exponent of $U$ | Binary cost divided by gain |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 641,002,793 | 479,415 | 40,338 | $68969/2241$ | $257081/40338$ | $9345123073/121014$ |
| 5 | 18,362,247 | 57,095 | 1,290 | $44437/645$ | $3173/172$ | $139657652/1935$ |

For the quintic's second estimate, the conjugate product of the primitive Jacobian factor clears the denominators of each series coefficient after rescaling. The analytic bound $2^{80}HW^8 U^{1/3}$ is valid at all four conjugates. The corrected fifth-direction argument makes the 39 octic sections independent. The first 32 columns give the triangular minor, and the remaining weight exponent is at most $7+8+8+8+9-10=30$. Substitution of the primitive slope bound gives the alternative $K\le 2^{32000}H^{30}U^{970}$.

## Scope of the conclusions

The two component estimates imply the stated minimum of effective bounds. For $H\le K^{1/31}$, the margins below one after assuming $U\le K^{1/34000}$ are $57836887/14762587500$ on the sextic and $32261/13175000$ using the second quintic estimate. For $H\le K^{1/140}$ and $U\le K^{1/38}$ the margin is $88/21875$. Both strict gap conclusions follow for $K>2^{25\,000\,000}$.

A later tie has $U=1$ and $K>2^{25\,000\,000}$. The remaining margin in the bound for $\log_2 K$ at $\log_2 H=809787$ is $799/747$. Increasing the integer threshold by one changes this to $-66572/2241$. Thus every relation at a later tie must have $H>2^{809787}$ and $H>K^{1/31}$.

No universal covering relation of such small height is proved. The elementary exponent $1/5$ is insufficient, and the inherited strip obstruction does not exclude ties on the exact score-zero cubic. The review certifies only internal checks of the proposed proof, with external mathematical review, formal verification and priority checks outstanding.
