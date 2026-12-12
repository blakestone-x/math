# A245212 at \(v_2=36\): fixed \(p=61\) arithmetic preflight only

**Scope.** Exact support classification and finite resource bounds for **982 fixed negative-mixed supports** with smallest prime \(61\) in the \(A=37\) partition. The six nonfixed mixed pairs are classified only by arithmetic signs and a doubled cap test; none has its exponent windows enumerated here. No terminal prime recovery, trial exponent, congruence or equality is performed, and no smaller or other prime band is visited.

## Raw and nominal support census

Use \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\), and \(L_v=v/(v-1)\), \(h_v=L_v-s_v/(v-1)\). The four strict small-vertex comparisons at the least negative-mixed ordered support \((61,97,101)\) give the hypothesis that extends to all negative pairs by coordinatewise monotonicity. Thus a possible negative-mixed solution requires the all-infinite H-only limit to be strictly above \(A\).

At a proposed ordered \(p,q\), the raw form tests \(Gp q^2>At(p-1)(q-1)^2\); this has an initial interval of admitted second bases with last \(q=181\). The mixed sign is the sign of \(Gp q-At(p-1)(q-1)\); on the negative side the last raw support inequality is \(Gpqr>At(p-1)(q-1)(r-1)\). The independent nominal reconstruction uses \(B_0=A(p-1)=2220\), \(\delta=p-A=24\), \(D_0=\delta q-B_0\), \(N_0=B_0(q-1)\), the second-base conditions \(q\delta<2(B_0+1),\ B_0(2q-1)\ge\delta q^2\), and \(R_0=\lfloor(N_0-1)/D_0\rfloor\). The exact raw and nominal fixed support sequences agree, including length and order; no negative-near pair occurs.

The positive classification uses the first doubled \(E_0\) with \((G/t)h_p(E_0)h_q(E_0)>A\). Each row is a fixed cap classification only, not an exponent-window enumeration. The \(q\)-values below exhaust the positive branch in both raw and nominal computations.

| Ordered pair | \(D_0\) | First doubled \(E_0\) | Class |
|:---|---:|---:|:---|
| (61,67) | −612 | 8 | ordinary positive |
| (61,71) | −516 | 16 | ordinary positive |
| (61,73) | −468 | 16 | ordinary positive |
| (61,79) | −324 | 16 | ordinary positive |
| (61,83) | −228 | 32 | ordinary positive |
| (61,89) | −84 | 128 | positive-near |

## Arithmetic fixed resource envelope

Use the axis, triple and pair bounds of the [A37 fixed high proof](a245212-v2-thirtysix-fixed-high.md) on each fixed support with the present \(A,G,J,t\). The basic coefficients satisfy \((G/t)(61/60)^3<40\) and \((61/60)^3<2\), as asserted by integer comparison. In terms of \(N=Gpqr,\ W=(p-1)(q-1)(r-1)\), the native gap is \(g=N-AtW=t(N_0-D_0r)+pqr>0\). The exact one-axis floor uses \(m_v=\lfloor N/((v-1)g)\rfloor\) and its single boundary bracket. When this bracket is positive and \(m_v\ge\ell(N)\), the comparison fails symbolically, so the floor may exceed 20,000 without any large power formation. The maximum symbolic axis floor here is 194,570 and the actual arithmetic exponent maximum is only 1,576, including local multiplication-by-base. The exponent guard precedes that multiplication.

A possible tuple is assigned to the first axis below its certified exclusive cap; all earlier floors are raised. After the corresponding first slice is fixed, apply H-only monotonicity and the same least-index ownership for the remaining pair. The checker iterates first slices only, adding the exact second-window widths. Each prospective slot stands for at most one eventual last prime by the ceiling identity, and the bit sizes are bounded via local formulas over the column/interval without recovering that prime or any \(Z\). A possible last exponent would satisfy \(v^{B-1}\mid Z\), hence \(B-1<\ell(|Z|)\).

| Fixed arithmetic resource | Exact value |
|:---|---:|
| Supports | 982 |
| First slots / H-only cuts | 42,670 / 394 |
| Nonempty second windows / prospective slots | 59,799 / 1,366,559 |
| Zero first slices / zero slots (supports) | 23 / 73 |
| Max windows / slots per support | 159 / 4,955 |
| Max pair cap / selected second exclusive cap | 226 / 356 |
| Max symbolic axis floor / actual exponent | 194,570 / 1,576 |
| Max prospective coefficient / power bits | 2,544 / 27,973 |
| Max prospective ordinary last exponent | 2,543 |

The 27,973 bound is a **bit length**, not an exponent. None of the projected ordinary last exponents reaches 20,000. These are arithmetic resource bounds, not claims of exclusion by terminal work.

The smallest nonempty future one-support pilot by slot count is \((61,101,1013)\), original zero-based ordinal **416** (block 6). It has 40 first slices, one nonempty window, 3 prospective slots, and coefficient/power caps 1,993/11,952 bits. This was not terminal tested.

## Compact review blocks and guarded replay

The code asserts the exact mixed residue, ordered fixed support and arithmetic row digests, every block and the complete summary. Each block has at most 80 supports and 19,408 bytes. The blocks are review records, not authorized terminal selectors; block 3 forecasts 302,087 slots.

| Block | Original half-open rows | Windows / slots | Max \(Z\) / power bits | Canonical bytes | SHA-256 |
|---:|:---|---:|---:|---:|:---|
| 1 | [0,80) | 2727 / 19776 | 622 / 5970 | 18502 | 48644455aa4235b9dc8abf565857c13d71bdacb53c180303c1c6cf35e26f614d |
| 2 | [80,160) | 8035 / 146473 | 1797 / 19756 | 19201 | 516314e5e5e3bb41f4a986c2c2207c1068829f25b75efc2ca5c23a6fe234b83c |
| 3 | [160,240) | 6620 / 302087 | 2544 / 27973 | 19408 | a8bd9446ef7cab33be11bc38c6eb8a1d970acd7294c9197a5d894683b87eff1a |
| 4 | [240,320) | 1408 / 10455 | 2204 / 13218 | 18686 | 5044a1bdd8253224b839db89b0c0a885c643278a450ae4887e2339bb0cae08de |
| 5 | [320,400) | 7370 / 176522 | 1974 / 19730 | 19164 | 3113cf8dba9b95a4be9b4b6c58334abdb2f376297009ec46d301a660ebae97ae |
| 6 | [400,480) | 2323 / 43933 | 1993 / 13041 | 18733 | de81558b72720eed8fa86e8b08408c65a240f6aaad9a9d343e432a1152a92441 |
| 7 | [480,560) | 5963 / 156373 | 2109 / 21080 | 19054 | d931c05978e8afc3c6e4c1b8f3160c7565bfa12231b7fe0244c4e6597791f81e |
| 8 | [560,640) | 5104 / 107414 | 1847 / 18460 | 18829 | 50ec5fec2ae10e4702082c26710d078c16b3236aaa2873270ed23ee6ae3b3b3a |
| 9 | [640,720) | 4562 / 86192 | 1844 / 18240 | 18769 | b6e723bf7c69f43d5d57e19a727c60db87f30c6d94572742052ed203a8c4971c |
| 10 | [720,800) | 3997 / 83331 | 1814 / 15021 | 18785 | 8e1f95a47c0547427b25fbc817a9d9da696394d235b81dd7e9b215b39f080e06 |
| 11 | [800,880) | 4730 / 82267 | 1754 / 13440 | 18749 | 12a0b6b3b4c94ab39a81c0830fbc10a78770e67248e8d1d11d5353a60f4ef833 |
| 12 | [880,960) | 5200 / 105224 | 1765 / 12648 | 18909 | 72e0396a2291cbd855622afe9f5b849b6a9a935784815f58e721a5f457db2593 |
| 13 | [960,982) | 1760 / 46512 | 1654 / 11504 | 5427 | 6e35802f324a777dd7bca8cabc4223d8e5f06e94a00429989404bdea8f1d5004 |

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p61_preflight.js 61
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p61_preflight.js 61 block 6

The first prints the compact arithmetic manifest; the second emits the chosen canonical block after full validation. Block 6 was separately reproduced with its exact SHA-256. Guards are 44 seconds internally and 150 MiB process peak RSS, with the command's 45 seconds/64 MiB old heap, and strict actual exponents \(<20000\). Final observed wall/peak RSS: 3.318 s / 68,844 KiB.

- Source SHA-256 with final newline: 368dc4c455bdfcbd470f59da7cafc0e6b6e13ab22e9600dba51dacbe25b26053.
- Ordered support digest: b1afccfb292198a50b166e15751746ef98e2b1bcc9bc890d962d502f5e80913d.
- Ordered arithmetic row digest: 992e394cc3d94f3802fe9b4e78f1ae1d02db4ea1d65ad7a41d4332ebc6c2fad6.
- Canonical manifest with final newline, without timings/RSS: 4,689 bytes; SHA-256 64f97184234c2150442f70640cc20367496f7f657d94b3312c1eb8752730e73f.
