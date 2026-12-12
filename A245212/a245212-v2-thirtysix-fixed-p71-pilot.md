# A245212 at \(v_2=36\): exact single fixed \(p=71\) pilot

**Theorem (exact computer-assisted enumeration).** The single ordered support \((71,79,1823)\) does not give a positive-exponent solution \(2^{36}71^b79^c1823^d\) of \(H(n)+\sigma(n)=2U(n)\). It is original zero-based row 258 of the [p71 fixed arithmetic preflight](a245212-v2-thirtysix-fixed-p71-preflight.md). The other 719 fixed \(p=71\) supports remain bounds-only; the ordinary positive mixed pair \((71,73)\) and the other first-prime bands are outside the run.

The checker accepts only the exact literal selector 71,79,1823. It rechecks primality, the strict native and nominal fixed support conditions, and all four small vertices at that triple, with \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). It has no other support enumerator. The native all-infinite gap is \(3712501021410871\); nominal last cap \(2104\), slack \(27012\). The immutable preflight row has unshifted floors \((194,174,7)\), first exclusive caps \((53,53,53)\), 46 first slots and no H-only cuts. The source reproduces the arithmetic row exactly and checks the exact owner of its only nonempty second window **before any of its three rays**.

Assign a solution tuple to the least axis below its certified cap, raising every earlier floor to its cap; repeat for the remaining pair. This gives the unique nonempty second window:

| Fixed first base/exponent | Second base and interval | Last base and minimum | Coefficient / power cap | Exact slots |
|:---|:---|:---|---:|---:|
| \(1823 : 52\) | \(79 : [203,206)\) | \(71 : \ge226\) | 2,055 / 14,378 bits | 3 |

The interval and floor use unshifted exponents. Other planned first slices have no nonempty second windows. The exact owner row and all seven gate counters are pinned in the checker.

As in the [fixed terminal logic](v2-thirtysix-fixed-high-terminal.md), at last prime \(v\) put \(w=v-1,\ Z=wS'-H'\), and \(\Theta=A D'w-vH'\) for the exact first/second prefix. Simultaneous zero coefficients cannot occur at a solution, and same-sign nonzero coefficients give unique shifted exponent \(B=\lfloor vZ/(w\Theta)\rfloor\). A solution meeting \(B\ge2\) and its owner floor must have \(v^{B-1}\mid Z\), hence \(B-1<\ell(|Z|)\). This bit bound is checked **before** forming any trial last power. Any candidate that passes the exact divisibility check is tested by both signed residuals
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta,\quad Y=v^{B-1},
\]
with the additional check \(\mathrm{scaled}=w^2\mathrm{direct}\). A discrepancy or witness fails closed.

All **three** rays fail the bit obstruction. Every other gate is zero, including both residual comparisons, and no last trial power is materialized. Largest observed coefficient length is 1,912 bits; largest actual power exponent across preflight reconstruction and pilot is 288. No other support was evaluated.

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p71_pilot.js 71,79,1823

The executable has a 44-second internal limit, 150 MiB peak process RSS guard, and strict \(<20000\) materialization guard in addition to the command's 45 seconds and 64 MiB old heap. The final pinned run took 0.127 s at 38,656 KiB peak RSS.

- Source SHA-256 with final newline: 641916d602d8af58615380015641fc922fdf09aaa6ed4c5485afaaaf04cc6752.
- Ray stream digest: 5ab7ffe65a7f31e36b73604bdd1c9d490b7e578a872484312ceef3fce076587d.
- Exact support/owner/window digest: ab0ed5a884bbea004f256c2b2809218b2e535bfb5bd73795a96adbc4474207ab.
- Canonical one-line receipt with final newline, omitting RSS/timing: 89ed1d4e8fd38048e97036a871cacfcca0b837e87d4ae90d39cc00a93d885375.

## Future remainder planning constraint, not executed

The original fixed list has 720 supports and 911,101 prospective slots. After physically excluding ordinal 258 **before** feeding any terminal or \(r\)-specific calculation, a future remainder would have 719 supports and 911,098 prospective slots. The original arithmetic review blocks are not terminal selectors: block 3 alone forecasts 301,675 slots. A future partition can greedily accumulate consecutive already-frozen records until insertion would exceed either 80 rows or 55,000 slots, then close the half-open ordinal interval, treating the skipped pilot as a hole rather than a placeholder. Authenticate the exact per-selector NDJSON, including the missing row, before any local arithmetic. No remainder selector was evaluated in this run.
