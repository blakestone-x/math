# A245212 at \(v_2=36\): arithmetic-only fixed \(p=71\) preflight

**Scope.** This is an exact support census and window/resource preflight for the 720 fixed negative-mixed supports with smallest prime \(71\) in the \(A=37\) partition. It identifies nonfixed branches only at the level of prime-pair classification. It performs no terminal divisibility, equality or nonfixed exponent enumeration. It is not an exclusion theorem for all the listed supports.

## Raw/nominal census and nonfixed residue

Write \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\) as in the [A37 support partition](v2-thirtysix-supports.md). The normalized target is \((G/t)h_p h_q h_r+(J/t)s_p s_q s_r=A\), with \(h_v=L_v-s_v/(v-1)\) and \(L_v=v/(v-1)\). For negative mixed supports with \(p=71\), the least \(q\) in that branch is \(79\), and least \(r\) is \(83\). The four strict small vertices are checked at \((71,79,83)\) and extend to every such ordered support by monotonicity. In particular a possible solution has strictly larger than \(A\) all-infinite H-only limit; the all-one-exponent vertex provides a strict corner in the separately affine box.

The independent raw generator at \(p,q\) puts \(H_0=Gpq,\ D_*=At(p-1)(q-1)\). It requires \(H_0q>D_*(q-1)\) for an admitted \(q\) (an initial interval), uses the sign of \(H_0-D_*\) for mixed classification, and on the negative mixed branch retains exactly the ordered prime last bases \(r>q\) satisfying \(H_0r>D_*(r-1)\). The exact raw integer cap here is \(\lfloor(D_*-1)/(D_*-H_0)\rfloor\).

Its separate nominal counterpart uses \(B_0=37(p-1)=2590,\ \delta=p-37=34,\ D_0=\delta q-B_0,\ N_0=B_0(q-1)\). The second-base conditions are \(q\delta<2(B_0+1)\) and \(B_0(2q-1)\ge\delta q^2\); the last prime bound is \(R_0=\lfloor(N_0-1)/D_0\rfloor\). The source checks the raw comparison at each admitted second prime and proves this prime bound by the exact last-floor comparisons. These two orderings reproduce the same 720 supports and the same final admitted second prime \(q=151\).

**Residual classification:** the only positive-mixed pair is **\((71,73)\)**, where \(D_0=-108\). At \(q=79,83\), \(D_0=96,232\) respectively, so neither is positive mixed. For \((71,73)\) the bound \((G/t)h_{71}(64)h_{73}(64)>37\) is exact by cross multiplication; the positive pair is ordinary, not positive-near. This constant boundary check does not instantiate or enumerate any nonfixed window. There are **zero** positive-near and **zero** negative-near pairs. The ordinary positive pair is outside the fixed computations below.

## Per-support arithmetic bounds and projected work

Recompute every axis floor and all selected first/second caps using the [A37 high fixed analytic proof](a245212-v2-thirtysix-fixed-high.md). With \(N=Gpqr,\ W=(p-1)(q-1)(r-1)\) the exact native gap is \(g=N-AtW=t(N_0-D_0r)+pqr>0\). For each axis the symbolic floor uses \(m_v=\lfloor N/((v-1)g)\rfloor\) and compares its unique boundary bracket without evaluating its power if \(m_v\ge\ell(N)\) and the bracket is positive. The reciprocal error bounds use the freshly verified H and sigma ceilings \((G/t)(71/70)^3<40\) and \((71/70)^3<2\). For a strengthened pair-floor constraint the exact negative-slope condition is tested at the already-proved raised floor. No earlier \(A=36\) constants enter.

The owner rule assigns a tuple to the least first axis below its selected exclusive cap, raising earlier-axis floors, and applies the same rule within the remaining pair. The arithmetic engine iterates first slots, discards first H-only monotonicity cuts, and sums the widths of the nonempty second windows. It does not iterate through second slots. The [last-base identity and bit bound](v2-thirtysix-fixed-high.md) ensures at most one possible last exponent per prospective slot and \(B-1<\ell(|Z|)\) if \(v^{B-1}\mid Z\). The coefficient and trial power size ceilings are obtained over each whole second window without forming \(Z\) or any trial last power.

| Measure | Exact forecast |
|:---|---:|
| Fixed supports | 720 |
| First slots / H-only cuts | 29,879 / 283 |
| Nonempty second windows / prospective slots | 41,563 / 911,101 |
| Zero first / zero second slot supports | 17 / 63 |
| Largest windows / slots on one support | 157 / 4,640 |
| Max symbolic axis floor | 11,734 |
| Max pair cap / selected second cap | 212 / 304 |
| Max forecast coefficient / power bit lengths | 2,506 / 27,555 |
| Max ordinary final exponent forecast | 2,505 |
| Max actual preflight exponent | 1,499 |

The power bit bound \(27{,}555\) is **not** an exponent. No support has an ordinary exponent forecast reaching 20,000. No terminal workload is attempted by this packet; the blocks below are compact arithmetic review sections, not prescriptions for terminal execution. In particular block 3 has 301,675 prospective slots and should not be treated as a single small terminal shard.

The smallest nonempty proposed future single-support scope by slot count is \((71,79,1823)\), original zero-based row 258 in block 4. Its exact forecast is 46 first slices, 1 nonempty second window, 3 prospective slots, and coefficient/power bit caps 2,055 and 14,378. It was **not** terminal tested.

## Block receipts and reproduction

| Block | Absolute half-open rows | Windows / slots | Max \(Z\) / power bits | Canonical bytes | SHA-256 |
|---:|:---|---:|---:|---:|:---|
| 1 | [0,80) | 2607 / 17955 | 631 / 6300 | 18375 | cb349ebdf0f70a880e6951d1761c0df2a42ba9cc585f484ac7394eaf0b068e4d |
| 2 | [80,160) | 7502 / 129528 | 1705 / 18744 | 19117 | e42f7ea4ae98bd4415da0a6097bb18cc45e12d7c60c7867b2fb0d57247d22943 |
| 3 | [160,240) | 7120 / 301675 | 2506 / 27555 | 19282 | ef20bfc778c1fb0977317cc27315b28d14506e21a40fe1a4285450c664d810f7 |
| 4 | [240,320) | 925 / 15968 | 2055 / 14378 | 18690 | ed0b843688646f02a3fa01b4fe637d5dec8c75f7ee9bae242cf7cdc398748227 |
| 5 | [320,400) | 6145 / 115606 | 1910 / 19090 | 18837 | 845c36e3dcccf71e1cbf3ce86e172f39fc1913234eeedc31c9071a0f6ccb30fa |
| 6 | [400,480) | 3229 / 64231 | 1836 / 12845 | 18655 | 30e40847d5c603190f0f86e9038bf825024d2dd19185191d003789cc6411b9c2 |
| 7 | [480,560) | 4198 / 90640 | 1673 / 14769 | 18677 | 2ce18262a802a42f89be51b8574b7844e54da9e469d48c11cd26efdf7a15d71a |
| 8 | [560,640) | 4916 / 84547 | 1545 / 13536 | 18765 | eaa41e254097f114ff4ce24ddbd4fec94de0b2c9d05078ce5677c702657bff65 |
| 9 | [640,720) | 4921 / 90951 | 1536 / 12280 | 18858 | 7b88eb79bbf5a91782dcf330d497c6f967cbbd2e401efdcabbdf4938c6a610cf |

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p71_preflight.js 71
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p71_preflight.js 71 block 4

The first mode emits the compact manifest. The second emits one canonical arithmetic block, with LF newline, after the same complete validation. Each row includes exact nominal support data, native gap, symbolic and actual floors, chosen caps, and exact window/slot and bit ceilings. All nine block hashes, the full ordered support/row digests, the exact residual classification and full compact manifest are asserted. The block 4 path was exercised and reproduced its pinned hash exactly. Maximum canonical block size is 19,282 bytes. All actual exponentiations are strictly below 20,000; the source adds a 44-second wall guard and 150 MiB peak RSS guard to each 45-second/64 MiB command. The observed final arithmetic-only wall was 2.140 s, peak RSS 65,728 KiB.

- Source SHA-256 with final newline: 387aacfb833c74d7ed090d06c6fa8faec50b8a0c27bc24609aab1ed1679a11a9.
- Ordered support SHA-256: c11af0902fb8603e5e6054910cf529cc9e7bc0f97dbc6b5dce2dcbf9bd84247e.
- Exact ordered arithmetic rows SHA-256: 78fb9c9e6c2c4089380e2ed4bedd3ff9751b85941e37fe4863e6c8e8a1586e20.
- Canonical compact manifest (3,439 bytes; final newline; excludes measured RSS/time): SHA-256 3bc3ae1a4f92e9f8bdb26be66ad2946218d0d85db435d672e43203e7b29bf1d4.

No \(p=67\) or other first-prime scope was involved.
