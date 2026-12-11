# The five recurrence orders are minimal

For each sequence in [the recurrence proof](proof.md), no homogeneous constant-coefficient recurrence of order smaller than the stated (d) can hold even eventually (over any characteristic-zero field).

Let (H_s) be the (d\times d) integer Hankel matrix with entries (a(s+i+j)), (0\le i,j<d). The exact recurrence holds from (n=d+1) and has nonzero last coefficient (c_d). For every (s\ge1), the first (d-1) columns of (H_{s+1}) are columns 2 through (d) of (H_s); its last column is the linear combination of columns of (H_s) with coefficients (c_d,\ldots,c_1), by that recurrence. The change-of-columns matrix has determinant ((-1)^{d-1}c_d\ne0).

The determinant of (H_1) is nonzero modulo the prime 1,000,000,007 for each width; see [replay](minimal-replay.txt). The verifier computes the same support transfer by a binary subset-sum transform rather than by a pairwise adjacency list, and computes the determinants by modular elimination. Consequently every (H_s), (s\ge1), has full rank over characteristic zero. If some eventual recurrence had order (e<d), then sufficiently late column (e+1) would be a linear combination of columns 1 through (e) in one such (H_s), a contradiction.

Thus the exact minimal orders at widths 3, 4, 5, 7 and 8 are respectively **4, 6, 9, 25, 36**. Run `python3 minimal.py` and compare to `minimal-replay.txt`.
