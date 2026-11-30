# Batch 17: prior proofs and unfinished research

Review date: November 29, 2026 (America/Chicago).

The completed result of this continuation is the [binary affine-16 classification](../Sun-affine16/README.md). The following investigations are recorded so that later work does not count an already proved assertion as a new resolution. Locating prior source code does not mean that its separate toolchain was rebuilt in this release.

## Earlier proofs located

| Candidate | Decisive primary evidence | Treatment in this continuation |
|---|---|---|
| Euler numerator divisibility, A291897 and the cubic continuation A292911 | The DhruRules project contains a completed square proof at [f3eda614bdbbdd6724ab060a32efbcaf9fa130d8](https://github.com/DhruRules/oeis-a291897/tree/f3eda614bdbbdd6724ab060a32efbcaf9fa130d8), followed by the cubic criterion and Carlitz congruence at [37b48dcaee75d3f7beb205bfa86b1555a1ad9e77](https://github.com/DhruRules/oeis-a291897/tree/37b48dcaee75d3f7beb205bfa86b1555a1ad9e77), both dated November 27, 2026. | The earlier Batch 16 square proof remains valid, but its attribution and status were corrected. The cubic continuation is excluded from the new-results count. |
| Esthetic-number diagonal, A377000 Conjecture 3 | Theorem C3 in [VladimirReshetnikov/ProveIt, dfc7589a651afabeec88510a55a1177516dd95e3](https://github.com/VladimirReshetnikov/ProveIt/blob/dfc7589a651afabeec88510a55a1177516dd95e3/SetTheory/Cardinals/docs/reports/enumerative-combinatorics/esthetic-numbers-and-folded-paths/article.tex) proves the diagonal identity with A182555 and the corresponding generating function. The manuscript is dated September 19, 2026. | The independently derived walk and Catalan argument is not counted as a new open-problem resolution. |
| Factorial divisibility exponents, A373725 | Complete earlier Lean sources include [LeftToSolve at abd1ea730bc1dde58a046013fa4ae685152e512f](https://github.com/lefttosolve2/open-math-agents/blob/abd1ea730bc1dde58a046013fa4ae685152e512f/proofs/oeis-a373725.lean) and [thatnealpatel/proofs at d01d7eeeb883fc5441d691f79016663534f04445](https://github.com/thatnealpatel/proofs/blob/d01d7eeeb883fc5441d691f79016663534f04445/Proofs/NumberComplexity/A373725MaxPrimeAlso.lean). | Excluded from the new-results count. |
| Line-graph signatures with tree compressions | The [mxym project proof for every K₄-minor-free root graph](https://github.com/mxym/math/blob/7671b200ab98a5958ecd2fa796da728338519a0e/research/treewidth-two-line-signature/PROOF.md), merged in [PR 150](https://github.com/mxym/math/pull/150) on November 19, covers this class. Its [earlier PR 146](https://github.com/mxym/math/pull/146) also treats all cacti and simple suppressed kernels. | The two-state boundary calculation developed here is an alternative method for a covered subclass. It is not released as a new resolution. The unrestricted fourteen-cycle question remains outside that earlier theorem. |

The main-tree code search initially missed some complete proofs. Searches restricted to one language or one file suffix were particularly insufficient. The later review included all-language code, issues and pull requests, semantic variants, and inspection of the actual proof endpoints. No finite search can establish worldwide priority.

## Remaining fifth-power Franel step

For $q\ge4$, put $n=2^q-1$, $b_k=\binom nk$, and

$$
F_r(q)=\sum_{k=0}^{n} b_k^r,
\qquad
T_2(q)=\sum_{k=0}^{n} b_k(b_k^2-1)^2.
$$

The exact polynomial identity

$$
F_5(q)=2F_3(q)-F_1(q)+T_2(q)
$$

reduces the next target to proving $2^{3q}\mid T_2(q)$ for every $q\ge4$.
Indeed the [existing cubic theorem](../Franel-dyadic-cubes/README.md) gives
$v_2(F_3(q))=3q-2$, while $F_1(q)=2^{2^q-1}$ is divisible by $2^{3q}$
in this range. The missing divisibility would therefore imply
$v_2(F_5(q))=3q-1$.

Exact experiments support the missing divisibility, but it is not proved
here. Pairing adjacent coefficients gives only a weaker estimate; it does
not justify the fifth-power formula for all rows. This remains a research
checkpoint rather than a theorem of this release.
