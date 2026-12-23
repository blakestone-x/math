# Lean-verified alternative quadratic lower witness for zero-sum arithmetic progressions

**Priority credit:** Zixuan He, *A uniform quadratic threshold for zero-sum arithmetic subsequences*, [WRS-P008712-v1](https://worldresearchstate.com/research/papers/WRS-P008712/v/1/), first published December 13, 2026 (historical version DOI [10.5281/zenodo.25145335](https://doi.org/10.5281/zenodo.25145335)), already established the same quadratic-order theorem for all fixed positive alphabet pairs. This packet is an independent **alternative construction and its formal verification**, not a first resolution. He uses period k and a 2-adic cyclic-coset construction; our period k+1, contiguous negative interval and elementary gcd bound are materially different. No improvement of He’s leading constant or first formalization priority is asserted.

This formalizes the alternative lower-bound construction in [the CHM/Sun mathematical manuscript](../) (Caro, Hansberg, Montejano Conjecture 5.6; Sun Conjecture 1.13, arXiv:1907.06623). The earlier periodic construction / good-shift method is credited to Sun; the proof alters the deficit and uses the exact gcd obstruction to avoid any arithmetic shift condition.

**Actual ordinary Lean 4.19.0 kernel compilation:** both final priority-credited source modules passed on 23 December 2026 (exact timestamps and hashes in the final compiler receipts) in a newly recovered official pinned dependency environment. The final named propositions print only the standard Lean axioms `[propext, Classical.choice, Quot.sound]` (the elementary `gcd_bound` uses only `[propext, Quot.sound]`). No native proof, placeholder, custom axiom or assumed finite catalog is used.

## Exact scope

`CHMQuadratic.divisible_balanced_zero_sum_ap_avoiding` takes natural positive r,s,k with r+s dividing k. Define

- t = max(r,s), l = s*k/(r+s), A = l−t, S = s+(r+s)*t;
- n = (r*(k+1)+S)*(A/S), with natural integer division.

Assuming S≤A, the actual theorem constructs a function f : Nat → Int, gives n>0, verifies f(j) is −r or s for every j<n, verifies the exact sum of f(j) over j=0,…,n−1 is zero, and proves for **all** starting positions u and positive steps d with u+(k−1)*d<n that the exact sum of f(u+i*d), i=0,…,k−1, is nonzero.

`CHMQuadratic.divisible_quadratic_lower_witness` assumes the explicit sufficiently-large condition k≥2*(r+s)*(t+S) and proves the same actual witness **together with** the exact polynomial inequality

```
r*s*k*k ≤ 2*(r+s)*S*n
```

This gives a positive uniform quadratic lower constant for each fixed pair r,s, independently of any prime-gap or good-shift assertion. The formal proof includes orbit injectivity, residue class counting, period multiplication, the elementary divisor obstruction, exact sum conversion, termination at the prescribed length, and the balancing tail. The stronger asymptotic leading coefficient and the previously known quadratic upper bound are explained in the linked mathematical manuscript; neither the asymptotic sharp constant nor the external upper-bound theorem is formalized here. No claim concerning Sun's separate bounded-good-shift problem, optimal leading constant, or external peer review.

## Reproduce from clean source

Run `bash build.sh` with official Lean 4.19.0 commit 6caaee842e94 and pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. The exact `lake-manifest.json` locks every transitive git dependency. The script verifies payload SHA-256 and retrieves the official dependency cache, then compiles both new proof modules into a fresh local output directory. The source/object hashes are evidence from the actual author replay, not distributed precompiled objects. An independent verifier also recompiled both exact final entered source files into an empty output directory, without reusing author CHM objects, and obtained matching object hashes and standard axioms (11:46:29 UTC; see `independent-final-kernel-replay-1146.log` and `Independent-Source-Scope-Audit.md`). This is independent local kernel replay, not external peer review.
