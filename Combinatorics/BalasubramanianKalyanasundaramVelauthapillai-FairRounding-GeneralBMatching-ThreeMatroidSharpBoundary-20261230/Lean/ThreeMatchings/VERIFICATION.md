# Source and importer replay

The root reconstructed exact frozen source chunks, checked their SHA256, and ran a new clean named-module build and separate importer under Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), ordinary pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 51 declarations passed with standard axioms (or fewer); 102 source/import axiom reports matched. No warnings, admissions, unexpected axioms or custom overlays. The combined proposition includes the actual Mathlib matroid objects, capacity-one block independence, all-half vector equal to the average, actual convex hull membership, and universal one-color loss. This covers the lower theorem, not the general upper algorithms.

Exact SHA256:
cec69cc0db0d937abba7cd364860355dd36e96a5f323a10f4705a22bb04112cd  ThreeMatchings.lean
414363ad4843759d3c80165064e960a6c25e0a95c35628ef92b90451fd8bc48f  Check.lean
eb7a2da03e5e68aeca9c5163fc3dc413e9e5f243a3b33d9302df866a333266d8  build.sh
43d72cfaaae2b8126a23a5e30484cf068d781d54cb43675863bb9028a7b8022c  replay.log
