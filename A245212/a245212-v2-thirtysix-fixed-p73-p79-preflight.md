# A245212 at \(v_2=36\): arithmetic preflight for fixed \(p=73,79\)

This arithmetic-only packet covers the 509 fixed negative-mixed supports with smallest prime \(73\), and the 200 with smallest prime \(79\), in the \(A=37\) partition. It independently regenerates the support census and proves the finite first-/second-window resource bounds. It does not test any divisibility or terminal prime-power equality, and it does not evaluate earlier higher-prime bands, smaller primes, or the resonance.

## Independent support census

Let \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). With \(h_v=L_v-s_v/(v-1)\), \(L_v=v/(v-1)\), the normalized target is \((G/t)h_p h_q h_r+(J/t)s_ps_qs_r=A\). The [A37 support partition](v2-thirtysix-supports.md) gives the relevant negative-mixed support criterion. This source verifies all four strict small vertices at the least negative-mixed ordered triples \((73,79,83)\) and \((79,83,89)\), and monotonicity extends them to each respective negative-mixed band. At any such finite solution the all-infinite H-only limit must strictly exceed \(A\).

The native raw generator sets \(H_0=Gpq\) and \(D_*=At(p-1)(q-1)\). The admitted ordered \(q\) form an initial interval by \(H_0q>D_*(q-1)\); the last admitted \(q\) is \(139\) or \(131\), respectively. The raw mixed sign is the sign of \(H_0-D_*\). In the negative branch the integer last candidate cap is \(\lfloor(D_*-1)/(D_*-H_0)\rfloor\), and the explicit prime support test is \(H_0r>D_*(r-1)\) for \(r>q\). In both bands the positive-mixed and negative-near residual lists are empty. Unexpected residuals fail the frozen scope rather than entering any exponent plan.

Independently regenerate the nominal supports via \(B_0=A(p-1),\ \delta=p-A,\ D_0=\delta q-B_0,\ N_0=B_0(q-1)\), \(q\delta<2(B_0+1)\), \(B_0(2q-1)\ge\delta q^2\), and the exact prime last cap \(R_0=\lfloor(N_0-1)/D_0\rfloor\). All ordered support lists agree byte-for-byte. Neither band has a raw nominal tie at an admissible prime; the final gaps for retained supports are all strict.

## Arithmetic resource envelope

Recompute every axis, triple and pair bound from the [A37 high fixed analytic proof](a245212-v2-thirtysix-fixed-high.md), using the current three primes and the present \(A,G,J,t\). In particular \(N=Gpqr,\ W=(p-1)(q-1)(r-1)\) give \(g=N-AtW=t(N_0-D_0r)+pqr>0\). The only tester near an axis floor is the boundary bracket at \(m_v=\lfloor N/((v-1)g)\rfloor\). When this bracket is positive and \(m_v\ge\ell(N)\), the boundary fails without creating a power. The constants satisfy \( (G/t)(73/72)^3<40\) and \((73/72)^3<2\), so the same uniform reciprocal error inequalities apply. The pair-axis bound is tightened only after checking the relevant negative-slope condition at the current raised floor.

The first axis below its selected exclusive cap owns the tuple; earlier axes have to meet their cap. Use the same first-failing-axis rule for the two remaining exponents, raising the corresponding earlier floors. H-only monotonic cuts are made at the exact remaining floors. The generator sums lengths of these nonempty second windows; it never iterates through second-exponent values. Each prospective slot can create at most one possible last exponent by the [last-base identity](v2-thirtysix-fixed-high.md), and an eventual survivor would satisfy \(v^{B-1}\mid Z\), hence \(B-1<\ell(|Z|)\). The bit ceilings are computed from the local formula bounds over a whole second window without forming \(Z\) or any trial last power.

| \(p\) | Supports | First slots | H-only cuts | Nonempty second windows | Prospective slots | Zero first / zero slot supports | Max per-support windows / slots | Max coefficient / last-power bits |
|---:|---:|---:|---:|---:|---:|:---|:---|:---|
| 73 | 509 | 19,553 | 243 | 28,052 | 541,704 | 16 / 39 | 155 / 4,337 | 1,998 / 19,970 |
| 79 | 200 | 7,305 | 93 | 10,720 | 176,565 | 7 / 12 | 151 / 3,922 | 1,524 / 11,502 |
| **Union** | **709** | **26,858** | **336** | **38,772** | **718,269** | **23 / 51** | **155 / 4,337** | **1,998 / 19,970** |

The greatest symbolic axis floors are 13,193/3,270 (p73/p79); per-band pair caps before harmonic minimization are at most 189/153; maximum selected second exclusive caps are 235/152. The largest actual materialized exponents in the arithmetic preflight were only 713/405. The prospective ordinary last exponent ceilings are 1,997/1,523, strictly below 20,000; there is no support with a projected ordinary exponent over the guard. The larger figure of 19,970 is a **bit length**, not an exponent. The counts are prospective and no terminal run or terminal resource model was performed.

The smallest future nonempty scope by slot count is \((73,83,631)\): 36 first slices, 1 nonempty second window, 1 prospective slot, coefficient/power caps 1,726/12,075. The p79 counterpart is \((79,103,197)\): 21 first slices, 2 windows, 18 prospective slots, coefficient/power caps 1,360/9,513. These are possible narrow pilots only, not computations performed by this source.

## Frozen generator and block receipts

The source checks every band summary and support/row hash and all canonical block hashes. Each block has at most 80 ordered support rows, is disjoint from every other block for its first prime, and has no more than 26,000 bytes; in fact the observed maxima are 19,217 and 18,744 bytes. Each row includes exact nominal input, native gap, axis floors and selected first caps, exact first-/second-window counts and maximum coefficient/power bits. Full band rows are recreated by the generator, rather than requiring one very large receipt blob.

| \(p\) / block | Absolute half-open rows | Windows / slots | Max \(Z\) / power bits | Canonical bytes | Canonical block SHA-256 |
|:---|:---|---:|---:|---:|:---|
| 73 / 1 | [0, 80) | 3112 / 26199 | 810 / 8090 | 18530 | 84d72ce3ba5d3f2cb8fb8b81008aa7805fd13d7ab10567fb17e0a6f181ec690e |
| 73 / 2 | [80, 160) | 6358 / 184716 | 1998 / 19970 | 19217 | e3a3cc6fe3810818e1a14e1feb9489436b90b18efbc82167118d2beefe54c5d9 |
| 73 / 3 | [160, 240) | 3583 / 43405 | 1115 / 10026 | 18567 | 73ead65bb678a5b7a2946c4e2939709190b4d3509fd8e0b554289bd1534e24f3 |
| 73 / 4 | [240, 320) | 4487 / 103493 | 1771 / 16350 | 18721 | 3c0bd96962cb554b8ebc82adec6deda560a089f5dd17f4eb8d5585182223956a |
| 73 / 5 | [320, 400) | 3953 / 68468 | 1642 / 12879 | 18649 | bfdc0aa270dc20c989dc7f66b519487781a391f798b0c9ebbeabd4399f31fc3d |
| 73 / 6 | [400, 480) | 4456 / 65532 | 1477 / 11808 | 18741 | d856e624976e91104965754eb13b05595e93409d44c58b86263b56a3e5483775 |
| 73 / 7 | [480, 509) | 2103 / 49891 | 1497 / 11968 | 7039 | eb44ed38fb6e1d6c25910979b1983a818f38c6269e5358a987211106d8534f5d |
| 79 / 1 | [0, 80) | 3621 / 51492 | 1524 / 11502 | 18526 | 8eff873ad3de89fd3638a69e836b7d6eac573a9bd7d345b5304ba95657b49587 |
| 79 / 2 | [80, 160) | 4405 / 76041 | 1433 / 10836 | 18744 | fe8f1605c9d0a92af684dab4cd20791cc8255b590e2da991eab75a4b47417a03 |
| 79 / 3 | [160, 200) | 2694 / 49032 | 1384 / 10832 | 9560 | d352028d8f8f6b537ae5f0255594f026457ada443d521f7c9e9d1e3c32c91a72 |

Suggested commands (replace FILE by verify_v2_thirtysix_fixed_p73_p79_preflight.js):

    timeout -k 1 45 node --max-old-space-size=64 FILE 73
    timeout -k 1 45 node --max-old-space-size=64 FILE 79
    timeout -k 1 45 node --max-old-space-size=64 FILE 73 block 7
    timeout -k 1 45 node --max-old-space-size=64 FILE 79 block 3

The no-block runs emit the compact manifest, and each block run emits only the named canonical receipt block after full arithmetic validation. The two shown block paths were independently exercised and reproduced the pinned hashes. The process uses 44 seconds internally, strict actual exponents below 20,000, and 150 MiB peak RSS; each command applies the 45-second and 64 MiB old-heap limits. Final standalone arithmetic wall / RSS observations were 1.379 s / 66,516 KiB for p73 and 0.705 s / 52,664 KiB for p79.

- Source SHA-256, final newline included: 316b57c5a4886f0518f9d1d4990ae2abdb049f4f47d3b48830c6189e7f1e9a26.
- p73 ordered decimal support digest: f3f75fd941e209c2cc336364d7323a96fb62b38cb8bef5f64483e6937a5060fd; ordered full row digest 989f6cec2e415a6673e4b642167f901aeaee42331364045e54f3f96048e8881f.
- p79 ordered decimal support digest: 9bfc61d0c8c06185cab7393c0387225554236860e9ae0497412191f016f99d9c; ordered full row digest 0f07b330571be78ab63e4cd92e6561d9c9778a25522cca4741cdcb4b0f743c48.
- Compact canonical two-line manifest (p73 first, p79 second; strips measured RSS and timings, final newline included): 4,442 bytes, SHA-256 a0e4b4ea0c4b5a9059e3e502cc3630baeacc0d710979bc813e8c40c094ef3f16.

This packet certifies bounds, not exclusions arising from terminal arithmetic. There is no terminal divisibility or equality code in either mode.
