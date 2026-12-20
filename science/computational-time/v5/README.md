# When computation acts as a clock

**20 December 2026 · Research drafts for independent review**

[Read the 125-page collection](Computational-time.pdf) · [Eight Stone conjectures](CONJECTURES.md) · [Run the checks](verify.py) · [Results](verification.txt) · [Project history](../README.md)

Imagine two chains of quantum laboratories. An experimenter can remove the other wires and examine any chosen set of links. Every such test returns exactly the same statistics in both chains, even when the number examined grows as the square root of the chain length. How many sequential calls would reproduce the joint private records of all labs?

**One batch in the first chain. Nearly the entire chain in the second.** The proposed proof in [paper 17, Section 5](syndrome.md#5-fixed-qubits-and-every-sublinear-set-of-inspected-wires) works for qubits and any sublinear inspection budget. In the first chain each wire independently destroys its input. In the second, errors that look independent in small samples are correlated across the entire network. This is an existence theorem for engineered noise. It does not say nature hides such correlations. It says that inferring compulsory depth from those marginal tests alone would be impossible.

That distinction matters to the bigger question. A clock based on computational depth needs a rule for what information must survive at the end, which interventions are possible, and what can be done between successive calls. A long path in a diagram alone is insufficient. Under other explicit assumptions a path count does recover relativistic proper time. The two statements are compatible.

## Three ways to read this collection

### 1. Start with a finite result that can be checked by hand

Four labs are connected by three independent qubit links. Each link keeps its input with probability one third and replaces it by a completely mixed state otherwise. Any consecutive three labs can be simulated exactly in two batches. The full four-lab process has a best possible two-batch error of **1/16** in joint trace distance. A test certifies the lower bound and a six-schedule mixture attains it. [Read paper 18](amplification.md) or [inspect the exact fractions](oneround_check.py).

The organizing result is [paper 16](duality.md). It converts every batch budget for an acyclic network with a hidden joint distribution of Weyl errors into a finite classical probability problem. The physical implementation still uses quantum memory and entanglement. A single dense-coding experiment witnesses the lower bound. Bell measurements implement the converse. This can be computationally expensive even for modest paths.

### 2. Start with gravity

A sparse network of local transmissions has a candidate continuum limit whose metric depends on the sampling density, channel probability, velocity ellipsoids and drift. In a stationary spherical specialization, an additional local vacuum condition gives the Schwarzschild family. A one-way boundary holds for the finite graph before taking a limit. [Paper 6](local.md) gives the assumptions, including a smooth base, a preferred direction for drawing edges and a transport rule. The argument does not derive these inputs.

With an appropriate smooth limit, 11 generic timelike ordered landmarks can reveal all 20 curvature components from 54 interval readings. With 12 landmarks, any seven missing readings or three corrupted readings are tolerable in the joint linearized problem. For curvature alone, any more than $178N$ surviving pairs suffice generically for $N$ landmarks. Even when most pairs are lost, enough constraints can survive. The latter statement is asymptotic and vacuous for small $N$. [Papers 9 through 12](gravity.md) distinguish position errors, local identifiability and numerical stability.

### 3. Start with the probability problem

How long is the longest increasing chain among random points when many potential links have disappeared? [Paper 23](crossover.md) proposes one correction law for arbitrary proper cone orders. With sample size tending to infinity first, let $c_q$ be the leading mean length coefficient, $q$ the retention probability, $D$ the dimension and $U$ the explicit geometric cap bound. Then as $D+\log(1/q)\to\infty$ the draft obtains

$$
 \left(\log(1/q)+\tfrac12D\log D\right)^2
 \log\left(\frac{q^{1/D}U}{c_q}\right)\longrightarrow\frac{\pi^2}{2}.
$$

In the ordinary unit cube with all comparisons present this predicts $\mathrm e-c_1\sim 2\mathrm e\pi^2/(D^2\log^2 D)$. The leading limit is classical. The correction and its uniformity are the parts to scrutinize. [Paper 24](finite.md) treats simultaneous parameter growth under stronger sample conditions. No small-dimension numerical agreement is claimed. The [original Stone conjecture](../v4/stone.md) concerns every finite deadline and remains open.

## Complete reading order

Each paper has its own notation. Follow the sequence within a subject when checking dependencies.

| Paper | Question | Source |
|---|---|---|
| 01 | Can a reversible operation on bare labels recover addition, amplitude and dimension? | [Scattering](scattering.md) |
| 02 | Can finitely many gate settings sample the macroscopic order? | [Finite gates](review.md) |
| 03 | Can disconnected paths tell time at bounded mean degree? | [Dilute clocks](bonds.md) |
| 04 | When can a message reach its actual recipient? | [Endpoint threshold](bondedge.md) |
| 05 | What is the distribution inside the threshold window? | [Mixed Poisson law](bondlaw.md) |
| 06 | When do local transmissions recover curved proper time? | [Local network](local.md) |
| 07 | When do isolated roles dominate the worst clock error? | [Critical law](critical.md) |
| 08 | How does a variable field move the failures? | [Lapse minima](lapse.md) |
| 09 | Can 11 events reveal the full curvature tensor? | [Landmarks](gravity.md) |
| 10 | How many pair readings can be lost while retaining positions as well? | [Sharp finite thresholds](erasures.md) |
| 11 | How many surviving pairs determine curvature alone? | [Linear bound](linear.md) |
| 12 | Can seven reference points hide curvature? | [Dimension obstruction](ambient.md) |
| 13 | Which memoryless quantum wires give linear, logarithmic or bounded depth? | [Channel classification](quantum.md) |
| 14 | What happens as independent depolarization tends to zero? | [Weak noise](weaknoise.md) |
| 15 | When can the first batch be saved exactly? | [One simultaneous pair](oneround.md) |
| 16 | Can the optimum be expressed by a finite classical game? | [All batch budgets](duality.md) |
| 17 | Can identical small experiments hide nearly maximal depth? | [Correlated errors](syndrome.md) |
| 18 | Can one finite failure force almost maximal error at large sizes? | [Amplification and exact exponent](amplification.md) |
| 19 | Which finite deadlines favor Lorentz geometry? | [Tail comparisons](tails.md) |
| 20 | Which geometric quantity predicts the longest chain in high dimension? | [Cone speed](waiting.md) |
| 21 | What is the leading correction with all links present? | [Sharp coefficient](speedlimit.md) |
| 22 | What happens when retained links become very rare? | [Small retention](weaklimit.md) |
| 23 | Do the two corrections obey a common formula? | [Joint limit](crossover.md) |
| 24 | Can the sample size, dimension and retention probability vary together? | [Simultaneous limit](finite.md) |
| 25 | Which precise claims are still open and how might they fail? | [Conjecture registry](CONJECTURES.md) |

## Checks, failures and scope

The 13 diagnostic scripts use synthetic data and no network services. The recorded run used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and SymPy 1.14.0. From this directory run

```sh
sha256sum -c SHA256SUMS
python3 verify.py
```

[verification.txt](verification.txt) captures the complete run. Floating-point values and solver output can differ across environments. The tests include rational probability calculations, symbolic tensor identities, modular rank certificates, graph enumeration, finite linear programs and random simulations. They cannot verify the asymptotic proofs. The PDF compiles the 25 Markdown chapters, which are also readable independently.

- At 1,200 sites, 60 of 160 critical graphs had no severe isolated role. **Zero of 160** met the full half-unit clock accuracy target. [The asymptotic prediction](critical.md) gives those events the same limiting probability. These sizes demonstrate a gap in practical calibration.
- At $q=1/n$ with 100,000 sites, the estimated half-interval ratio averaged 0.653 before correction and 0.399 after it. The target is 0.5. The model assumes interval membership is supplied. An endpoint need not be able to send a message.
- The example using elapsed times for curvature had a condition number around 38,300. Small measurement errors can be amplified substantially.
- The exact laboratory results allow unlimited external processing between calls. Physical runtime, resource costs, and the origin of an arrow of time remain outside the model.

The references embedded in the papers credit earlier work in causal sets, partial orders, probability, geometry and quantum information. These are AI-assisted mathematical drafts. They have not undergone external peer review or formal proof checking. The labels in the conjecture registry are local to this project. No priority claim is made.
