# Eight vertices: ten remaining combinatorial types

**Scope:** rigorous partial theorem for Hoehner–Ledford, arXiv:2205.09096v4, Problem 7.3. Not a complete resolution.

An exact rational eight-point configuration on the unit sphere has convex hull surface area greater than **8.12223**. All but **ten of the 257** eight-vertex combinatorial graph types are excluded from global maximization: three triangulated types and seven with triangles and quadrilaterals. The numerical candidate is not certified optimal.

- [Proof](paper.pdf) ([LaTeX](paper.tex))
- [Reproduction and audit status](VERIFICATION.md)
- [Integer lower witness](lower-witness.py)
- [Triangulation enumerator](triangulations.py)
- [Ten strict graph caps](triangulated-caps.js)
- [Low-edge caps](low-edge-caps.js)
- [Nonsimplicial enumeration](nonsimplicial-enumerator.py)
- [Three actual skeleton caps](nonsimplicial-caps.js)

All certificate comparisons use exact integer or rational arithmetic. Floating-point search only suggested probes and a lower witness. The method builds on prior published seven-vertex edge-envelope geometry. No global optimum or numerical priority is claimed. External peer review remains pending.

[Compiled manuscript](paper.pdf) · [Verification](VERIFICATION.md).
[Independent deletion checker](independent-deletion.py) · [Exact replay log](replay.log).

**Further result:** [Exact global optimum within the two-parameter D2d symmetric family](D2d-Symmetric-Optimizer/README.md). The unrestricted problem remains open.

[Strict triangulation A exclusion](Triangulation-A-Exclusion/README.md): excludes A and three nonsimplicial skeletons. At most six graph types remain in this certified reduction.

[Strict triangulation B exclusion](Triangulation-B-Exclusion/README.md): excludes B and two more nonsimplicial skeletons. **Only C and its two nonsimplicial subdivisions remain.** This is not a global optimum proof.

[Shared half-chord local maximality certificate for C](C-Shared-Half-Chord-Local-Maximality/README.md): the candidate strictly maximizes within the .004 half-chord-square neighborhood; global localization remains unresolved.

## Further conditional and structural results

- [Robust C ten-edge relative-rotation certificate](C-Robust-Ten-Edge-Relative-Rotation-Certificate/README.md) handles all relative orientations and remaining eight edges in the stated ten-edge box. The unrestricted eight-vertex maximum remains open.
- [Sharp C²,¹ spherical convex-hull surface-area regularity](../Kelvin-Inscribed-Convex-Hull-Surface-Area-Sharp-C21-20261230/README.md) gives general differentiability across polygonal facet flips, not an additional global optimality theorem.

- [Exact two-block spherical assembly and sharp square-root rigidity](C-Two-Block-Assembly-Sharp-Holder-Rigidity/README.md): exact relative rotation counts, second-order rigidity, and quantitative inverse stability for the fourteen-edge subframework. Global area maximization remains open.

- [Common symmetric block shape localization](C-Common-Symmetric-Block-Shape-Localization/README.md): high-area shape rectangle for arbitrary relative proper rotation, exact four-band certificate. Not unrestricted optimality.

**Latest audited conditional progress:** [complete common-shape arbitrary-rotation certificate](C-Common-Shape-Arbitrary-Relative-Rotation-Global-Certificate/README.md) · [high-area independent-module cross order](C-Independent-Module-Cross-Order/README.md) · [full stationary symmetric-module alignment](C-Inner-Lateral-Stationarity-Alignment/README.md). All have independent proof review; the first exact replay completed all 4.4 million nodes independently. These theorems do not establish that unrestricted maximizers must have symmetric modules, and Problem 7.3 remains unresolved globally.

**One-module stationary reduction:** [proof and exact certificate](C-One-Symmetric-Module-Stationary-Meridian/README.md). One positive symmetric module forces the other into mirrored meridian pairs at a fully stationary strict-simplicial C; the signed outer exception is rigorously excluded, and the same reduction covers full global maxima with allowed virtual diagonals. Unrestricted symmetry remains open.

**Double-signed single-reflection regime excluded:** [fixed-chord proof and exact three-job interval certificate](C-Single-Reflection-Double-Signed-Fixed-Chord-Exclusion/README.md). No claim that all high-area configurations are reflective.

**Signed B outer regime excluded at full global maxima with one reflection:** [five-dimensional directed interval certificate and independently matching replay](C-Single-Reflection-Signed-B-Exclusion/README.md). Remaining positive-positive or other signed/symmetry regimes are not claimed solved.
