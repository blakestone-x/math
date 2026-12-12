# Five zero-permanent array recurrences, with one exact support certificate

## Statement and provenance
For w in {3,4,5,7,8}, let a_w(n) count (n+1)-by-w arrays with entries in {0,1,2} for which every contiguous 2-by-2 subblock has permanent zero. The recurrences printed as empirical in OEIS A206466, A206467, A206468, A206470 and A206471, respectively, hold at every n >= d+1, where d is respectively 4,6,9,25,36. With the natural extension a_w(0)=3^w they also hold at n=d. No minimal-order assertion is made.

The coefficient lists in check.py, dictionary C, are part of the exact theorem statement: a_w(n)=sum(C[w][j-1]*a_w(n-j),j=1..d). The five canonical primary pages are https://oeis.org/A206466 , https://oeis.org/A206467 , https://oeis.org/A206468 , https://oeis.org/A206470 and https://oeis.org/A206471 . Their definitions and empirical recurrences are credited to R. H. Hardin, February 8, 2012. The two empirical generating functions in A206466 and A206467 are credited to Colin Barker, June 16, 2018; both are proved below. This is a proof of previously proposed formulas, not discovery of the formulas.

The companion https://oeis.org/A206472 defines the two-parameter array and confirms the contiguous-subblock convention and transposed initial values. A206469 is deliberately omitted: its source was not retrieved reliably. Targeted current web searches for these entry numbers plus proof/recurrence, and main-branch searches in blakestone-x/math and lefttosolve2/open-math-agents, found no prior proof of these recurrences. These bounded checks are not an exhaustive novelty claim. Primary pages still labeled the assertions empirical when checked December 11, 2026.

## Support compression, all widths and alphabets
More generally, use entries {0,...,q}, q>=1. A subblock with entries a,b/c,d has permanent ad+bc. Since entries are nonnegative this vanishes exactly when ad=bc=0. Thus validity depends only on which entries are nonzero, and each nonzero support site independently has q possible values.

Encode a row support by a bit mask t in {0,...,2^w-1}. Adjacent row supports s,t are compatible exactly when

    s & (t << 1) == 0 and s & (t >> 1) == 0.

These are precisely the two diagonal products at every neighboring column pair. Bits outside the row cause no extra restrictions because they cannot intersect s. Put W(t)=q^popcount(t), and define M[t,s]=W(t) if s,t are compatible, zero otherwise. Let v_0(t)=W(t). Appending a row gives v_n=M v_(n-1), and a_w(n)=sum_t v_n(t). This proves the representation for every n by induction, without a fitted recurrence or a conjectural identification.

## Exact finite-to-infinite certificate
Specialize q=2. For each of the five pairs (w,C[w]), check.py constructs all 2^w supports and all compatible pairs directly from the above bit conditions. It computes v_0,...,v_d in exact integers and verifies every coordinate of

    v_d - sum(C[w][j-1] * v_(d-j), j=1..d) = 0.

The respective numbers of coordinates are 8,16,32,128,256. The numbers of compatible ordered pairs are 25,64,169,1156,3025. All residual coordinates are zero. This is an explicitly reproducible finite integer identity, not merely a test of finitely many scalar sequence terms.

Multiplying this identity by M^(n-d), for each n>=d, and summing its coordinates proves the asserted recurrence at every such n. No unproved spectral statement, minimal polynomial, numerical eigenvalue, or interpolation argument is used.

## Generating functions
Let F_w(x)=sum_(n>=1) a_w(n)x^n. The recurrence makes D_w F_w a polynomial of degree at most d, where D_w=1-sum_j C[w][j-1]x^j. Exact convolution of the initial values yields

F_3(x)=x(121+80x-4496x^2+6912x^3)/[(1-4x)(1+4x)(1-11x+16x^2)],

F_4(x)=9x(49+490x-8700x^2+14400x^3+91008x^4-186624x^5)/[(1-21x+108x^2-144x^3)(1+6x-36x^2-144x^3)].

The checker independently multiplies denominator factors and verifies the numerator convolution. Thus the two separately empirical generating functions are also proved.

## Replay and scope
Run `python3 check.py` and compare stdout byte-for-byte with replay.txt. Python 3.10+ standard library only; no network, packages, input files, external certificates, random choices or floating point. Besides the decisive vector identities, the checker compares seven canonical terms per entry, builds independent literal ternary-row transitions for widths 1..5 and heights 1..4, and enumerates all ternary grids of sizes 2x2,2x3,3x2,3x3 using their actual permanent products. These supplementary tests are convention/transcription checks, not the infinite proof. No result for arbitrary (noncontiguous) minors, negative alphabets, minimal recurrence orders, or A206469 is asserted.
