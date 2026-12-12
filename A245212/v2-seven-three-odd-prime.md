# No solutions at dyadic exponent seven with exactly three odd primes

**Theorem.** No \(128p^bq^cr^d\), with \(p<q<r\) distinct odd primes and \(b,c,d\ge1\), belongs to [OEIS A245212](https://oeis.org/A245212). This is an exact computer-assisted finite reduction and replay.

Use \(A=8,\ \alpha=1793/256,\ \beta=255/256\), and the normalized local factors \(h_v,S_v,L_v\) of the [three-prime proof](three-odd-prime.md). The ordered vertex sign argument requires \(\alpha L_pL_qL_r>A\). Its upper bound at \(p\ge23\) is \(\alpha L_{23}L_{29}L_{31}<8\), so only \(p=3,5,7,11,13,17,19\) need consideration. When \(p=3\), \(\alpha h_3(1)>8\) rules out every exponent. When \(p=5\), the comparison at exponent 2 leaves only \(b=1\). When \(p=7\), the comparison at exponent 7 leaves \(1\le b\le6\). The uniform penultimate-prime estimate with \(\lambda=\alpha h_p(b)\), \(\nu=\beta S_p(b)\), \(D_0=\max(4,\lfloor\nu/(A-\lambda)\rfloor+1)\) requires \((\lambda+\nu/D_0)L_q^2>A\), giving:

| \(p\) | \(b\) | \(D_0\) | Greatest admissible odd integer \(q\) | Prime candidates |
|---:|---:|---:|---:|---:|
| 5 | 1 | 4 | 107 | 25 |
| 7 | 1 | 4 | 43 | 10 |
| 7 | 2 | 4 | 85 | 19 |
| 7 | 3 | 4 | 165 | 34 |
| 7 | 4 | 4 | 371 | 69 |
| 7 | 5 | 4 | 2,181 | 323 |
| 7 | 6 | 8 | 6,207 | 803 |

For \(p=11,13,17,19\), \(\alpha L_p<A\) so the sign bound \(\alpha L_p L_q^2>A\) bounds \(q\). If \(\alpha L_pL_q<A\), then \(\alpha L_pL_qL_r>A\) bounds \(r\), leaving fully fixed supports. Otherwise (the equality is impossible by full dyadic parity), doubling to the first \(E\) with \(\alpha h_p(E)h_q(E)>A\) forces at least one lower exponent below \(E\), giving two orientations to check.

It remains to apply the identical exact recovery used in the [dyadic-exponent-five proof](v2-five-three-odd-prime.md): the uniform last-two exponent bounds with the exceptional \(r\mid2U_0\) supports checked separately, the mixed-gap split and compressed late ray, the exact and frozen ceiling checks with modular screens, and the analytic fixed-support minima and exact prime rays when all bases are fixed. The mixed nonresonance requirement \(A\le2\min(u,v)\) holds throughout these branches, as \(p=3\) is already impossible. The residue screens cannot exclude a prime passing the identity; composite candidates may be retained without affecting the result because no exact equality occurs.

## Replay

The [checker](verify_v2_seven_three_odd_primes.js) asserts the actual counters:

| Stage | Count |
|---|---:|
| \((p,b,q)\) rows from the first table | 1,283 |
| Fully fixed prime supports, of which five excluded analytically | 174 |
| Exceptional fixed-support checks from \(r\mid2U_0\) | 96 |
| Fixed-support recursive nodes | 10,806 |
| Fixed-support modular pair-ray screens | 1,286,722 |
| Fixed-support exact ray recoveries / equality tests | 2,058 / 66 |
| Uniform mixed exponent pairs | 11,014,719 |
| Frozen ceilings / exact larger-base recoveries in uniform loops | 6,222,067 / 4,774,713 |
| Exact terminal tests from uniform loops | 729 |
| Additional \(\gamma<A\) late exponent pairs / exact recoveries | 24,834 / 18,214 |
| Equalities | 0 |

The full exact replay took 56.719 seconds before adding the asserted coverage counters. No unproven bounds on the other prime bases or their exponents are assumed.
