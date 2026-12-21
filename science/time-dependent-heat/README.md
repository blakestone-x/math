# Can a two-dimensional flow match three-dimensional heat transport?

**Our proposed answer is yes, up to constant factors.** Two arguments give the same high-power law for [Physics Commons PC-4395](https://github.com/OpenRSI-Foundation/openrsi-physics/blob/0d9ad5609409bde61e0724726ec6e1e8d0531acb/commons/p/PC-004395/index.html). These are AI-generated mathematical research drafts dated 20 December 2026, pending external review. No priority claim is made.

**[Read the seven-page proof](moving-squares.pdf)** · [Second proof](switching.md) · [What the checks establish](CHECKPOINT-2026-12-20.md) · [Initial research record](INITIAL-2026-12-20.md)

**[Follow-up on pressure and stationary actuators](PRESSURE-2026-12-20.md)** · [Ten-page draft](pressure-and-actuators.pdf) · [Matched-power experiment](stripe-benchmark.txt)

The follow-up proposes that upward forces confined to an arbitrarily small fixed open set can retain full order. The set may be dense and the required spatial detail can grow with the power budget. A separate steady numerical experiment measures the price of using coarser stripes.

## The problem

A fluid between two stationary plates carries heat from the hot lower wall to the cold upper wall. The flow is incompressible, vanishes at both walls, and can change with time. The temperature obeys the advection–diffusion equation with unit diffusivity. For fixed horizontal period $L$, let $P$ bound the long-time mean squared velocity gradient. Write $Q_L(P)$ for the largest achievable mean heat flux relative to conduction, interpreted as a supremum. The precise definition uses long-time upper limits for both means.

The claim is that for all sufficiently large $P$,

$$
 c_L P^{1/3}\le Q_L(P)\le 2P^{1/3}.
$$

The upper estimate covers arbitrary admissible time dependence. Smooth periodic flows suffice for the lower estimate. In the convention $P=\mathrm{Pe}^2$ this gives order $\mathrm{Pe}^{2/3}$. The comparison concerns growth rates. It gives neither an exact coefficient nor a prediction of the improvement at a particular budget.

## Why timing helps

![Four stages of a handoff. The upper pair parks first, then the lower pair arrives. The test changes at rest and a larger square departs.](handoff.svg)

The first construction lets two small squares arrive before two more fill the space below them. While they are still, an auxiliary function used to measure the heat changes from four smaller masks into one larger mask. Only thin strips along their edges change. The total effect of all these changes stays smaller than the signal from the hot wall, however many levels are added. The actual temperature always evolves under its differential equation. The fluid returning around the moving squares is included in the power cost.

The second construction uses rotating cells whose directions switch at different rates at different distances from the walls. The calculation keeps the dependence of the temperature on the entire history of the flow. It proves that a finite sequence of switches can be selected, repeated and smoothed to attain the same rate.

## What else follows

| Question | Proposed answer | Argument |
| --- | --- | --- |
| How fast must the flow vary? | A temporal angular-frequency cap $bP^{2/3}$ suffices for any fixed $b>0$. A cap $o(P^{2/3})$ precludes full order for smooth periodic flows. | [Necessity](time-scales.pdf) and [sufficiency](moving-squares.pdf) |
| How does this compare with steady planar stirring? | The steady optimum has order $P^{1/3}/(\log P)^{4/3}$ using the companion bound and known steady examples. The predicted advantage of time dependence grows without bound. | [Logarithmic bound, pp. 1–3](time-scales.pdf) |
| How much horizontal detail is needed? | A fixed cutoff gives order $P^{1/5}$. One optimally chosen wavelength gives $P^{3/11}$. A full interval of wavelengths has a five-term law for excess heat flux. | [Horizontal bands](horizontal-bands.md) |
| Can the two resolution limits be met together? | Yes. A single family meets fixed positive multiples of $P^{1/3}$ in horizontal wavenumber and $P^{2/3}$ in temporal frequency. | [Joint construction](forcing.md) |
| Can a force drive such flows? | A freely designed distributed force suffices in Navier–Stokes. With spatially constant pressure its mean square has sharp order $P^{5/3}$ and its peak has order $P$. Pressure-only pumping remains outside this result. | [Forcing and work](forcing.md) |

The [pressure extension](pressure-and-actuators.pdf) removes the constant-pressure assumption from the force estimates under a wall-vorticity condition. With arbitrary wall shear it identifies necessary pressure and shear levels for beating the force cost.

## Prior work

[Doering and Tobasco](https://arxiv.org/abs/1712.08945) established the general upper order and a steady planar lower bound with a logarithmic loss. [Anuj Kumar](https://arxiv.org/abs/2205.03367) attained the full order in three dimensions and discussed a prospective unsteady planar branching construction in [2022](https://calendar.mit.edu/event/numerical_methods_for_partial_differential_equations_3772) and [2023](https://berkeleyams.lbl.gov/spring23/kumar.html). This prior discussion is important for assessing novelty. [Alben, Wang and Vuong](https://arxiv.org/abs/2507.12564) studied improvements at finite power numerically.

The [time-scale note](time-scales.tex) credits earlier steady proof proposals by Jin, Denktaş and Titov, including [Titov's related unsteady estimate](https://github.com/DTitovAI/physics-commons-research/blob/cac2d5bd59a7e8e7e1e2adbdc34f4382add6ea86/pc-729-streamfunction/mean.md). [Souza, Tobasco and Doering](https://arxiv.org/abs/1908.02896) derived the exponent $6/11$ in Péclet units under a different separability assumption.

## Reproduce and review

Run from this directory with Python 3.10 or newer. The six diagnostic scripts use the standard library. The separate steady-flow benchmark requires NumPy 2.x. The reference logs are linked in the [research checkpoint](CHECKPOINT-2026-12-20.md). Floating-point last digits may vary. The manifest checks the files as published, before any local rebuild.

~~~sh
sha256sum -c SHA256SUMS
python3 check_clock.py
python3 check_costs.py
python3 check_switching.py
python3 check_bands.py
python3 check_resolution.py
python3 check_pressure.py
python3 -B stripe_benchmark.py
~~~

The manuscripts have editable sources in [moving-squares.tex](moving-squares.tex), [time-scales.tex](time-scales.tex) and [pressure-and-actuators.tex](pressure-and-actuators.tex). Run pdfLaTeX twice on each with a full TeX Live installation. The other proofs and the SVG diagram are directly editable. The scripts check finite configurations, local identities, estimates and failure controls. The uniform-in-height conclusions rely on the written arguments. The steady benchmark is a finite calculation. The high-power family has no numerical validation here. There is no formal proof certificate or external referee report.
