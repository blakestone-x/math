# Testing four-port performance with two or eight input patterns

**Proposed conditional certificate and synthetic examples.** Two devices can route 99% of power away from each input at every frequency, have the same apparent attenuation and lie on opposite sides of the direct power target. Shaped broadband inputs test the integrals that set power, heat and floating-probe balance.

[Plain-language brief](brief.pdf) · [Paper](paper.pdf) · [Editable text](moments.md) · [Numerical replay](replay.txt)

The row 8 example with 1% reflection admits **296 independent signal exposures plus 296 dark exposures** with a derivative prior. The plan without this routing prior uses **438 plus 438** and gives a net-power floor above .32053, over 1.32% above the direct maximum, at heat below 1.51787. These are guaranteed passage examples under simultaneous error bounds. The stated counts give 99% coverage per prespecified test **conditional on** the receiver, independence and variance assumptions. The test can abstain, and the paper gives a tighter 3,766-pair plan for a more difficult example.

The main unresolved issue is calibration. Each center mask needs projected systematic error below 19.9 millionths of normalized full scale in the example noise plan. One exposure reads four integrated broadband powers. The number of underlying field samples, test duration and cost are unknown. The counts cannot be compared directly with the [independent displacement screening problem](../2026-12-19-resolution/samples.md). No experimental heat-engine or commercial claim is made.

## Reproduce

Keep [loss](../2026-12-19-loss/README.md), [three poles](../2026-12-19-three-poles/paper.md) and [matched heat](../2026-12-19-matched-heat/matched.md) as siblings, or set TRANSPORT_ROOT to their parent directory. Run from this folder with Python 3.10 or newer, assertions enabled.

~~~sh
python3 -B certify_moments.py
python3 -B drive_masks.py
python3 -B survey.py
python3 -B ambiguity.py
~~~

Outputs are [operating bounds](certify_moments.txt), [mask bounds](drive_masks.txt), [counts](survey.txt) and [opposite decisions](ambiguity.txt). All four scripts use the standard library. The operating bounds are rounded outward. Mask and ambiguity diagnostics use ordinary decimal display rounding after exact checks. The optional [replay](replay.py) uses NumPy 2 and SciPy.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B replay.py
python3 -B drive_masks.py --csv controls.csv
python3 -B build.py
~~~

The PDF build uses Pandoc and pdfLaTeX. Each CSV record gives the row, drive number, left endpoint, control index and four normalized source amplitudes in **power density** units. For position $u$ in a panel scaled to $[0,1]$, evaluate the four controls with weights $(1-u)^3,3u(1-u)^2,3u^2(1-u),u^3$. Use zero outside the band. The first two drives suffice only with the stated prior.

## Evaluate a new device

Predeclare the row and plan. Confirm the physical and measurement assumptions in [Sections 1, 3 and 5](moments.md). A numerical pass alone cannot check those assumptions. Supply a JSON array of two or eight rows with four normalized numerical values per row, ordered H, A, B, C. These are estimated mean incident-minus-returned contrasts in the specified normalized units with simultaneous error guarantees.

~~~sh
python3 -B certify_moments.py --row 8 --readings readings.json
~~~

Alternatively, use the finite variance plan. The JSON is now indexed by drive, repetition and port. Each entry is an **integer** in units of $10^{-8}$ after paired dark subtraction and projection onto zero sum. Retain all repetitions. Use the exact counts printed by the survey. For example, row 8 standard eight-mask data have 132 repetitions on each of the first two drives and 29 on each remaining drive.

~~~sh
python3 -B survey.py --row 8 --frames frames.json
~~~

For row 8 precise data add the --precise option to either command. A valid inconclusive decision exits with status 1. Malformed inputs or broken assumptions require investigation. Only acceptance with independently validated prerequisites supports release. On an inconclusive result, the printed candidate bounds may be invalid because the box, contraction or positivity tests can have failed. Repeated screening needs separate statistical error allocation.
