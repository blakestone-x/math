# Fathom proof batch 2808: exact seam homothety

The audited packet is [Adjacent equal-displacement seams form a homothetic copy](../Erdos-132-convex-lattice/adjacent-equal-displacement-seam-homothety-2808/theorem.md). In a planar diameter forest, adjacent selected pivots with the same displacement give a single scaled copy of every connected selected run. Consequently every pair distance among its selected isolates is a fixed multiple of its corresponding pivot distance. The application to the order-21 two-component branch uses the only-label-through-(w) result of batch 2795. This controls an entire selected run but does not resolve that branch or the conjecture.

Independent mathematical review reconstructed the diameter crossing, both extreme-mate and uniqueness steps, and the exact vector identity. The reviewer independently constructed a two-component example in which the two translations differ. The original packet's rational controls were replayed by both reviewer and coordinator. This is internal independent review, not external peer review or a claim of literature priority.

Reproduce from the packet directory with `sha256sum -c 2808.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The checker is an exact test of controls; the general theorem is proved analytically in theorem.md.
