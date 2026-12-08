# A245212 at \(v_2=36\): exact single fixed \(p=67\) pilot

**Theorem (exact computer-assisted enumeration).** The ordered support \((67,83,3347)\) gives no positive-exponent solution \(2^{36}67^b83^c3347^d\) to \(H(n)+\sigma(n)=2U(n)\). This is exactly original zero-based row **448**, block 6 of the [p67 fixed arithmetic preflight](a245212-v2-thirtysix-fixed-p67-preflight.md). It establishes no exclusion for any of the 1,032 other fixed \(p=67\) supports or for the ordinary positive pairs and positive-near pair.

The executable accepts only the literal selector 67,83,3347. It rechecks exact primality, the native and nominal fixed support inequalities, exact last-floor cap and the four strict small vertices at that triple with \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). It then matches the entire frozen bounds row. In particular the native gap is \(5440933308662203\), nominal last cap 4,171 and nominal slack 39,588. The unshifted floors are \((256,206,5)\), first exclusive caps \((55,55,55)\), and the arithmetic plan has 50 first slices, zero H-only cuts and precisely one nonempty second window. No other \(r\)-specific support calculation is made.

## Exact orbit ownership and terminal checks

Use the least axis below its certified cap and raise the earlier axes' floors. After choosing that first exponent, use the least of the remaining two axes below its pair cap, raising the remaining earlier floor as needed. This gives the only nonempty second-axis window:

| Fixed first base/exponent | Second base and interval | Last base and minimum | Bit ceilings for coefficient / last power | Prospective slots |
|:---|:---|:---|---:|---:|
| \(3347:54\) | \(83:[227,231)\) | \(67:\ge282\) | 2,300 / 16,093 | 4 |

The interval and floor refer to **unshifted** exponents. The source checks this exact owner, its range and bit caps before its first terminal slot, and pins the window gate counts and terminal receipt.

For the fixed first/second prefix \(H',S',D'\) and last prime \(v\), put \(w=v-1,\ Z=wS'-H'\), \(\Theta=A D'w-vH'\). The [fixed high terminal proof](v2-thirtysix-fixed-high-terminal.md) excludes simultaneous zero coefficients at a solution, and gives the unique possible shifted exponent \(B=\lfloor vZ/(w\Theta)\rfloor\) for nonzero same-sign coefficients. After checking \(B\ge2\) and the owner floor, test \(B-1<\ell(|Z|)\) as necessary for \(v^{B-1}\mid Z\). If exact divisibility passes, compute both signed residuals
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta,\quad Y=v^{B-1},
\]
and require \(\mathrm{scaled}=w^2\mathrm{direct}\). Any discrepancy, witness or scope error stops the executable.

All four slots fail the bit bound before a trial last power. All other counters, both signed residual comparisons and survivors are zero. Maximum measured coefficient length is 2,155 bits and largest actual exponent anywhere in the run, including arithmetic reconstruction, is 324.

## Reproduce and verify

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p67_pilot.js 67,83,3347

The source enforces an internal 44-second wall guard, 150 MiB peak process RSS guard and strict \(<20000\) materialization guard before powers and local multiply-by-base operations. Observed final wall / peak RSS was 0.125 s / 38,528 KiB. No alternative support selector exists.

- Source SHA-256 with final newline: e8fb35a99f76afb6ccad18a89076ff18b05a8fb551b6d53858ebd4a9bbd2e8f5.
- Exact ray stream digest: f36da74312967f7e5f4a0a0a04617ad1e3a3c7979ad3426da6e5f3983cfbb2e4.
- Full support and window receipt digest: 58c2e3ee8c67f8ae7ceb2ab66e30ca14b96c07b051c5b55afa370e6bd2bf2168.
- One-line canonical receipt (timings/RSS omitted, final newline included): SHA-256 8df251f780f842f8014b25a7d1153a54f0d7d441263e7fc5c5f0eeb890f17ecc.

A future remainder plan must omit original ordinal 448 **before** any \(r\)-specific calculation and must not insert a synthetic row. The unreplayed fixed remainder has 1,032 supports and 1,522,178 prospective slots. The previous arithmetic review blocks are not safe terminal selectors as-is; block 4 alone forecasts 358,033 slots. A later partition can greedily pack authenticated previously frozen bounds into consecutive half-open ordinal intervals with at most 80 retained supports and 55,000 slots per selector, skipping the exact omitted support in the corresponding interval. No remainder selector was generated or evaluated in this run.
