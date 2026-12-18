# Exact enumeration for the striped five-cell grid

The two rows have signs (−,+,empty) and (−,+,−). For this signing we give a closed algebraic generating function for distinct permutations, and its exact leading ratio to marked plots. At size nine there are 74,623 distinct permutations. This is a different class from the other [exterior-leaf signing](../five-cell-exterior-leaf-exact-enumeration-3734/theorem.md).

- [All-size proof, formulas and complete cube ledger](theorem.md)
- [Cold audit and exact replays](audit.md)
- `node cube-check.js`: exact checks of all face series through degree 12.
- `g++ -std=c++17 -O3 direct-small.cpp -o direct-small && ./direct-small`: direct enumeration through size 9.
- `python3 check-series.py`: independent rational series expansion.
