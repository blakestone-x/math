# Near-linear counting bounds for convex polyiamonds by area (A096004)
Candidate elementary result; novelty provisional (22 December 2026). Let c(k) count noncongruent convex polyiamonds made of k elementary triangles. For absolute constants c,C>0 and all k≥3,
 c φ(k) ≤ c(k) ≤ C k²/φ(k),
hence c' k/loglog(k+3) ≤ c(k) ≤ C' k loglog(k+3), and log c(k)/log k→1.
This gives a growing lower bound far stronger asymptotically than the unproved sqrt(k)/3 assertion in OEIS A096004. No claim of that exact finite bound for every k, no packing assertion.
Primary parametrization Roldán arXiv:2612.12915v1 §2.1 (classical), Walter Trump 2025 https://oeis.org/A096004/a096004.pdf §1, Boddington OEIS https://oeis.org/A096004. Targeted search on A096004 and convex polyiamonds area asymptotic 22 Dec found no matching two-sided bound; Trump PDF no 'asymptotic' or 'lower bound' finds; novelty provisional.

1. Parametrization and canonical count. Valid integer quadruples (s,t,a,d) satisfy s,t≥1, 0≤a,d≤min(s,t), 2st−a²−d²=k. Boundary oriented side tuple (a,s−a,t−d,d,s−d,t−a), each nonempty convex lattice region; Roldán §2.1 proves congruence iff dihedral orbit. At most 12 quadruples per congruence class. Every shape has a representative with s≤√k: the six adjacent-pair sums around the tuple are s, s−a+t−d, t, d+s−d=s, s−d+t−a, t (repeated). Any adjacent sum may become s under a cyclic shift. Choose a cyclic shift whose first adjacent-pair sum is the minimum of the three values s,t,s−a+t−d, ensuring s≤t. If s>√k, put a=s−u,d=s−v,t=s+w with u,v,w≥0. Then k=2s(u+v+w)−u²−v²≥s(u+v+w) (because u,v≤s). The adjacent-pair sum h=(s−a)+(t−d)=u+w+v is positive when k>0, and h≤k/s<√k; rotate by one place. No need preserve s≤t afterward.

2. Congruence count. Let N_m(k)=#(a,d) mod m with a²+d²≡−k (mod m). For m odd with gcd(m,k)=1, CRT and finite-field quadratic character give N_m=m∏_{p|m}(1−χ_p(−1)/p)≥φ(m). For each prime p unit target b, # mod p = p−χ_p(−1): for b≠0, count (u,v) with u²−v²=b by factorization (u−v)(u+v)=b yields p−1, hence ∑_{u}χ(u²−b)=−1. For sum of squares use χ(b−u²)=χ(−1)χ(u²−b) and include zero roots. Unit solution has at least one coordinate nonzero mod p; at each lift p linear choices, giving p^{e−1}(p−χ(−1)). For the lower bound take odd m with gcd(m,k)=1 and m≤X=√(k/2), m≥X/2 (exclude m=1 when necessary). Each residue pair represented 0≤a,d<m. At least one is nonzero. Flip the least nonzero coordinate x→m−x; this is a fixed-point-free involution toggling a²+d² parity and preserving congruence. Exactly half give k+a²+d² even, hence t=(k+a²+d²)/(2m) integer and t≥k/(2m)≥m. All yield valid quadruples with s=m. Count distinct quadruples across all m, then divide by 12, obtaining c(k)≥(1/24)∑_{X/2≤m≤X,(m,2k)=1}φ(m).

3. Uniform weighted coprime average. Put Q=2k, A=φ(Q)/Q. For real Y≥1,
 ∑_{Y/2≤j≤Y,(j,Q)=1}j = (3/8)A Y²+O(τ(Q)Y).
Indeed for each d|Q apply inclusion-exclusion to multiples j=dℓ; the triangular sum is (3/8)Y²/d+O(Y), including d>Y for which main≤Y. Thus expanding φ(m)=m∑_{e|m}μ(e)/e,
 ∑_{X/2≤m≤X,(m,Q)=1}φ(m)
 = ∑_{e≤X,(e,Q)=1} μ(e)∑_{X/(2e)≤j≤X/e,(j,Q)=1}j
 = (3/8)A X²∏_{p∤Q}(1−p⁻²)+O(τ(Q)X log(2X)+AX).
The Euler product≥1/ζ(2), τ(Q)=Q^{o(1)}, A≫1/loglog(Q+3); the error is uniformly o(AX²) as k→∞. A≥(1/2)φ(k)/k, X²=k/2, proving c(k)≫φ(k). Finite small k handled by adjusting absolute c (all positive).

4. Uniform upper bound. For odd p^e, set h=min(e,v_p(k)). If p≡1 mod4, lift a square root i of −1 by Hensel and apply invertible linear map (a,d)↔(a+id,a−id). For u v=−k, each class v_p(u)=j<e contributes ≤p^e(1−1/p) if j≤h, else zero, and u=0 contributes p^e if h=e. Thus N_{p^e}≤p^e(h+1). If p≡3 mod4, for h<e a congruence implies h even, say 2z, because valuation of a²+d² is twice the lesser valuation (p≡3 and unit norm nonzero). Divide by p^{2z} and count lifts: N=p^{2z}p^{e−2z}(1+1/p)=p^e(1+1/p). For h=e both coordinates divisible by p^{ceil(e/2)} giving at most p^e pairs. For p=2, N_{2^e}≤4·2^e: when target odd or 2 mod4 one coordinate must be odd, and an odd square modulo 2^e has at most four roots (elementary, since (x−y)(x+y) divisible by 2^e and one factor has 2-adic valuation 1 for distinct odd signs). For odd target partition by which coordinate odd, giving at most 2·(2^{e−1})·4=4·2^e; for target2 mod4 both odd. For zero mod4 both coordinates even and N_e=4 N_{e−2}(k/4), with e≤2 bounded directly. By CRT for every s,
 N_s(k)≤4s τ(gcd(s,k))∏_{p|s}(1+1/p).
Each residue pair corresponds to at most four (a,d)∈[0,s]²; t unique. By step1, c(k)≤4∑_{s≤√k}N_s(k). With X=√k, expand factors as divisor sums, using μ²:
 ∑_{s≤X} s τ(gcd(s,k))∏_{p|s}(1+1/p)
 ≤ X²∑_{d|k} ∑_{b≥1} μ²(b)/(b lcm(d,b))
 = X²∑_{d|k} (1/d)∏_{p|d}(1+1/p)∏_{p∤d}(1+1/p²)
 ≤ C X²∏_{p|k}(1+(1+1/p)/(p−1)).
The first inequality uses ∑_{s≤X,l|s}s≤X²/l for l≤X (and zero otherwise), and extends positive series. The last bound sums geometric series over d powers. Each local factor 1+(1+1/p)/(p−1)=(1−1/p)^{-1}(1+1/p²), hence total ≤C k/φ(k). Thus c(k)≤C k²/φ(k). Standard φ lower bound follows Mertens or elementary totient bound. No shape count extrapolation, arithmetic uniformity in k proven.
