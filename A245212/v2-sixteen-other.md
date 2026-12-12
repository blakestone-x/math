# Dyadic exponent sixteen: exact nonresonant complement

**Theorem.** No \(65536p^b q^c r^d\) with distinct odd primes \(p<q<r\), \(p\ne17\), and positive \(b,c,d\) belongs to [OEIS A245212](https://oeis.org/A245212). The resonant first prime \(p=17\) is treated separately.

Use \(\alpha=2097153/131072,\ \beta=131071/131072,\ A=17\) and the [usual normalized notation](three-odd-prime.md). The next ordered support \((47,53,59)\) gives \(\alpha L_{47}L_{53}L_{59}=308216479257/18184404992<17\), so \(p\le43\). The single-factor lower bound \(\alpha h_p(b)<17\) excludes \(p=3,5,7\) at \(b=1\); for \(p=11\) it excludes \(b\ge2\), and for \(p=13\) it excludes \(b\ge4\). The corresponding exact values at the first excluded exponents are \(4893357/262144,\ 23068683/1310720,\ 31457295/1835008,\ 134916843/7929856,\ 319033594431/18717736960\), all greater than 17.

With \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\), the penultimate requirement \((\lambda+\nu/D_0)L_q^2>A\) gives:

| \(p\) | \(b\) | \(D_0\) | Greatest allowable odd integer \(q\) | Prime count |
|---:|---:|---:|---:|---:|
| 11 | 1 | 4 | 247 | 48 |
| 13 | 1 | 4 | 135 | 26 |
| 13 | 2 | 4 | 587 | 101 |
| 13 | 3 | 10 | 50,379 | 5,164 |

For \(p\ge19\), \(\alpha L_p<17\) and \(\alpha L_pL_q^2>17\) bounds \(q\). If \(\alpha L_pL_q<17\) the original ordered sign bounds \(r\); if \(>17\) double \(E\) until \(\alpha h_p(E)h_q(E)>17\), then fix either first exponent below \(E\). Equality at the mixed limit is impossible by parity after clearing denominators. At the five near pairs \((19,137),(19,139),(19,149),(19,151),(23,61)\), the [retained-tail sign proof](v2-sixteen-near.md) excludes \(b\ge90,\ c\ge70\), leaving 790 thin prefixes.

The [exact checker](verify_v2_sixteen_other.js), run under Node.js 18 or later with `core` and `near`, uses the [established mixed and fixed support procedures](v2-five-three-odd-prime.md). It asserts:

| Phase | Scope | Mixed exponent pairs | Terminal mixed tests | Terminal fixed tests |
|---|---|---:|---:|---:|
| `core` | 5,339 prescribed \((p,b,q)\) rows and 3,748 fully fixed prime supports (90 analytic) | 4,459,659 | 171 | 1,509 |
| `near` | 790 thin prefixes | 21,979,215 | 321 | 0 |
| Total | entire nonresonant complement | 26,438,874 | 492 | 1,509 |

The core has 42 exceptional supports, 38,216,415 fixed-support modular screens, and 196,415 late mixed pairs; the near mode has 7 more exceptional supports. No equality occurs. The raw exact phases preceding asserted replay took 23.190s and 59.794s.
