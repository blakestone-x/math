# Verification record

Both generalized classifications have two independent nonauthor internal analytic PASS reviews. The contributor to untwisted central doubling was not counted as a sole auditor. No external acceptance and no Lean formalization.

## Finite evidence

| Exact witness | Inputs | Checked permutation values |
|---|---:|---:|
| Dih(C4 × C3²) | 72 | 216 |
| Dic(C4 × C3², z=(2,0,0)) | 72 | 216 |
| Untwisted central double of Dih seed | 144 | 432 |
| Twisted central double of Dih seed | 144 | 432 |

Author exact checkers completed all four checks. The fresh independent tuple implementation directly checked the two literal seeds and the twisted double: 864 permutation values and 3,732,480 associativity comparisons. Its inverse was recovered from multiplication rather than the author's inverse expression. These results overlap the author tests and are not additional distinct group instances.

## Analytical checks

- Necessary Hall–Paige obstruction and Evans's D8/Q8 negatives. z=0 and nonzero z handled separately.
- Inversion normal lift: both product maps permute quotient cosets and kernel coordinates h±φ(h) or ±(-h+φ(h)); applies even when z is in H.
- Central involution h doubling: output-color pairs via f⁻¹ h f; paired inputs y and hy yield identical base products and opposite final bits. For a twist by χ(g)χ(g'), χ(h)=0 is essential to make both corrections identical, including the inverse bit.
- Noncyclic A2 reduction including elementary V4 boundary, quotient kernel retaining rank≥2, inverse-action projection killing z, cyclic A2 with every e, all A3/B decompositions, and unique two seed exceptions.
- Ordinary-dihedral prerequisite immutable f84d88d33b70b442c8daddde6967b85102fbec5c; ordinary dicyclic immutable 4e1dd10c8e8988c919893a52ba2cb1da4a2bf264.

## Prior and scope

Evans EJC 19(1) P34 (2012), Thm15 abelian criterion, 2018 corrigendum; Evans JCMCC 98 (2016), pp395–400, Theorems 8 and 10–12, normal-subgroup lift and negative exceptions. Hall–Paige necessary direction; ACG 2025 two-group prior. Rolling 90-day and earlier exact searches on generalized dihedral/dicyclic and central-involution strong mappings returned related but not matching classifications; current ProofXiv title page check no matching entry. Evans's 2018 book was unavailable. These limits preclude asserting absolute novelty. Canonical overlap search against current Group-Theory tree (275 entries at d3fc58fbd97636031463369b5deeeb151ae7bdeb) and current exact code queries returned predecessor ordinary group classifications and unrelated group-algebra work, no duplicate generalized inverse-action result.

Do not extrapolate to other actions, all semidirect products, general cocycles, or arbitrary finite groups.

Root compiled twice and visually inspected all five pages; SHA-256 `2de4739fa9f7485f6ad09dfa95dcc682f3d910b416554256ddede5424660f9f4`. Root actually reran all three supplied exact checkers, terminal counts agree. Two nonauthor independent reviews and prior attributions confirmed.
