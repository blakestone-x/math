# A245212 at \(v_2=36\): exact single fixed \(p=61\) pilot

**Theorem (exact computer-assisted enumeration).** The ordered support \((61,101,1013)\) gives no positive-exponent solution \(2^{36}61^b101^c1013^d\) to \(H(n)+\sigma(n)=2U(n)\). This is exactly original zero-based row **416**, block 6, of the [fixed \(p=61\) preflight](a245212-v2-thirtysix-fixed-p61-preflight.md). It establishes no terminal exclusion for the other 981 fixed supports, the ordinary positive/positive-near pairs, or a different smallest prime.

The executable accepts only literal selector 61,101,1013. It rechecks primality, exact raw and nominal fixed support, the last cap and four small vertices at this triple using \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). It reconstructs the entire immutable bounds row. The native gap is \(2109413064129349\); nominal last cap 1,088 and nominal slack 15,348. The unshifted floors are \((243,146,14)\) and the first exclusive caps are \((54,54,54)\); there are 40 first slices, no H-only cuts and exactly one nonempty second window.

## Exact owner and terminal checks

Assign each tuple to the least first axis below its certified cap and raise earlier-axis floors. After choosing that first exponent, use the same least-index rule for the two remaining axes. The sole nonempty owner window is:

| Fixed first base/exponent | Second base and interval | Last base and minimum | Coefficient / last-power bit caps | Slots |
|:---|:---|:---|---:|---:|
| \(1013:53\) | \(101:[199,202)\) | \(61:\ge333\) | 1,993 / 11,952 | 3 |

The ranges use **unshifted** exponents. The code asserts the complete owner row before the first slot and pins the exact terminal receipts.

Let \(v\) be the last prime, \(w=v-1,\ Z=wS'-H'\) and \(\Theta=A D'w-vH'\) for the fixed first/second prefix \(H',S',D'\). The [earlier fixed terminal proof](v2-thirtysix-fixed-high-terminal.md) handles zero and sign obstructions and proves the unique possible shifted exponent \(B=\lfloor vZ/(w\Theta)\rfloor\). On its owner floor, \(v^{B-1}\mid Z\) implies \(B-1<\ell(|Z|)\), checked before forming a trial last power. Any candidate passing the exact divisibility test would undergo both signed residuals
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta,\quad Y=v^{B-1},
\]
with the stronger exact identity \(\mathrm{scaled}=w^2\mathrm{direct}\) asserted and both signed values retained. A witness or mismatch fails closed.

All three slots fail the bit bound before forming a last trial power. All other gate counts are zero, including both exact residual computations and survivors. The largest observed coefficient length was 1,924 bits; the maximum actual exponent anywhere in arithmetic reconstruction or pilot was 407.

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p61_pilot.js 61,101,1013

The source rejects other selectors and guards actual exponent materializations strictly below 20,000 (before local multiply-by-base as well), 44 seconds internal, and 150 MiB peak RSS. The final pinned invocation took 0.096 s total wall, 16 ms measured internally, and 38,784 KiB peak RSS.

- Source SHA-256 with final newline: c634565d5f42c559b8cc638d663d25dce0c554a13a111219c3b9266c3a87d48b.
- Exact ray digest: fb30f0056e5b4003a9a3159e514dfe48ee767c8f1a7822496132a70b2a272cdb.
- Full support/owner/window digest: e8ea90ec3ffdba5cfa8f3d07202dff7979cd6eaf92c036515515a7ca2854d9e1.
- Canonical receipt with timings/RSS omitted and final newline included: f9dc6906f0b1d0c3e19baa1c31ddf41e1400fe3bed13288f3a58788c98827e03.

A future exact remainder would have 981 fixed supports and 1,366,556 prospective slots. An extraction manifest can bind all 13 original arithmetic block hashes, greedily pack consecutive original ordinals until adding a retained row would exceed 80 supports or 55,000 slots, and pin the per-selector SHA-256 over that exact NDJSON. The original ordinal 416 must be physically omitted from the relevant packet **before** any \(r\)-specific arithmetic, not replaced with a zero row. No remainder selector was constructed or run here.
