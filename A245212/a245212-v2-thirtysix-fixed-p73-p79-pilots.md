# A245212 at \(v_2=36\): the two exact \(p=73,79\) fixed pilots

**Theorem (exact computer-assisted enumeration).** For all positive odd-prime exponents, neither ordered support \((73,83,631)\) nor \((79,103,197)\) gives a solution of \(H(n)+\sigma(n)=2U(n)\) at \(v_2=36\). This is a two-support result. The other 707 fixed supports in the [p73/p79 arithmetic preflight](a245212-v2-thirtysix-fixed-p73-p79-preflight.md) remain bounds-only.

The source recalculates the strict raw and nominal fixed support inequalities at exactly the selected triple, using \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). It checks the four exact small vertices on that same triple. Only the two authorized selectors exist. For the p73 pilot the nominal last cap/slack is \(674/14004\), native gap \(1924695108245117\), unshifted exponent floors \((136,119,15)\), exclusive first caps \((51,51,51)\); for p79 the corresponding figures are \(204/10692\), \(1469497292125613\), \((69,52,27)\), and \((48,48,48)\). The exact frozen per-support preflight row has 36 first slices with 1 nonempty second window in the first pilot, and 21 with 2 in the second. There are no H-only cuts in either.

## Ownership, last-exponent constraints, and receipts

Assign an exponent tuple to the least original axis below its first cap, raising earlier axes' floors, then use the same least-index rule in the remaining pair. The code pins each resulting nonempty second window before running it, including its raised last floor and bit caps. The complete table of nonempty owner windows uses unshifted exponents:

| Support | Fixed first base/exponent | Second base with half-open interval | Last base and minimum | \(Z\) / last-power bit cap | Bit exits |
|:---|:---|:---|:---|---:|---:|
| 73, 83, 631 | 631 : 50 | 83 : [172,173) | 73 : ≥196 | 1726 / 12075 | 1 |
| 79, 103, 197 | 197 : 46 | 103 : [127,133) | 79 : ≥167 | 1331 / 9310 | 6 |
| 79, 103, 197 | 197 : 47 | 103 : [124,136) | 79 : ≥162 | 1360 / 9513 | 12 |

After fixing the first two exponents let \(H',S',D'\) denote the exact normalized integer prefix, and set \(w=v-1,\ Z=wS'-H',\ \Theta=A D'w-vH'\) for last base \(v\). The earlier [terminal logic](v2-thirtysix-fixed-high-terminal.md) proves simultaneous zero coefficients are impossible, and sign/zero tests plus the identity yield the only possible shifted exponent \(B=\lfloor vZ/(w\Theta)\rfloor\). A candidate with \(B\ge2\) meeting its owner floor must satisfy \(v^{B-1}\mid Z\), hence \(B-1<\ell(|Z|)\) before exponentiating. If it passes the exact divisibility check, compute both signed residuals
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta,\quad Y=v^{B-1},
\]
and require \(\mathrm{scaled}=w^2\mathrm{direct}\). A mismatch, out-of-scope selector, any breached guard or a confirmed witness fails the run. Both signed computations are implemented but none is reached in these pilots.

| Support | First slots | Second windows | Rays | Bit exits | Exact nondivisibility | Direct / scaled comparisons | Witnesses |
|:---|---:|---:|---:|---:|---:|:---|---:|
| (73,83,631) | 36 | 1 | 1 | 1 | 0 | 0 / 0 | 0 |
| (79,103,197) | 21 | 2 | 18 | 18 | 0 | 0 / 0 | 0 |
| **Total** | **57** | **3** | **19** | **19** | **0** | **0 / 0** | **0** |

All other gates report zero. The largest observed \(|Z|\) bit size was 1,617 and 1,316, respectively. Neither pilot forms a trial last power, and the largest actual power exponent anywhere in each execution was 308 and 294. Those exponents arise from the bounded arithmetic/window reconstruction, not from a surviving ray.

Suggested commands:

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p73_p79_pilots.js 73,83,631
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p73_p79_pilots.js 79,103,197

The source has a 44-second internal wall guard, 150 MiB process peak RSS and strict materialized \(<20{,}000\) power exponents. Final asserted wall / RSS was 0.123 s / 38,528 KiB and 0.084 s / 38,144 KiB. Each receipt asserts exact owner window detail and gate counts, as well as its complete ray digest and full support receipt hash. These canonical hashes exclude RSS and time measurements.

- Source SHA-256 with final newline: 5868d557bb68b64bbcc92bfb853eeefaeebf656216548dfd3fb538e6ed42bd7e.
- (73,83,631) ray stream digest bb994718b94f3cbbfff206d57b49de042867e77f85f423b022b25bed13c7da37; full owner-window support digest d3afed5b674bde685b0c87d9a1146e71552eab4e2c705a4fa77250a20e375ab2.
- (79,103,197) ray stream digest 68dc9671332e9f2abf9fe5cb9bb1cfb25eef9e4946b2b4d04c060cb2c248d834; full owner-window support digest 7b5181f6c0a91568dc8579db4354ffd98a89b2714688ab3abc0aa881c51874d9.
- Two-line canonical receipt (p73 pilot first, final newline included): SHA-256 276fc2815f1df177e5277112399cce9d3d9ae3e6c2b255304e835b0d0324caa6.

## Assessed future p79 partition, not executed

The frozen p79 preflight orders 200 supports, and the pilot occupies original zero-based row **156**. The following is a proposed subdivision of the **previously computed bounds**. Each original half-open interval would skip row 156 before any \(r\)-specific math, so scope ownership remains disjoint; it should not achieve omission by an empty row or a replacement computation. A separately authorized future terminal source would take an interval selector and the authenticated ordered support subset only, checking every immutable row and hash. The four interval hashes below are SHA-256 of the newline-terminated arithmetic row stream from the frozen preflight, with no pilot row in the matching interval. Nothing terminal was executed here for these scopes.

| Original absolute range | Supports after omission | First / H-only / windows / slots | Max per support slots / \(Z\) bits / power bits | Exact arithmetic row SHA-256 |
|:---|---:|:---|:---|:---|
| [0,80) | 80 | 2424 / 37 / 3621 / 51492 | 3922 / 1524 / 11502 | 7693a246fe486556251f9f28667cad71834086156ea277510f8fe4637169c15d |
| [80,120) | 40 | 1486 / 15 / 2145 / 38825 | 3849 / 1433 / 10836 | 27c5f44ad4715bcfcf6293af3497e2e7e66f32d1ae279ac7f416b453e85c946e |
| [120,160) | 39 | 1498 / 20 / 2258 / 37198 | 3771 / 1399 / 10184 | 9c43b1e680d8b6ab997b1a9815e05a69a2a8ed44fa5f64a47b41bb3499269e10 |
| [160,200) | 40 | 1876 / 21 / 2694 / 49032 | 3730 / 1384 / 10832 | 9cba99fac5c947de58f486ce761ac4656a0fecb9c4641248cbae7d0bde4056b8 |

The forecast for this disjoint complement is 199 supports, 7,284 first slots, 93 H-only cuts, 10,718 second windows and 176,547 prospective slots; largest prospective interval is 51,492 slots. A new terminal run requires separate authorization, exact per-selector quotas, and one process at a time. Neither other supports nor another first-prime band was revisited during this assessment.
