# Lean verification of the new arbitrary-product fault-tolerance components

[SpannerProductFault.lean](SpannerProductFault.lean) imports the previously verified [SpannerFault.lean](SpannerFault.lean). Both compiled using the official Lean 4.37.1 distribution commit 6be762c4573d467cf3159beda61a8e74cc269a36. Actual clean predecessor build plus new source invocation passed for the author, two nonauthor independent reviewers, and the coordinator; another reviewer checked statement fidelity and the new source using an existing import (write restrictions prevented a clean rebuild for that reviewer). The nine new named declarations report only standard Lean foundational axioms or none. No proof placeholders or additional axioms. [Exact transcript](verification-product.log).

### What is formally proved
- `progress_state_injective` and `equal_control_states_equal_executed`: equality of tuples along fixed simple paths in dependent factor types implies equal progress and executed elementary-move sets.
- `product_cyclic_control_disjoint`: the earlier cyclic interval separation theorem applies to actual tuple progress when the exact cyclic schedule membership holds, even with unequal proper positive prefix lengths.
- `parked_not_all_paths`, `different_parked_controls_disjoint`, `distinct_prefix_intersection_start`: unique off-geodesic parking coordinates separate parked stages and prefixes; different single-coordinate prefixes intersect only at start.
- `zero_path_prefix_is_start`, `early_destination_sole_factor`, `direct_repair_disjoint_parked`: the early-destination exception requires precisely one differing control coordinate, and its direct path stays separate from other parked control stages.

The analytic theorem supplies the route construction, schedule-membership hypotheses, graph adjacency, physical paths, full cross-stage checks, data-catalog coverage, and asymptotic degree. Those are not asserted completely formalized here.

### Reproduce
Download the official release and verify SHA-256 as in [the earlier verification](Lean-VERIFICATION.md). In an isolated directory put the archive, extracted toolchain, exact SpannerFault.lean, SpannerProductFault.lean and [verify-product.sh](verify-product.sh); run `bash verify-product.sh`. The script recompiles the predecessor from source before checking the new file. No Mathlib or network required after extraction. New source SHA-256: `5f05bf1b89d50815d83a31adb71343a00967d52879397db2e25235eb7c272437`. The archive is not included.
