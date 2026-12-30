# Verification record

The exact frozen theorem and proof received two independent mathematical audits. Both checked the literal ordered-subset source model, all external-gap cases of the queue-1 synchronization, the comparisons and both nesting tests, the common order of all private strands, and the two-vertex feedback set certificate. No arbitrary-poset assumption is made.

Source and prior review: the actual WG2025 preprint §7 and Pupyrev's live open problem list were checked. The earlier independent-prescription FPT algorithm in this repository parameterizes the number of omitted spine vertices (unbounded in the present proof), unassigned edges and page count. An exact-title and source-code search of the repository, current literature and the 14,045-entry WRS index revealed no corresponding bounded-feedback, fixed-queue hardness result. Opatrný's Betweenness result and ordinary Queue Layout Extension are credited.

Run `python verify.py` using Python 3. The checker enumerates all 1,440 local test permutations, 762 candidate gate paths (up to eight blocks), and constructs 100 deterministic seeded satisfying global instances, verifying 1,673,539 edge-pair comparisons, plus the explicit feedback-vertex certificate. See the captured output. These finite tests complement but do not replace the general reduction.

The manuscript was built in two clean TeX passes and all pages visually checked.
