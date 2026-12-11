# Minimal orders for the two quaternary recurrences

The orders 4 for A206249 and 15 for A206252 are minimal, even among eventual homogeneous constant-coefficient recurrences over any characteristic-zero field. Apply the [Hankel argument from batch 1046](../../A206466-A206471/zero-permanent-family-1046/minimal.md), using the exact corresponding quaternary recurrences from [this packet](proof.md). Their last coefficients are nonzero. Here the support-site weight is 3 rather than 2; the same subset transform gives both initial Hankel determinants nonzero modulo 1,000,000,007. Each later Hankel matrix differs by an invertible companion shift, which rules out a lower-order recurrence on any tail.

Run `python3 minimal.py` and compare its output to `minimal-replay.txt`.
