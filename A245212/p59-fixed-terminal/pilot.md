# A245212 at \(v_2=36\): exact single fixed \(p=59\) pilot

**Theorem (exact computer-assisted enumeration).** The ordered support \((59,101,2477)\) gives no positive-exponent solution \(2^{36}59^b101^c2477^d\) of \(H(n)+\sigma(n)=2U(n)\). This is original zero-based row **340**, block 5, of the [fixed p59 preflight](../a245212-v2-thirtysix-fixed-p59-preflight.md). It is the only support evaluated in this packet.

Using \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\), the exact-source rechecks primality, the native and nominal fixed conditions and four strict small vertices at this triple. It reconstructs the frozen row: native gap \(3621241560840699\), nominal last cap 2,823, nominal slack 26,348, unshifted floors \((347,201,8)\), exclusive first caps \((57,57,57)\), and 49 first slices with zero H-only cuts. There is exactly one nonempty second window.

## Exact ownership and ray result

Assign the first axis below its certified cap, raising earlier floors, then do the same for the remaining pair. The complete owner window is pinned **before** any ray:

| First base/exponent | Second base and half-open interval | Last base and minimum | Coefficient / power caps (bits) | Slots |
|:---|:---|:---|---:|---:|
| \(2477:56\) | \(101:[235,238)\) | \(59:\ge405\) | 2,348 / 14,082 | 3 |

The exponents are unshifted. With fixed prefix \(H',S',D'\) and last prime \(v\), put \(w=v-1,\ Z=wS'-H',\ \Theta=A D'w-vH'\). The [earlier fixed proof](../a245212-v2-thirtysix-fixed-high-terminal.md) handles the sign and zero conditions and recovers the only possible shifted exponent \(B=\lfloor vZ/(w\Theta)\rfloor\). Require the exact owner floor and \(B-1<\ell(|Z|)\) as necessary for \(Y=v^{B-1}\mid Z\). If exact divisibility passes, compute both signed residuals
\[
 H'H_v+S'S_v-A D'U_v,\qquad (vY-1)Z-wBY\Theta,
\]
checking that the latter is \(w^2\) times the former and recording both. A mismatch or witness halts.

All **three** rays fail the bit bound; neither a trial last power nor either signed equality residual is formed. Every other counter and survivor count is zero. The largest observed \(|Z|\) size is 2,266 bits; the largest actual exponent across all arithmetic is 449.

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p59_pilot.js 59,101,2477

The source permits exactly this selector, strict actual exponents \(<20000\), 44 seconds internally and 150 MiB peak RSS. Final observed wall/RSS was 0.084 s / 38,656 KiB (13 ms measured internally). It asserts the precise frozen owner window, row and digest.

- Source SHA-256 with final newline: f0947408b8673895abf7c4ac0022e637412b8f8fd9e175b4c792b59440c3c214.
- Ray stream digest: bf4aebc8d0d9f3844963f0877421a52d983227feeb5ec347de2d99279fe754f4.
- Complete support/window receipt digest: 4faf1b1b7060af8a2384fef412e531a4fd176e9256d79977b131b47132846c5a.
- Canonical one-line receipt with final newline, no timing/RSS: SHA-256 717fbdef064615955b2dc916b7124d96d012cb32a6512fd9fc501640d0038e26.

No other fixed, positive or near support was tested.
