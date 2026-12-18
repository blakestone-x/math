# Packet and height exclusion of the square survivor family

It uses the minus-center congruence (3637), local odd-prime packets at all even indices (3638), and the deficiency comparison (3642). Conclusions are restricted infinite families, not full Gutkin irreducibility or a priority claim.

**Theorem.** Let p be a prime with p≡3 mod 4 and p≥19, and let a≥1 be an integer. Put U=p^a. If p≥4 log(2U), then the reduced Gutkin polynomial at index n=4U² is irreducible over the rationals. Here log is natural. The condition covers every fixed a for all sufficiently large p≡3 mod 4, and permits growing a up to a bound of order p/log p.

**Proof.** Suppose Q_n=FG with nonconstant positive-leading primitive factors. All leads exceed one. Let L≤M be their odd leads and let C=F(−1), K=G(−1). Then LM=n−1 and CK=n/2. The gcd hypothesis of 3642 holds: p≡3 mod 4 gives gcd(n,p−1)=2. Set b=v_p(C), j=max(b,2a−b)≥a. With v₂(n)=2, the even-index deficiency comparison gives D=4p^j | L²−1 and W=n/D=p^(2a−j). To recall the short argument, because L²≤n−1 we would have 1≤k=(L²−1)/D<W, and L|(W+k) follows from k(n−1)=W(L²−1)−k. Thus L≤2W−1. The same local congruences give L≡±1 mod p^j, so oddness gives L≥2p^j−1≥2W−1. It follows j=a, b=a, W=U, L=2U−1, M=2U+1, and C∈{U,2U}.

Write d=deg F and t=n/2−d. The exact factor-height window of 3637 at even indices is
$$
R_n \le \frac{F(1)n^d}{L^n C}=\rho\le1,\qquad
R_n=(1-1/n^2)(1-1/n)^{-n}/3>1/3.
$$
Indeed the last strict inequality follows from (1−1/n)^(−n)=[1+1/(n−1)]^n≥1+n/(n−1)>2. Also 1≤F(1)≤Q_n(1)=n(n²−1)/6<n³, using positive endpoint values. Put x=2U=√n; since L=x−1,
$$
t\log n=-n\log(1-1/x)-\log C+\log F(1)-\log\rho.
$$
The elementary bounds x<−x²log(1−1/x)<x+1 for x>2 follow from the power series and bounding all terms from degree two by 1/[2(1−1/x)]. Since C≤x and \(\log 3<\log n\), we get
$$
\frac{U}{\log(2U)}-\frac12<t<\frac{2U+1}{\log n}+4.
$$
Thus the hypothesis p≥4 log(2U) yields t>4 p^(a−1)−1/2. Also log(2U)>2 by p≥19, so t<U/2+17/4.

Now inspect the exact odd-p local factor packets from 3638 for n=4p^(2a). The base packets have degrees p−3, p+1 and 2p: the first two come from the +1 and −1 residues, and the third from the single order-four Frobenius orbit because ord₄(p)=2. At each level i=2,…,2a there are degrees φ_i, φ_i, and 2φ_i with φ_i=(p−1)p^(i−1). The rational factor F is a product of these local irreducible factors over Q_p. Write its total chosen base degree as e∈[0,4p−2], and coefficient at level i as c_i∈{0,1,2,3,4}. Since n/2=2p+2Σ_{i=2}^{2a}φ_i,
$$
t=2p-e+\sum_{i=2}^{2a}(2-c_i)\phi_i.
$$
If the largest nonzero coefficient in this sum is at J, then
$$
|t|\ge \phi_J-2p-2\sum_{i=2}^{J-1}\phi_i=(p-3)p^{J-1}.
$$
For a≥2, if J≥a this contradicts t<U/2+17/4<(p−3)p^(a−1), where the final inequality follows from p≥19 and U≥p². If J<a or all coefficients vanish, then |t|≤2p+2Σ_{i=2}^{a−1}φ_i=2p^(a−1), contradicting the lower bound. The empty sum for a=2 gives the same value.

For a=1 the upper bound is t<p/2+17/4<p−3, so the coefficient at J=2 must vanish. The base sum e is a subset sum of p−3,p+1,2p, hence 2p−e = zp+(3u−v) for an integer z and u,v∈{0,1}. Since |t|<p−3, necessarily z=0, so t≤3. This contradicts t>4−1/2. The theorem follows.

**Scope and attribution.** This uses precisely the even-index packet theorem at p|n; it is not a claim for p≡1 mod4 or for fixed p and arbitrarily high a. The elementary gcd argument alone leaves integral square-family survivors in the weak endpoint sieve. BFLT's original conjecture/density-one result ([author PDF](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf)) and these pointwise infinite families have distinct scope.
