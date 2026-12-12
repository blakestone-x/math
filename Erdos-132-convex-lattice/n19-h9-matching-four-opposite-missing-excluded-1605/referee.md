# Independent internal audit

Pass for the opposite-missing four-mark branch as stated. No other four-mark pattern or entire matching branch is asserted closed.

The separate fixed-center enumerator, independent-masks.py, first pins three opposite diameter edges, builds only compatible extensions, and seeds each forced four-mark pattern before extending it by other hull marks. It reproduces both mark ledgers, including the 29 labels excluded by the endpoint bound. Run python3 -I -B independent-masks.py and compare the first two lines of replay.txt.

Verified the inversion by identifying the noncrossing solution as a disallowed alternative and deriving the order of the two low gaps; at equality the paired reflections are coordinate symmetries of the center set, not of the remaining sites. The three-direction bound on the diameter uses only the six centers. Batches 1430 and 1457 give at most four occupied junctions in the induced matching, so a seventh boundary site must fall outside the six open minimum-separation balls and be a single. Extra spoke candidates are independent necessary tests, not simultaneously counted sites.

Checked the two collar color bounds: all selected boxes have diameter below the minimum separation; the graph includes every distinct feasible pair, retaining unit possibilities between two doubles. One off-axis junction needs six more boundary sites. With no off-axis effective junction, the other axial junction is too far away and the spoke count instead requires nine singles. The reported four and eight colors suffice; color optimality is irrelevant.

Cold builds of both frozen C++ sources with assertions and undefined-behavior sanitizer reproduced the entire replay, including all 27 unequal and 36 equal primary modes and both color covers. This is internal verification, not peer review.
