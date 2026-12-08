# A245212 at \(v_2=35\): all 126 fixed high-first-prime supports

There is no solution of \(H(n)+\sigma(n)=2n\tau(n)\), for \(n=2^{35}p^bq^cr^d\) with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\), in the **fixed negative-mixed support class with \(p\in\{83,89,97,101,103\}\)**. The established [nominal prime support partition](nominal-prime-upper-support.md) supplies the fixed class; the [bounds-only high-prime proof and preflight](v2-thirtyfive-fixed-high-preflight.md) defines and counts the five selectors exactly. The prior independently replayed [p=101 pilot](v2-thirtyfive-fixed-p101-pilot.md) is unchanged. The other selectors are certified by the companion replay here.

The [preflight proof](v2-thirtyfive-fixed-high-preflight.md) supplies the exact one-axis exponent floors, elementary top cutoff, harmonic bounds, frozen-pair cutoff, and last-coordinate identity. For cases surviving the H-only test at the raised floors, both the first- and second-axis partitions use the first axis below its own cap. Therefore the earlier (last remaining) axis in a later branch has its floor raised to its cap; the checker enforces that floor. If a support has no first-axis window after its analytic floors, it is excluded without entering any ray. The 67 first-exponent H-only cuts additionally omit all second exponents in those slices.

For a tested second-exponent slot, the normalized final ray gives
\[
 (vY-1)Z=(v-1)B Y T',\quad Y=v^{B-1},\quad
 Z=(v-1)S'-H',\quad T'=A D'(v-1)-vH',\quad B\ge2.
\]
As proved in the preflight, the two coefficients cannot both be zero. Once they have like signs, one must have \(v\mid Z\) and the sole candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) must meet the (possibly raised) last-axis floor. Also \(Y\mid Z\), so \(B-1<\operatorname{bitlength}|Z|\). The checker uses these exact integer tests in the indicated order. Should a candidate pass them all, the code cross-checks the ray equality against the original integer equation and fails if a witness is found. **No ray reached that equality step.**

| Smallest prime | Supports | Analytic-only supports | First slots | H-only first-slot cuts | Second windows | Ray slots |
|---:|---:|---:|---:|---:|---:|---:|
| 83 | 76 | 6 | 3,022 | 36 | 5,627 | 157,017 |
| 89 | 33 | 3 | 1,199 | 21 | 2,226 | 60,564 |
| 97 | 11 | 1 | 519 | 9 | 976 | 25,596 |
| 101 (separate pilot) | 5 | 1 | 263 | 1 | 511 | 19,100 |
| 103 | 1 | 1 | 0 | 0 | 0 | 0 |
| **Union** | **126** | **12** | **5,003** | **67** | **9,340** | **262,277** |

| Smallest prime | Opposite signs | \(v\nmid Z\) | Below last floor | Exponent bit bound | \(Y\nmid Z\) | Terminal equalities | Max \(\operatorname{bitlength}|Z|\) observed | Max power bits observed |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 83 | 79,935 | 76,316 | 9 | 77 | 680 | 0 | 1,227 | 6,369 |
| 89 | 33,913 | 26,409 | 1 | 26 | 215 | 0 | 1,150 | 4,981 |
| 97 | 13,817 | 11,654 | 1 | 8 | 116 | 0 | 1,085 | 4,330 |
| 101 (separate pilot) | 11,014 | 8,022 | 0 | 8 | 56 | 0 | 1,068 | 4,768 |
| 103 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| **Union** | **138,679** | **122,401** | **11** | **119** | **1,067** | **0** | **1,227** | **6,369** |

All one-zero counts were zero. The twelve supports with no first slots were
\[
\begin{gathered}
 (83,89,211),(83,97,173),(83,101,163),(83,103,157),(83,107,149),(83,113,139),\\
 (89,97,151),(89,103,139),(89,109,131),(97,101,127),(101,107,113),(103,107,109).
\end{gathered}
\]

## Replay and bounds

Run only one new selector per process, sequentially if running all four:
```sh
set -e
for p in 83 89 97 103; do
  timeout -k 1 45 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_high_remainder.js "$p"
done
```
The \(p=101\) command and code remain in their pilot proof. The remainder script accepts only these four indicated selectors. The selected plan, including all support counts, is computed and validated before any terminal loop; a per-support digest, exact totals and exclusive rejection accounting are asserted. It hard-checks 150 MiB peak Node RSS, the plan's per-selector and per-support work caps, and \(\operatorname{bitlength}|Z|\) on each visited ray with a selector cap no larger than 1,306 bits. The last prime power is guarded before construction by \(d\,\operatorname{bitlength}(v)\), with at most 10,448 bits. All actual computations use exact BigInts; Number-valued widths and resource counters are within the safe integer range.

Measured sequential wall times / peak Node RSS in KiB: \(83\): 0.427 s / 57,976; \(89\): 0.229 s / 56,960; \(97\): 0.141 s / 51,512; \(103\): 0.072 s / 35,328. The final source only adds assertions of the already emitted deterministic digest and counters to the successful run and was syntax-checked. Canonical source SHA-256 including final newline: `e447345838e3eff4f0b2752c71241a70924bb50c8a7462e149b6a9e8733a5820`.

This is the union of exactly 126 fixed high-band supports. It makes **no claim about the 30,874 fixed lower-first-prime supports**, and it does not claim the full \(v_2=35\) case.
