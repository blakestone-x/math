# Uniform quenched prime-factor decorations of rare rough integers in sublogarithmic windows

Blake Stone, January 2, 2027. Candidate manuscript for independent audit.

## Abstract

An exact marked Poisson law for unusually large least prime factors in actual integer and prime-rooted sublogarithmic windows was established in our earlier January 1 manuscript [P], extending classical Hooley spacings and the random-sieve results of Freiberg. We strengthen a distinct aspect: every prescribed residue of the integer anchor modulo a growing primorial \(P(w)\) has the same limiting marked law, uniformly over all classes, for \(\log H=o(w)\), \(\log w=o(\log H)\), and every \(H\to\infty\), \(H=o(\log X)\). This is stronger than conditioning on a fixed modulus or expected conditional approximation in the profinite model, and concerns actual integer anchors. Further, we retain the entire finite logarithmic band of prime divisors at every rare rough point: conditional on surviving above a fixed positive threshold, the limiting spatial process has independent Poisson decorations of logarithmic factors of intensity \(dt/t\). The proof combines two applications of the classical fundamental lemma of sieve and a uniform large-prime collision bound; it does not assume Hardy–Littlewood or any short-interval conjecture. The previous marked least-factor and Fréchet limits are recovered conditionally, not claimed as new unconditioned results. This is a typical-start strengthening, not a resolution of the worst-case primorial Jacobsthal question in Erdős Problem 929.

## 1. Exact setting and historical distinction

For \(m\ge2\), let \(P^-(m)\) be its least prime factor. Given a positive integer H and a start n, the least real cutoff covering every point \(n+1,\ldots,n+H\) by a prime divisor at most that cutoff is exactly
\[
             S_n(H)=\max_{1\le j\le H}P^-(n+j).
\tag{1}
\]
The historical Erdős Problem 929 asks for a very different inverse quantity: the least cutoff \(S(H)\) for which the set of starts with \(S_n(H)\le S(H)\) has positive natural density, and conjectures \(S(H)\ge H^{1-o(1)}\). The literal quantifier is important. At any fixed cutoff y, the coverage condition is periodic modulo \(P(y)=\prod_{p\le y}p\), so positive density is equivalent to existence of one start. This gives the customary inversion of the maximal covering run (primorial Jacobsthal function). Original [E], and the recent exact working report [R929, §§1–2], give precisely that formulation. Our theorem describes the distribution at typical large starts, not the worst-case extremum \(S(H)\). We do not infer the latter from a typical law; even an arbitrarily small but positive fraction of exceptional starts can determine it.

Poisson behavior of reduced-residue spacings goes back to Hooley [H1,H2], and Granville–Kurlberg [GK] establish general CRT Poisson-spacing results. Gafni–Tao [GT, Lemma 2.1 and §3] obtain moments and concentration for rough integers in short intervals as an input to the solution of Erdős #682. In particular they use \(H=(\log X)^\alpha\), \(z=\exp((\log X)^\beta)\) with \(0<\beta<\alpha<1\), so that the mean number of rough integers grows to infinity. These are strong antecedents, explicitly credited. Our own precise antecedent [P, Theorem 1] already proves the bounded-mean, all-fixed-threshold marked law for actual integer and prime anchors at every \(H=o(\log X)\), including any fixed admissible starting congruence. In reciprocal height coordinates it has exactly the same intensity as (5), and includes the Fréchet law and record locations. Its Theorem 2 gives an expected conditional total-variation approximation in the profinite model after revealing primes through \(H^3\), and Lemma 3 averages singular factors starting with \(w\asymp\log H\). The new statements here are uniform actual arithmetic convergence in *every* prescribed class modulo a growing primorial in (4), and the full independent prime-factor decorations at the surviving positions (Theorem 3). This is not a stronger cutoff in the expected profinite conditioning theorem; its strength is uniformity over all classes rather than expectation over random classes. We use the classical sieve input separately stated below rather than assert a new general sieve theorem.

## 2. Main statements

Throughout, H is a positive integer tending to infinity with \(X\), and
\[
                 H=o(\log X).
\tag{2}
\]
Fix a positive real B. We use offsets \(1\le j\le\lfloor BH\rfloor\), and scaling \(x_j=j/H\). An interval \(I\subseteq[0,B]\) always means a bounded interval with fixed endpoints, and endpoint choices do not affect the limits. Put
\[
 t_j=\frac{\log P^-(n+j)}{H},\qquad
 \Xi_{X,H}=\sum_{j\le BH}\delta_{(j/H,t_j)} .
\tag{3}
\]
The random n is uniform on the integers in \([X,2X]\). The Euler–Mascheroni constant is denoted \(\gamma\).

We will prove a uniform conditional version. Let w be any real function of H satisfying
\[
               \log H=o(w),\qquad \log w=o(\log H),
\tag{4}
\]
and let \(Q=P(w)\). For example \(w=(\log H)^2\) is admissible. Choose an *arbitrary* residue \(a\bmod Q\), possibly depending on X and H. Write \(\mathbf P_a,\mathbf E_a\) for the probability and expectation of n uniform on the integers in \([X,2X]\) satisfying \(n\equiv a\bmod Q\). There are many such integers uniformly in a since \(w=H^{o(1)}=o(\log X)\), and \(\log Q=O(w)\). No average, genericity or admissibility condition on a is imposed.

**Theorem 1 (uniform growing deterministic congruence strengthening of [P]).** Under (2) and (4), the random measures (3), restricted to any region with marks bounded away from zero, converge to a Poisson point process on \([0,B]\times(0,\infty)\) of intensity
\[
                   d\Lambda(x,t)=e^{-\gamma}\,dx\,\frac{dt}{t^2}.
\tag{5}
\]
The convergence is uniform over all residue classes \(a\bmod Q\). Precisely, for every finite collection of disjoint rectangles \(I_\ell\times(u_\ell,v_\ell]\), \(0<u_\ell<v_\ell\le\infty\), their counts converge jointly to independent Poisson variables of means
\[
                e^{-\gamma}|I_\ell|(u_\ell^{-1}-v_\ell^{-1}),
\tag{6}
\]
uniformly over a, with \(1/\infty=0\). This also gives the usual vague point-process convergence on sets bounded away from t=0, and there is no escape of points toward infinite t. The unconditioned law follows by taking the probability mixture over the residue classes.

**Corollary 2 (previous inverse-cutoff and sliding-window laws, now uniform over growing classes).** For each fixed \(u>0\),
\[
 \lim_{X\to\infty}\mathbf P_a\!\left(\frac{\log S_n(H)}H\le u\right)
                   =\exp(-e^{-\gamma}/u)
\tag{7}
\]
uniformly in a. More generally, for a finite list of fixed positive-length intervals \(I_i\subset[0,B]\), let \(M_i=\max_{j/H\in I_i}t_j\), and choose fixed \(u_i>0\). Then
\[
 \lim\mathbf P_a(M_i\le u_i\ \forall i)=
       \exp\!\left(-e^{-\gamma}\int_{0}^{B}
                      \max_{i:x\in I_i}\frac1{u_i}\,dx\right),
\tag{8}
\]
with the maximum over an empty set defined as zero. Thus typical adjacent or partially overlapping windows have a precise joint inverse-threshold law, not merely a marginal order estimate. The position and height of the largest least factor in the full window converge jointly to independent uniform position on \([0,B]\) and Fréchet height with CDF \(\exp(-Be^{-\gamma}/u)\). The \(r\)-th largest height has CDF
\[
         e^{-Be^{-\gamma}/u}
                \sum_{j=0}^{r-1}\frac{(Be^{-\gamma}/u)^j}{j!}.
\tag{9}
\]
Here ties of finite least prime factors can be resolved by smallest offset; with probability tending to one in any bounded positive-threshold region there is no tie, since primes of size \(>e^{uH}>BH\) cannot divide two different entries. The limiting spatial maximum is unique almost surely.

**Theorem 3 (independent logarithmic prime-factor decorations).** Fix \(0<u<T<\infty\). At each offset \(j\) with \(P^-(n+j)>e^{uH}\), retain all its distinct prime divisors with \(e^{uH}<p\le e^{TH}\), as the finite point measure
\[
            \eta_j=\sum_{\substack{p\mid n+j\\ e^{uH}<p\le e^{TH}}}
                                     \delta_{\log p/H}.
\tag{10}
\]
The decorated spatial point measure
\[
       \mathcal D_{X,H}^{u,T}
       =\sum_{\substack{j\le BH\\ P^-(n+j)>e^{uH}}}
                             \delta_{(j/H,\eta_j)}
\tag{11}
\]
converges to a marked Poisson process whose locations have intensity \(e^{-\gamma}dx/u\), and whose independent and identically distributed decorations, independent of all locations, are Poisson point measures on \((u,T]\) of intensity \(dt/t\). The convergence is uniform in the same arbitrary classes a. This means in particular that for any finite partition of \((u,T]\) into intervals, the vector of distinct-prime counts in those intervals at a given limiting location consists of independent Poisson variables with means \(\log(v/s)\) for a part \((s,v]\). Different limiting locations have independent full vectors. These decorated finite-dimensional descriptions are consistent as T increases and give the limit over every finite logarithmic band above u. No claim is made about factors on the scale \(\log p\asymp\log X\); condition (2) is essential to the available sieve.

## 3. Sieve input and deterministic small-prime stages

We use the standard fundamental lemma for a multiplicative sieve density \(g(d)\), squarefree d. In the form of Tao–Teräväinen [TT, §6 fundamental lemma] or Tao's explicit notes [T, Lemma 17 and Cor.19], if \(0\le g(p)<1\), the sieve dimension condition
\[
  \prod_{y<p\le z}(1-g(p))^{-1}
                   \le C_r(\log z/\log y)^r\qquad(2\le y\le z)
\tag{12}
\]
holds with fixed r and constant \(C_r\), and the intersections of excluded event sets \(E_p\) are counted by \(Yg(d)+R_d\), then for level D and \(s=\log D/\log z\to\infty\) the survivor count is
\[
         Y\prod_{p\le z}(1-g(p))(1+o_r(1))
                    + O\!\left(\sum_{d\le D}|R_d|\right).
\tag{13}
\]
The sum over d need only include squarefree integers with prime factors at most z. The relative \(o_r(1)\) is uniform for fixed dimension bounds, with a classical exponentially decreasing function of s. We only need convergence to zero and a uniform bound, not a specific rate. The source variants using primes \(p<z\) rather than \(p\le z\) are identical upon moving z just beyond the last included prime.

In all applications, \(g(p)=\rho(p)/p\) where \(\rho(p)\) is the number of excluded residues, either one for primes up to w or at most r for primes greater than w, and zero at unused primes. In the latter case eventually \(w>2r\). By Mertens and \((1-g(p))^{-1}\le(1-1/p)^{-r}(1+O_r(p^{-2}))\) for \(p>2r\), condition (12) holds uniformly. For the inner sieve across one excluded residue at every p there is no relative local error. If the source requires a single dimension constant in (12), take a sufficiently large fixed one depending on r. These conditions are independent of the shifts and residue a.

We give the precise remainder counts each time. Let
\[
                 V(y)=\prod_{p\le y}(1-1/p)
                          \sim e^{-\gamma}/\log y .
\tag{14}
\]
For any fixed positive-length interval I, the allowed offsets after the small primes are
\[
          J_a(I)=\{j\in\mathbb Z:1\le j\le BH,\ j/H\in I,\
                                      \gcd(a+j,Q)=1\}.
\]
Uniformly in a,
\[
                        |J_a(I)|\sim |I| H V(w).
\tag{15}
\]
Indeed in the interval of offsets of length \(|I|H+O(1)\) the forbidden set at each p≤w is just \(-a\bmod p\). Its intersection over a squarefree d dividing Q is a single class by CRT, counted within an error O(1). Choose level \(D_0=H^{1/2}\). By (4), \(\log D_0/\log w\to\infty\). The fundamental lemma gives a main term \((|I|H+O(1))V(w)(1+o(1))\) and error \(O(H^{1/2})\). Since \(V(w)\sim e^{-\gamma}/\log w\) and \(\log w=o(\log H)\), the error is \(o(HV(w))\). The estimate holds in every residue class, not just in probability over a. Degenerate intervals of length zero contribute at most one offset; their limiting counts above any positive mark threshold are zero by the single-offset bounds below.

## 4. Joint rough probabilities, uniform after arbitrary small-prime conditioning

Let r be fixed, \(j_1,\ldots,j_r\) distinct offsets in \([1,BH]\), assumed allowed, i.e. \(\gcd(a+j_i,Q)=1\) for all i. Fix positive \(u_1,\ldots,u_r\), or allow them all to vary in a fixed compact subinterval of \((0,\infty)\). Put \(z_i=e^{u_i H}\) and \(z_*=\max_i z_i\); eventually all \(z_i>w\). We prove
\[
 \mathbf P_a\big(P^-(n+j_i)>z_i,\ 1\le i\le r\big)
        =(1+o(1))\prod_{i=1}^r\frac{V(z_i)}{V(w)}
\tag{16}
\]
uniformly in a and the allowed distinct tuple. If any offset is not allowed the probability is exactly zero.

Write \(n=a+Q\ell\) for an integer \(\ell\) in the interval corresponding to \([X,2X]\). Its length \(N_a\) in integers satisfies
\[
               N_a=X/Q+O(1)=X^{1-o(1)}
\tag{17}
\]
uniformly in a, because \(\log Q=O(w)=o(\log X)\). For each \(w<p\le z_*\), the forbidden residues of \(\ell\bmod p\) are the roots of \(a+Q\ell+j_i\equiv0\pmod p\) over labels with \(p\le z_i\). Since Q invertible modulo p, their number is
\[
 \rho(p)=|\{j_i\bmod p : p\le z_i\}|\le r,
 \qquad r(p)=|\{i:p\le z_i\}|.
\tag{18}
\]
Set \(\rho(p)=0\) for all other p. At any squarefree d the intersection of these event sets is a union of \(\rho(d)=\prod_{p\mid d}\rho(p)\) classes, counted with error \(O(\rho(d))\). For any fixed r,
\[
          \sum_{d\le D}\rho(d)\le
             \sum_{d\le D}\tau_r(d)
               \ll_r D(1+\log D)^{r-1};
\tag{19}
\]
here \(\tau_r\) counts ordered factorizations in r positive integers, and the bound follows by summing over the first \(r-1\) factors with harmonic bounds, or by elementary induction. Take \(D=X^{1/3}\). The logarithmic ratio \(s\) tends to infinity since \(\log z_*=O(H)=o(\log X)\). Applying (13) and dividing by \(N_a\), we obtain the local product
\[
 \mathbf P_a(\text{joint rough})
 =(1+o(1))\prod_{w<p\le z_*}(1-\rho(p)/p)
                       + O(X^{-2/3+o(1)}).
\tag{20}
\]
All small primes have already been imposed through allowed offsets; there is no hidden admissibility loss.

We now compare the product to that for independent labels. Let
\(D_{\mathbf j}=\prod_{i<h}|j_i-j_h|\), a positive integer with \(\log D_{\mathbf j}\ll_r\log H\). If \(p\nmid D_{\mathbf j}\), the active residues are distinct, and \(\rho(p)=r(p)\). Since p>w>2r, Taylor expansion of the logarithm yields
\[
 \log(1-\rho(p)/p)-r(p)\log(1-1/p)
          =\frac{r(p)-\rho(p)}p+O_r(p^{-2}).
\tag{21}
\]
The first term is nonnegative and can be nonzero only if \(p\mid D_{\mathbf j}\). Uniformly over all tuples,
\[
 \sum_{\substack{p>w\\p\mid D_{\mathbf j}}}\frac1p
   \le \frac{\log D_{\mathbf j}}{w\log w}
   \ll_r \frac{\log H}{w\log w}=o(1).
\tag{22}
\]
We used that each such prime costs at least \(\log w\) in the logarithm of the product of differences, and contributes at most \(1/w\). Also \(\sum_{p>w}p^{-2}=O(1/w)\). Summing (21) and exponentiating gives uniformly
\[
 \prod_{w<p\le z_*}(1-\rho(p)/p)
     =(1+o(1))\prod_{w<p\le z_*}(1-1/p)^{r(p)}
     =(1+o(1))\prod_{i=1}^r\frac{V(z_i)}{V(w)}.
\tag{23}
\]
Each ratio is \((1+o(1))(\log w)/(u_i H)\) by Mertens; their product is at least a fixed positive multiple of \((\log w/H)^r\). Since \(H=o(\log X)\), the absolute remainder in (20) is negligible relative to this. This proves (16). Importantly, we did not need to average the singular series over active tuples: (22) makes the unsifted-prime correction uniformly small after the conditioning, while (15) counts the sifted positions in each arbitrary residue class.

## 5. Finite moments and the marked inverse limit

For fixed \(0<u<v\le\infty\) and offset j, the event \(u<t_j\le v\) is exactly the difference between the events \(P^-(n+j)>e^{uH}\) and \(P^-(n+j)>e^{vH}\), taking the latter event as empty at v infinite. This handles exact cutoff equality by the chosen half-open intervals. For any fixed collection of distinct allowed offsets with mark intervals \((u_i,v_i]\), inclusion–exclusion and (16) give
\[
 \mathbf P_a(u_i<t_{j_i}\le v_i,\ 1\le i\le r)
  =(1+o(1))\prod_{i=1}^r
       \left(\frac{V(e^{u_iH})-V(e^{v_iH})}{V(w)}\right)
  =(1+o(1))(\log w/H)^r
                 \prod_{i=1}^r(u_i^{-1}-v_i^{-1}).
\tag{24}
\]
For a finite fixed family of positive-length mark intervals their differences are positive fixed constants after rescaling, so the finite signed error sum remains relative \(o(1)\); no assertion of relative error for shrinking mark intervals is needed. An infinite upper end is covered by the direct rough probability. All errors uniform over a and its allowed tuples.

Consider disjoint rectangles \(R_\ell=I_\ell\times(u_\ell,v_\ell]\), with positive-length intervals, fixed endpoints, and fixed number of labels, and denote their counts by \(Z_\ell\). For any fixed nonnegative integers \(r_\ell\), the product of falling factorials \(\prod_\ell (Z_\ell)_{r_\ell}\) counts ordered tuples of offsets with corresponding events. Because rectangles disjoint, a repeated offset across different rectangles cannot contribute (including a common endpoint with half-open convention). Within each rectangle the falling factorial already requires distinct offsets. Thus its expectation is a sum over distinct allowed tuples. Put \(r=\sum r_\ell\). By (15) the number of tuples with required positions but ignoring distinctness is
\[
        (1+o(1))(HV(w))^r\prod_\ell |I_\ell|^{r_\ell}.
\]
The number with a repeated offset is \(O_r((HV(w))^{r-1})\): choose a pair of labels to identify and bound all the remaining allowed choices by \(\sup_\ell |J_a(I_\ell)|=O(HV(w))\). This is negligible because \(HV(w)\to\infty\). Multiply by (24) to obtain
\[
    \mathbf E_a \prod_\ell (Z_\ell)_{r_\ell}
       \longrightarrow
        \prod_\ell\left(e^{-\gamma}|I_\ell|
                              (u_\ell^{-1}-v_\ell^{-1})\right)^{r_\ell}.
\tag{25}
\]
Every moment limit is uniform in a. These are the mixed factorial moments of independent Poisson variables. For completeness, the first moments imply tightness of the count vector, higher fixed moments imply uniform integrability of every lower fixed moment, and any subsequential limit has exactly (25). The independent Poisson vector is moment determinate, for instance its joint moment generating function is finite on all real arguments, and its mixed moments determine its law by considering every real linear combination. Hence the count vector converges in law. Uniformity follows by taking any sequence of residue classes along a putative failure; the same moment reasoning gives convergence on that sequence. This proves (6), including the zero and infinite cases just handled.

The count in marks \(t>T\) has mean tending uniformly to \(Be^{-\gamma}/T\) by (15) and (16) with r=1. Markov gives no escape as \(T\to\infty\), in the order \(\lim_{T\to\infty}\limsup_X\sup_a\). Fixed positive lower thresholds give tight total counts. On compact subrectangles, partition into fixed small rectangles; (25), bounded expected total counts, and uniform continuity show convergence of Laplace functionals of nonnegative continuous compactly supported tests. The limit is the Poisson process characterized by its independent rectangle counts. This proves the point-process assertion of Theorem 1.

For (7), take B=1, \(I=(0,1]\), \(Z=\#\{t_j>u\}\). The event in (7) is exactly \(Z=0\). Discrete Poisson convergence gives its probability, e.g. as \(Z\) lies below \(1/2\). For (8), split \([0,B]\) at the finitely many window endpoints; in each disjoint subinterval the event is no point with mark above the minimum of the thresholds of the windows covering that subinterval. Endpoint offsets have total probability \(o(1)\) of exceeding any of the fixed thresholds, by (16), so the formula follows from independence of counts and integration. The r-th largest height event is precisely at most r−1 points with mark above u, giving (9). In the limit the maximum is finite and positive almost surely with continuous distribution and no ties; conditional on any number of points above a threshold their locations are independent uniform and independent of their marks. Consequently the largest mark and its location are independent as asserted. To transfer to the finite processes, restrict to \([\epsilon,T]\), use point-process convergence and uniqueness, then let \(T\to\infty\) using the tail bound and \(\epsilon\downarrow0\) using \(\Pr(Z_{>\epsilon}=0)\to\exp(-Be^{-\gamma}/\epsilon)\). This completes the corollaries.

## 6. Prime-divisor decorations: arbitrarily many rare positions simultaneously

We now prove Theorem 3. Fix r distinct allowed offsets as in §4, and give them the common rough threshold \(z=e^{uH}\). Let \(A\) be the event they are all rough above z, so that
\[
                \mathbf P_a(A)=(1+o(1))(V(z)/V(w))^r .
\tag{26}
\]
Fix any nonnegative integer d (the order of a future factorial moment). Assign d prime labels to these r positions, with each prime in \((z,e^{TH}]\), requiring the assigned primes distinct across all positions. We show
\[
 \mathbf P_a\big(A,\ p\mid n+j_i\text{ for all assigned pairs }(p,i)\big)
   =(1+o(1))\mathbf P_a(A)\prod_{p\ {\rm assigned}}\frac1p
\tag{27}
\]
uniformly also in the prime choices. This is a relative statement even for very large assigned primes.

The primes are all coprime to Q; let \(M=\prod p\). The assigned congruences determine one class of n modulo \(QM\) by CRT, because for distinct primes there is no consistency restriction. Since \(\log M\le d T H=o(\log X)\), the number of representatives in \([X,2X]\) is \(X/(QM)+O(1)=X^{1-o(1)}\), uniformly; its ratio to the original class size (17) is \((1+o(1))/M\). Inside the new progression the rough sieve uses only primes at most z, none dividing M. The local excluded residues are unchanged in number (18) because \(QM\) invertible at each prime \(w<p\le z\). The count has the same form (19), relative progression length \(X^{1-o(1)}\), and level \(X^{1/3}\). Applying (20)–(23) to the new progression, its relative rough probability is again \((1+o(1))(V(z)/V(w))^r\), uniformly. Divide by (26) and multiply the progression fraction to prove (27). If a prime is assigned to two distinct positions, it cannot divide both since \(p>z>BH>|j_i-j_h|\) eventually. Such cases have probability exactly zero.

To identify the conditional factor marks, fix disjoint intervals \(L_b=(s_b,t_b]\subseteq(u,T]\), with positive lengths. Define for each selected offset
\[
           C_{i,b}=\#\{p\mid n+j_i:\ e^{s_bH}<p\le e^{t_bH}\}.
\]
Condition on A. For any finite array of nonnegative integers \(d_{i,b}\) with total d, expand the mixed factorial moment \(\prod(C_{i,b})_{d_{i,b}}\) as a sum over ordered prime labels. Within any fixed coordinate the factorial forces distinctness, across bands it is automatic, and across positions collisions give probability zero as just shown. By (27), the expectation is
\[
 (1+o(1))\sum_{\substack{\text{assigned prime tuples}\\\text{all distinct}}}
                                      \prod_{p\ {\rm assigned}}\frac1p.
\tag{28}
\]
The error is uniform relative to the sum because all weights are nonnegative. The unrestricted sum factors into the corresponding prime reciprocal band sums. Each such sum converges by Mertens to
\[
       \sum_{e^{sH}<p\le e^{tH}}\frac1p
                  \longrightarrow \log(t/s).
\tag{29}
\]
Removing a repeated prime costs \(O_{d,u,T}(\sum_{p>z}p^{-2})=o(1)\), by identifying a pair of labels and using bounded reciprocal sums for the remaining labels. Thus (28) converges to
\[
                 \prod_{i,b}(\log(t_b/s_b))^{d_{i,b}} .
\tag{30}
\]
The same tightness, uniform integrability and moment-determinacy argument after (25) proves that, conditional on A, the full finite array \(C_{i,b}\) converges to independent Poisson coordinates of means (29), uniformly over every allowed tuple, even if the offsets are very close. The probability of a repeated prime power in the indicated band is negligible for these r rough points: the proof of (27) with one modulus \(p^2\) instead of p is unchanged because \(p^2\le e^{2TH}=X^{o(1)}\); the resulting conditional probability of divisibility by \(p^2\) is \((1+o(1))/p^2\), whose sum over p>z tends to zero. We count distinct primes throughout, so this additional observation is not needed for (30).

Finally consider finitely many decorations specified by their count vector in a finite partition of \((u,T]\); these vectors range over a countable discrete set \(\mathbb N_0^b\). Let \(\mathcal C_\ell\) be fixed sets of such vectors, and form disjoint cylinders \(I_\ell\times\mathcal C_\ell\) in the spatial/decoration product. For a fixed tuple of positions satisfying the spatial restrictions, its joint cylinder probability is the rough probability (26) times a conditional probability of the corresponding mark vector events. By (30), this latter probability converges uniformly to the product of the independent decoration probabilities. On a countable discrete space convergence in law and tightness imply convergence for arbitrary fixed sets (truncate the countable space to a finite box); the uniformity again follows along every sequence. Summing over distinct allowed position tuples by (15), exactly as for (25), gives all mixed factorial moments of the cylinder count vector with limits those of independent Poisson variables of means
\[
            (e^{-\gamma}/u)|I_\ell|\,\mathbb P(\Pi\in\mathcal C_\ell),
\tag{31}
\]
where \(\Pi\) is the independent factor-count vector of (30). If some decoration class has probability zero, the uniform conditional probability tends to zero and the same absolute computation gives zero limiting factorial moments; no relative estimate is claimed in that case. For overlapping spatial intervals the disjointness of full cylinders still excludes repeated positions across different cylinders.

The total number of locations is tight by the one-point rough moment; the expected sum of the number of prime labels in all decorations is bounded uniformly. The latter follows by taking r=1 and d=1 in (27), summing the prime reciprocals in (29), and then summing over (15). Thus by Markov there is uniform tightness of total numbers of spatial marks and prime labels. For a fixed finite partition, (31) gives convergence to the spatial Poisson process with independent count-vector decorations. Refine the partitions of \((u,T]\) with mesh tending to zero. Counts of factors on any fixed endpoint are negligible by (27): for each j at most one prime can have exactly the endpoint logarithm, with conditional probability \(O(e^{-uH})\), and there are only an expected bounded number of rough locations. In the limiting decoration measure there are no endpoint atoms since \(dt/t\) is absolutely continuous. On the events where the total number of labels and locations is bounded, approximation of each prime mark by its bin endpoint changes integrals against continuous tests by at most the uniform modulus of continuity times that bound. This proves convergence of the full finite-measure decorations (10) and of their spatially marked process (11). Equivalently one can use the countable generating family of interval counts and tightness of random finite measures on the compact mark interval. The Poisson laws of (30) give the unique decoration process of intensity \(dt/t\). All bounds were uniform in a, proving Theorem 3.

Taking only the smallest factor of each decoration gives a direct consistency check with (5): for a Poisson process of intensity \(dt/t\) above u the probability of having no point up to v is \(\exp(-\int_u^v dt/t)=u/v\). Multiplying the rough location intensity \(e^{-\gamma}/u\) by this tail gives \(e^{-\gamma}/v\). This is also the explicit thinning relation implied by the simultaneous-cutoff theorem. We do not use this check to establish Theorem 1; the latter already handled unbounded upper cutoffs directly.

## 7. Scope and citations

The essential two-scale choice is \(w=H^{o(1)}\), \(w\gg\log H\). It lets us count allowed positions uniformly in every arbitrarily chosen small-prime phase by a one-dimensional sieve in the offset variable, and makes all remaining \(r\)-tuple collision singular factors uniformly \(1+o(1)\) by (22). The different threshold and prime-label progressions remain \(X^{1-o(1)}\) long because \(H=o(\log X)\). This provides exact joint and decorated laws beyond a fixed whole-period reduced-residue spacing distribution. We make no claim of a uniform approximation over growing numbers of test rectangles or growing r, of independence of prime factors at macroscopic scales, or of a pointwise covering bound. In particular the original #929 worst-case problem remains open here.

[E] P. Erdős, *Problems and results on number theoretic properties of consecutive integers and related questions*, Proceedings of the Manitoba Conference on Numerical Mathematics and Computing (1975), 1976, pp.25–44. Original #929 question, actual PDF https://www.renyi.hu/~p_erdos/1976-39.pdf . The formal-conjectures statement and direct July 2026 report below distinguish existence/positive periodic density from typical-start probability.

[R929] *Erdős Problem #929: Runs with small prime factors — working report*, July 28, 2026, actual https://www.erdosproblemaday.com/report/929 . Exact primorial Jacobsthal inversion and known bounds; no marked typical inverse limit is asserted there.

[H1] C. Hooley, *On the difference between consecutive numbers prime to n. II*, Publ. Math. Debrecen 12 (1965), 39–49. [H2] C. Hooley, *On the difference between consecutive numbers prime to n. III*, Math. Z. 90 (1965), 355–364, DOI 10.1007/BF01112354. Classical reduced-residue spacing distribution and independence. See the precise prior citation and discussion in [GK, p.2]. We claim no first Poissonian reduced-residue gap result.

[GK] A. Granville and P. Kurlberg, *Poisson statistics via the Chinese remainder theorem*, Adv. Math. 218 (2008), 2013–2042, arXiv:math/0412135, actual https://arxiv.org/abs/math/0412135 and author-hosted PDF https://kurlberg.github.io/eprints/crt.pdf . General CRT spacing antecedent.

[Ga] P. X. Gallagher, *On the distribution of primes in short intervals*, Mathematika 23 (1976), 4–9, DOI 10.1112/S0025579300016442. The classical factorial-moment framework under prime tuples is prior; here the rough-event estimates are unconditional.

[GT] A. Gafni and T. Tao, *Rough numbers between consecutive primes*, arXiv:2508.06463v1, actual full HTML https://arxiv.org/html/2508.06463v1 , introduction, Lemma 2.1, §§2–3. Exact rough-number moment and concentration methods with growing mean, and the solution of Erdős #682. The different 2026 *Multiplicity Constants for Rough Numbers in Prime Gaps*, arXiv:2610.10582, concerns endpoint-conditioned gap local sieve constants, not our typical-window marked logarithmic factor law.

[T] T. Tao, *254A, Notes 4: Some sieve theory*, Jan. 21, 2015, Lemma 17, Corollary 19, actual https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/ . Directly verified multiplicative combinatorial sieve weights, uniform dimension hypothesis and remainder sum. [TT] T. Tao and J. Teräväinen, *Quantitative bounds for Gowers uniformity of the Möbius and von Mangoldt functions*, J. Eur. Math. Soc. 27 (2025), 1321–1384, arXiv:2107.02158, §6 classical fundamental lemma. All use is of its standard abstract sieve conclusion (13), not a prime tuple theorem.

[P] Stone, *A marked Poisson process of the least prime factors in growing short intervals, including prime starting points*, January 1, 2027, actual canonical manuscript, immutable pin `7ac45a748684438c3d752791da372c6dc9a59215/Number-Theory/ErdosHooleyFreiberg-LeastPrimeFactors-ExactMarkedPoissonShortIntervals-ActualPrimeAnchors-20270101/paper.md`. Theorem 1 and 2, Lemma 3, §§2–5. Its actual proof was read before this distinct scope was finalized. In particular the original marked-process and Fréchet laws, integer and prime actual anchors, fixed congruences, profinite expected conditional approximation and first collision-product argument are credited there. Our condition (4) and sieve in the position variable provide the uniform deterministic growing-congruence upgrade, and prescribed independent large-prime divisibility in the anchored sieve gives the new factor decorations.

[F] T. Freiberg, *Biases in the distribution of primes in short intervals*, arXiv:2609.33692v2, December 22, 2026, §12 and Cor.12.7, exact second-order one-threshold random-sieve count laws and reduced-residue-rooted gap void laws, credited already in [P]. No first random-sieve or fixed-threshold Poisson assertion.

[Ford] Kevin Ford, *Joint Poisson distribution of prime factors in sets*, Math. Proc. Camb. Philos. Soc. 173 (2022), 189–200, arXiv:2006.12650, actual author PDF https://www.ford126.web.illinois.edu/wwwpapers/prime_poisson.pdf , Theorem 1 (joint Poisson approximation for arbitrary disjoint sets of subpolynomial primes of a uniform integer), and *Poisson approximation of prime divisors of shifted primes*, IMRN 2025 rnaf079, DOI 10.1093/imrn/rnaf079, arXiv:2408.03803, actual author PDF https://www.ford126.web.illinois.edu/wwwpapers/Kubiliusshift.pdf , Theorems 1–2 (shifted-prime Kubilius approximation under Hypothesis Z, available unconditionally for a fixed positive level by BV). The latter's stated error depends on the fixed shift a and includes \(e^{-\alpha u\log u}+(\log x)^{-A}\), \(u=\log x/\log y\). Both one-integer or one-fixed-shift prime-factor Poisson results are important antecedents. They do not state spatially marked rare positions in a growing window, relative conditioning simultaneously on multiple varying rare rough shifts and uniformity across all growing primorial classes. In particular for arbitrary \(H=o(\log X)\) the quoted absolute small-prime-approximation error need not be negligible relative to the probability \(H^{-r+o(1)}\) of the simultaneous rare-event conditioning. Our relative sieve and its decoration-label factorial-moment calculation address this distinct range; no first independent prime-factor Poisson approximation is claimed.

Current targeted search located Hooley/Gallagher, Granville–Kurlberg, Gafni–Tao, the 2024 short-interval rough variance and October 2026 gap multiplicity constants, but no matching all-class growing quenched actual law or prime-factor decorations. Latest complete raw record caches WRS 14,045 and AIRR 5,340 queried under rough/marked/Poisson/Fréchet/least factor/Jacobsthal aliases: no relevant exact match (five unrelated AIRR hits). Independent Comb cold audit HARD of the 31,001-byte mathematical version, including entire decoration proof; no reported gap. The canonical exact marked antecedent [P] was found by Director prior gate and the present scope reframed accordingly. The proof of the new strengthened results is unchanged.
Independent discovery cold audit HARD on exact 35,108-byte mathematical and editorial baseline: both fundamental-lemma stages, uniform fixed offset residue classes, pair collision product, actual progression lengths and relative normalization, prime-factor decoration factorial moments/repeats, tightness and fixed window boundaries reconstructed. No gap. Together with prior root and combinatorics HARD this freezes the distinct integer-anchor extension; prior January 1 marked law is credited and no worst-case #929 claim is made.
