# When better conduction raises the peak

**Steady tests · 27 December 2026.** [How much can both separate end currents and a mean miss?](slabs/switching/README.md) A binary rearrangement can hide a twofold peak difference. The sequel gives matching upper and lower growth rates and repeated reversals as resistance varies.

**Follow-up · 27 December 2026.** [Independent contact variation](bridge/bonds/sweep/README.md) preserves the higher peak over the full earlier window range. The [uniform contact calculation](bridge/bonds/optimized/README.md) brackets a reversal for each cooling law, while the [mean stays lower at every common resistance](bridge/bonds/optimized/extreme.md). These proofs extend the scope of the original overview.

**27 December 2026 · AI-assisted research drafts.** [Eight-page illustrated overview](overview/Heat-and-hot-spots.pdf) · [TeX](overview/Heat-and-hot-spots.tex) · [Check runner](run_checks.py) · [Recorded run](verification.txt)

A 32 by 16 plate gets cooler on average and hotter at the peak when a conducting bridge replaces **3/512 of its area**. One square on the surface of the new plate is hotter on average than the old maximum anywhere. A separate experiment shows that two arrangements of six pieces have exactly the same combined heat current for every common drive even though their steady peaks differ by 11.48%.

The results are proposed analytic proofs and computer-assisted inequalities for linear heat equations. No laboratory tests, formal proof checking, external peer review or priority certification have been completed. All temperature percentages compare rises above the reference bath at fixed generation unless the indicated test explicitly allows source errors.

## Finite designs

| Question | Result and proof |
|---|---|
| Can a local conductivity increase cause more than a small peak change? | [Rectangular bridge](bridge/README.md) with fixed bottom temperature and other faces insulated. Peak up 20.5–22%, mean down over 10%. [Geometry](bridge/Plate.pdf) · [Second integration method](bridge/independent.md). |
| Is a point sensor required? | [Surface window](bridge/window.md). With a specified finite bottom exchange, a 1 mm square gains over 3.77 K at the illustrative scale. With the specified losses and combined errors, it gains over 1.27 K and beats the former peak by over 0.39 K. |
| Must the cooling be ideal? | [Robustness](bridge/robustness.md) covers finite exchange, broad-face losses, bounded material and source errors, and a separate test of bridge-end displacement. The tested error sets differ. Their margins cannot be combined without a new estimate. |
| What if the internal bonds have resistance? | [Two-source bound and peak proof](bridge/bonds/README.md). With resistances up to $5\times10^{-6}$ m² K/W and finite bottom cooling, the corner square still gains over 1.58 K as the mean falls by over 0.62%. The [follow-up](bridge/bonds/sweep/README.md) covers the true peak over the entire earlier resistance range. |
| Can the contrast be reduced? | [Two materials](two-material/README.md) of conductivity 1 and 20 give over 5.37% higher peak and over 4.4% lower mean. The geometry changes. |
| Can a completely uniform starting plate show the effect? | [One insert](plate/README.md) works at **every** conductivity ratio above one in a nonconvex plate with its whole perimeter cooled. [Shape and response](plate/Insert.pdf). |
| Can the entire measured response miss a peak difference? | [Six pieces](slabs/README.md) with tied end temperatures, uniform generation, insulated sides and summed end current. [Profiles](slabs/Layers.pdf) · [Finite contacts](slabs/contacts.md). A separate left reading gives 26.8% versus 41.2% of the generated heat. |
| How many pieces are necessary? | For fixed inventory and equal optical lengths, six with end labels fixed and [four with end labels free](slabs/four.md). At contrast 25, the four-piece optimum is between 3.60% and 3.61%. [A binary uniqueness result](slabs/binary.md) treats different end materials, including every rational conductivity ratio. |

## What limits the effect on a ball?

The [earlier proof](../geometric-bounds/local-increase.md) treated the spatial scale needed for a reversal. Here we bound its **size** as contrast approaches one. Use unit generation in a unit ball of dimension at least two, with the entire boundary at zero. Take the supremum of the increase of peak temperature over pointwise ordered conductivities between $1$ and $1+\varepsilon$.

* [Scalar upper bound](ball/upper.md) and [smooth lower construction](ball/lower.md) put this supremum between $\exp(-C/\varepsilon)$ and $\exp(-c/\varepsilon)$ for small contrast. The upper bound allows measurable material patterns. The exact leading constant is open here.
* [Directional conductivity](ball/tensors.md) changes the order to $\varepsilon^3$. The materials increase as quadratic forms. A polynomial field suffices. The accompanying finite-contrast checks use rational arithmetic.

These laws concern the fully cooled ball. Neither the cooling on the rectangular bridge nor the shape of the two-lobed plate satisfies those hypotheses.

## How to check the work

Use Python 3 with assertions enabled. The recorded environment used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and SymPy 1.14.0. Matplotlib 3.10.8 is only needed to regenerate the figures. From this folder run

```sh
python3 -B run_checks.py
cd bridge
OPENBLAS_NUM_THREADS=1 python3 -B robust.py --full
cd bonds
OPENBLAS_NUM_THREADS=1 python3 -B verify_bonds.py
```

The first run checks 13 saved outputs including the quick robustness inequalities. The second reconstructs all 16 endpoint certificates and prints [witnesses.txt](bridge/witnesses.txt) followed by [robust.txt](bridge/robust.txt). The third reconstructs the eight [bond checks](bridge/bonds/bonds.txt), including the auxiliary window source. The sparse solvers propose fields. The rational checks certify inequalities on the rounded polynomials. A different sparse solver can change a printed digit. Review any discrepancy instead of replacing the logs automatically. To rebuild the illustrated overview, run pdfLaTeX twice from the overview directory.

The checks have distinct roles. The secondary integration shares the trial generator. The finite-volume convergence table is a cross-check only. Neither finite sampling nor computer algebra establishes the infinite-dimensional estimates. The ball and plate notes give the analytic arguments separately.

## Related work and open tests

A targeted literature check found nearby questions. It cannot establish that the results here are first.

* [Nakshatrala and Adhikari](https://arxiv.org/abs/2303.06708) study nonmonotone **mean surface temperature** in vascular cooling with circulating fluid. The bridge instead uses passive conduction, constant volumetric generation and compares the peak with the mean.
* [Cavallina](https://arxiv.org/abs/1701.07939) studies a two-phase ball through torsional rigidity. [Yan, Wang and Sigmund](https://doi.org/10.1016/j.ijheatmasstransfer.2018.01.114) study heat conduction topology optimization. Here a specified change only increases conductivity, and we bound the resulting maximum in the continuum equation.
* [Thermal quadrupoles with internal sources](https://doi.org/10.1016/j.ijthermalsci.2014.02.007) supply the background for transfer matrices. [Van den Berg, Dryden and Kappeler](https://arxiv.org/abs/1304.4030) illustrate why matching spectra alone need not match heat content. In the six-piece example the transfer identity proves matching of the driven response directly.

Two shortcuts fail. Agreement of a few mesh maxima cannot rule out an unresolved hot spot. A bound on the average through the thickness also cannot by itself certify a surface observation. The proofs use level sets for the first gap and bounds on all thickness modes for the second.

**Next test.** Compare the fixed corner square and total mean at the same measured power and bottom exchange. Measure the contact and the heat removed by the sensor. The coating result for the separate layered experiment does not settle bonding in the rectangular plate.
