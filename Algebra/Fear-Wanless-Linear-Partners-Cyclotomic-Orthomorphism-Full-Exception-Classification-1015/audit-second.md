# Exact complementary cold audit — full Fear–Wanless exception conjecture
2026-12-23 UTC. Exact source paper.tex, 16,953 bytes, SHA256 e34c6ade47c226ffb9ad1406a1e421781b8453fdd6adfa5ef6d095cd8450e9a1. **FULL mathematical PASS.**

## Source, prior and coverage
Primary Fear–Wanless arXiv:2101.00859v1 printed p12 Theorem11 Eq10 gives precisely the ten known nonexistence pairs and only possible residual families d>50, q=3d+1 or q=2d+1≡3 mod4. The theorem and explicit conjecture following its proof verified in the source (https://arxiv.org/pdf/2101.00859v1). Thus prior theorem supplies the nonexistence half and all previously covered existence cases. The new combined proof supplies all residual existence cases. It is a full answer to their exception conjecture, not arbitrary prescribed pairs of nonlinear indices. Prior-art gate prior-art.md (2,775B) found no matching later construction or classification but direct archive unavailable; novelty provisional, as manuscript explicitly says.

## Earlier proof unchanged
Full line-by-line subsection extraction from section "An affine geometric cycle of cosets" through the ending of the Frobenius proof is exactly identical (apart from boundary whitespace) to the independently audited 11,199-byte companion manuscript. Receipt the archived earlier partial-result audit. The geometric lemma and all cases q=3d+1 (odd, even exponent divisible by four, even exponent twice odd), q=2d+1 composite d, and prime d but nonprime q (forced char3, nonsquare Frobenius) remain exact. No missing case. If q,d both prime with d>50 then d odd and d≡2 mod3 (otherwise q divisible by3), hence q≡11 mod12. The new ring lemma exactly covers it.

## New six-band periodic proof reconstructed
Let n=12k−1, D=6k−1, k≥1. Positive representatives are 1..D, negatives distinct, plus zero. The odd map c has c0..5=(-1,2,-1,1,-2,1) on positive representatives. Every g_t=x+t c(x) for t=−1,1,3 is odd, fixes zero. The positive bands B0 (j=1..k−1) and Br (j=0..k−1, r=1..5) partition them. Direct expansion gives offsets row −1:(1,−1,3,2,6,4); row1:(−1,3,1,4,2,6); row3:(−3,7,−1,6,−2,8), exactly Eq9. All unwrapped outputs in [-2,6k+2] and none zero (r0 with negative offsets starts j=1; zero modular not reachable since 6k+2<n even k1). Negative -1,-2 fold to 1,2, respectively; excess 6k,6k+1,6k+2 fold to D,D−1,D−2 (n−y). This exhausts endpoints.
Independently enumerated progression images:
- t=−1: B0→B1 minus1; B1→1 plus B5 minusD; B2→B3; B3→B2; B4→B0 plusD; B5→B4.
- t=1: B0→B5 minusD; B1→B3; B2→B1; B3→B4; B4→B2; B5→B0 plusD.
- t=3: B0→B3 minus(D−2); B1→B1 minus1 plus(D−1); B2→1 plus B5 minusD; B3→B0 plusD; B4→2 plus B4 minus(D−1); B5→B2 minus2 plus(D−2).
All exactly match Eq10. Every column partitions positive reps and each row image cardinality equals input. k=1 case B0 empty and all other singleton remains valid, including no endpoint duplication. Therefore signed absolute projection bijective on positives, oddness yields full modular permutation.

As gcd(n,6)=1, θ=g1/2, θ-id=−g_−1/2, θ-id/3=g3/6; verify last coefficient (x+c)/2−x/3=(x+3c)/6. All bijections, and b=1/3 linear orthomorphism because b and b−1=−2/3 units. This is valid over arbitrary cyclic rings of order n=12k−1, not using field division by arbitrary nonzero residues.

Exact equivariance: c(x)=2x iff x=0,±1. On positive reps c=2 means i=1; c=−2 forces i=n−1 (outside), c=1 forces i=(n+1)/2=D+1 (outside), c=−1 forces i=D but D≡5 mod6 has c(D)=1. These computations only divide by 2 (unit). Oddness covers negatives. Unit equivariance of θ implies of c=2θ-id; substituting 1 yields c(u)=2u, so u=±1, and both obvious symmetries. Over prime n the full multiplicative subgroup is of order2 and least index exactly (n−1)/2. Composite rings no false cyclotomic index inference.

## Independent exact arithmetic replay
Separate implementation in native JS checked full-ring permutations, not only positive representatives: for k=1..1000 and t=−1,1,3 enumerate every residue, mark outputs by modular arithmetic in a fresh Uint8Array and reject any repeated image. Then independently check every residue for equivalence of c(x)=2x to x in {0,1,n−1}. Total 24,020,000 element-level checks passed (including composite rings). This supports but is not a dependency of the general arithmetic proof. Manuscript supplemental Python code correctly computes unsigned pair reps and fiber checks.

No mandatory edits. Claim exact full resolution of FW Eq10, internal independent audit, no external peer-review or priority assertion.
