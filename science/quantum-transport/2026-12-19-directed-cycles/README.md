# A direction-sensitive gain without links between probes

[Proof and explicit rational witness](cycles.md) · [Brief](brief.pdf) · [Reciprocal comparator](../2026-12-19-one-probe/independent.md)

**Proposed counterexample, 19 December 2026.** Require each probe to have zero integrated particle and energy currents. Forbid direct transmissions between different probes. With one mode at every terminal, two or more reciprocal probes yield a sharp power coefficient of twice the single-mode direct value near Carnot. Four probes and a single directional band can exceed **2.08789 times** the direct coefficient. The family with arbitrarily many finite probes exceeds 2.12729953 in supremum. Different probe counts refer to different devices.

The key operation sends particles around the cycle H → A → C → B → H. The two legs into the probes supply the moments needed to restore their balances. The leg into H now samples a different occupation. This breaks an inequality that relies on reciprocal exchanges. The [unrestricted reciprocal classification](../2026-12-19-mode-law/README.md) allows links between probes, so its larger values concern a different problem.

## Reproduce

Run in Python 3.11 or later with assertions enabled. The first two checks use exact arithmetic. The third requires mpmath 1.3.0.

~~~sh
python3 check_cycles.py
python3 strengthen.py
python3 finite_replay.py
~~~

The fixed rational example in the proof has limiting coefficient above 2.07856867 and is the one simulated at three finite gaps. The stronger bounds use a sequence of constructions. Their order of limits matters. No example is claimed to achieve a sharp ceiling. The directed band in the rational example has width one part in 1,500 of the central band, and dropping it spoils the balances. A useful test is to derive an upper bound independent of probe count and determine the smallest count allowing an improvement. This is a mathematical proposal for independent review, with no device demonstration.
