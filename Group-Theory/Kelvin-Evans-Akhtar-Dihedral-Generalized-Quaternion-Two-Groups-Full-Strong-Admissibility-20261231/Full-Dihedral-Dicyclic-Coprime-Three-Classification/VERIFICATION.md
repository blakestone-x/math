# Verification record

Status: uniform prose proof, two nonauthor independent internal audits PASS. Not Lean-formalized, not externally reviewed. Each direct checker evaluated all three permutations separately in both multiplication laws.

| Implementation | Parameters | Groups | Inputs | Output values |
|---|---:|---:|---:|---:|
| Author graph-based construction | 340 | 680 | 2,790,720 | 8,372,160 |
| Independent discrete cycle-incidence | 340 | 680 | 2,790,720 | 8,372,160 |
| Fresh independent path and cycle-prefix | 340 | 680 | 2,790,720 | 8,372,160 |

Same parameter set in all three implementations; do not sum them as coverage of additional orders. Fresh audit examined 116,280 X+RR paths. JavaScript uses exact integer arithmetic in this tested range. Run each published checker in an ordinary Node.js runtime (or its original V8 execution environment).

## Mathematical checks

Both independent reviewers reconstructed the low-coordinate pairing, parity-resolved product lists, rotation forest with its odd-h step orbit, two X+P cycles, parity syndrome, P-stage identity tracking after X trades, and dicyclic transport. Both checked the odd-factor quotient lift against the exact Evans source (not a general direct-product assertion). The necessary Hall–Paige obstruction handles the cyclic Sylow-two negative cases.

## Prior art, source scope and overlap

Evans, JCMCC 98 (2016), 391–403, [primary scanned source](https://combinatorialpress.com/article/jcmcc/Volume%20098/vol-098-paper%2026.pdf), pp. 395–400: group presentations, Theorem 8 and Lemma 1 (odd cyclic normal subgroup lift with conjugation ±1), Theorem 10 (D8/Q8 negative), Theorem 11 (D4s,D12s,D16s,D24s), Theorem 12 (Q16s,Q24s), gcd(s,6)=1 in the stated families. The residual order 8u is not among these listed families. The pure two-group result was separately published in PR #706.

Rolling 90-day and earlier searches on exact strong-admissibility terminology, dihedral/dicyclic and order-8u formulations found no matching mixed-order theorem. Direct ProofXiv title scan (69 titles at 08:25 UTC) and fresh AIxiv, Hexagon and Lean search returned no exact family match; the 2025/26 Bastide work was cyclic, and ACG was about 2-groups. Evans's later 2018 book was inaccessible; absence of search matches is not proof of original priority. The exact current canonical overlap check at 08:37 UTC (main 2e0f57bd) found previous pure-two-group work, not this residual class; an earlier recursively checked head was 2d5e0d25c9abcfac19db2362fdfa5de902f3069a. No claim that unrelated odd direct-product rescue is covered.

Evidence scope: all orders coprime to three, not orders divisible by three. Exact checkers are corroboration of the general proof rather than evidence for a theorem inferred by finite enumeration.

Root ran all three independent/original checkers, all exit zero with identical stated coverage. PDF compiled twice and four pages visually inspected; SHA-256 `212cf5530e2d4efb429a17b6204fd571552082776a213c2ea75267ee70dee1db`.
