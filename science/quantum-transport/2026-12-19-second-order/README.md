# Rigidity, the first power loss and the cost in poles

**Subsequent result.** The [clustered construction](../2026-12-19-clustered/README.md) proposes matching upper bounds for both pole constants below. The separated-window synthesis here remains a simpler independent alternative.

[One-page brief](brief.pdf) · [Leading two-probe law](../2026-12-19-two-probes/README.md) · [Resonance budgets](../2026-12-19-resonances/README.md)

**19 December 2026 · Proposed analytic result.** Write $\delta$ for the relative efficiency deficit from Carnot. At one mode per terminal, the maximum reciprocal power with two probes obeys

$$
 P_{\max}(\delta)=K_*\delta^2\left(3-8.91686369317982\ldots\sqrt\delta+o(\sqrt\delta)\right).
$$

The coefficient of the correction is independent of the temperatures after normalization. At this order both probes must approach the hot lead, and the direct window must sit between two other productive windows. The earlier [six-band construction](../2026-12-19-six-bands/README.md) established the leading factor three. The return paths now determine how fast it can be approached.

## Papers and dependencies

Proposed extensions for a four-terminal heat engine with one mode at
each lead and probe, two balanced Fermi probes and reciprocal
transmission probabilities. The three arguments build on the project's
two-probe upper bound and its tapered rational profiles. No independent
peer review or hardware verification is claimed.

1. [Rigidity and determinant lower bound](rigidity.md)
   ([PDF](rigidity.pdf)). If the target is a fraction
   $1-\varepsilon$ of the limiting $3K_*$ coefficient, the least pole
   count divided by $\log^2(1/\varepsilon)$ lies asymptotically
   between $11/(8\pi^2)$ and $3/(2\pi^2)$. The constants match when
   both gaps between productive windows vanish slower than every
   positive power of $\varepsilon$, or remain separated. A possible
   saving at merged endpoints remains open.
2. [First power loss](second-order.md) ([PDF](second-order.pdf)).
   The normalized power supremum is
   $3-\mathcal C\sqrt\delta+o(\sqrt\delta)$, with
   $8.9168636931798<\mathcal C<8.9168636931799$. The three productive
   windows must be adjacent at equality to this order. A sharp
   six-interval construction retains exact probe balances.
3. [Joint rational construction](joint-budget.md)
   ([PDF](joint-budget.pdf)). The same power expansion can be obtained
   using a determinant pole budget of
   $(3/(4\pi^2)+o(1))\log^2(1/\delta)$. Both pole count and state
   vary with the Carnot deficit in this comparison. The corresponding
   necessary constant is at least $11/(32\pi^2)$.

The earlier [outer estimates](../2026-12-19-two-probes/outer.md), [nearby-crossing argument](../2026-12-19-two-probes/analytic.md) and [tapered construction](../2026-12-19-resonances/sharp-order.md) supply the analytic inputs. A key objection is that a sequence could hide energy in a vanishing current at a remote crossing. The shell estimate in the second paper addresses this for a bounded normalized loss. Merely taking a limit of the particle balances would miss that issue.

The second argument uses only the first part of the rigidity proof.
In particular its upper bound for power requires no analyticity.
The pole arguments use rational scattering analytic and contractive in
the upper half-plane, unitary on the full real axis. Pole counts include
multiplicity. Read the two-probe papers *Uniform upper bounds outside
a compact crossing problem* and *An analytic bound for the four nearby
crossings* for the strict leading-order cases. The rational synthesis
also uses *How many resonances does an efficient switch need?* for the
scalar taper and *Causal resonance budgets for a four-terminal heat
engine* for the separated-window construction.

## Replays

Run the following from this directory with Python 3.9 or later.

```sh
python3 check.py
python3 second_check.py
python3 second_demo.py
python3 independent.py
```

The first two scripts use only standard-library arithmetic and verify
the finite inequalities. The third script needs mpmath and solves
finite-deficit current balances as a diagnostic, with reference output
in [second_demo.txt](second_demo.txt). The fourth script uses SymPy and mpmath to check the reduced Jacobian and recompute the four branch minima from signed currents. No part of the theorem relies on the
floating-point diagnostic. These expansions provide no finite
remainder guarantee at laboratory deficits.
