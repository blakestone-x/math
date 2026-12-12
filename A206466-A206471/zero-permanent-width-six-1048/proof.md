# Exact order-fifteen recurrence for the width-six column of A206472

## Scope and source
Let a(n), n>=1, be the number of (n+1)-by-6 arrays over {0,1,2} whose every contiguous 2-by-2 subblock has permanent zero. This is column k=5 of R. H. Hardin's two-parameter array A206472 (February 8, 2012), whose definition uses (n+1)-by-(k+1) arrays: https://oeis.org/A206472 . Its displayed table gives the eight values used below. We also define a(0)=3^6=729, the unrestricted one-row count.

Theorem. With c_1,...,c_15 equal, in order, to

    55, 978, -78848, 185192, 32350560, -254580608,
    -5080783360, 56605956096, 280495972352, -4555145707520,
    -1650631114752, 144197302616064, -230333727375360,
    -1370695862845440, 3206175906594816,

we have a(n)=sum_(j=1..15) c_j a(n-j) for every n>=15. If using only the canonical n>=1 terms, use n>=16. Moreover 15 is the minimum order of a nontrivial homogeneous constant-coefficient recurrence over Q, even if such a recurrence is required only eventually.

This is a derived theorem for the canonical array column. The exact A206469 page/formula could not be reliably retrieved (including OEIS JSON requests); accordingly this packet makes no claim of comparing its formula or closing a named empirical assertion there. The coefficients were discovered using an exploratory Hankel/Krylov computation; the discovery software is not a dependency. The proof below and checker use only explicitly constructed integers.

## Exact counting representation
For nonnegative entries, ad+bc=0 if and only if ad=bc=0. Therefore the zero-permanent condition depends solely on support. Each nonzero support cell has independently two colors, 1 or 2.

Encode a row support by a mask t in {0,...,63}. Set W(t)=2^popcount(t). Adjacent masks s,t are compatible if and only if

    s & (t<<1) == 0 and s & (t>>1) == 0.

These conditions forbid exactly the two occupied diagonals of every contiguous 2-by-2 subblock. Bits beyond the six-column row cannot intersect s, so no truncation ambiguity occurs. Define M[t,s]=W(t) on compatible pairs and zero otherwise, and v_0(t)=W(t). Appending a row proves by induction that v_n=M^n v_0 counts arrays according to their last-row support. Hence a(n)=sum_t v_n(t), including n=0.

## Upper order bound and all-index propagation
The checker explicitly constructs all 64 states and 441 compatible ordered pairs, computes v_0,...,v_15 in exact integers and verifies every coordinate of

    v_15 - sum_(j=1..15) c_j v_(15-j) = 0.

Multiplying by M^(n-15), then summing coordinates, proves the stated recurrence for every n>=15. No scalar finite-fit argument or assumption about a minimal polynomial is used.

## Minimum order, including eventual recurrences
Construct H=(a(i+j+1)) for 0<=i,j<15. The checker evaluates its determinant with exact fraction-free Bareiss elimination and finds a nonzero integer (printed in replay.txt). As an independent smaller certificate, modular Gaussian elimination yields

    det(H) mod 1000000007 = 481623193 != 0.

Thus H has rank 15 over Q. Suppose there were an eventual nontrivial recurrence of order r<15, written sum_(j=0..r) b_j a(n+j)=0 for all sufficiently large n, with b_r nonzero. Define e(n)=sum b_j a(n+j) for n>=1. Each shifted sequence satisfies the proved order-15 recurrence, so e satisfies it for every n>=16. Its last coefficient c_15 is nonzero. Consequently the recurrence can be solved backwards: a zero tail of e implies successively e(n)=0 for every n>=1.

Applying this identity at n=1,...,15 gives a nontrivial linear dependence among the first r+1 columns of H, a contradiction. This proves the lower bound even for eventual rational recurrences. Together with the explicit recurrence, the minimum order is exactly 15. The same argument works over any characteristic-zero field.

## Canonical comparisons and exact replay
The primary A206472 table's fifth column at n=1..8 is

    7225, 958441, 23707161, 1693734025, 61244865529,
    3420616959081, 144660587865049, 7310031634630729.

All eight match the support construction. As a separate transposition check, counts of 6-by-width arrays for width 2..9 reproduce these values. A literal 729-state ternary-row engine, testing each subblock with its actual permanent product, also reproduces heights 1..5. These tests check the model/conventions, while the vector identity proves the all-index recurrence and the nonzero determinant proves minimum order.

Run `python3 check.py` and compare stdout byte-for-byte with replay.txt. Python 3.10+ standard library only; no SymPy, floating point, network, random choices, external input data or prior packet dependency. Check.py defines the complete coefficient list, matrix construction, exact Bareiss algorithm and independent modular elimination. No result about arbitrary noncontiguous minors or other alphabets is asserted here.
