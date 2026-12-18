# Exact odd half-successor Newton packets and a moving-prime band obstruction

Let odd n≥5, m=(n+1)/2, A=m−1, P=A(X^{n+1}−1)−m(X^n−X), and Q=P/[(X−1)^3(X+1)]. Fix an odd p|m and let p^a∥m, c=m/p^a. Put φ_i=(p−1)p^{i−1}.

**Theorem 1 (exact packets).** Over an unramified field that splits the 2c-th roots of unity, the local irreducible factor widths at residual center +1 are p−3 (omit for p=3) and φ_i for i=2,…,a; at −1 the widths are p−1 and φ_i; at any other center the widths are p and φ_i. Over Q_p the ±1 widths are unchanged; at each root order e>2 dividing 2c they are multiplied by ord_e(p), with φ(e)/ord_e(p) copies. For a primitive positive-leading rational divisor, each selected +1 packet contributes exactly one to v_p(F(1)), each selected −1 packet one to v_p(F(−1)), no other packets contribute to these endpoint values. This is exact local information, not rational factorization.

**Theorem 2 (moving primes, explicit exponent range).** Let m=cp^a with c≥2, p odd, a≥1, gcd(2(c−1),p−1)∈{2,4,6}, and suppose
\[
p^a>c^2-c+1,\qquad m\ge10^8,\qquad
\log m>8\sqrt c,\qquad \sqrt p>8\sqrt c\log m.
\]
Then Q is irreducible, even when c is odd and the gcd is six. For each fixed c and a the bounds are eventually satisfied as p increases; the exponential inequality also allows a to grow with p. These conditions need not imply the earlier c-even or gcd-divides-four gate. This result is effective, but does not settle cases violating its degree-gap inequalities.

## Proof of exact packets

Since p|m and A is a unit, Q has unit leading and constant coefficients. Reduce P modulo p: it becomes −(X^{2c}−1)^{p^a}. Over the unramified splitting field the 2c-th roots of unity have distinct reductions (p∤2c); separate their residual factors by Hensel. Newton polygons centered at a chosen root describe the translated positive-valuation roots in that residue class; other Hensel factors contribute only slope-zero portions. All coefficients after translation are integral. The leading p-adic unit makes every root a unit.

At +1, for j≥3 the j-th Taylor coefficient of P is
\[
m\frac{j-2}{j}\binom{n}{j-1}.
\]
For j≤p^a, \(\binom{n}{j-1}\) is a unit by Lucas because the last a base-p digits of n=2m−1 are all p−1. Thus the valuation is a+v_p(j−2)−v_p(j). The vertex at j=3 has height a if p≥5 and a−1 if p=3. At j=p^i the height is a−i, and all positions between successive such j have height at least that at their left endpoint. For p≥5 the same intermediate bound follows for 3≤j<p. After stripping (X−1)^3 these widths are p−3 and φ_i; the remaining stripped X+1 is a unit on the residue disk. The final position p^a−3 agrees with the exact Hensel count, including p=3,a=1.

At −1 and at a root ζ≠±1 expand P at X=ζ+Y. The first summand A(X^{2m}−1) has coefficient of Y^j of valuation a−v_p(j) for 1≤j≤p^a, by the binomial identity using \(\binom{2m-1}{j-1}\) as above. The coefficients of the second summand are divisible by m, so at j=p^i equality persists and all intermediate positions have height at least the left endpoint height. At ζ≠±1 the constant is m(ζ−ζ^{-1}) of valuation a. Hence the vertices j=0,p,…,p^a give the widths p followed by φ_i. At −1 the constant vanishes, and P'(−1)=−4Am has valuation a. Strip Y there, with (X−1)^3 a unit on the residue disk. Thus the widths are p−1 followed by φ_i. Again counts agree with the residual multiplicities.

Each negative-slope side has height one. For width w its w roots have translated valuation 1/w, hence ramification degree divisible by w over an unramified base, and that side is one irreducible local factor. Frobenius permutes the unique factors of a given side according to the residue centers, whose orbit lengths are ord_e(p). Orbit products descend and cannot further split by transitivity. For endpoint valuations, a selected side contributes w·(1/w)=1 at its own ±1 center; other reductions contribute zero. This proves Theorem 1.

## Proof of the moving-prime bound

The low-order cyclotomic congruence from the companion note /agent_notes/gutkin-odd-moving-prime-orders-2052.md reduces all cases to m=L²+L+1 and M=L+1 for the smaller-leading primitive rational factor F, because gcd(2(c−1),p−1)≤6 and the q threshold hold. This argument uses the exact odd evaluator [3626](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md). Our new assumptions imply p>2(c+1), so p∤c and p≥5.

Write d=deg F and D=m−d. Exact packets give
\[
d=bp-s+\sum_{i=2}^a c_i(p-1)p^{i-1},\qquad 0\le b,c_i\le 2c,\quad s\in\{0,1,3,4\},
\]
where s records the offsets 3 for +1 and 1 for −1 in the first level. A Frobenius orbit at another root order contributes its orbit length to the relevant coefficient. Since \(p+\sum_{i=2}^a(p-1)p^{i-1}=p^a\),
\[
D-s=(c-b)p+\sum_{i=2}^a(c-c_i)(p-1)p^{i-1}.
\]
If this is nonzero let j be the index of its highest nonzero coefficient. When j=1, \(p\le|D-s|\le cp\). When j≥2, the absolute sum of all smaller terms is at most \(c p^{j-1}\). The leading term has magnitude between \((p-1)p^{j-1}\) and \(c(p-1)p^{j-1}\). Thus in all cases
\[
p^j/2\le |D-s|\le cp^j .
\]

On the other hand let H=n log L/log(n/2). The [height window 3637](https://github.com/blakestone-x/math/blob/dfcdf9af70043d6637dff36578114b1a7c5fc726/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md) with \(1\le F(1)\le Q(1)<n^3\) implies \(H-5<d\le H\). In the remaining shape,
\[
m-H=\tfrac12+\frac{n/2}{\log(n/2)}\log(1+1/L+1/(2L^2)).
\]
Use \(x/2\le\log(1+x)\le x\) for \(0\le x\le1\), \(n/2=L^2+L+1/2\), and \(\log(n/2)\ge(\log m)/2\). For m≥10^8 one has L≥9999, \(L/\log m>200\) (use \(L\ge\sqrt m/2\) and monotonicity of \(\sqrt m/\log m\)), and hence
\[
\frac{\sqrt m}{8\log m} \le \frac{L}{4\log m}<D-s<\frac{4L}{\log m}<\frac{4\sqrt m}{\log m}.
\]
Indeed the lower estimate is \(D-s\ge m-H-4\ge L/(2\log m)-3.5\); the upper estimate is \(D-s<m-H+5\le 5.5+ 2.08L/\log m\).

For even a=2t, the last interval lies strictly between \(cp^{t-1}\) and \(p^t/2\): the lower inequality uses \(p>8\sqrt c\log m\) and the upper \(\log m>8\sqrt c\). For odd a=2t+1 it lies strictly between \(cp^t\) and \(p^{t+1}/2\): use \(\sqrt p>8\sqrt c\log m\) and \(\sqrt p\log m>8\sqrt c\). At a=1 or 2 the lower band with exponent zero is simply a harmless artificial bound; there are no actual positive bands below \(p/2\). This excludes zero and every packet band. No such rational factorization can occur.

## Literature and scope

[BFLT 1999](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf), Proposition 2, sets up the p|n+1 roots-of-unity clusters and proves trace congruences; cite that antecedent. The height-one widths and complete exact endpoint-packet ledger above supply a degree-gap proof, not a new trace theorem. Earlier [3620](https://github.com/blakestone-x/math/blob/a74ae57ea80a16fad47cba1f8215044d64e0a1ab/Gutkin-Billiards/ramified-factor-degrees-3620/README.md) treats primes dividing the **odd index**, not its half-successor. [3770](https://github.com/blakestone-x/math/blob/d578481f5436e4a05beb04389289c64c348765a5/Gutkin-Billiards/fixed-prime-support-subspace-3770/theorem.md) proves eventual irreducibility for fixed prime support, non-effectively; the prime here moves with the index. Targeted Dec 18 search did not locate these scoped statements. Independent cold audit verified the Newton widths, Frobenius descent, endpoint contributions and effective band inequalities. No unrestricted irreducibility claim.
