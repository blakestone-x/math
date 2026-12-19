# When does a floating reservoir help?

**19 December 2026 · Proposed analytic classification at every engine efficiency**

With equal numbers of modes in the two leads, one floating Fermi reservoir changes **none** of the possible pairs of integrated particle and energy currents. This holds even with directional unitary scattering. Every such pair can be implemented by direct swaps on at most two energy intervals. With unequal lead counts, one probe mode suffices to improve maximum power strictly at every positive bias and every efficiency floor strictly between zero and Carnot.

[Brief](brief.pdf) · [Engine proof](one-probe.md) · [All current pairs](directional_one.md) · [Two-interval realization](projection.md) · [Passive heat leaks](leaks.md)

## What one spare mode changes

Let $h,c$ count the external channels, $m_0=\min(h,c)$ and $n$ count probe modes. Near Carnot the sharp coefficient in units of the direct one-mode coefficient $K_*$ is $m_0+\min(n,|h-c|)$. The direct device alone has coefficient $m_0$. Power vanishes as the square of the relative efficiency deficit. The upper bound allows any doubly stochastic mode matrix. Reciprocal swaps attain the limiting coefficient. The engine upper bound survives passive particle-free heat exchange. Attainment allows zero heat leaks.

## Two independent probes can help even with equal leads

With at least two reciprocal probes without interprobe links, there is a strict improvement at every positive bias and every such efficiency target if the probe states can be chosen. With one mode at each terminal the second independent probe doubles the near-Carnot coefficient. Allowing the two probes to interact increases it further to [three](../2026-12-19-two-probes/README.md).

The [independent-probe proof](independent.md) gives a sharp formula at arbitrary mode counts and explicit floating states for two probes. The [strict improvement argument](strict.md) inserts a narrow replacement band into an optimal direct passband. The contacts that restore both balances act where the direct device reflects.

## Replay

Use Python 3.11 or later with assertions enabled. Only the final program requires mpmath. The finite tests check inequalities, signs, prices and examples.

~~~sh
python3 check_one.py
python3 check_support.py
python3 check_directional.py
python3 check.py
python3 pair.py > /tmp/independent-pair.json
~~~

The [recorded examples](pair.json) use 70-digit arithmetic. For the widest example, at temperatures 2 and 1 the power is 0.03369 and efficiency 0.4548. That power is about 22.9% above an analytic upper bound on direct power at that efficiency. The comparison holds external modes fixed. A second reservoir requires extra hardware.

The [source comparison](one-probe.md) discusses Whitney (2015), Sec. XV, Eq. (76), which uses the larger lead count. The strict gain with unequal counts here is over the smaller direct bottleneck. The finite-gap optimal power with unequal leads remains open. AI-assisted research for independent review.

**Scope of the two-channel bound.** [A directional loop through both leads](../2026-12-19-directed-cycles/README.md) with four independent one-mode probes exceeds the reciprocal bound. The one-probe statement still holds for directional scattering.
