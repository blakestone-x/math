# A245212 at \(v_2=35\): ordered-vertex threshold and intermediate fixed-support preflight

This is a bounds-only certificate for the three disjoint first-prime selectors \(p=71,73,79\) in the fixed negative-mixed support class. It counts exactly 850 supports. Thirty supports are excluded analytically by their exact axis floors and top cutoff; this preflight only establishes a workload ceiling for the other 820. No candidate exponent equality or last-prime ray loop was run. Neither a \(p\le67\) fixed selector nor the already certified \(p\ge83\) fixed selectors were replayed.

## Sharp ordered-vertex threshold

Use \(A=36,\ t=2^{36},\ G=35t+1,\ J=t-1\). In the [fixed-support high-prime proof](v2-thirtyfive-fixed-high-preflight.md), the normalized function is
\[
 F=(G/t)\prod_i h_{v_i}+(J/t)\prod_i s_{v_i}.
\]
At exponent one, \(h_v=(2v+1)/(2v)\), \(s_v=(v+1)/(2v)\); at the infinite endpoint, \(h_v=v/(v-1)\) and \(s_v=0\). Every nonzero factor in the all-one and each one-infinite/two-one vertex decreases in its base. For ordered odd primes \(p<q<r\) with \(p\ge71\), compare coordinate by coordinate against the actual smallest three ordered primes \((71,73,79)\), not against three copies of 71. Both product terms have positive prefactors, so each vertex is at most its value at \((71,73,79)\).

The table gives exact \((36-F)\) numerators over the positive common denominator obtained by multiplying the selected local denominators and \(t\). Here the column for infinity specifies which base's exponent tends to infinity; other exponents are one.

| Ordered reference triple | All one | First infinite | Second infinite | Third infinite |
|---|---:|---:|---:|---:|
| \((71,73,79)\) | 35,425,646,168,735,997 | 3,398,521,720,319,397 | 4,197,179,478,944,871 | 6,349,061,173,455,117 |
| \((67,71,73)\) | 22,309,022,205,622,773 | −2,406,075,040,365,975 | −930,805,313,798,115 | −254,193,345,855,729 |

Thus 71 is the least odd prime for the **unrestricted ordered-prime monotonic comparison using its consecutive successor primes**. The predecessor 67 already fails and lower starts cannot reduce the offending vertex. This is not asserted to be the least prime after extra restrictions from the fixed-support partition: \((67,71,73)\) itself is not fixed negative-mixed. No exception within the asserted \(p\ge71\) ordered-prime range is needed.

The same analytic constants used above 83 remain valid: \((351/10)(71/70)^3<40\), \((71/70)^3<2\), and \(3(40/70+2)<8\). The [high-prime proof](v2-thirtyfive-fixed-high-preflight.md) therefore applies unchanged to the three intermediate selectors once its four strict endpoint inequalities are replaced by the preceding ordered proof. The resource estimate uses the [nominal prime support partition](nominal-prime-upper-support.md) with the same ordered integer tests and \(R<5000\).

One simplification of the exact floor calculation saves potentially large preliminary powers. Write \(C=N/D=(G/t)\prod_i v_i/(v_i-1)\), \(g=N-36D>0\), and \(m=\lfloor N/((v-1)g)\rfloor\). The previous proof reduces the exact \(B=e+1\) test to the single boundary \(B=m\) when \(m\ge2\). Its condition is
\[
  v^m\bigl(N-(v-1)gm\bigr)<N.
\]
The remainder \(N-(v-1)gm\) is odd because \(N\) is odd and \(v-1\) is even, hence is at least one. If \(m\ge\operatorname{bitlength}N\) the inequality necessarily fails, so the checker need only raise to \(v^m\) at smaller \(m\). This computes the same exact floor, not a different envelope.

## Asserted arithmetic-only workload

| \(p\) | Fixed supports | Analytic-only supports | First slots | H-only first cuts | Nonempty second windows | Ray-slot ceiling | Exclusive first cap | Exclusive second cap | \(\operatorname{bitlength}|Z|\) cap | Largest base |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 71 | 390 | 9 | 14,809 | 193 | 26,275 | 738,712 | 67 | 179 | 1,783 | 797 |
| 73 | 318 | 13 | 11,656 | 163 | 20,941 | 557,763 | 63 | 181 | 1,678 | 607 |
| 79 | 142 | 8 | 5,085 | 65 | 9,403 | 243,024 | 65 | 155 | 1,452 | 293 |
| **Total / maximum** | **850** | **30** | **31,550** | **421** | **56,619** | **1,539,499** | **67** | **181** | **1,783** | **797** |

Here a ray-slot count is only the sum of second-window widths; it is not a count of tested candidates. A later replay can use the same two disjoint partitions and final-ray guards. The necessary bound \(d<\operatorname{bitlength}|Z|\) implies last-power construction can be capped at 17,830 bits for selector 71, 16,780 for selector 73 and 13,068 for selector 79, using \(d\operatorname{bitlength}(v)\). Selector 79 has the smallest nonzero workload and is the recommended single pilot if later authorized, with the literal limits above, 45 seconds, 96 MiB Node heap and 150 MiB measured RSS. No such pilot is authorized or conducted by this preflight.

Run `timeout -k 1 20 node --max-old-space-size=96 verify_v2_thirtyfive_fixed_intermediate_preflight.js` with no argument for the full bounds-only trio or with exactly one of `71`, `73`, `79` to evaluate that selector's widths. The exact asserted replay took 1.007 seconds and 61,992 KiB peak Node RSS. Source SHA-256 including final newline: `c5addddeb2a759311038c9274bd6c5e551bb938adc35809dc1c3e8092afc0d04`.
