# Independent review of derivatives at tree ties

**PASS · 13 December 2026 · AI-assisted internal review**

I found no remaining blocking error in the derivative bounds, the extended census or the strip obstruction. The proof and arithmetic checker now account for the lower-endpoint margin noted below. I compared the final README, audit notes, code and proof, and rebuilt the manuscript with matching layout-extracted text.

## Scope

I used the inherited [score and localization](https://github.com/blakestone-x/math/blob/e8f681deffdbb2078a84d30c01b1d649903c762b/Tree-transmission/ties/proof.pdf), [arithmetic argument and earlier finite census](https://github.com/blakestone-x/math/blob/e8f681deffdbb2078a84d30c01b1d649903c762b/Tree-transmission/ties/arithmetic/proof.pdf) and [height paper](https://github.com/blakestone-x/math/blob/e8f681deffdbb2078a84d30c01b1d649903c762b/Tree-transmission/ties/arithmetic/effective/windows/count/height/proof.pdf), including the exclusion of degree four, the complete-intersection geometry and the residual-line result. I checked their hypotheses in the present reduction. I did not repeat the preceding algebraic geometry certificates or the entire old small-order census.

## Integral derivatives and the determinant

The exceptional range $K\le2^{1500}H^{30}$ already satisfies all the new inequalities since $H\ge1$. Otherwise admissibility implies $n\ge K+4$ and the large-tie geometry applies. The norm argument removes the leading terms except for the two square differences, and excludes a leading part of degree zero or one. The inherited rational-line bound leaves a proper integral complete intersection of degree six and genus four over $\mathbb Q$. Its rational point forces constant field $\mathbb Q$.

The signed Jacobian factor and its conjugate have product $16(48B^2-18A^2)$, a nonzero multiple of 96. Each factor has modulus below $48H$, giving $H^{-2}<\xi=|D_0|/H<48$. In the divided variables the matrix inverse has maximum row sum below $16/\xi$. With radius $2^{-28}\xi$ the analytic remainder and its derivative after applying the inverse have bounds at most $1/16$. The known point in the ball of radius 12 centers the contraction. The determinant perturbation divided by $\xi$ is below $32/256+96/256^2<1/2$. Hence the large tie is regular and the parameter $t$ is unramified there. This check is essential for the derivative rows.

The degree of the jet subscheme is $4\ell+q$, since the closed point at infinity has degree four. The equality $6m=7+4\ell+q$ meets [Stacks, Lemma 53.22.4](https://stacks.math.columbia.edu/tag/0E3D) on this integral curve. The quotient of the degree-$m$ columns by the global multiples of $g$ has dimension $6m-3$, as required. The local columns remove multiples of $f$ and then of $g$. At each original $t$-power $a$, losing the indicated block of global multipliers would impose at least $4(\ell-1-a)>3(m-2-a)$ intersections with the smooth plane cubic. Divisibility is impossible at $y$-degree at most two. This justifies using the triangular minor to remove exactly $v_{m-2}$ duplicates, with weight $w_{m-2}$. All $q$ final rows vanish on multiples of the equations since the tangent derivation preserves their ideal. The determinant lower bound uses only the original integral columns.

By the chain rule the $J,N$ minor of the two affine gradients is $243K^3D$. Therefore $\delta t=-81KD$. The monomials of $t^{-m}W$ are integral in $K,J,N$. In row $j$ the highest Taylor coefficient of $t^{-\ell}W$ has multiplier $t_0^{\ell-m}(\delta t(Q))^j j!$. All differentiated coefficients give lower rows. The factor involving $K$ therefore has the claimed exponent $(\ell-m)q$ before the derivative cost. Evaluating the scaled top rows at $(x(t)-r,y(t)-s,64t)$ restores each scaled global column. The remaining local tails have total degrees $\ell,\ell+1$, hence are divisible analytically by $t^\ell$. The estimate $|\delta t(Q)|\,2/\rho\le162\cdot2^{29}KH<2^{37}KH$ cancels the dependence on the small Jacobian. Bounding the determinant by expansion on the last rows charges the norm of each column only once.

## Constant and arithmetic audit

The final exact check and stress scripts reproduced the recorded transcripts. In a second stress test at prime 1153 with $(m,\ell,q)=(21,28,7)$ all four regular sections had ranks 112 and 119. The four singular cases and the smooth ramified example still showed why the local argument is needed.

I separately summed the monomial counts and weights one power at a time, including the four omitted global columns and the recovered local columns. As a cross-check I also used exact bit lengths of 4096th powers to upper-bound logarithms and summed the factorial costs individually.

| $(m,\ell,q)$ | $w$ | $L_*$ | $(n_g+p_*)/L_*$ | Manuscript binary cost divided by $L_*$ | Separate rounded upper cost |
|---|---:|---:|---:|---:|---:|
| $(16,21,5)$ | 227 | 15 | $178/5$ | $511954/225$ | 2268 |
| $(101,141,35)$ | 9882 | 805 | $25224/805$ | $5868823/525$ | 11143 |
| $(250,351,89)$ | 60695 | 5073 | $52329/1691$ | $410035678/15219$ | 26859 |
| $(1000,1409,357)$ | 977739 | 82467 | $25614/833$ | $8769282463/82467$ | 106011 |

For the third row the exponent margin below 31 is $92/1691$ and the binary cost margin below 27000 is $877322/15219$. Hence $K\le2^{27000}H^{31}$. The other two stated choices also pass, including the small exponent margin $3/3332$ below $123/4$. The limiting ratio at $q/m\to(36-2\sqrt{246})/13$ is $15+\sqrt{246}$. The congruence on $q$ changes it by a bounded rounding error and leaves all eventual inequalities valid.

## Census and height consequences

I directly formed the sorted vertex transmissions from the edge increments and compared the score difference with the clipped lattice sums for every admissible pair through order 256. Among 16,128 comparisons the matches were $(27,4)$ and $(86,7)$, with scores 21,246 and 2,267,292. The prior census through $2^{32768}$ leaves only $K>2^{16384}$. Since $i<\sqrt{2n/3}$, the block indices 128 through 600000 cover the entire additional range with overlap.

For the translated lattice I expanded the update of $\lfloor B_e(Q+aq)/W\rfloor$. The anchor increment is the old signed carry times $(q,p)$, with the determinant sign flipped after the update. Inverting the scaled matrix gives $v+R_q=-\delta(i/M)+\sigma(ME/W)$ and $u-R_Q=\Delta(i/M)-\Sigma(ME/W)$. These imply the loop bounds even for very small $\sigma$.

**Corrected exposition.** I flagged that the initial paper stated only $-1<ME/W$ while the code enlarged $[0,11]$ by $1/4096$. The final pages 8–9 now give the stronger one-sided error $16M(2M+1)/W<2^{-58}$ and explicitly check

$$
(2^{24}+2^{22}+64)2^{-40}+2^{-58}<1/4096 .
$$

This supplies the necessary margin. No sieve change was required. The absolute signed lattice sums fit comfortably in 128 bits, and both the carry and quotient are bounded. Truncating the three phases and their offsets costs less than the tested fractional separation. The unsigned updates retain the required low bits even for negative coefficients. Substitution of $K=2i+e$ in the score gives the coded base polynomial, with $12\Phi(b/4)=w'(3b-(w')^2+1)$ for the doubled cutoff.

With signed overflow trapping, the submitted full sieve reproduced every line of the transcript. It made 1,397,234,580 trials per parity and retained 6,603,316 and 6,599,205 candidates. No residue vanished modulo $2^{48}$. The separate direct reconstruction agreed on all 87,489 retained points in the short run.

I also ran a variant of the same lattice update over all blocks. I changed the radical precision to 1,200,192 bits, formed $B_1$ with a single floor, used 39-bit matrix fractions, 84-bit phases, and a $2^{44}$ score modulus, expanded the score by powers of $n$ and widened both coefficient loops. I used $[0,10]$ enlarged by $1/8192$ for the second coordinate since the strip implies $0<M(\theta i+\gamma_e-j)<10$ and $(2^{24}+2^{22}+64)2^{-39}+2^{-58}<1/8192$. A direct diagnostic through block 4096 reconstructed all 79,555 retained points of this variant. The full variant made 1,725,923,991 trials per parity, retained 6,001,018 and 5,997,591 points and found no zero residues.

A tie outside the census would have $K>2^{600000}$ from $n<K^2$. The two margins at the smaller-constant bound are

$$
600000-11200-(1567/50)18787=771/50,\qquad
600000-11200-(1567/50)(600000/32)=1175.
$$

The second margin increases with $\log_2 K$. Thus $H>2^{18787}$ and $H>K^{1/32}$ on every relation. These consequences use the $1567/50$ row, since the constant matters.

## The strip obstruction

In the doubled coordinates $P=J-\sqrt2K$, $U=N-\sqrt3K$, the correct factor is $4P-3U-(3\beta-h)/2=3(n-b_*(k))/2$. Boundedness and integrality of $h$ permit fixing it before applying the [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio12-7.pdf). The offsets $b/2,2b/3,3c/8,c/2$ cancel from both strip forms. Their contribution to the relation form is precisely $b\sqrt2+c\sqrt3$. Scaling by 24 clears every denominator. The nine forms have determinant $24\sqrt3$ and product $O(H^9/K)$.

On a minimal rational subspace for the last three coordinates, retaining a coordinate basis preserves independence by the invertible leading six-column block. Each deleted bounded coordinate only removes a factor of $H$ from the product estimate. Since the vector norm is $O(K^2)$, the saving $O(K^{-9\varepsilon})$ gives a negative power of that norm. Minimality forces the resulting fixed rational dependence to involve the first six coordinates. Its divided leading expression $A\lambda+B\mu$ is $O(H/K)$ and has integer norm $O(H^4/K)=o(1)$. This yields a fixed primitive direction even if one coefficient vanishes.

With $(A,B)=T(A_0,B_0)$ the second leading block has determinant $6\sqrt2 A_0+8\sqrt3 B_0\ne0$. The product is $O(H^7/K)$, again a power saving. The same restriction on the small coordinates gives a fixed dependence whose limit after division by $TK$ contradicts linear independence of $1,\sqrt2,\sqrt3$. The strip therefore forces $H>K^{1/9-\varepsilon}$ outside an ineffective finite set. The inherited rational-approximation construction gives infinitely many such strip points in each parity, and qualitative finiteness of ties leaves infinitely many strict near misses.

This obstructs a small-height cover based on the strip alone. It provides no effective bound on the last tie. The conditional bound $n\le\max(1024,2^{54000}H_0^{62})$ requires a covering height $H_0$, which the paper does not claim. The conclusions are internal checks of a proof proposal, with formal and external verification outstanding.
