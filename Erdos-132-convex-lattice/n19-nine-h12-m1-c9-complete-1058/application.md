# Exact balanced h12 application: thirty C9 masks, including two new masks

In a nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and unique diameter06, the two full d-masks in `cases.json` are impossible. They are raw767-census indices68 and557, source terminal labels353 and59 respectively. Deleting6 in the first case or0 in the second leaves a diameter C9 and two extra strict hull sites with no d-neighbor in that core.

Deleting that endpoint removes the only lengthD. The eleven remaining hull sites are still strict extreme vertices and determine at most eight distances; their C9 makes d their diameter. The theorem in `theorem.md` permits at most ten such points, a contradiction. No leaf/contact hypothesis is needed.

`union-cases.json` also contains the earlier C9 witnesses. Its thirty distinct full masks comprise the sixteen two-singleton masks, twelve additional one-contact masks, and these final two zero-contact masks. Overlapping witnesses are deduplicated by exact full mask, not by source terminal name. The thirty are disjoint from the two earlier C11 masks(raw131,179). Thus there are thirty exact C9 exclusions plus two separately proved C11 exclusions; this is not a complete balanced h12 closure and no denominator for all unfinished searches is asserted here.

Run `python3 verify.py`. It regenerates the767 full balanced necessary masks at threshold13, verifies all thirty full edge sets and the unique diameter, and checks every indicated nine-cycle, convex hull order, deletion, two extra sites and exact parent sets. It asserts the two new zero-contact masks and literal union disjointness. Source terminal labels are mapping metadata, not proof inputs. The unchanged n12 generator was independently audited in1043, commit50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`.

No unfinished rank search, budget cutoff, or floating calculation is used as an exclusion. The geometric component proofs are explicitly linked in the synthesis; the local witness checker alone does not establish them.
