# A245212 at v2=36: smallest odd prime 53, exact fixed-support arithmetic

Put A=37, t=2^37, G=36t+1, J=t−1, and h_v(e)=H(v^e)/U(v^e), s_v(e)=σ(v^e)/U(v^e), L_v=v/(v−1). The normalized function is (G/t)∏h+(J/t)∏s. Here U(n)=nτ(n) and H(v^e)=Σ(i+1)v^i. This is a complete partition of smallest-prime 53 and a **candidate-free** arithmetic reduction on its fixed supports, not the exclusion of this band. The fourteen ordinary positive pairs receive separate arithmetic preflight. There are no negative-near or positive-near pairs.

## Exact partition and the support monotonicity check

For p=53 the mixed affine parameters are δ=p−37=16 and B=37(p−1)=1924. The exact mixed H-only sign of Gpq−At(p−1)(q−1) equals minus the sign of D₀=16q−1924 on the ordered interval. This is checked exactly along with the fresh nonresonant hypotheses p(B+1)<δt and qδ<2(B+1) in the admissible strip. The positive pairs are q=59,61,67,71,73,79,83,89,97,101,103,107,109,113. The first negative pair has q=127. There are no zero mixed gaps.

At (p,q,r)=(53,127,131), the normalized numerator margins below A for the all-one and one-infinite vertices, in order all-one then infinite at p,q,r, are exactly
    241135544348732653, 10765868099814259, 111657055064520557, 113851680273561025.
All margins are computed using the positive separate common denominator at that vertex. The local quantities h_v(1)=1+1/(2v), s_v(1)=(1+1/v)/2 and L_v decrease with v, and s_v(∞)=0. Therefore the four strict comparisons extend throughout this ordered negative-mixed subband. If the all-infinite H limit were at most A, the remaining three vertices (two infinite) would also be at most A. Separate affine interpolation in the s_v gives a strict value below A for finite exponents, since the all-one vertex has positive weight. Thus an actual negative-mixed support must satisfy the strict all-infinite bound.

Consequently the exact raw second condition is Gpq²>At(p−1)(q−1)². Its ordered admissible primes end at q=239; monotonicity of L_q proves nothing can resume after this failure. In a negative mixed pair the exact raw last limit is floor((Norm−1)/(Norm−Gpq)), with Norm=At(p−1)(q−1). The integer-test implementation independently verifies the proposed nominal alternatives and the strict finite last cap R₀=floor([B(q−1)−1]/D₀). The last cap is at most 2,244, so the exact prime sieve through 4,999 is sufficient and the negative-near list is empty. Independent raw and nominal enumerators agree on all 1,260 fixed triples in order. A mixed positive pair is ordinary if the first doubled E₀ with (G/t)h_p(E₀)h_q(E₀)>37 is at most 64; every one of the fourteen is ordinary, including q113 at the endpoint E₀=64.

## Fixed proof hypotheses and resource bounds

Apply the established A=37 fixed top, axis and pair arguments used in the pinned p59 certificate, with the actual support-specific integers in this band. The coefficient bounds are checked freshly: (G/t)(53/52)^3<40 and (53/52)^3<2. With h_v=L_v(1−(1−v^{-B_v})/((v−1)B_v)) and s_v=L_v(1−v^{-B_v})/B_v (B_v=e_v+1), the restoration error is bounded by 8·53^{−n}/n or the corresponding least retained prime in the pair argument. For example, in a full H term the loss is at most 3·40/(53−1) times 53^{−n}/n; in the sigma term use product B_i≥4n, three factors and coefficient less than 2. The analogous pair estimates are smaller. The exact unshifted axis floors utilize the strict lower vertex, and the boundary product with symbolic m≥bit_length(N) is rejected without constructing v^m whenever its bracket is a positive integer. Per-support top constants and pair top constants are fully recomputed with the oddness and pole checks from that proof. The checker performs no candidate recovery or divisibility at either lower or terminal rays.

Each valid tuple must fail one exclusive first-axis cutoff. The first-failing disjoint rule assigns it a unique owner and raises earlier floors. H-only monotone retirement cuts some owner slices. The same first-failing rule on the remaining pair yields disjoint second windows. Their widths—and not enumerations of second or last labels—are counted. The established fixed last-base identity leaves at most one last shifted exponent per second slot; its bit length is bounded prospectively via |Z| and v^{B−1}|Z. No such Z or possible last power is materialized here.

| Arithmetic quantity | Exact count / ceiling |
|---|---:|
| Fixed prime supports | 1,260 |
| First slices / H-only retirements | 59,589 / 529 |
| Second windows / prospective slots | 83,388 / 2,106,150 |
| Zero first slices / zero prospective slots (supports) | 37 / 83 |
| Max windows / slots per support | 154 / 6,180 |
| Max pair / selected second caps | 246 / 486 |
| Max coefficient / prospective last power bits | 3,360 / 36,949 |
| Max symbolic axis floor / actual arithmetic exponent | 282,013 / 2,282 |

The possible last unshifted exponent does not reach 20,000, since it is below the bit length of nonzero Z, at most 3,360. The symbolic axis floor is not an actual exponentiation; the checker guards multiplication-by-base as well as powers. Initial suggested independent fixed pilot is (53,131,1361), zero-based ordinal 488 in exact block 7, 1 owner window / 4 prospective slots, bit limits 2,456 and 14,730, 42 first slices and no H-only retirements. This paper's arithmetic preflight does not contain that pilot's terminal search.

## Frozen replay

    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js 53
    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js 53 block 7

The first command asserts all 16 review blocks, ordered supports, prospective bounds and hashes. The optional fixed block selector first replays that entire arithmetic assertion and then emits one at most 80-support block. The 16 review blocks are proofs of forecast, not terminal runner allocations. The final pinned arithmetic invocation measured 4.306 seconds and peak 77,268 KiB and strictly enforces 44s internal time, 150 MiB RSS and actual exponents <20,000.

- Source SHA-256 d520badfe30150697f96bf9988529e59fdf9c5fb95d0ee8ca56041566fc23867.
- Compact manifest SHA-256 2b8c4b2d4dc5c1677c05ae09031f973615e0fcfb4995edabf62f0ece2ca13e93.
- Ordered support digest a378970bc1e7433b5f4944c62234653d52f80cf58d75677cbd2c9ea1c02756f4.
- Ordered row digest 2d7864931b030a37afca2b66bbdfb58d604d6376bcc231d03eb80797dd719f41.
- Block 7 SHA-256 dbd01fd85ed8b292ba558b05fec485392e65bb58c128afabdc629757af19c832.
