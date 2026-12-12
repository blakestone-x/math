# Exact bands in fixed-count rook mobility

[OEIS A278215](https://oeis.org/A278215) asks for the largest number of legal origin–destination moves by exactly k same-color rooks on an n-by-n board. These results give three exact portions:

- For 0≤k≤n the optimum is 2k(n−1): each rook individually cannot exceed 2(n−1), and distinct rows and columns realize the bound.
- [Sparse extra-rook band](sparse.md): exact formula at k=n+t when 1≤t≤n and 3 floor((t−1)/2)≤n−1. The formula accounts for empty lines and lines containing more than two rooks rather than assuming these do not occur.
- [Dense band and counts](dense.md): exact formulas and extremizers near a filled perimeter, as well as the large-board maximum plateau from batch 963.

Replay each of python3 sparse.py and python3 dense-check.py. For a second exact finite check compile and run c++ -std=c++20 -O3 fixed-count.cpp -o fixed-count && ./fixed-count 8. Its states track the prefix row union, the suffix row union, and the selected number of rooks. For fixed k it minimizes the exact boundary-prefix cost. The output columns for k≥n include the ideal degree-at-most-two sparse expression and the difference: for example n=8,k=16 gives 148, not the extrapolated 144. Thus the sparse proof's valid range cannot just be dropped. The finite verifier does not enter the proof of the stated infinite ranges.
