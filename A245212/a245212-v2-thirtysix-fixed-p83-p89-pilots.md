# A245212 at \(v_2=36\): the two exact \(p=83,89\) fixed pilots

**Theorem (exact computer-assisted enumeration).** At \(v_2=36\), neither ordered prime support \((83,89,241)\) nor \((89,101,157)\) gives a positive-exponent solution to \(H(n)+\sigma(n)=2U(n)\). This covers exactly two supports. The other 161 fixed supports of the [\(A=37\) p83/p89 preflight](a245212-v2-thirtysix-fixed-p83-p89-preflight.md) remain bounds-only.

The exact source accepts one explicit comma-separated triple. It recalculates the raw prime-support tests \(Gp q<At(p-1)(q-1)\), \(Gp q^2>At(p-1)(q-1)^2\), and \(Gpqr>At(p-1)(q-1)(r-1)\) at that triple only, along with the nominal last floor and the four small strict vertices. Here \(A=37,t=2^{37},G=36t+1,J=t-1\). It does not build a support list for either complete first-prime band.

For the p83 pilot the nominal last cap/slack are \(251/11532\), native all-infinite gap \(1584946013219371\), exponent floors \((67,63,23)\), exclusive first caps \((47,47,47)\), and 24 first slots. For the p89 pilot these values are \(163/12228\), \(1680603524466889\), \((47,41,26)\), \((46,46,46)\), and 25. Their exact preflight rows were carried through, with zero H-only cuts in both. All prospective second windows and last coefficient/power caps are checked against frozen per-support and individual window quotas before a ray can run.

## Canonical owner windows and exact gates

An exponent tuple is assigned to the first axis below its certified cap, requiring all earlier axes to meet their caps; the same least-index rule applies for the remaining pair. The row data below show the complete nonempty second windows and exact last-axis floor after applying this assignment. Intervals and floors use **unshifted** exponents. Any other first slice from the first-slot plan has no second window. The source checks the whole row of each individual owner window before entering it, then checks its individual gate totals.

| Authorized support | Fixed first base and exponent | Second base and interval | Last base and floor | \(Z\) / power bit ceiling | Bit obstruction / exact nondivisibility |
|:---|:---|:---|:---|:---|---:|
| 83, 89, 241 | 241 : 44 | 89 : [130, 131) | 83 : ≥139 | 1314 / 9191 | 1 / 0 |
| 83, 89, 241 | 241 : 45 | 89 : [127, 133) | 83 : ≥136 | 1336 / 9345 | 6 / 0 |
| 83, 89, 241 | 241 : 46 | 83 : [133, 136) | 89 : ≥124 | 1365 / 9548 | 3 / 0 |
| 83, 89, 241 | 241 : 46 | 89 : [124, 136) | 83 : ≥136 | 1365 / 9548 | 12 / 0 |
| 89, 101, 157 | 157 : 41 | 101 : [113, 114) | 89 : ≥129 | 1146 / 8015 | 1 / 0 |
| 89, 101, 157 | 157 : 42 | 101 : [109, 116) | 89 : ≥124 | 1167 / 8162 | 7 / 0 |
| 89, 101, 157 | 157 : 43 | 101 : [105, 118) | 89 : ≥119 | 1189 / 8316 | 12 / 1 |
| 89, 101, 157 | 157 : 44 | 89 : [115, 121) | 101 : ≥101 | 1217 / 8512 | 6 / 0 |
| 89, 101, 157 | 157 : 44 | 101 : [101, 121) | 89 : ≥121 | 1217 / 8512 | 12 / 8 |
| 89, 101, 157 | 157 : 45 | 89 : [112, 123) | 101 : ≥98 | 1238 / 8659 | 10 / 1 |
| 89, 101, 157 | 157 : 45 | 101 : [98, 123) | 89 : ≥123 | 1238 / 8659 | 11 / 14 |

Given fixed first/second prime powers, write the residual target \(H'H_v+S'S_v=A D'U_v\), where \(v\) is the last prime. Set \(w=v-1,\ Z=wS'-H'\), and \(\Theta=A D'w-vH'\). The [previous exact terminal proof](v2-thirtysix-fixed-high-terminal.md) proves the coefficients cannot both vanish at a solution. The other sign and zero cases fail immediately. A possible final shifted exponent \(B\) is then the unique floor of \(vZ/(w\Theta)\), since the exact ratio correction is \(B/(v^B-1)\in(0,1)\). The guards enforce \(B\ge2\), the owner floor, and \(v^{B-1}\mid Z\); the latter is impossible when \(B-1\ge\operatorname{bitlength}|Z|\). If the exact divisibility passes, both the signed original residual \(H'H_v+S'S_v-A D'U_v\) and the signed scaled residual \((vY-1)Z-wBY\Theta\), \(Y=v^{B-1}\), are evaluated. The code also verifies that the scaled residual equals \(w^2\) times the original residual. A discrepancy, a window/guard mismatch, or a verified witness stops the run. No equality candidate reaches either residual computation here.

| Support | First slots | Second windows | Rays | Bit obstruction | Exact nondivisibility | Original / scaled comparisons | Witnesses |
|:---|---:|---:|---:|---:|---:|:---|---:|
| \(83,89,241\) | 24 | 4 | 22 | 22 | 0 | 0 / 0 | 0 |
| \(89,101,157\) | 25 | 7 | 83 | 59 | 24 | 0 / 0 | 0 |
| **Total** | **49** | **11** | **105** | **81** | **24** | **0 / 0** | **0** |

All other gate counts are zero. The greatest observed \(\ell(|Z|)\) is 1,294 and 1,196 in the two pilots, respectively. The first pilot never materializes a last power. In the second, the largest such exponent is 1,115, and the greatest tested power has 7,424 bits. Across each complete pilot process, the maxima for any actual exponent, including operations before the terminal stage, are 276 and 1,115. Both are strictly below the 20,000 cap.

## Frozen replay and hashes

Run as two separate processes:
    
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p83_p89_pilots.js 83,89,241
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p83_p89_pilots.js 89,101,157

The source rejects every other input, uses 44 seconds internally and a process RSS ceiling of 150 MiB, and checks exponent materializations strictly below 20,000. Final wall time / peak RSS was 0.090 s / 38,528 KiB and 0.091 s / 38,272 KiB, respectively. Individual window locks and aggregate receipts are asserted deterministically, excluding timings and process RSS.

- Source SHA-256 with final newline: 157b8d0b033d39aa83884f1a952c17cb0b4c9e675b77dbaa3fadb733fd7e415d.
- \((83,89,241)\) terminal ray stream digest: 2259b0b19c93e06b996ca9defa81033d400be64d9eb8303e1837bf0722e9138a; owner-window and exact support receipt digest: f9f7d8caf762fa0c02f210efbdd219394d1d954942ce0898a05309b7e007537a.
- \((89,101,157)\) terminal ray stream digest: 83b739e374ebb3151236c9dd0c3eecedf2a98f8c33ddc15764bc047ab744f89c; owner-window and exact support receipt digest: 7910131da4063a2449d670f88a4419470a183f4e5f75b72d54eda19691cdc14d.
- Two-line canonical receipt SHA-256, p83 pilot first, final newline included, timing/RSS omitted: 3c85885141fe26901319031d3b2c3b808c2bbca4e179b1d9c70640fcaeb57869.

This run did not execute terminal or extra arithmetic modes for other fixed supports, positive or negative-near pairs, or the resonant first prime.
