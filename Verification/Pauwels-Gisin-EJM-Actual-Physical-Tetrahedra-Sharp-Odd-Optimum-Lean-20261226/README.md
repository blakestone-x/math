# Physical EJM circuit, actual tetrahedral orbit and sharp odd optimum in Lean

**Status:** five exact modules compiled from fresh objects with pinned Lean 4.30.0-rc1 and Mathlib dependencies; combined standalone importer passed, 298 axiom reports (standard axioms only). Independent scope audits and individual importers passed. Not a claim of a clean public dependency bootstrap.

- EJMPhysical: actual CNOT chain, last-qubit Hadamard, Pauli generator pullbacks and normalized complex local expectations.
- EJMOrbitGeometry: explicit all-n≥5 cosine-family physical generator orbit, four labelled Bloch-vector points with squared radius 3r² and squared pair distances 8r² (coalescing at r=0).
- EJMRadius: exact complement-pair iff for the arbitrary flat phase ansatz, common absolute Z-component sharp upper bound for odd n≥5 and even n≥4, odd majority support and exact component-layer sums.
- EJMPolygon: actual sharp odd attainment in the source flat phase U model. All local physical X/Y/Z expectations simultaneously equal binom(2h,h)/4^h for h≥2, and arbitrary flat fiducials with common absolute components cannot exceed it.

The odd optimum theorem proves the local component criterion, so the radius is √3 times this coefficient in the source tetrahedral ansatz. Arbitrary-flat orbit basis identification uses the source mathematical construction; the directly formalized orbit geometry here is the explicit cosine family. No even attainment, entire continuous radius interval, Clifford hierarchy, experimental, or general optimal measurement claim is made by these modules.

[Source](https://arxiv.org/abs/2607.16020v2) · [Combined build](build.sh) · [Importer](Check.lean) · [Fresh receipt](build-receipt.txt) · [Scope audit](scope-audit.md)

Run with a pinned Lean executable via LEAN_BIN and the directory of exact dependency checkouts and prebuilt Lean package libraries via EJM_POLYGON_DEPS. The build validates every git dependency pin and recompiles all local proof sources into a fresh directory. It does not download dependencies.

## Complete sharp optimum formalization

[Integrated actual all-n≥4 theorem](../Pauwels-Gisin-EJM-All-n-Sharp-Global-Radius-Integrated-Lean-20261226/README.md) now proves sharp upper AND attainment for the even and odd cases in the source circuit ansatz, not just the odd case. Whole continuous interval remains separate.
