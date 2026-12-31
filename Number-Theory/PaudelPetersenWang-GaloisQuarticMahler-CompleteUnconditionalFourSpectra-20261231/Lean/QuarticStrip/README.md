# Quartic Mahler squarefree strip and positive-offset trace arithmetic (Lean)

The module proves two finite arithmetic components of the complete unconditional Galois quartic Mahler spectra result.

- `spaced_finite_card`: actual finite points in a closed interval of width W having pairwise spacing at least δ>0 have cardinality at most 1+W/δ, proved by injection into floor bins.
- `reduced_ratio_injective` and `reduced_ratio_spacing`: for reduced pairs (N,p) with positive N bounded by 2R, the map p/N is injective and distinct fractions differ by at least 1/(4R²).
- `strip_ratio_radius`: from |d p²−λ N²|≤R/T, d>0, λ≥1, N≥R>0, T>0, it follows that |p/N−√(λ/d)|≤1/(RT√d).
- `strip_fixed_d_count`: the actual finite set of coprime pairs in the short strip with R≤N≤2R has cardinality at most 1+8R/(T√d). `strip_total_coprime_count`: summing actual triples with 1≤d≤D gives D+16R√D/T, using proved inverse-square-root telescoping. Neither result assumes a sieve count.
- `offset_norm`, `offset_trace`, `offset_spacing`: for a²B+h=dp² with positive integer a,p,B,d,h and h≤4, the positive conjugate α=(Ba+p√(Bd))/2 has norm −hB/4, B a<α≤Ba+1, and for two solutions with increasing a their ratio satisfies (h/2)(u+1/u)∈ℤ. This gives u≥2.
- `positive_offset_card`: with X≥1, for each fixed positive B,d and h∈{1,2,3,4}, at most two positive integer pairs (a,p) with X≤a≤2X satisfy a²B+h=dp². No parity, squarefree or coprimality requirement on B or d. This is the positive-offset counterpart of the previously formalized negative-offset Pell argument.

The p|N branch, full strip density limit, field construction, discriminant and global Mahler spectral claims are not formalized here. This module proves the difficult coprime large-square strip count and positive-offset fixed-fiber bound.

## Reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN to a built checkout including Mathlib.Tactic, run `bash build.sh`. Author source pass 17 declarations, exit 0, no warnings, exactly propext, Classical.choice, Quot.sound. Independent named module/import checker reproduces all reports. No sorry or native_decide.
