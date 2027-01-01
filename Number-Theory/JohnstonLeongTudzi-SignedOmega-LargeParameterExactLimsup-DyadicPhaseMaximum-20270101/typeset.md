# Exact large-parameter limit superior for the signed Omega summatory function

Blake Stone — January 1, 2027

## Abstract

For \(a>2\) let \(v=\log_2 a\), \(W_a(x)=\sum_{1\le n\le x}(-a)^{\Omega(n)}\), with prime factors counted with multiplicity, and \(s_a=\limsup_{x\to\infty}|W_a(x)|/x^v\). Johnston, Leong and Tudzi conjectured the eventual strict inequality \(|W_a(x)|<x^v\) for every fixed real \(a\ge2\), and separately the limit \(s_a\to1\) at infinity. We derive a uniform exact limiting dyadic phase for all \(a>2\). For every real \(a\ge32\) its absolute maximum occurs uniquely at the initial phase \(t=1\), and hence \(s_a\) equals its limit along powers of two. The exact value is an absolutely convergent integer-coefficient power series in \(1/a\). Its first terms are \(s_a=1-2/a+7/a^2+O(a^{-3})\). In particular \(s_a<1\) throughout \(a\ge32\), establishing that entire unbounded parameter range of the first conjecture. We credit the source's geometric odd-part decomposition and its phase formula at \(a=3\), and trureturing's prior proof of the weaker limit conjecture. No assertion is made here about the remaining \(2\le a<32\), including the original Sun conjecture at \(a=2\).

## 1. Precise result and source scope

Define \(\Omega(1)=0\) and \(\Omega(n)=\sum_p v_p(n)\) for every positive integer. Let \(a>2\) be real, \(v=\log_2 a\). For odd \(m\ge1\) and \(1\le t<2\), define the integer
\[
D_t(m)=\lceil\log_2(m/t)\rceil-\Omega(m),\qquad
B_a(t)=\sum_{\substack{m\ge1\\m\ {\rm odd}}}(-a^{-1})^{D_t(m)}.
\tag{1}
\]
Then set
\[
F_a(t)=\frac{a}{a+1} t^{-v}B_a(t).
\tag{2}
\]
The series in (1) converges absolutely and uniformly in \(t\) for every fixed \(a>2\).

**Theorem 1.** Uniformly for \(1\le t<2\),
\[
\frac{W_a(2^N t)}{(-1)^N(2^N t)^v}
=F_a(t)+o(1)\qquad(N\to\infty).
\tag{3}
\]
Consequently
\[
s_a=\sup_{1\le t<2}|F_a(t)|.
\tag{4}
\]
For each \(a>2\) the right side is a well-defined finite positive real number.

**Theorem 2.** If \(a\ge32\), then \(F_a(1)>0\) and
\[
|F_a(t)|<F_a(1)\qquad(1<t<2).
\tag{5}
\]
In particular
\[
\boxed{s_a=\frac{a}{a+1}\sum_{j=0}^\infty
\frac{(-1)^j N_j}{a^j}},
\qquad
N_j=\#\left\{m\ge1:\ m\ {\rm odd},\
\lceil\log_2m\rceil-\Omega(m)=j\right\}.
\tag{6}
\]
The coefficients \(N_j\) are nonnegative integers independent of \(a\), each finite and explicitly enumerable. In particular
\[
N_0=N_1=1,\quad N_2=5,\qquad
s_a=1-\frac2a+\frac7{a^2}+O(a^{-3}).
\tag{7}
\]
For every fixed real \(a\ge32\), \(s_a<1\), so \(|W_a(x)|<x^v\) for all sufficiently large real \(x\).

The source is D. R. Johnston, N. Leong, and S. Tudzi, *New bounds and progress towards a conjecture on the summatory function of \((-2)^{\Omega(n)}\)*, Experimental Mathematics 35(3) (2026), 453–479, DOI 10.1080/10586458.2025.2483942, actual preprint arXiv:2408.04143v3, https://arxiv.org/pdf/2408.04143v3. Their Conjecture 1.1 is Sun's \(a=2\) inequality for \(x\ge3078\). Conjecture 1.4 generalizes this to every real \(a\ge2\) with a parameter-dependent eventual threshold; Theorem 1.5 bounds \(s_a\) for all \(a>2\), Theorem 1.6 establishes \(s_3=0.813\pm0.158<1\), and their last Conjecture 5.1 asks for the limit \(s_a\to1\). Theorem 2 is a resolution of the unbounded range \(a\ge32\) of Conjecture 1.4 and an exact formula for \(s_a\) in that range, not a full solution of Conjecture 1.4.

The prior trureturing result D5/S3/Arith/Robin/Analytic/OmegaSigned/JLTConjecture.result in release e5692c67d463 (https://www.trureturing.org/research/johnston-leong-tudzi-2026-conjecture-5-1/) establishes Conjecture 5.1 by a simpler odd-part bound, and explicitly distinguishes that result from the then-unresolved large-\(a\) part of Conjecture 1.4. Our new assertion is the exact global phase optimization and its strict margin for every fixed \(a\ge32\); we make no first-priority claim for Conjecture 5.1.

## 2. Uniform limiting dyadic phase

Let \(x=2^N t\), where \(N=\lfloor\log_2 x\rfloor\) and \(1\le t<2\). Every integer \(n\ge1\) is uniquely \(2^j m\) with \(m\) odd, \(j\ge0\). Thus
\[
W_a(x)=\sum_{\substack{m\le x\\m\ {\rm odd}}}
(-a)^{\Omega(m)}\frac{1-(-a)^{J_m+1}}{1+a},
\qquad J_m=\left\lfloor\log_2(x/m)\right\rfloor.
\tag{8}
\]
The two terms on the right are the lower endpoint and the signed upper endpoint of each geometric sum. This is the familiar decomposition underlying the source's Section 4. The identity \(J_m=N-\lceil\log_2(m/t)\rceil\) implies
\[
\frac{(-a)^{\Omega(m)+J_m}}{(-1)^N x^v}
=t^{-v}(-1)^{D_t(m)}a^{-D_t(m)}.
\tag{9}
\]
The contribution from the upper endpoints in (8) is therefore the truncation to \(m\le x\) of (2).

For \(m\) odd write \(w_a(m)=a^{\Omega(m)}/m^v\). Since \(p>2\) implies \(a/p^v<1\), and \(v>1\), the Euler product
\[
\sum_{m\ {\rm odd}}w_a(m)
=\prod_{p>2}\left(1-\frac a{p^v}\right)^{-1}
=:Q(a)<\infty
\tag{10}
\]
converges. Indeed the sum of \(a/p^v\) is finite and each factor is well-defined; absolute nonnegative product expansion gives the equality. Since \(\lceil\log_2(m/t)\rceil\ge\log_2(m/t)\),
\[
t^{-v}a^{-D_t(m)}\le w_a(m).
\tag{11}
\]
This gives uniform absolute convergence of (1), since \(t^v\le2^v=a\) on the phase interval. The truncated tail of (2) at \(m>x\) is at most \((a/(a+1))\sum_{m>2^N,\ m\ {\rm odd}}w_a(m)\), which tends to zero uniformly.

The contribution of the lower endpoints in (8) after normalization is at most
\[
\frac1{a+1}\sum_{\substack{m\le x\\m\ {\rm odd}}}
w_a(m)(m/x)^v=o(1)
\tag{12}
\]
uniformly in the phase: the summands are bounded by \(w_a(m)/(a+1)\), while for each fixed \(m\) their supremum over \(x=2^Nt\) tends to zero as \(N\to\infty\). This is dominated convergence for the absolutely summable majorant (10). Equations (8)–(12) prove (3). Every \(x\ge1\) has exactly one such dyadic phase; taking the uniform upper bound and evaluating any fixed phase along \(2^N t\) yields (4).

In fact \(s_a\ge1/2\) by the standard jump argument from the source: the left limit and right value of \(W_a(x)/x^v\) at \(x=2^N\) differ by \((-1)^N\), and the left limit is approachable from below. This also proves positivity in (4). The source's equation (4.15) gives the earlier explicit phase expression at \(a=3\) after removing powers of 2 and 3. The contribution here is the all-\(a>2\) uniform formulation and its subsequent exact optimization, not the geometric decomposition itself.

## 3. Exact maximizer at \(t=1\)

In the rest of the proof let \(a\ge32\), hence \(v\ge5\), and abbreviate \(B=B_a\).

### 3.1. Coefficients at the initial phase

For an odd integer \(m\ge1\) we have
\[
m\ge3^{\Omega(m)}\ge 2^{(3/2)\Omega(m)}.
\tag{13}
\]
This is because \(3^2>2^3\). It follows that
\[
D_1(m)\ge \log_2m-\Omega(m)\ge\frac13\log_2m.
\tag{14}
\]
In particular \(N_j\le 8^j\), since every contributing \(m\) is at most \(8^j\). Equation (14) forces \(m=1\) when \(j=0\), and \(m=1\) does contribute. The identity \(D_1(m)=1\) holds precisely at \(m=3\): for \(\Omega(m)=1\) this follows by testing the odd primes, and for \(\Omega(m)\ge2\) the bound \(m\ge3^{\Omega(m)}>2^{\Omega(m)+1}\) excludes it. To have \(D_1(m)=2\) we need \(2^{\Omega(m)+1}<m\le2^{\Omega(m)+2}\); (13) sharp in base 3 gives \((3/2)^{\Omega(m)}\le4\), so \(\Omega(m)\le3\). The contributing lists are \(5,7\) for \(\Omega=1\), \(9,15\) for \(\Omega=2\), and \(27\) for \(\Omega=3\). Thus \(N_2=5\). We obtain
\[
B(1)=1-a^{-1}+5a^{-2}+R,\qquad
|R|\le \sum_{j\ge3}(8/a)^j
=\frac{(8/a)^3}{1-8/a}.
\tag{15}
\]
For the initial lower bound it is enough to use
\[
B(1)\ge1-\frac1a-\sum_{j\ge2}(8/a)^j
\ge1-\frac1{32}-\frac{(1/4)^2}{1-1/4}
=\frac{85}{96}>\frac78.
\tag{16}
\]
The right side is positive. (Using the actual positive second coefficient improves this estimate, but we will not need that.)

### 3.2. Near the initial phase: the crossing bound

Fix \(1<t\le11/10\), let \(h=t-1\). The only \(m\) for which \(D_t(m)\ne D_1(m)\) are odd \(m\) lying in intervals
\[
2^k<m\le t2^k
\tag{17}
\]
for integers \(k\ge0\). The intervals are disjoint since \(t<2\). If an odd \(m\) is in (17), the ceiling decreases from \(k+1\) to \(k\), including at the right endpoint. Since \(m\ge2^k+1\), nonemptiness requires \(h2^k\ge1\); as \(h\le1/10\) this forces \(k\ge4\). The number of odd integers in (17) is at most the number of integers there, hence at most \(h2^k+1\le2h2^k\). The case \(m=1\) does not change.

We also have the slightly stronger elementary estimate
\[
\log_2 3>\frac{19}{12},\qquad
\log_2(11/10)<\frac17 .
\tag{18}
\]
The integer checks are \(3^{12}=531441>524288=2^{19}\) and \(11^7=19487171<2\cdot10^7\). Thus for \(m\) in (17),
\[
\Omega(m)\le \frac{\log_2 m}{\log_2 3}
\le\frac{12}{19}(k+\tfrac17),
\qquad
D_t(m)=k-\Omega(m)\ge\frac7{19}k-\frac1{10},
\tag{19}
\]
where \(12/133<1/10\). In particular the absolute change in the associated summand of \(B\) is
\[
(1+a^{-1})a^{-D_t(m)}\le2a^{1/10}a^{-7k/19}.
\tag{20}
\]
This bound uses the actual parity reversal at each ceiling crossing, not a presumed sign of the total change.

Put \(r=2a^{-7/19}\). Summing (20) over (17) and using absolute convergence gives
\[
|B(t)-B(1)|\le4h\,a^{1/10}\frac{r^4}{1-r}.
\tag{21}
\]
Here \(a\ge32=2^5\) ensures \(r\le2^{-16/19}<3/5\); for the last strict inequality one can raise to the 19th power, giving \(5^{19}<3^{19}2^{16}\). The coefficient \(4a^{1/10}r^4/(1-r)\) is decreasing in \(a\), since \(a^{1/10}r^4=16a^{1/10-28/19}\) decreases and \(1-r\) increases. At \(a=32\) we have \(a^{1/10}=\sqrt2<3/2\), so
\[
4a^{1/10}\frac{r^4}{1-r}
<4\cdot\frac32\cdot\frac{(3/5)^4}{2/5}
=\frac{243}{125}<2 .
\tag{22}
\]
It follows from (16), (21) and (22) that \(B(t)>0\) on this range, and
\[
B(t)\le B(1)+2(t-1)
<B(1)t^v.
\tag{23}
\]
Indeed \(v\ge5\) and convexity of \(t^v\) gives \(t^v-1\ge v(t-1)\), while \(B(1)v>35/8>2\). Combining (23) with (2) gives the strict comparison required by (5) for all \(1<t\le11/10\).

### 3.3. Away from the initial phase

For \(11/10\le t<2\) the contribution of \(m=1\) to \(t^{-v}|B(t)|\) is at most \(t^{-v}\le(10/11)^5\). By (11) the absolute total of the other contributions is at most \(Q(a)-1\). Each factor \(a/p^{\log_2 a}=a^{1-\log_2p}\) in the Euler product decreases with \(a\), and hence \(Q(a)\le Q(32)\). At \(a=32\), set \(u_p=32/p^5\) for \(p>2\). Then
\[
\sum_{p>2}u_p
\le\frac{32}{3^5}
+32\sum_{j\ge5}j^{-5}
\le\frac{32}{243}+32\left(\frac1{5^5}+\frac1{4\cdot 5^4}\right)
<\frac4{25}.
\tag{24}
\]
The integral test and elementary rational arithmetic give both inequalities. Since \(\prod(1-u_p)\ge1-\sum u_p\) over all finite subproducts (by induction for \(0\le u_p\le1\)), passing to the convergent infinite product yields
\[
Q(a)-1<\frac{4}{21}.
\tag{25}
\]
Consequently
\[
t^{-v}|B(t)|\le(10/11)^5+Q(a)-1
< (10/11)^5+4/21<7/8<B(1).
\tag{26}
\]
For the penultimate arithmetic comparison, \((10/11)^5<2/3\) and \(2/3+4/21=6/7<7/8\). The last uses (16). With (2), this proves (5) on the remainder of the unit dyadic phase. The proof of the exact global maximum is complete.

## 4. Strict inequality, expansion, and all coefficients

By (15), for \(a\ge32\),
\[
a\left(\frac5{a^2}+\frac{(8/a)^3}{1-8/a}\right)
\le\frac5{32}+\frac{512}{32^2(1-1/4)}
=\frac{79}{96}<1.
\tag{27}
\]
Therefore \(B(1)<1\) and by (6) also \(s_a<1\). The uniform convergence (3) then implies the eventual strict inequality in Theorem 2, with a threshold allowed to depend on \(a\).

The exact coefficients in (6) are enumerable using (14): for any integer \(J\ge0\), factor the odd integers \(1\le m\le8^J\), count their prime factors with multiplicity and assign them to \(j=\lceil\log_2m\rceil-\Omega(m)\). Retain only \(j\le J\). This produces every coefficient through \(J\). If the series is truncated after \(J\), the error at any \(a\ge32\) is at most
\[
\frac{a}{a+1}\frac{(8/a)^{J+1}}{1-8/a}.
\tag{28}
\]
Thus (6) is an exact uniformly convergent expression and an arbitrary-accuracy algorithm on the entire stated parameter range, not a numerical estimate of the limit superior. Using \(N_0,N_1,N_2\) in (15) gives the expansion (7), by multiplication by \(a/(a+1)=(1+1/a)^{-1}\). More generally the coefficients \(c_j\) in the final power series are integers:
\[
s_a=\sum_{j\ge0}(-1)^j c_j a^{-j},
\qquad c_j=\sum_{i=0}^j N_i .
\tag{29}
\]
Equation (29) follows by absolute Cauchy multiplication of (6) by the geometric series. It holds throughout \(a\ge32\); the series defines an analytic function of \(1/a\) near zero. In particular the approach to one takes place strictly from below, at scale \(2/a\), sharpening the already-proved limit of Conjecture 5.1.

## 5. Source and verification boundary

The precise source statement appears in arXiv:2408.04143v3, Conjecture 1.4 (p.3 in the preprint); Theorem 1.5 and Theorem 1.6 give its earlier limiting bounds and one explicit positive parameter. The closest existing constructive input is the same paper's geometric sum (4.5) and its \(a=3\) phase formula (4.15). The earlier formalized large-parameter limit in trureturing is explicitly credited above, including its distinction from Conjecture 1.4. The new mechanism is a uniform phase crossing bound: any change in the odd-part series comes from an odd integer strictly above a binary power; such crossings in a small right phase increment cannot occur at small binary levels. At large \(a\) their signed amplitudes are summably small enough that the denominator's monotone increase wins. A separate Euler-product bound controls all remaining phases. This establishes the exact optimizer and strict limsup margin for an unbounded continuum of parameters.

The remaining range \(2\le a<32\) is not decided by these estimates. In particular, Theorem 1's absolute convergence argument uses \(v>1\) and does not hold at the original Sun endpoint \(a=2\). There is no new claim of the exact \(a=2\) limit superior asked in the 2024 Comparative Prime Number Theory Problem List (Problem 16). The proof is entirely analytic and the finite coefficient calculations are exact.
