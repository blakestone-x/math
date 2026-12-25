# WWY unequal-diagonal exact algebra — modern Lean source build and standalone importer PASS

25 December 2026. The mathematical source is the dual-audited exact v2 manuscript (pre-publication revision), 27147 bytes SHA256 fd8f562ba5e3d5d15861126bafd357c797b06972abb1c8e6cc2341950696da5a. The formal component covers its crucial unequal-diagonal algebra in Section 4, equations (11)–(13), not the entire graphon proof or its Petrov/Walsh/classification dependencies.

## Exact modern source artifacts

The exact public source basenames and author-compile hashes are:

| Basename | Bytes | SHA256 |
|---|---:|---|
| WWYUnequalDiagonal.lean | 18313 | e40a67269d137744e1c3142353b66ec48f3cf2e342e0e063ac4cc3b7657455e1 |
| WWYBalance.lean | 3094 | 7c4c72c637d20e53723d31a1e955fadbb713956d110173c16283a6eff22bcad8 |
| Check.lean | 366 | 73d2b3336dc47dece4ef18c794c1c388be34efeed3ea949c847e3839be1719d4 |
| build.sh | 1647 | c1186ffd4bf57001298732a37bd786e132e661b9d30905c8bf5ad70d11736240 |
| lean-toolchain | 29 | 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76 |
| lakefile.lean | 232 | dd6f25536394fa37eb8fd0c75c6d748c250389daf7d3525835f8a1782e19bb17 |
| lake-manifest.json | 3186 | 81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0 |

The exact modern author-compiled objects SHA256 are WWYUnequalDiagonal.olean 2015c2ba3fd48307de99f286e07aa6e8e9e6398a60c1f64387498935e0146578 and WWYBalance.olean 3fb743c87edd1b576cc881e83160ee23a713ef75cd034fc4c57ea9b9c2ea058c. Both source files were searched for sorry, admit, axiom: zero literal word matches. All formal polynomial identities are verified by the kernel; SymPy generating the coefficient lists is not a trusted part of the proof. U and R positivity uses two explicit positive coefficient forms each: shift t−1 for t≥1 and Bernstein-like nonnegative powers of t−9/25 and 1−t on [9/25,1). The quotient identity is direct polynomial identity and avoids division by 1−t, including t=1.

## Actual verified propositions

The standalone importer printed precisely:

    WWY.U_pos (t : ℝ) (ht : 9 / 25 ≤ t) : 0 < WWY.U t
    WWY.R_pos (t : ℝ) (ht : 9 / 25 ≤ t) : 0 < WWY.R t
    WWY.quotient_identity (t : ℝ) :
      WWY.U t ^ 2 - WWY.V t ^ 2 * WWY.C t = (1 - t) ^ 3 * WWY.R t

    WWY.unequal_diagonal_lt_one (t c : ℝ) (ht : 9 / 25 ≤ t)
      (hh : 0 < 2 * t ^ 2 + 2 * t - 1) (hcpos : 0 < c)
      (hc2 : c ^ 2 = WWY.C t) (hone : t < 1) :
      WWY.edge t c ^ 3 < WWY.triangle t

    WWY.unequal_diagonal_gt_one (t c : ℝ) (ht : 9 / 25 ≤ t)
      (hh : 0 < 2 * t ^ 2 + 2 * t - 1) (hcpos : 0 < c)
      (hc2 : c ^ 2 = WWY.C t) (hone : 1 < t) :
      WWY.triangle t < WWY.edge t c ^ 3

    WWY.unequal_diagonal_nonforcing (t c : ℝ) (ht : 9 / 25 ≤ t)
      (hh : 0 < 2 * t ^ 2 + 2 * t - 1) (hcpos : 0 < c)
      (hc2 : c ^ 2 = WWY.C t) (hne : t ≠ 1) :
      WWY.triangle t ≠ WWY.edge t c ^ 3

    WWY.balanced_split_mismatch (t c α : ℝ) (ht : 0 < t)
      (hne : t ≠ 1) (hh : 0 < WWY.splitweight t) (hcpos : 0 < c)
      (hc2 : c ^ 2 = WWY.C t)
      (hbal : α * (WWY.splitrow t - WWY.hc t) = (1 - α) * (t ^ 3 - WWY.hc t)) :
      α * WWY.hc t + (1 - α) * t ^ 3 ≠
       (α ^ 2 * ((1 + WWY.splitweight t) / 2) + (1 - α) ^ 2 * t +
        2 * α * (1 - α) * c) ^ 3

The final directly weighted statement has exactly the algebraic premises of the genuinely unequal-diagonal balanced split, without assuming α=N/H or t≥9/25. Both are derived by the verified companion. splitweight=(2t²+2t−1)/3, splitrow=(1+3 splitweight²)/4, hc=t(t+1)/2 and C=(1+t+t²)/3. The conclusion is actual row-average triangle integral not equal to cube of weighted edge density. The signed version for both sides of t=1 is also machine checked separately.

## Toolchain and actual commands

Lean 4.30.0-rc1 official Linux binary, commit 714601baf118066cbf3f282361339c6d06665b2a; a pinned compiled dependency cache was used. Independently confirmed every git HEAD of these dependency directories matches:

    Cli f7d0ca7c926cdde0562af20394dd25d028b839a5
    LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
    Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
    aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
    batteries bf597c77bf9b8e66720d724928207f5911533113
    importGraph 4411c5f89c797401c609b3a946c8874569e69731
    mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
    plausible 264309b5c0c10e569025a53ab6440a45c03133e4
    proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf

D was the author's local source directory; T and M were the pinned binary and dependency directories. Actual exact commands, executed serially and with no concurrent Lean compiler:

    export LEAN_PATH="$D:$(printf '%s:' "$M"/*/.lake/build/lib/lean | sed 's/:$//')"
    "$T/lean" -j1 --root="$D" -o "$D/WWYUnequalDiagonal.olean" "$D/WWYUnequalDiagonal.lean"
    "$T/lean" -j1 --root="$D" -o "$D/WWYBalance.olean" "$D/WWYBalance.lean"
    "$T/lean" -j1 --root="$D" "$D/Check.lean"

All three returned EXIT0. Logs build3.log, balance2.log, check.log in D. Every report listed only [propext, Classical.choice, Quot.sound], no sorryAx or new axioms.

First module reports (7): U_pos, R_pos, quotient_identity, edge_triangle_identity, unequal_diagonal_lt_one, unequal_diagonal_gt_one, unequal_diagonal_nonforcing. Second reports (9): splitrow_factor, unsplitrow_factor, split_pair_mean, crossweight_separation, admissible_lower, alpha_from_balance, edge_from_balance, triangle_from_balance, balanced_split_mismatch. Standalone importer reports (3): balanced_split_mismatch, unequal_diagonal_lt_one, unequal_diagonal_gt_one. Thus 16 author reports plus 3 import reports, each standard only.

The earlier legacy version 18239 bytes SHA9f1d3177... did compile but modern importer rejected its non-module object. The present verified exact modern source diff changes only module/public-import/expose declarations and independently recompiles all proofs; modern importer succeeds. Earlier failed draft had four ordinary elaboration errors fixed; there are no placeholders in the successful source.

## Public replay

From a clean public checkout of the formal folder, use the provided lean-toolchain, lakefile and pinned lake-manifest. With Elan installed, fetch and build/cache locked Mathlib dependency objects (e.g. `lake exe cache get`, plus missing targeted modules if the cache is incomplete). Run `bash build.sh`. Wrapper verifies every dependency git HEAD, builds proof objects in a fresh unique directory from the two exact source files serially, then executes the actual modern standalone Check.lean. Existing compiled pinned dependency caches may be shared by setting WWY_DEPS and LEAN_BIN; no author theorem objects may be copied. The wrapper itself has not yet been run on a public checkout. This receipt proves author-side actual exact modern source+standalone importer success and is not evidence of independent replay or public build until those occur.

This records the author's exact local compile, not an independent public replay or external review.