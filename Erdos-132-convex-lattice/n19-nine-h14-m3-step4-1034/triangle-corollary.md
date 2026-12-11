# Diameter triangle: an inherited cap-forcing corollary

In the fourteen-strict-hull, exactly-nine-distance setting, the complete diameter graph cannot consist of a triangle. This is a consequence of the existing rank-nine cap bound and span10 forcing rule, pinned at commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`.

A diameter has cyclic step at least4. If its step were4, its span10 cap would force two near-full span9 diameters. Together these three forced edges form a path on four distinct endpoints, not a triangle. Thus all three edges of a diameter triangle would have step at least5.

The three cyclic gaps between consecutive triangle vertices are then each at least5, but their sum is14. This is impossible. Accordingly the original182-type necessary three-diameter graph census already contains zero triangles; the verifier confirms that fact.

This paragraph is an explanatory corollary of inherited machinery, not a newly counted graph exclusion or a new finite search. It does not contribute an extra type to the unique step-four path result.
