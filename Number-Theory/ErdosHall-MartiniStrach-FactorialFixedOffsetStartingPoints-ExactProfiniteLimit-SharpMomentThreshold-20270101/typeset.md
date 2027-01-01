# Fixed-offset factorial divisibility: the exact limiting law and sharp worst-case polynomial exponent

## A rigorous typical-behavior and extremal-exponent theorem for the 1978 Erdős–Hall question

Blake Stone — January 1, 2027

### Abstract

For positive integers N and k, let t_k(N) be the least positive starting point of k consecutive integers whose product is divisible by N. Erdős and Hall asked in 1978 about the behavior of t_{n-3}(n!), after obtaining a linear upper bound for t_{n-2}(n!). We prove a proper nondegenerate limiting distribution for t_{n-j}(n!) for every fixed j≥2, in natural density, jointly for all finite sets of offsets. The distribution is explicitly computable through finite residue counts. Its tail has exact polynomial exponent one: it is at least a constant times T^{-1} and at most C_j T^{-1}(log T)^{C_j}. Consequently it has every moment of order 0<p<1 and no moment of order p≥1; the empirical moments converge in the former regime and diverge in the latter. Moreover, an all-integer deterministic version of the sieve, combined with the classical small-prime-part theorem of Bugeaud–Evertse–Győry, proves the unconditional sharp worst-case polynomial exponent one for every fixed offset: t_{n-j}(n!) is O_{j,ε}(n^{1+ε}) for every ε>0 and is at least n along powers of two. The proof uses carry counts, a random modulus from finitely many prime-adic digits, and a fixed-dimension sieve to construct many candidate starting points with mutually disjoint large-prime supports. It also gives a direct elementary proof that the limiting law is proper. This determines both the limiting law and the worst-case polynomial exponent, not an exact linear upper bound or leading constant. It does not settle whether infinitely many n have all the strict consecutive-k gaps asked for separately in the same original paper.

## 1. Source and exact theorem

For integers N,k≥1 define
\[
 t_k(N)=\min\{m\ge1:N\mid m(m+1)\cdots(m+k-1)\}.
\]
The source is Erdős–Hall [EH], printed p. 481. Following the identity t_{n-1}(n!)=2 and their upper estimate t_{n-2}(n!)=O(n), they ask what can be said about t_{n-3}(n!). In the same paragraph they ask a separate question about whether there are infinitely many n with t_k(n!)<t_{k-1}(n!)-1 for every 2≤k<n. We do not claim to settle the latter. Its current partial progress and the exact algebraic change of variables used below are described in Strach [S], following Martini [M].

Let \(\widehat{\mathbb Z}=\prod_p\mathbb Z_p\) have normalized Haar probability, and let Z be its random element. Its independent p-adic coordinates have independent uniform base-p digits. For j≥1 put
\[
 S_j(Z)=\inf\{s\ge0:(s+j)!\mid (Z+1)\cdots(Z+s)\},
\tag{1}
\]
where divisibility means membership in \((s+j)!\widehat{\mathbb Z}\), the empty product is one, and an empty infimum is infinity. For an ordinary nonnegative integer n, S_j(n) has the same definition using ordinary divisibility. Every event of the form S_j≤M depends on the finite residue Z modulo (M+j)!.

**Theorem 1.** Fix j≥2. Then:

(i) S_j(Z) is finite almost surely. It has a computable discrete distribution. For some constants c_j,C_j>0 and every sufficiently large real T,
\[
 {c_j\over T}\le\Pr(S_j(Z)>T)
    \le {C_j(1+\log T)^{C_j}\over T}.
\tag{2}
\]
In particular \(\log\Pr(S_j>T)/\log T\to-1\), and
\[
 \mathbb E(S_j^p)<\infty\quad\Longleftrightarrow\quad 0<p<1.
\tag{3}
\]

(ii) As X→∞, the empirical distribution of t_{n-j}(n!) over j<n≤X converges in total variation to the law of j+1+S_j(Z). For every finite list of fixed offsets j≥1 the joint empirical distribution converges in total variation to the law of the corresponding vector driven by the same Z. The offset j=1 is the deterministic value 2. In particular t_{n-3}(n!) has a proper limiting distribution with exactly the moment threshold in (3). For every p≥1 its empirical p-th moment tends to infinity, while for 0<p<1 its empirical p-th moment converges to the p-th moment of the limiting law.

(iii) The exact CDF of S_j at a nonnegative integer M is
\[
 {1\over (M+j)!}\#
 \left\{a\bmod (M+j)!:\exists s\in\{0,\ldots,M\},
 (s+j)!\mid \prod_{i=1}^s(a+i)\right\}.
\tag{4}
\]
Joint probabilities at fixed integer thresholds have the analogous single-modulus formula (using the largest M+j). Thus all atom masses are rational, and the limiting law is effectively determined with a quantitative tail bound. The law is nondegenerate and unbounded.

(iv) For every ε>0 and all integers n>j, \(t_{n-j}(n!)\ll_{j,\epsilon}n^{1+\epsilon}\) unconditionally, and
\[
 \limsup_{n\to\infty}{\log t_{n-j}(n!)\over\log n}=1.
\tag{4a}
\]
Equivalently the maximum over j<n≤X has polynomial exponent one. No exact O(n) assertion is made. The implied constants from the classical small-prime-part input may be ineffective.

The finite identity
\[
 t_{n-j}(n!)=j+1+S_j(n)\qquad(1\le j<n)
\tag{5}
\]
is precisely the tail formula of Martini, given as Lemma 1 in Strach [S]. Indeed, the interval of length n−j starting at m=j+1+s ends at n+s. If s<0 its product is strictly less than n!, so cannot work. For s≥0 its product is (n+s)!/(s+j)!, which is divisible by n! precisely when the condition in (1) holds. For ordinary n>j, the minimum is finite (for example some starting point is a multiple of n!). We use (5) with attribution; the new theorem is the proper law, tail and moments, and the unconditional worst-case exponent.

## 2. A carry criterion

Write
\[
  C_p(n,s)=\sum_{h\ge1}{\bf1}\{(n\bmod p^h)+(s\bmod p^h)\ge p^h\}
\tag{6}
\]
for the number of carries when adding nonnegative integers n,s in base p. The expression also makes sense for a profinite p-adic n, potentially infinity. For a fixed ordinary s, it is almost surely finite: for p^h>s, the probability of a carry at position h is s/p^h, which is summable. All residues in (6) are their standard nonnegative representatives. By subtracting the floor sums for the factorial valuation (Legendre's formula), for ordinary n,s one has
\[
 v_p\left(\prod_{i=1}^s(n+i)\right)=v_p(s!)+C_p(n,s).
\tag{7}
\]
The same formula holds almost surely for Haar n: for each h, the count of multiples of p^h in the s-term interval equals floor(s/p^h) plus the carry indicator. Counting for all h gives (7) even without a factorial of a profinite number. The finitely many factors n+i are p-adically nonzero almost surely, and the countable exceptional sets over p,s may be ignored. In particular, the condition in (1) is equivalent to
\[
 C_p(n,s)\ge v_p\left(\prod_{i=1}^j(s+i)\right)\quad\text{for every prime p}.
\tag{8}
\]
This is the ordinary Kummer carry formula in a form convenient for profinite inputs.

For any prime p>j dividing the product on the right of (8), there is a unique i∈{1,…,j} with p|s+i. Put a=v_p(s+i). The last a digits of s are those of p^a−i: the low digit is p−i, all higher digits through position a−1 are p−1. Consequently if n mod p≥i, a carry occurs at the first position and propagates through all these a positions. Thus
\[
 p>j,\ p\mid s+i,\ n\bmod p\ge i
       \quad\Longrightarrow\quad (8)\text{ at p}.
\tag{9}
\]
There is no condition on p>j not dividing the product.

For each p≤j choose fixed integers k_p≥1 and L_p≥1 with p^{k_p}>j and L_p≥v_p(j!). Let a_p(n) be the first base-p digit index ≥k_p at which n has nonzero digit, indexing the units by zero. Almost surely this is finite. Impose the residue
\[
             s\equiv-p^{k_p}\pmod {p^{a_p(n)+L_p}}.
\tag{10}
\]
The first k_p digits of s vanish and its digits from k_p to a_p+L_p−1 are p−1. Hence the nonzero digit of n at a_p initiates a carry, and this persists through at least L_p positions. Since s is divisible by p^{k_p} and i≤j<p^{k_p}, v_p(s+i)=v_p(i). The right side of (8) is therefore v_p(j!), at most L_p. This proves (8) for every p≤j whenever (10) holds.

The finitely many requirements (10) give a single residue class mod
\[
 Q(n)=\prod_{p\le j}p^{a_p(n)+L_p}.
\tag{11}
\]
It depends only on the prime-adic coordinates p≤j and, more precisely, on the finitely many first-nonzero indices. Conditional on these indices the large-prime coordinates remain mutually independent Haar variables. We will choose candidate s deterministically from this residue class and the cutoff T, never using those large-prime coordinates in the choices.

## 3. Tail of the random small-prime modulus and a deterministic sieve lemma

For p≤j, write a_p=k_p+G_p. The independent integer variables G_p have
\[
 \Pr(G_p=g)=(1-1/p)p^{-g},\qquad g\ge0.
\]
Writing r=π(j) and Q_0=∏_{p≤j}p^{k_p+L_p}, it follows for 0<θ<1 that
\[
 \mathbb E Q^\theta=Q_0^\theta
  \prod_{p\le j}{1-1/p\over 1-p^{-(1-\theta)}}.
\tag{12}
\]
For real Y≥e² choose θ=1−1/log Y. Since \((1-e^{-u})^{-1}\ll1+u^{-1}\) for u>0, Markov's inequality gives
\[
 \Pr(Q>Y)\ll_j{(\log Y)^r\over Y}.
\tag{13}
\]

We record exactly the classical lower-sieve consequence used. Fix j and a finite prime set consisting of all primes ≤j. Let q be any integer supported on this set, and let b be any residue modulo q. In a positive real interval of length T comparable to T itself, put
\[
  \mathcal S=\{s:s\equiv b\pmod q,\;T/2<s\le T\}.
\]
Write \(H=|\mathcal S|\) (so H=T/(2q)+O(1)). For z>j, consider those \(s\in\mathcal S\) such that no prime j<p≤z divides any of s+1,…,s+j. There are constants A_j,c_j>0 such that, for sufficiently large z and H≥z^{A_j},
\[
 \#\{s\in\mathcal S:p\nmid\prod_{i=1}^j(s+i)\ (j<p\le z)\}
          \ge c_j H/(\log z)^j .
\tag{14}
\]
The constants are independent of q,b,T. To verify the input to the standard fundamental lemma of the combinatorial sieve, parametrize \(s=b+q\ell\) with \(\ell\) ranging over H consecutive integers. For p>j, q is invertible modulo p, and the j forbidden residue classes are distinct. For squarefree d composed of such primes, the count in the forbidden simultaneous classes is
\[
 H\,{j^{\omega(d)}\over d}+O(j^{\omega(d)}).
\]
The local density is j/p, strictly less than one. The dimension-j product bound follows from Mertens' theorem, since log(1−j/p)^{-1}=j/p+O_j(p^{-2}) away from the finitely many small primes. The product over p≤z is \(\asymp_j(\log z)^{-j}\). Take sieve level D=H^{1/2}; the remainder is O_j(D(1+log D)^{j−1})=o(H/(log z)^j), using j^{ω(d)}≤d_j(d) and the elementary summatory bound for the j-fold divisor function. The dimension-j lower fundamental lemma, with log D/log z sufficiently large depending only on j, gives at least half the product main term. This proves (14) for sufficiently large A_j. For the precise standard source, see Iwaniec–Kowalski [IK], Corollary 6.2 (also restated in Kowalski [K], Appendix A, Proposition A.2). We need no prime-tuple conjecture or asymptotic for actual prime values.

## 4. Many disjoint candidates and the upper tail

Fix a sufficiently large real T. Let z=(log T)^6 and choose a fixed B=B_j>0 so large that B>10 and B>6A_j+3, where A_j is from (14). On the event
\[
 Q(n)\le T/(\log T)^B
\tag{15}
\]
the progression (10) contains H≥(log T)^B/3 integers in (T/2,T] for all large T. Equation (14) gives at least c_j H/(log z)^j candidates whose product (s+1)…(s+j) has no prime in (j,z]. Because s≤T, at most
\[
     {j\log(T+j)\over\log z}\ll_j{\log T\over\log\log T}
\tag{16}
\]
distinct primes >z divide any one such product.

We select deterministically K=ceil(log T/loglog T) candidates from these sifted integers, so that their sets of prime divisors >z are pairwise disjoint. Suppose fewer than K choices have been made. Their union of such primes has cardinality
\[
          R\ll_j(\log T)^2/(\log\log T)^2.
\]
Each prime p in the union excludes at most j(H/p+1) further integers s in the progression: as before there are j distinct congruence classes of the index \(\ell\). Since p>z, all previous choices altogether exclude at most
\[
     jR(H/z+1)=o_j(H/(\log z)^j).
\tag{17}
\]
The first term divided by H/(log z)^j is O_j((log T)^{-4}(loglog T)^{j−2}); the second is O_j((log T)^{2-B}(loglog T)^{j−2}). Both tend to zero. Exclude also the fewer than K previously selected candidate indices themselves; this is negligible relative to the lower bound in (14). An empty large-prime support already certifies success. We can therefore continue the greedy procedure, choosing the least surviving sifted s at each step. This is determined by (11), (10) and T, so uses no large-prime values of n.

For each selected s, condition (8) holds at all primes ≤j by construction, and at all j<p≤z because the deficit is zero. For each prime p>z dividing s+i, (9) fails as a sufficient condition only if n mod p<i. Conditional on the small-prime indices, Haar n has this event with probability i/p≤j/z. Applying a union bound over (16), the probability that at least one sufficient large-prime test for this s fails is
\[
       \le C_j\log T/z\le C_j(\log T)^{-5}.
\tag{18}
\]
These failure events for different selected s are independent, conditional on the small-prime indices, because they involve disjoint sets of large primes. Failure of the full divisibility in (1) for each candidate entails the failure event (18) for each of them. Consequently, uniformly over the small-prime indices satisfying (15),
\[
 \Pr(S_j(n)>T\mid(a_p)_{p\le j})
      \le [C_j(\log T)^{-5}]^K\le T^{-3}
\tag{19}
\]
for all sufficiently large T. For the displayed exponent, log of the left bound is at most K(log C_j−5loglog T)≤−3log T eventually. We used at most one sufficient test per prime and never assumed actual divisibility events were independent after conditioning on a candidate's success.

Combine (13) with Y=T/(log T)^B and (19), obtaining
\[
 \Pr(S_j>T)\ll_j (\log T)^{B+r}/T+T^{-3}.
\tag{20}
\]
This proves finiteness almost surely, gives the claimed upper tail, and supplies an effective bound when the standard sieve constants are chosen effectively.

For clarity, a simpler proof of just properness does not require the sieve. Given a large integer U>j, choose s in [1,Q'] by CRT where Q' is the product of all primes j<p≤U and p^H for p≤j, with H≈U. Impose s≡0 mod p for j<p≤U, and s≡−p^{k_p} mod p^H for p≤j. Then \(\log(s+j)\ll_j U\), by Chebyshev's bound, and (8) holds with probability tending to one at the small primes: it is sufficient that the first nonzero digit above k_p occur by position H−L_p. No p∈(j,U] divides the top j product, so (9) and a union bound show that other failures have probability \(\ll_j1/\log U\), since there are O_j(U/log U) prime factors >U. Sending U to infinity gives properness. The sieve argument is what strengthens this to the polynomial-exponent-one law.

## 5. Lower tail, moments, and natural density

If n≡0 mod 2^a, then for every 0≤s<2^a one has v_2(n+i)=v_2(i) for 1≤i≤s. The product of the first s shifted factors thus has v_2 equal to v_2(s!). But j≥2, so among s+1,…,s+j there is an even integer; v_2((s+j)!)>v_2(s!). No such s can qualify in (1). Therefore S_j(n)≥2^a on this event. For every real T≥1 choose a with T<2^a≤2(T+1); the event has Haar probability 2^{-a}. This gives
\[
             \Pr(S_j>T)\ge {1\over2(T+1)}.
\tag{21}
\]
The case j=1 is different: S_1=0 always, and is excluded from the tail theorem.

Equations (20) and (21) imply the exact polynomial exponent and, by the usual tail integral formula
\[
 \mathbb E S_j^p=p\int_0^\infty t^{p-1}\Pr(S_j>t)\,dt,
\]
the moment criterion (3). The lower tail implies unboundedness, while almost-sure finiteness rules out a constant infinite value: together they give a nondegenerate law.

For each fixed integer M, the condition S_j(n)≤M is a finite union of full residue classes mod (M+j)!; the ordinary integer density is exactly its Haar probability (4), by the finite Chinese remainder theorem, or directly by equidistribution in residue classes modulo a fixed modulus. There is no estimate about growing factorial moduli here. For each finite set of fixed offsets and finite threshold vector, the same argument applies modulo the largest required factorial. In particular the mass of every individual finite vector converges. The Haar vector is proper because each coordinate is almost surely finite. For any tolerance choose a finite rectangular box of Haar probability above one minus the tolerance; the empirical box probability converges to that Haar probability. On the finite box each atom probability converges separately. Thus the finite-box total variation discrepancy tends to zero and the contributions outside are bounded by twice the tolerance, proving total variation convergence. Restricting n to n>max_j j changes only finitely many terms. Equation (5) now gives the exact claimed laws.

Finally, for p≥1, let M be fixed. The bounded continuous function on the discrete space min((j+1+S_j)^p,M) has empirical expectation converging to its Haar expectation. As M→∞ the latter tends to infinity by (3) and monotone convergence. The untruncated empirical means therefore tend to infinity. This argument does not interchange an unbounded empirical moment with its weak limit. The opposite finite-moment convergence will follow from the deterministic bound below.

## 6. The all-integer bound and sharp worst-case exponent

The same candidate construction gives a deterministic bound for every ordinary integer n, and the classical p-adic Thue–Siegel–Roth theorem then yields the exact polynomial exponent. We do not invoke abc.

Retain the fixed k_p,L_p in (10), and let R_0 be any integer at least max_{p≤j}p^{k_p}. If n≥R_0, the first nonzero digit of n above index k_p exists for every such p. More explicitly, write r_p=n mod p^{k_p}, so 0≤r_p<p^{k_p} and
\[
 a_p(n)=v_p(n-r_p).
\tag{22}
\]
Since n≥R_0>r_p, there is no zero factor. The modulus Q(n) in (11) is now a finite ordinary integer. In particular \(Q(n)\ll_j n^r\) for r=π(j), since a_p(n) is the valuation of a positive integer at most n.

Choose a fixed B as in §4, increasing it if needed, and put T=Q(n)(log n)^B and z=(log n)^6. For large n the interval and progression in §3 have \(H\asymp(\log n)^B\) and meet the hypotheses of (14). Let
\[
 \mathcal P_{\rm bad}(n)=\{p>z:\ p\text{ prime and } n\bmod p<j\}.
\]
This set is finite: each such p divides at least one of n,n−1,…,n−j+1, all positive here. Therefore
\[
 |\mathcal P_{\rm bad}(n)|\le j\log n/\log z .
\tag{23}
\]
Delete from the sifted candidate set in (14) all s such that any of these bad primes divides some s+i, i≤j. Each deletion condition again corresponds to j residue classes in the progression since p>j, and excludes at most j(H/p+1) points. The total excluded is
\[
 O_j\!\left({\log n\over\log z}(H/z+1)\right)=o_j(H/(\log z)^j).
\tag{24}
\]
Here \(H\asymp(\log n)^B\) and z=(log n)^6, so both ratios tend to zero. At least one candidate survives. For this s, (8) holds at every small prime by (10); no medium prime divides the deficit product by the sieve; and every large prime dividing it satisfies n mod p≥j≥i, so (9) applies. We conclude the unconditional, constructive all-integer estimate
\[
 S_j(n)\le Q(n)(\log n)^B\qquad(n\text{ sufficiently large}).
\tag{25}
\]
By adjusting a constant one may use a shifted logarithm and include all n≥R_0. This is a direct use of the sieve, not a claim that a randomly chosen s works for every n.

We now use the existing theorem of Bugeaud–Evertse–Győry [BEG, Theorem 2.1(i)], a consequence of the p-adic Thue–Siegel–Roth theorem, about the part supported on a fixed finite set S of primes of a polynomial value. For a nonzero integer m, denote this part by [m]_S=∏_{p∈S}p^{v_p(m)}. If F∈Z[X] has degree d≥2 with no multiple roots, then for every ξ>0,
\[
 [F(x)]_S\ll_{F,S,\xi}|F(x)|^{1/d+\xi}
       \qquad(x\in\mathbb Z,\ F(x)\ne0).
\tag{26}
\]
The constants in (26) need not be effective. Take the single fixed polynomial
\[
 F(X)=\prod_{\ell=0}^{R_0-1}(X-\ell),
\]
with d=R_0≥2, and S the fixed primes at most j. For n≥R_0, every n−r_p in (22) is one of these factors and F(n)>0. Hence
\[
 Q(n)\le \left(\prod_{p\le j}p^{L_p}\right)[F(n)]_S
      \ll_{j,\xi}n^{1+R_0\xi}.
\tag{27}
\]
Because ξ can be arbitrarily small, substituting (27) into (25) proves \(S_j(n)\ll_{j,\varepsilon}n^{1+\varepsilon}\), absorbing the fixed logarithmic power and the finitely many n<R_0. This is the application of the established S-part theorem that resolves the exponent; (26) itself is not new.

For completeness, precisely the special estimate (27) also follows immediately from the rational p-adic Subspace Theorem: fix a tuple (r_p) from the finitely many possibilities 0≤r_p<p^{k_p}. At infinity use independent forms L_1(x,y)=x,L_2(x,y)=y, and at each p≤j use L_{1,p}(x,y)=x-r_py,L_{2,p}(x,y)=y. For the primitive integer point (n,1), the unnormalized product over these places equals n/∏_{p≤j}p^{v_p(n-r_p)}. If this denominator is larger than n^{1+ε}, the product is smaller than ∥(n,1)∥_∞^{-ε}; the theorem puts such integer pairs in finitely many proper rational linear subspaces. Each line contains at most one pair (n,1), apart from the irrelevant zero subspace. Consequently only finitely many such n exist for each tuple, giving the same bound by the finite number of tuples. No prime-adic form vanishes for n≥R_0. This is the usual primitive-integer normalization of the theorem and exactly the special linear-forms argument underlying the cited polynomial-value estimate.

Finally along n=2^a≥j+1, the same deterministic divisibility obstruction as (21) proves S_j(n)≥n. Hence t_{n-j}(n!)≥n there, and combining with (25)–(27) yields (4a). Also for each sufficiently large X some power of two lies in (X/2,X], so
\[
 X/2 \le \max_{j<n\le X}t_{n-j}(n!)\ll_{j,\epsilon}X^{1+\epsilon}.
\]
This is the exact worst-case polynomial exponent, not a claim of a linear bound or a sharp logarithmic factor.

## 7. Convergence of empirical moments below order one

We supply uniform integer tail control to supplement the finite-cutoff convergence in §5. In this section fix j≥2 and write \(\Pr_X\) for the uniform distribution on integers j<n≤X. Finitely many n<R_0 can be removed throughout with O_j(1/X) error, and their fixed finite values have no effect on the limiting moments.

For each integer n≥R_0, the possible tuples (a_p) satisfying n≤X have only O_j((1+log X)^r) possibilities, since \(a_p\le \log X/\log p\). For a fixed tuple, (22) implies n≡r_p mod p^{a_p}, where there are at most p^{k_p} possibilities for r_p. By CRT the number of n≤X with this tuple is at most
\[
 O_j(X/Q+1),
\]
since the modulus is Q/∏p^{L_p}. Summing over tuples with Q>Y, and using the independent geometric weights from §3 to sum their reciprocal moduli, yields uniformly for Y≥e²
\[
 \Pr_X(Q>Y)\ll_j {(\log Y)^r\over Y}
                +{(1+\log X)^r\over X}.
\tag{28}
\]
Indeed for tuples (a_p), their Haar probabilities are fixed positive constants times 1/Q; the sum over all such tuples with Q>Y is just (13) times a fixed factor. This counting argument does not require that the congruence moduli be small relative to X.

For modest T, the candidate argument (15)–(19) itself transfers quantitatively by periodicity. Put
\[
 T_0(X)=\exp((\log X)^{1/3}).
\]
For T above a sufficiently large fixed constant and T≤T_0(X), split off Q>T/(log T)^B using (28). For every remaining tuple of small-prime indices, define a certificate failure event that the exact index tuple holds and all selected candidates fail their sufficient tests (9). This event depends only on the residue modulo
\[
 m\ \mid\ Q\,\prod_{s\ {\rm selected}}\prod_{i=1}^j(s+i).
\tag{29}
\]
In fact the tuple itself is detected modulo ∏p^{a_p+1}, which divides Q since L_p≥1, and (9) only tests residues modulo the distinct large primes. Formula (29) is merely a convenient divisor multiple. The number of tuples with Q≤T is O_j((1+log T)^r). Using K=ceil(log T/loglog T) and s≤T,
\[
 m\le T(T+j)^{jK}\le \exp(O_j((1+\log T)^2))
                         = X^{o(1)}
\tag{30}
\]
uniformly over the stated T. On any subset of residues modulo m, the difference between its Haar probability and uniform integer frequency up to X is O(m/X). Summing this over all relevant tuples in (29), and summing their Haar failure probabilities from (19) (weighted by the tuple probabilities), gives
\[
 \Pr_X(S_j>T)\ll_j { (1+\log T)^{B+r}\over T}
                           + X^{-1+o(1)}
     \qquad(T_1\le T\le T_0(X)),
\tag{31}
\]
for a fixed T_1 depending only on j. The error is uniform; (28) also contributes only O_j((1+log X)^r/X). Small omitted n contribute O_j(1/X). This is a finite congruence argument on sufficient tests, not a transfer of exact factorial periods growing with T.

For T>T_0(X), use (25) and (28) to obtain
\[
 \Pr_X(S_j>T)\ll_j {(1+\log X)^{B+r}\over T}
                    +{(1+\log X)^r\over X}
\tag{32}
\]
until the largest possible S_j among n≤X, which is O_{j,ε}(X^{1+ε}) by (27). Indeed T_0(X)/(log X)^B grows without bound, so the substitution Y=T/(C_j(log X)^B) in (28) is legitimate, and \(\log Y\ll_{j,\varepsilon}\log X\) on this range. For larger T the probability is zero, after increasing the constant in that cutoff.

Fix 0<p<1 and choose ε>0 small enough that p(1+ε)<1. The tail integral of (32), multiplied by pT^{p-1}, from T_0(X) to the cutoff is
\[
 O_{j,p,\epsilon}\!\left(
 (1+\log X)^{B+r}T_0(X)^{p-1}
       +(1+\log X)^r X^{p(1+\epsilon)-1}\right)=o(1).
\tag{33}
\]
For the integral from a fixed M≥T_1 to T_0(X), the main term in (31) has tail bounded by a constant times \(\int_M^\infty t^{p-2}(1+\log t)^{B+r}dt\), which tends to zero as M→∞. The uniform error integrates to \(X^{-1+o(1)}T_0(X)^p=o(1)\). To control the truncated-away portion of the p-th moment, use the identity
\[
 \mathbb E_X[S_j^p{\bf1}_{S_j>M}]
   =M^p\Pr_X(S_j>M)+p\int_M^\infty t^{p-1}\Pr_X(S_j>t)\,dt.
\]
For fixed M, the first term tends to its Haar counterpart by §5 and then tends to zero with M by (20). Equations (31)–(33) therefore prove uniform integrability in the asymptotic sense. Together with total variation convergence of the distributions this gives convergence of the empirical p-th moments of S_j for every 0<p<1. Adding the constant j+1 leaves the conclusion unchanged: (j+1+S_j)^p≤(j+1)^p+S_j^p in this range, so the same truncation works. This completes the moment assertion of Theorem 1 with both directions.

## 8. Scope and references

[EH] P. Erdős and R. R. Hall, *On some unconventional problems on the divisors of integers*, Journal of the Australian Mathematical Society, Series A 25 (1978), 479–485, [DOI 10.1017/S1446788700021455](https://doi.org/10.1017/S1446788700021455), [author-archive scan](https://www.renyi.hu/~p_erdos/1978-26.pdf). Actual printed p. 481 asks about t_{n-3}(n!) after their bound for t_{n-2}(n!), and separately poses the strict-gap infinitude question.

[M] N. F. Martini, *erdos-394-factorial-gap*, [December 2026 repository](https://github.com/rolottr/erdos-394-factorial-gap), Palomar PALOMAR-2026-12-23-000084, as directly credited in [S], Lemma 1.

[S] Valentin Strach, *Lower density bounds for the factorial gap question of Erdős and Hall (Erdős problem 394)*, December 23, 2026, [actual manuscript](https://www.alphaxiv.org/abs/2612.erdos-394-factorial-failures.pdf), archive DOI [10.5281/zenodo.25571709](https://doi.org/10.5281/zenodo.25571709). In actual §2, Lemma 1 gives (5), and Lemmas 2–4 and Corollary 3 concern finite certificates of the failure of the strict-gap condition. Actual §§4–5 give exact finite computations and Conjecture 7 that Haar-almost every profinite integer has such a failure certificate. That conjecture is not proved by our result; our theorem is the finiteness and sharp tail exponent of every fixed S_j, not the occurrence of an equality S_j=S_{j+1}. In particular properness of the law does not imply that original all-gap infinitude question is settled. The December 23 Bitmatico result, DOI [10.5281/zenodo.25569132](https://doi.org/10.5281/zenodo.25569132), concerns exact computations of those gaps and density bounds; no claim to improve its finite computations is made.

[IK] H. Iwaniec and E. Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53, 2004, Corollary 6.2, the standard fixed-dimension fundamental lemma in its lower-bound form.

[BEG] Y. Bugeaud, J.-H. Evertse, and K. Győry, *S-parts of values of univariate polynomials, binary forms and decomposable forms at integral points*, Acta Arithmetica 184 (2018), [arXiv:1708.08290](https://arxiv.org/abs/1708.08290), [actual author manuscript](https://irma.math.unistra.fr/~bugeaud/travaux/BuEvGy-AAdef.pdf), Theorem 2.1(i) and §3, explicitly giving (26) unconditionally via the p-adic Thue–Siegel–Roth theorem. This established S-part estimate is credited as an input to the new fixed-offset application.

[K] E. Kowalski, *The principle of the large sieve*, [author preprint](https://people.math.ethz.ch/~kowalski/principle-large-sieve.pdf), Appendix A, Proposition A.2, the lower-bound sieve version under the classical dimension product condition. Actual statement at PDF p. 59 (printed p. 58) and discussion immediately afterwards confirm that in the fixed sufficiently large sifting-parameter regime it yields a positive proportion of the local product main term minus the sum of the remainders.

The ordinary fixed-k average-order questions of Erdős problem 394 have distinct recent results; notably the December 2026 work of Bennet Luis Koch, as recorded in the current problem assessment, gives the order for the mean least starting point of a divisible product for fixed length k. Our length n−j grows with n. No first solution of the fixed-k average-order questions is claimed.

Current broad semantic repository queries for the fixed-offset factorial limiting law and Martini–Strach returned no matching theorem. A complete January 1, 2027 raw WRS (14,045) and AIRR (5,205) search under author, factorial/divisibility/gap and starting-point variants returned no relevant exact result (two AIRR false hits concern factorial moments in equipartition and Kummer carries in Condorcet voting). Direct current-source searches found [S], [M] and related finite-gap work, all explicitly credited, with no matching proper joint limiting law, sharp polynomial-tail and moment-threshold theorem, or fixed-offset worst-case exponent claim. This is a bounded scoped priority screen, not proof of absolute priority. Independent adversarial cold audits of the full mathematical manuscript and its deterministic and empirical moment extensions reconstructed every argument and found no unresolved mathematical gap. The primary BEG theorem and fixed-dimension sieve were checked from the actual cited manuscripts; the factorial gap source was checked directly, with scope preserved as above.
