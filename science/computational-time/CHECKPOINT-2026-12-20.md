# Computational time · 20 December 2026

The first four releases were imported with their original manifests in [83c43ea](https://github.com/blakestone-x/math/commit/83c43ea69b995363e85afe9047ae31f9f0bfc8e4). Release 5 is [When computation acts as a clock](v5/README.md). The [PDF](v5/Computational-time.pdf) collects the 24 source papers and [eight conjectures](v5/CONJECTURES.md).

## Hypotheses and present evidence

| Question | Candidate result | What could change the conclusion |
|---|---|---|
| Can local experiments certify compulsory global depth? | [Any sublinear number of wire marginals](v5/syndrome.md) can agree while required batches differ from one to nearly the full path. | Testing additional live wires or assuming independent errors changes the experiment. |
| Does independent noise always destroy an operational clock? | [Three regimes](v5/quantum.md) and [a sharp first saving](v5/oneround.md) depend on the channel and task. | Additional resource limits, repeated calls or general process matrices require new proofs. |
| Can one directly optimize a finite network? | [A classical game](v5/duality.md) gives the exact error for hidden Weyl laws. [Four labs](v5/amplification.md) defeat a local scheduling criterion. | The reduction uses a classical mixture of unitary products. The classical optimization can still grow exponentially. |
| Can a sparse graph behave like a curved clock? | [Local links](v5/local.md) give a proper-time limit, [an isolation threshold](v5/critical.md) and [a variable-field refinement](v5/lapse.md). | Smooth coordinates and local cones are supplied. A vacuum response is added to select the spherical metric. |
| How much geometry survives missing data? | [Eleven landmarks](v5/gravity.md) reveal a generic linearized curvature signal. [Joint recovery](v5/erasures.md) and [curvature alone](v5/linear.md) have different erasure thresholds. | Conditioning, the local expansion and a smooth limit matter. Seven anchors can [hide a direction](v5/ambient.md). |
| Is Lorentz geometry fastest in the sense of requiring the least waiting? | [Finite ranges](v5/tails.md), [a sparse comparison](v5/bonds.md) and [a joint speed asymptotic](v5/crossover.md) support parts of the proposal. | A single rigorously reversed finite tail could still refute Stone I. [Sample size conditions](v5/finite.md) are substantial. |

## Failed shortcuts and verification

A correct three-lab schedule on each consecutive window does not compose into a correct four-lab schedule. Also, a calibrated statistic of disconnected paths need not describe transmission between prescribed endpoints. The [endpoint analysis](v5/bondlaw.md) gives a separate transition. Finite samples performed poorly on a proposed asymptotic accuracy criterion. At 1,200 sites no simulated graph out of 160 met the half-unit error target despite 60 having no severe isolation. This is retained in the [log](v5/verification.txt).

Run `sha256sum -c SHA256SUMS` and `python3 verify.py` inside v5 with the versions in [the release notes](v5/README.md). The run exercises 13 scripts. The 12-landmark check covers 175 deletion graphs for each of two observations. The four-lab minimax value has both a rational certificate and a numerical optimization check. The draft arguments received internal cross-checks. Neither those checks nor the programs establish publication priority or substitute for expert review.

## Next falsification attempts

1. Audit the [batched causal reduction](v5/quantum.md) and the [game realization](v5/duality.md) for coherent histories. Seek a policy outside the stated polytope within exactly the stated model.
2. Resolve the first unknown finite cases of [Stone I](v5/CONJECTURES.md) and test whether finite two-batch feasibility ever stabilizes at its infinite-length threshold.
3. Independently check [the constrained chain second moment](v5/speedlimit.md), [the sparse version](v5/weaklimit.md) and the transfer to simultaneous growth.
4. Seek a construction in which neighboring record spaces and their relative orientations are inferred from interactions. The current [gate reconstruction](v5/scattering.md) and [curved network](v5/local.md) address different pieces of this problem.
