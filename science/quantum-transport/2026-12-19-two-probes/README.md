# Sharp power near Carnot with two reciprocal floating probes

**19 December 2026 · Proposed analytic theorem for every fixed mode budget · Independent subdivision check**

[One-page brief](brief.pdf) · [Outer proof](outer.md) · [Analytic crossing bound](analytic.md) · [Alternative subdivision](compact.md) · [Exact checker](verify_compact.py) · [Lower bounds](../2026-12-19-six-bands/README.md)

## Result

Let $T_H>T_C>0$, $\Delta=T_H-T_C$, $k_B=h=1$, $\mu_H=0,\ \mu_C=V>0$. Each lead has one mode. Each of two Fermi probes has at most $N$ modes including contacts, with $N$ a fixed positive integer. At every real energy use an arbitrary measurable reciprocal unitary. With positive temperatures and real chemical potentials let $f_i=(1+\exp((E-\mu_i)/T_i))^{-1}$ and $j_i=\sum_j t_{ij}(f_i-f_j)$ for symmetric mode-summed transmissions. At each probe require both $\int j_i=0$ and $\int E j_i=0$. Take $Q=\int E j_H>0$ and $P=V\int j_H$. There is no extra heat input or leak.

Define $P_N(\delta)$ as the supremum over bias, probe states and routing with $P\ge (1-\delta)(\Delta/T_H)Q$. Our claim is

$$
\boxed{\displaystyle\lim_{\delta\downarrow0}\frac{P_N(\delta)}{K_*\delta^2}
=1+\max(2,N)},\qquad
K_*=\frac98\frac{T_H}{T_C}\Delta^2\max_{v>0}\frac{v^3 e^{-v}}{(1+e^{-v})^2}.
$$

| Modes per probe | One-window switch | All reciprocal routings | Construction reaching the coefficient |
|---|---:|---:|---|
| 1 | 2 | 3 | Six separated bands |
| 2 | 3 | 3 | Either construction |
| 3 or more | N+1 | N+1 | One-window switch |

The entries multiply the direct one-mode coefficient at fixed relative efficiency deficit. The advantage at one mode is 50% over the switch. Absolute power tends to zero. All claims concern the ideal scattering model.

## Proof and case coverage

**Lower bound.** Use the [single-parameter six-band construction](../2026-12-19-six-bands/sequence.md) for three, padding by reflection if needed. Use [the switch construction](../2026-12-19-six-bands/comparator.md) for $N+1$. Both enforce exact probe balances and work for every sufficiently small deficit. These establish the lower limit.

**Upper bound.** It suffices to treat arbitrary sequences of feasible engines with $\delta\to0$. A hypothetical violation at the level of suprema would give a violating sequence, by choosing powers within $o(\delta^2)$ of the suprema. Finiteness also follows from the one-mode hot heat bound in the switch proof, which uses no routing assumption for that step.

1. [Outer proof](outer.md). Measure each probe's inverse temperature in units of the difference between the leads, with the hot lead at 0 and cold at 1. Relabel the probe slopes so $a\le b$. The first dual estimate handles divergent slopes and all limiting $|a|+|1-b|\ge1/4$. For the remaining slopes the proof handles extreme bias, escaping offsets, and offsets large compared with the Carnot window. The last case uses both particle and energy conservation on the contacts. Simply discarding their entropy would lose the bound.
2. The remaining sequences have a limiting positive finite bias, $|a|+|1-b|<1/4$ eventually and bounded offsets $A=u/L,B=w/L$ in the notation of the outer proof. [The analytic crossing bound](analytic.md) supplies affine probe prices for all such inputs. In the case where four profitable crossings can compete, the two-by-two array of mode allocations has only two extreme assignments. In other cases a sum of individual edge bounds suffices. The proof includes its own passage to physical units.

This bounds the upper limit by the claimed value. Together with the constructions this proves the proposed limit without any numerical step.

### Independent alternative for the crossing step

The earlier computer-assisted route is preserved. For $\max(|A|,|B|)\ge3/4$ use [a four-edge bound](local-large.md). For both moduli at most one use [the compact proof](compact.md) with exact integer subdivision. The regions overlap. [Returning to physical units](bridge.md) treats the prices specific to that route. Both approaches use the same outer argument.

### An analytic route at one mode

For $N=1$ repeat the slope reduction of the outer proof with $F(0)+F(s)+(1-t)^3/(1-s)$ in place of the two-mode expression. For $s=|a|+|1-b|\in(0,1)$ this costs at most

$$
1+\frac{t^3}{s}+\frac{2(1-t)^3}{1-s}
=1+\frac{2}{(\sqrt{2s}+\sqrt{1-s})^2}
$$

at $t=\sqrt{2s}/(\sqrt{2s}+\sqrt{1-s})$. This is at most two for $s\ge1/9$. Add one for the direct edge. When the limiting sum is smaller than $1/9$ the actual sum is eventually below $1/8$. Apply the outer escape and separated-offset arguments as before. For the remaining bounded normalized offsets at positive finite bias, [the one-mode argument](one-mode.md) bounds the coefficient by 2.93. This covers all cases without the subdivision checker.

## Verification and limitations

Run in this directory with Python 3.11 or later and assertions enabled. No third-party dependencies are required. The scripts contain all inputs.

~~~sh
python3 check_outer.py
python3 audit_cases.py
python3 verify_compact.py
~~~

The first script checks 650 moment identities, 4,753 slope cases and two constant inequalities. It does not prove any limit. The second exercises 525,625 grid and random inputs to the analytic crossing bound, including both orders of the roots. The third proves the stated box inequalities by exact integer bounds over a partition with 36,801 leaves across 16 sign choices. An unresolved box fails the run. The analytic origin estimate, all tails, and the translation from the code to physical currents remain mathematical proof obligations for independent readers. This is an AI-assisted proposal, without formal verification or peer review.

The most useful adversarial checks are the return-link moment signs in Eq. (3) of the outer proof, the log-convex estimate in Eq. (4), and the treatment of zero slopes at the end of the scaling argument. A stronger result would give a quantitative error uniform in bias at finite deficit.

## Sources

The one-window question and comparator come from Blake Stone's quantum transport program. R. S. Whitney, [Phys. Rev. B **91**, 115425 (2015)](https://arxiv.org/abs/1408.3348), Sec. IX B, Eqs. (47)–(51), gives the elastic benchmark. Sec. XV and Fig. 13 treat one relaxation reservoir, with different constraints. The [earlier construction and benchmark proofs](../2026-12-19-six-bands/README.md) and [many-probe cut bound](../2026-12-19-many-probes/sharp_many.md) are part of this project. The latter alone permits $N+3$ here. The [brief source](brief.tex) builds with pdflatex.

**Beyond the leading coefficient.** At one mode per terminal the [first power correction](../2026-12-19-second-order/README.md) is proportional to the square root of the deficit in normalized units. It forces both probes toward the hot lead.
