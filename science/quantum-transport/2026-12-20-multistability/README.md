# Two probes can have arbitrarily many stable readings

**Proposed analytic theorem.** Fix two distinct Fermi reservoirs. They can differ in temperature, chemical potential or both. Choose any positive integer $n$. There is a passive reciprocal circuit in which **two** floating probes admit at least $n$ locally attracting steady states and $n-1$ additional saddles. Every terminal has one mode. The scattering matrix and both lead states are identical across the readings.

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [General proof](many.md) · [Three-edge path](chain.md) · [Weak rational coupling](poles.md)

The result holds even with a uniform upper bound as small as desired on the probability of transmission out of each port at every energy. A rational inner realization uses $n+4$ simple determinant poles. Each finite $n$ gives one device, whose transmission probabilities do not depend on probe state.

| Conditions | Conclusion in this model |
|---|---|
| One active probe | At most one reading |
| Two identical leads, every probe connected to a lead | Unique, the common lead state |
| Two distinct leads, two probes | No uniform finite bound on stable readings |
| Both temperature and chemical potential differ | With one more pole, any chosen count among the $n$ stable states can produce power and the rest consume it |
| Chemical potentials can be chosen suitably | Even the path $C-A-B-H$ suffices for at least $n$ stable states with pairwise distinct currents, using only $n+2$ swap intervals |

The arbitrary-sign result assumes a temperature difference and a nonzero bias. The pure path example carries current down its imposed bias. When lead temperatures differ, the general construction keeps all indicated probe temperatures strictly within that range. Bounding the potentials as well uses a choice of bias. No lower bound on power, spectral resolution, basin size or decay rate independent of the construction is claimed.

## Scope and audit

This answers a question suggested by the [finite six-pole example](../2026-12-19-bistability/README.md). See the [comparison with Jacquet and Pillet, Theorem 1, and Shastry and Stafford, Theorem 2](../2026-12-19-bistability/scope.md). Here each floating probe changes **both** potential and temperature to balance its own particle and energy currents separately. For one active probe, the distribution it samples is fixed. For two coupled probes, either can change the other's input. All attraction claims are local, under an instantaneous inventory law. The stability argument also allows smooth symmetric positive definite capacity matrices in logit coordinates at the indicated sinks.

The main checks are analytical. In particular, the slope construction precedes the small external separations and the final finite contact widths. Reversing these limits without estimates could lose the roots. The rational construction takes its small width scale last, after the requested uniform transmission bound and any power compensation have been fixed.

For a finite check, run the following here with Python 3.11 or later and assertions enabled. The [script](many_check.py) uses only the standard library. The optional PDF builds use Pandoc and pdfLaTeX.

~~~sh
python3 -B many_check.py
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The [record](many_check.txt) checks the reduced slope equations for 2, 5, 10, 100 and 1,000 target states. The 1,000-target example already uses a dimensionless bias of 300 million in that parameter choice. These calculations do not simulate complete devices at those counts. The [small finite examples](../2026-12-19-bistability/roots.txt) have their own independent full balance certificates.

A next question is how many distinguishable states remain with bounded energies, fixed minimum relaxation rate and a specified perturbation budget. No memory performance, experimental observation or priority claim is made. AI-assisted draft for independent scrutiny.
