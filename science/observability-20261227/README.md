# Observable data and hidden structure

**Research checkpoint · 27 December 2026**  
Status throughout this collection is proposed proof or explicitly identified computation. AI-assisted review and exact checks are separate from human peer review and machine-checked proofs. No claim of priority. Earlier results are retained so that the assumptions and failed approaches can be traced.

## Reading order

| Project | Result and unresolved question |
|---|---|
| [Inverse heat flow](../hidden-heat/README.md) | The peak can differ even when all modes appear in identical data on the same graph. The sparse construction and general upper bound give matching orders. How far does this extend to actual media? |
| [Periodic vibration](../periodic-chains/README.md) | Recoverability without a marker at prime and semiprime lengths. The lower invariants alone leave prime-cube pairs unresolved. |
| [Sphere rigidity](../../Geometry/Hard-Sphere-Rigidity-20261227/README.md) | Matching orders with slack and controlled near contacts. The role of near contacts without any clearance condition remains unresolved. |
| [Fragile power domination](../../Graph-Theory/Fragile-Power-Domination-20261227/README.md) | Changes of optimal placement and a failure-dependence obstruction. The number of optimal regimes at higher degree remains unresolved. |

The [original illustrated note](baseline/Discovery-notes.pdf) and [early checks](baseline/README.md) describe the starting models. The later papers supersede their lists of open questions where stated. Source references and assumptions are in the individual manuscripts.

## Verification

From this directory, run `python3 -B verify.py` for the shorter set, or `python3 -B verify.py --full` for all enumerations. Use Python 3.10 or newer with NumPy and SciPy and enable assertions. The individual standard-library checks do not need the numerical packages. [Recorded verification](verification.txt) identifies the checked runs. The full run takes several minutes.

Each TeX manuscript has an adjacent build script for a standard TeX Live installation. The network figure is included as a vector file. The original introductory note uses ReportLab with fonts specified in [typeset.py](baseline/typeset.py). The optional diagram generator uses Matplotlib. Neither is required to run the mathematical checks.
