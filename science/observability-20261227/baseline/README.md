# What perfect sensors can miss

Research directions and exact checks, 27 December 2026. These are working arguments with no claim of priority, peer review or experimental validation. The companion PDF contains the thermal and sphere proofs, the transfer-matrix argument for chains, and a summary of the sensor question. The complete tree argument is in sensor-proof.md.

## Run the checks

Use Python 3.10 or later. All four programs use the standard library. Run from the directory containing the programs with assertions enabled. The tests directory contains reference output.

```sh
python3 heat.py
python3 spheres.py
python3 crystals.py
python3 sensors.py --trees 15 --height 4
```

The sensor command enumerates all placements in the larger example. Omit the flags for a quicker run. To write the sphere coordinates for one example to a new file, run `python3 spheres.py 10000 2200 --csv example.csv`. Coordinates use the oblique unit basis in the PDF, so Euclidean distance must use its quadratic form.

## What the computations establish

- **Heat.** For the ten-node example, the program builds the two full thermal generators independently and compares exact input-to-output matrix products of orders 0 through 19. The inputs include a shared hidden heat source and six individual meter powers. By Cayley–Hamilton for the block-diagonal pair of dimension 20 this proves equality for all orders and hence equality of measured dynamics. For 88 examples the script checks Gram equality and each steady heat balance using rational arithmetic. The finite-horizon upper bound and limiting proof are analytical.
- **Rigid clusters.** The program checks tetrahedra, octahedra, common faces, chain lengths and anchors. It counts all lattice contacts and gives an upper bound on diameter. It establishes feasibility for individual configurations. The asymptotic lower bound uses the geometric argument in the PDF.
- **Periodic chains.** The program checks all binary cells through length 18 after rotation and reflection reduction with species labels fixed. One parameter choice can rule out universal trace equality. A separate block identity proves equality for the six surviving pairs. A second-neighbor test disproves universal persistence of each pair at stronger coupling. The coordinates and interactions here describe an ideal linear chain.
- **Sensors.** The program applies the original propagation rule, enumerates placements and calculates switching points using fractions. The small-tree census is restricted to maximum degree three. The proposed upper bound concerns all trees.

## The next experiment

Start with the ten-node thermal pair. Break the symmetry by perturbing one conductance at a time, and bound how changes in the measured transfer matrix relate to changes in the peak rise. Specify allowable inputs, time window, error norm and a lower bound on conductances before optimizing over pairs. A useful outcome would give the smallest extra measurement needed to guarantee a chosen accuracy. The unrestricted exact-equality result alone cannot give that guarantee in real hardware.

The four triples on six points in the thermal example form a classical Pasch trade. The proposal concerns their thermal consequences, the bounds and the larger family. See the references in the PDF for background.
