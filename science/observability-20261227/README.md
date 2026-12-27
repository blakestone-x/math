# Observable data and hidden structure

**Research checkpoint · 27 December 2026**  
Status throughout this collection is proposed proof or explicitly identified computation. AI-assisted review and exact checks are separate from human peer review and machine-checked proofs. No claim of priority. Earlier results are retained so that the assumptions and failed approaches can be traced.

## Reading order

| Project | Result and unresolved question |
|---|---|
| [Inverse heat flow](../hidden-heat/README.md) | Exact equivalence on networks, [radial shells](../hidden-heat/shell/README.md) and a tensor box. [Local increases](../hidden-heat/geometric-bounds/local-increase.md) can raise the peak while lowering the average. [Thin contacts](../hidden-heat/thin-domains/README.md) give approximate agreement. |
| [Periodic vibration](../periodic-chains/README.md) | [All odd prime powers](../periodic-chains/phase-recovery/README.md) and additional cases, resolving earlier prime-cube examples. The unrestricted affine law is still open. |
| [Sphere rigidity](../../Geometry/Hard-Sphere-Rigidity-20261227/README.md) | Matching orders with slack and controlled near contacts. The role of near contacts without any clearance condition remains unresolved. |
| [Fragile power domination](../../Graph-Theory/Fragile-Power-Domination-20261227/README.md) | Changes of optimal placement and a failure-dependence obstruction. The number of optimal regimes at higher degree remains unresolved. |

The [original illustrated note](baseline/Discovery-notes.pdf) and [early checks](baseline/README.md) describe the starting models. The later papers supersede their lists of open questions where stated. Source references and assumptions are in the individual manuscripts.

## Additional checks from the second release

Run **python3 -B verify-extensions.py** from this directory with Python 3.10 or later and SciPy. The [extension log](extensions.txt) covers the peak enclosures, shaped pulse, lattice and room models, vibration identities and two all-spacing integer certificates. The continuum estimates require analytic arguments. Computational tests cover only the items described in the papers.

## Verification

From this directory, run `python3 -B verify.py` for the shorter set, or `python3 -B verify.py --full` for all enumerations. Use Python 3.10 or newer with NumPy and SciPy and enable assertions. The individual standard-library checks do not need the numerical packages. [Recorded verification](verification.txt) identifies the checked runs. The full run takes several minutes.

Each TeX manuscript has an adjacent build script for a standard TeX Live installation. The network figure is included as a vector file. The original introductory note uses ReportLab with fonts specified in [typeset.py](baseline/typeset.py). The optional diagram generator uses Matplotlib. Neither is required to run the mathematical checks.
