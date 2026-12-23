# Independent cold mathematical audit — complete Fear–Wanless exception classification

**PASS**, internal AI mathematical review, not external referee or Lean. Exact integrated final TeX 16,953 UTF-8 bytes SHA256 `e34c6ade47c226ffb9ad1406a1e421781b8453fdd6adfa5ef6d095cd8450e9a1`. I previously audited the geometric-cycle/Frobenius note and independently derived the six-periodic safe-prime construction from its claim before reading the integrated manuscript. Here I checked the complete exact frozen TeX, including the stronger all-cyclic-ring unit-equivariance assertion.

## Exact primary source and dependence
Fear–Wanless, *Existence results for cyclotomic orthomorphisms*, arXiv:2101.00859 PDF p12, Thm11/eq(10), lists ten exceptional pairs (2,1),(3,1),(3,2),(4,3),(5,2),(5,4),(7,2),(7,3),(7,6),(13,4), with further possible exceptions d>50 for q=2d+1≡3mod4 or q=3d+1. Immediately after theorem they conjecture no additional exceptions. Section5 repeats outstanding cases. They explicitly proved finite exceptions via earlier theorem/check, so integrated theorem uses that prior proof for necessity and all prior covered sufficiency, not recapture of finite computation. The proof does not claim more general Evans arbitrary nonlinear prescribed indices.

## Previous sections in exact integrated text
The H coset geometric cycle proof and three cases are reproduced mathematically unchanged from independently audited partial 11,199-byte TeX SHA02a9f7bc5bccd956cc99eff58218a676ea276be9db53261f1073ce34066e55ee. Center exclusion bound strict (s−1)h²+h+1<q; h≥4; each slope b_k distinct, b1=0,b2=1, no b_k=r. Identity (6) cycles H coset image sets with exterior linear bijection. H-equivariance exact by single multiplier fiber, because distinct multipliers rζ+r(1−ζ)c/v_i, none exterior r. For q=3d+1 all odd q h6, even q=2^(2u) h5 if u even or h=(2^u+1)/3 when u odd≥5; bounds strict. q=2d+1≡3 mod4 d composite, h6 if 3|d or least prime factor 5≤h≤√d otherwise, strict. Prime d with nonprime q=p^e factorization forces p=3; a nonsquare θ=a x³, b1 and nontrivial square b≠0,1 additive difference maps with trivial kernels, exact subgroup ±1 by x² multiplier. All these scope checks remain valid.

## Exact new periodic lemma
Residual prime q=2d+1, d prime>50 implies d odd, d≠1 mod3 (else q divisible3), hence d≡5mod6, q=12k−1.
Stronger new lemma all cyclic rings n=12k−1, k≥1, D=6k−1. Every nonzero residue has unique signed representative ±i, 1≤i≤D. Define odd c by positive residue classes mod6 vector (−1,2,−1,1,−2,1), c0=0, odd extension. For t∈{−1,1,3}, g_t=x+tc is odd fixing0. Need exactly one distinct nonzero pair image for each positive representative.

Verified all offsets (Table9) directly in input order r=0,…,5:
- −1: (1,−1,3,2,6,4);
- +1: (−1,3,1,4,2,6);
- +3: (−3,7,−1,6,−2,8).
B0 j=1..k−1, others j=0..k−1. Every actual unwrapped value between −2 and 6k+2, none zero; interval ⊂(−n,n) including k1 since n11, max8. Folding −1,−2 to1,2 and 6k,6k+1,6k+2 to D,D−1,D−2 valid. Match Table10 by independent residue counts:
t−1: B0 yields B1 minus1, B1 gives1 plus B5 minus D; B2→B3, B3→B2; B4→B0 plus D; B5→B4. Exactly all six bands and exceptional1,D once.
t+1: B0→B5 minus D; B1→B3; B2→B1; B3→B4; B4→B2; B5→B0 plus D. Last 6k folds D, filling missing highest B5.
t+3: B0→B3 minus D−2; B1→B1 minus1 plus D−1; B2→1 plus B5 minus D; B3→B0 plus D; B4→2 plus B4 minus D−1; B5→B2 minus2 plus D−2. Each set cardinality equals input length; every band and exceptional element filled once. k1 B0 empty and removed singleton sets empty, all expressions still correct. Therefore all g_t permutations.

Since gcd(n,6)=1, θ=g1/2, θ−id=−g−1/2 and θ−id/3=g3/6 bijections over ring. b=1/3 linear permutation and b−1=−2/3 unit, so linear partner an orthomorphism as required. Ring claim does not incorrectly assert field structure for composite n.

Exact ±1 equivariance stronger than prime-safe-group argument: c(x)=2x modulo n has exactly x=0,±1. For positive i, four possible c values 2,−2,1,−1 yield unique solution representatives 1,n−1,D+1,D since 2 invertible; only1 lies in positive range and has correct c, and D has c(D)=1 rather than−1. Oddness extends to negative representatives. Every equivariance unit u of θ also for c=2θ−id, so plugging x=1 forces c(u)=2u hence u=±1, both actually equivariant. For prime n, whole multiplicative equivariance subgroup therefore order2, exact least index (n−1)/2. No necessity of d prime for periodic lemma. All residual safe-prime cases covered; conjunction with exact prior and partial construction gives full if-and-only-if ten exceptions.

The supplemental Python replay is a valid independent arithmetic check format (not needed in symbolic proof); the finite loop checks pair-image set equals range with exactly D images, and unit-independent equation fiber. I did not rely on that code. No mathematical gap found. External archive search remains incomplete, as manuscript states; priority is provisional. No claim of external peer review.
