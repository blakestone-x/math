# The sharp volume of clean lattice tetrahedra: Duong's two conjectures

A clean lattice tetrahedron with `k > 0` interior lattice points has normalized volume at most **(12k+8)**. Equality is achieved by precisely one unimodular equivalence class, represented by (T_{2k+1,4k+3,12k+8}). Its interior lattice points are collinear on a line containing no vertex for (k>1).

This answers both conjectures of [Duong (2008), §9](https://arxiv.org/abs/0804.2910). The 2005 Oberwolfach report of Pfeifle, Duong, Haase and Reznick stated the volume bound and proposed the Dedekind-sum framework, while expressly leaving completion of that argument for later work. A 2017 Oberwolfach report again formulated the bound and uniqueness as conjecture. The proof here completes the problem using explicit Dedekind-sum estimates and an exact finite certificate. It does not truncate the volume parameter: every potentially violating clean tetrahedron belongs to a finite collection of affine progressions on which the interior count is exactly linear.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact certificate](effective.cpp) and [output](effective.log)
- [Verification record](VERIFICATION.md)

Run the certificate with assertions enabled:

```sh
g++ -O3 -std=c++17 effective.cpp -o effective
./effective
```

The 2005, 2008 and 2017 proposed extremizers are shown explicitly to be the same unimodular class.


[Lean extremal construction and residue-family arithmetic (40 declarations)](Lean/DuongFamilies/README.md). The global bound and exhaustive classification are the separate exact certificate above.
