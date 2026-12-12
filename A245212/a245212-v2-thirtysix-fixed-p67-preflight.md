# A245212 at \(v_2=36\): arithmetic-only fixed \(p=67\) preflight

**Scope.** This is an exact ordered-support census and arithmetic resource preflight on the **1,033 fixed negative-mixed supports** with first prime \(67\) in the \(A=37\) partition. Nonfixed pairs are classified by their mixed/ordinary threshold signs only. No terminal exponent, final prime candidate, congruence or equality was evaluated; in particular none of the three nonfixed pairs receives an exponent window here.

## Raw and nominal support order, and nonfixed pairs

Use \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\) and normalized local factors \(h_v=L_v-s_v/(v-1)\), \(L_v=v/(v-1)\), as in the [A37 partition](v2-thirtysix-supports.md). The four strict small vertices are checked at the least negative ordered \((67,83,89)\); monotonicity extends them to every negative mixed ordered support in this band. Therefore a solution on that side must have strictly greater than \(A\) all-infinite H limit.

The raw second-prime test is \(G p q^2>At(p-1)(q-1)^2\); the mixed sign is the sign of \(G p q-At(p-1)(q-1)\). The native last bound follows from \(G p q r>At(p-1)(q-1)(r-1)\). Independently regenerate the same order from \(B_0=A(p-1)=2442,\ \delta=p-A=30,\ D_0=\delta q-B_0,\ N_0=B_0(q-1)\), the nominal admissibility \(q\delta<2(B_0+1)\), \(B_0(2q-1)\ge\delta q^2\), and last prime bound \(R_0=\lfloor(N_0-1)/D_0\rfloor\). The independent lists agree exactly. The last admitted second prime is \(q=157\). No negative-near pair occurs (all negative last-base caps are below 5,000).

The three exact positive-mixed pairs are as follows. The first doubled \(E_0\) where \((G/t) h_p(E_0) h_q(E_0)>A\) distinguishes ordinary (\(E_0\le64\)) and positive-near (\(E_0>64\)). This is a fixed boundary classification, not enumeration of nonfixed exponent solutions.

| \(p,q\) | Nominal \(D_0\) | First doubled \(E_0\) | Residual class |
|:---|---:|---:|:---|
| (67,71) | −312 | 16 | ordinary positive |
| (67,73) | −252 | 32 | ordinary positive |
| (67,79) | −72 | 128 | positive near |

All three are excluded from the fixed arithmetic loop.

## Exact bounds on the fixed windows

Use the axis, triple and pair bounds of the [A37 fixed high analytic proof](a245212-v2-thirtysix-fixed-high.md) with these primes and the freshly checked constants \((G/t)(67/66)^3<40,\ (67/66)^3<2\). With \(N=Gpqr\), \(W=(p-1)(q-1)(r-1)\), the native gap is \(g=N-AtW=t(N_0-D_0r)+pqr>0\). Near a one-axis lower floor only the terminal boundary bracket at \(m_v=\lfloor N/((v-1)g)\rfloor\) can require a comparison. If the bracket is positive and \(m_v\ge\ell(N)\), the boundary fails without creating the power; the symbolic floor itself may exceed 20,000. Here the largest symbolic axis floor is 36,605, but the largest actual power exponent was **3,285**. The exponent caps apply before forming powers, including multiplication by the base for a local sigma numerator.

As in the cited proof, each possible tuple belongs to the first axis below its certified exclusive cap, raising prior floors where needed. Repeat for the remaining pair. Only first slices are iterated by the checker; it counts exact widths of the nonempty second windows. Each width upper-bounds a future last-prime slot because the [last-base ceiling](v2-thirtysix-fixed-high.md) gives at most one possible last exponent per slot. The preflight bounds the last coefficient bit size and the power size by whole-window inequalities, without calculating any actual \(Z\), last exponent, or terminal prime power. A possible final exponent would obey \(v^{B-1}\mid Z\), hence \(B-1<\ell(|Z|)\).

| Exact fixed resource | Value |
|:---|---:|
| Supports | 1,033 |
| First slots / H-only cuts | 46,248 / 423 |
| Nonempty second windows / prospective slots | 59,478 / 1,522,182 |
| Zero first slices / zero slots (supports) | 28 / 136 |
| Max windows / slots per support | 158 / 4,695 |
| Max pair cap / selected second exclusive cap | 240 / 396 |
| Max symbolic floor / actual preflight exponent | 36,605 / 3,285 |
| Max prospective coefficient / trial power bits | 3,161 / 34,760 |
| Max prospective ordinary last exponent | 3,160 |

The 34,760 value is a **bit count**, not an exponent. No ordinary last exponent is forecast to reach 20,000. Large block forecasts below are only review sections, not a proposed terminal process budget: block 4 alone has 358,033 prospective slots. A future authorized exact replay would need a narrower selector plan.

The smallest nonempty future single-support scope by slot count is \((67,83,3347)\), original zero-based row **448** in block 6. It gives 50 first slices, 1 nonempty second window, 4 prospective slots, and coefficient/power bit ceilings 2,300/16,093. It is **not** terminal tested.

## Compact reproducible review blocks

The bounds-only generator asserts the exact mixed residue, all summary counts, the ordered support/row digests and each compact arithmetic block digest. Each block contains at most 80 supports and is at most 19,439 bytes.

| Block | Absolute half-open rows | Windows / slots | Max \(Z\) / power bits | Canonical bytes | Canonical block SHA-256 |
|---:|:---|---:|---:|---:|:---|
| 1 | [0,80) | 2391 / 15332 | 566 / 5650 | 18369 | 4c98917e36adb0222e63afc6b9e923f354cdab0f019a1a7cd53091908a804a05 |
| 2 | [80,160) | 5816 / 73020 | 1253 / 13772 | 18914 | b3d202eb64c26586d44396fda090648af939bae99c11622fe9185ddee5353dc1 |
| 3 | [160,240) | 10135 / 227377 | 2405 / 26444 | 19439 | 156205cda828b3947919c48c8f6f21f200aa2a1f57e0c2e8e0c8e688d03e9654 |
| 4 | [240,320) | 7767 / 358033 | 3161 / 34760 | 19365 | 46e44e86a75e1a2cfbacd9ff3260a9bb231b5161f4267e0cc1d5ee83c70f9cf9 |
| 5 | [320,400) | 4939 / 290308 | 2409 / 16856 | 19383 | 4551c4fe75cf06bd2698b49bb1d3bc7c1f0cf059db87febce291daae2b2cab5f |
| 6 | [400,480) | 977 / 33043 | 2300 / 16093 | 19058 | 7f1bdd4846c1e4e051e893b3866b0ccb8e218f73e7b97d8fb82c28bec21badab |
| 7 | [480,560) | 152 / 524 | 232 / 1672 | 18588 | 486c289af16a940594eb1882142ec877cabf3b4a1e5255652bfffd16605a131c |
| 8 | [560,640) | 4562 / 58368 | 1168 / 11670 | 18674 | be7eb6ce1ed041b06cbc0a747ddb3198859cfd19f5ceb18f2b52e41563de8afd |
| 9 | [640,720) | 4136 / 117091 | 2124 / 21230 | 18761 | 7e9c22223939942b67c7ca6de872bf5a3ecee086296cb5793318b22eaee146d0 |
| 10 | [720,800) | 5018 / 95672 | 1787 / 16074 | 18754 | 54988521bdcf8e8e9a2a3c4533874d90ed6c199108a34954a2fc2e531b2ffe3c |
| 11 | [800,880) | 3759 / 69732 | 1711 / 15156 | 18699 | f5ab55dea5d5be92f722054bdfff04dc5ca3922a482cbd305ed84a3bcda28181 |
| 12 | [880,960) | 4973 / 85453 | 1603 / 11502 | 18753 | f80ec25b5e8f12ff2c176cc3e66b9600bdb747668967ffaf742a8278dff4f106 |
| 13 | [960,1033) | 4853 / 98229 | 1638 / 13096 | 17259 | 9676e2e1fd89c714b57f25d2871360c717da61a1f0d6947adb194bc0fc06be04 |

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p67_preflight.js 67
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p67_preflight.js 67 block 6

The first mode emits the compact manifest and the second emits the exact named arithmetic rows after full validation. Block 6 emission was separately exercised and its exact byte hash matched. Each process uses 44 seconds internally, 150 MiB peak RSS and strict actual exponents \(<20000\), with the command's 45 seconds and 64 MiB old-heap guard. Observed final preflight wall/peak RSS: 3.869 s / 78,632 KiB.

- Source SHA-256 with final newline: 92b204efa1841452e08017bfa531f40cf850c280376f1c276f8d067987ce32c7.
- Ordered support digest: 1f7883a7d3053add01659794012110b62615a6f923e2430f5945e42101c100aa.
- Ordered arithmetic row digest: 79bc75bc96d2b5586c23cd1d2aa26bd271c94787ae70a5c059cdf0cc96cc9091.
- Canonical compact manifest, 4,624 bytes with final newline and no timing/RSS fields: SHA-256 eb8928fa2c352c33bb37e474ee611e3d1cf7f5b5f3435fa8b2b057fcbdd4b3b6.

No other smallest-prime or terminal scope was run.
