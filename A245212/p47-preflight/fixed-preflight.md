# A245212 v2=36: p=47 support partition and fixed / negative-near arithmetic bounds

**Scope.** This is an exact, candidate-free support partition for n=2^36 p^b q^c r^d with smallest odd prime p=47 and exactly three distinct odd primes p<q<r. It bounds the fixed exponent windows on all negative-mixed supports. It is not a terminal exclusion. The positive-mixed families have a distinct arithmetic proof and source, and no smaller first prime is addressed.

Set A=37, t=2^37, G=36t+1, J=t−1. Let U(v^e)=(e+1)v^e, and write h_v(e)=H(v^e)/U(v^e), s_v(e)=σ(v^e)/U(v^e), L_v=v/(v−1). The normalized target is (G/t)∏h_v+(J/t)∏s_v=A. Each h_v=L_v−s_v/(v−1), so separate affine interpolation in the s_v controls all finite exponents. At \(p=47\), \(\delta=p-A=10\), \(B=A(p-1)=1702\). The exact raw mixed sign of \(Gp q-At(p-1)(q-1)\) matches minus the sign of \(D_0=10q-1702\) on the entire ordered candidate interval. No zero mixed limit occurs. The positive families are precisely the 24 primes q from 53 through 167; classification by the first doubled exact H-only cap gives 22 ordinary and two positive-near, q163 (128) and q167 (256).

## Exact raw and nominal negative partition

For the negative families the least support is (47,173,179). Clear the four positive denominators for the all-one point and for the three one-infinite points, in that order. The exact margins below A are
    449409434924506173, 6297452842232109, 241258689651406971, 244174594488268353.
All are strict. At exponent 1 the quantities \(h_v(1)=1+1/(2v)\), \(s_v(1)=(1+1/v)/2\), and \(L_v\) decrease with v. Hence the four strict comparisons extend to all greater ordered prime supports in this negative strip. The remaining two-infinite vertices are below the all-infinite H-only limit, because their sigma term vanishes and the one finite h is smaller. Thus a finite solution must have strict all-infinite value above A: if it were at most A, all eight vertices would be at most A and one strict corner would have positive weight.

The raw second bound \(Gpq^2>At(p-1)(q-1)^2\) admits consecutive ordered primes only through q=337; no higher prime can resume since \(q/(q-1)\) decreases. The positive pairs meet this second bound automatically from their positive mixed test. The raw last bound in a negative pair is
\[
 r\le\left\lfloor\frac{At(p-1)(q-1)-1}{At(p-1)(q-1)-Gp q}\right\rfloor.
\]
Separately regenerate it using the nominal second conditions \(\delta q<2(B+1)\) and \(B(2q-1)\ge\delta q^2\), and nominal last bound \(R_0=\lfloor(N_0-1)/D_0\rfloor\), \(N_0=B(q-1)\). The checker compares these exact raw/nominal inequalities throughout, including the finite denominator conditions \(tD_0-pq>0\), \((N_0+1)pq<t D_0\). It verifies both ordered support lists match. The largest bound is exactly 10,455 at q173. All other negative pairs have \(R_0<5,000\), largest 3,442 at q179. Thus a finite sieve through 10,455 suffices, and the negative near family is a separate finite support list of 1,238 primes r with 179≤r≤10,453. The remaining negative families admit 2,301 fixed triples. The second prime 337 lies within the raw preliminary second interval but contributes no ordered prime r. There is no unsieved tail.

## Fixed arithmetic with r as large as 10,453

The prior A=37 fixed axis / uniform-top / pair-top arguments are applied only after fresh exact hypotheses. The new p=47 normalization checks \((G/t)(47/46)^3<40\) and \((47/46)^3<2\), also valid after fixing one local factor. Writing \(s_v=L_v(1-v^{-B_v})/B_v\), \(B_v=e_v+1\), a correction from restoring a reciprocal to its frozen value changes the normalized H part by at most \(3\cdot40\,47^{-n}/(46n)\), where the shifted minimum is n; the full sigma part costs at most \(3\cdot2\,47^{-n}/(4n)\), because \(\prod B_v\ge4n\). This is less than the previously used \(8\,47^{-n}/n\). The same pair estimate uses two coordinates, \(\prod B_v\ge2n\), and a minimum actual retained base if larger. Consequently enlarging the last support cap beyond 4,999 does not invalidate these restoration estimates. Denominator, parity, sign, and the least top cutoff \(a_0\le80\) are checked per actual support with its **own** \(r\); none of its constants is inherited from r=4,999. The nominal/native gap is \(g=t(N_0-D_0r)+pqr>0\). Axis boundary checks skip numerically enormous \(v^m\) whenever its positive integer bracket and \(m\ge\ell(N)\) already decide them.

Each tentative tuple is owned by its first failing cutoff, with the earlier axes' floors raised. After possible exact H-only monotone retirement, apply the fresh same fixed pair cut and second ownership split. Only first slices are iterated; second windows are counted as widths, and neither a second exponent nor a putative last exponent is decoded. The largest allowed |Z| and last-power length follow from the previously proved last-power divisibility and interval endpoint envelopes, without computing a terminal Z or last power.

| Scope | Supports | First slices / H-only | Windows / prospective slots | Zero-window supports | Max per-support windows / slots |
|---|---:|---:|---:|---:|---:|
| Fixed negative pairs except q173 | 2,301 | 125,591 / 1,059 | 170,441 / 5,255,684 | 143 | 159 / 7,778 |
| Negative near q173 only | 1,238 | 77,634 / 303 | 82,411 / 3,976,103 | 201 | 168 / 8,235 |

| Scope | Max symbolic axis floor | Max materialized arithmetic exponent | Max prospective coefficient / power bits |
|---|---:|---:|---:|
| Fixed | 169,548 | 3,622 | 4,846 / 58,140 |
| q173 | 1,108,597 | 14,075 | 6,393 / 83,096 |

Actual exponents stay strictly below 20,000. No possible last exponent reaches even 6,393; large prospective bit lengths are not exponent values, and large symbolic axis floors are not power calls. The narrow suggested future fixed pilot is (47,179,3163), original fixed ordinal 405, block 6, one owner window / four prospective slots. Suggested distinct q173 pilot is (47,173,8647), original q173 ordinal 1036, block 13, one window / three prospective slots. Neither has been terminal-tested.

Replay both separately with strict internal 44s / 150 MiB RSS / actual exponent <20,000 and external 45s and 64 MiB Node old heap:
    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js fixed
    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js negative173
    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js fixed block 6
    timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js negative173 block 13

Each mode verifies the arithmetic census of both negative classes before applying its own disjoint exponent bounds. Optional block mode emits no more than 80 rows, with every block canonical checksum pinned. The 29 fixed and 16 q173 blocks are review chunks only, not terminal assignments.

## Immutable artifacts

- Fixed and q173 shared source SHA-256 f2d8ca00268ab7a005f21ec136ab97084c3b62f36e76a4cff1309433cda93a6b.
- Fixed manifest SHA-256 4421a1a0d6c66cf6fa152402940111f31c295dbd856671008cbf33dc4d424392; ordered support SHA 6d12260d6e5cbc2618a31d67bb69c150a4c095bd419208601a8257ddd6e49a88; ordered row SHA 4329fe7d3d592dd7c278a9344fb8988d1a096b515365e3cdc787e7e7f2904bdf.
- Negative-near q173 manifest SHA-256 39981e338b77c1e578349496b96e8696bf5963638316910bf085a4d8a0ed3a79; ordered support SHA ed00b4eff27980501ba5b001ea8be7a61101d8293279d892725df0f9d0c59b20; ordered row SHA 41a4c62081247ec6e1ff0b797b26f80b79f2a2cc2167274d185d9e9a450807ff.
- Suggested fixed block 6 SHA 0deebe5833b30ae5020f9f5ff015ca46c73f3b070aa9830066cf7cb329e7d9d7; suggested q173 block 13 SHA 88c28d91d4adc531c54ecb5ee12aa33d6215f719b77b1f6c07b0645e374b70db.
- Independent trial-prime Python raw census source SHA d2ad9bd43aeaead228f645d97bc49a10ab7fc9465c2583682895d7546b3b334a; indeed it reproduces both support lists' ordered SHA, exact 24 doubled thresholds and all second-prime caps without using the fixed exponent code.
- Final pinned arithmetic replays: fixed 11187 ms/peak 77376 KiB, q173 11492 ms/peak 91400 KiB.
