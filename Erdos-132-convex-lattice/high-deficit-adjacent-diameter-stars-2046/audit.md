# 2046 independent mathematical review: FINAL INTERNAL PASS

Scope: all n with h≥4 disjoint nontrivial star components (ordinary edges included) and isolates only in the diameter graph; no cyclic separation. With δ≥p and μ(1)>n, μ(1)+μ(d)≤2n−ℓ−2Σ(t_j−3)₊. When μ(1)≤n one already has two rare lengths. No extension to nonstar forests or δ<p, or external/formal review claim.

angular-rank-powers-0640/adjstars_v1/ exact sha256sum * | sha256sum:
5424086ddc16b8bb93e1b95d1cdbbb136854e4ce2cc2579b4108832db3988425
- theorem.md 4f25ff377ce65b08ff7523163c6aa77b5b9be5a5593c4a7aea3dbaaecdd85651
- verify.py 080cc421e64860b3c1a84091aedc96871b06080270fc62d9da1cfa38587e9e85
- replay.txt c83c8e6297540394059f897d073999394cbe215c4afab871bef6bc89a120c1a5

Cold python3 -IB verify.py | cmp - replay.txt matched exactly. I checked the transfer against the local matching proof M (2008), F1 (2025), including both angle guards, and the owner and pruning arguments of 2043.

## 1. Geometry and transversals

A full active order is formed from a matching transversal by replacing one block of each fork by its two leaves. Neither normal turning nor visibility needs separated components. The active unit candidates at a leaf are restricted to the two flanks of its pivot. The far-side candidate sees the sibling strictly farther: if that candidate is itself a pivot, scan from the nearer end of its own consecutive diameter block. This leaves at most one active unit per deleted leaf. Each inactive site can lose at most one contact plus one extra if supported by consecutive deleted leaves; each such adjacency has a unique possible junction since all unit arcs are positive. Losing ≤|F|+2s<n preserves the actual 1. Rank d′≤d suffices by 2043 §1; the actual counts are never computed on the transversal.

Parallel and opposed are exhaustive after fixing the end with pivot U and facing leaf P. Looking from T′, start at the facing T in either case and scan through P,Q,R. This gives T′Q<T′P and T′R<d. The reflected V scan through Q,P,T gives the other required comparisons. TR is a two-step chord in a transversal; TQ is one in the full list. These bounds apply even in a closed run of forks and h=4. Guard A still gets T as the only possible left extreme if PT′=1, since no nonfacing active side candidate can be farther than T in the required sense and the retained left wing is strict.

## 2. Enlarged Guard B

A marked junction requires a mate of each support, since otherwise the support would give the three-common-points contradiction in M (5). With one nonfacing mate the original argument only needs the other facing mate tight. If both nonfacing mates occur, both supports must be pivots in the parallel form; exchange roles across the vertical axis if necessary to make Yx≤0. With Y=(−d sin ψ,A−d cos ψ), YU≤d gives 2dA cos ψ−dx sin ψ≥1. As d<1 and A≤1 this forces ψ<π/3, strictly, without assuming either YT or YP equals d. Hence tan(ψ/2)·u/w<1 since u/w≤√3. For the second branch, G is at most max(0,b−a/4) by concavity. My 16×16 directed rational enclosure of this factor (enlarged further by taking max with 1/2) times the tangent bound of F1 (C) is <.911. The G product did not use YT=d. The resulting comparison YQ²−YP²<0 rules out YQ=d including ψ=0, δ=p and Yx=0. A reflect-and-relabel step is legitimate because both nonfacing mates were presumed tight.

## 3. Pair counts and disjoint credits

At an empty jump each of up to four exceptional mates in a midpoint witness sees the other support within d by the missing leg and continued active scan. Crossings still confine cut and reciprocal placements to opposite closed lists. If Q reaches the first neighbor left of U, the reverse scan must pass P at a unit. For a cut neighbor, neither adjacent active can serve a second slot. For T′, the other polygon neighbor is either nonactive or strictly past T′ in the scan from Q; in the opposed form this excludes the sibling W. In particular QT′ and PW may both use the high contact PT′ but are different pairs and use different directed slots. No ordinary passing use appears at the split because RT′<d and a cut neighbor on the left cannot reach R through both leaves. Thus the change in neighbor types creates no new one-slot exception and never creates a zero-slot pair.

F1 (8) requires only the target pivot's clipping and the inner side of the facing gap, not uniqueness of the source's mate. Apply it for each possible nonfacing support, in either orientation. F1 (9) is a separate check for a nonfacing extreme: the opposing single or facing target used there still sees Q within d, by nonadjacency or the continued scan. A marked junction with both legs at d now has the correct facing mates by the enlarged Guard B, so the two-support and flank tests of 2000 remain valid. The retained comparisons take the actual facing step, which need not be a full-set position on a clipped arc. This is a geometric comparison, not a selected-site substitution.

At a pivot a single charged twice has both T′ and V as d-targets. Exclude an extra support at either target by the reflected or direct F1 (8) before applying M (5) to a third target. The two cross chords in (2) rule out a middle active, leaving only T,R for the support. The good-to-junction contradiction, retained crossing or empty charged exclusion then applies to each side individually. At a leaf, a seam single also debited in the ordinary slot must use the same procedure with any extra mate at T first removed. At a regular component between two forks the simultaneous matching of 2043 §3 still fixes both facing leaves, independently of adjacent components outside them. No cycles of borrowed degree units remain.

## 4. Two simultaneous requests on one jump

The compression inequality still excludes d against any selected position on the requesting pivot arc, including height zero. A shared cut endpoint can earn two savings, but they are two distinct pivot slots. At a retained jump both end inequalities are ungrouped, so two spares use separate slots. At an empty vacancy two seam demands through junctions must use the same junction and hence the parallel form. Compression makes both ends unused; b≤2,w≤1 with no active halves leaves doubled spare ≥2 except b=2,w=1. In that case the two facing extreme mates force every B neighbor at d to have one of those two supports. Both are excluded by compression, giving deficit 2 at that one junction. It is spent on its home jump only. A third request is impossible. One-demand cases use F1 (13) and the checked owner accounting. Accordingly adjacency introduces no remaining term in the sum.

The angular convexity and two-circle sign test for deleting interior leaves in 2043 do not depend on separation. No cut group changes; the retained d-count is zero if d′ drops and otherwise exactly the new third count. Applying the just-verified adjacent two-edge result before adding the ≤2-per-long-star loss yields the claimed extra subtraction.

Independent check.py 8034666a7a5c663c6305fe8d6fd3e1ce9292a135463f801ebff96fc762be9432. Tested all 3000 oriented block words containing adjacent forks with 4≤h≤7, 24 synthetic contact masks each, reconstructing high blocks and all mutual immediate-flank candidates. Each one-slot pair had its opposite end next to the correct pivot, including 9729 twice-demanded labels. Also checked empty-junction spare inequalities and the rational G product above. Redundant and nonrealizable masks are permitted; no geometric inference rests on exhaustiveness of these checks.

Signed: independent mathematical audit lane, 2026-12-13 UTC.
