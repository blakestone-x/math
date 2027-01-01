# The Rényi entropy of permutation order below one: exact asymptotic and a prime-cofactor saddle

Blake Stone — January 1, 2027

## Abstract

Beker's 2026 work determines the asymptotics of the Rényi \(q\)-entropy of the order of a uniform permutation for \(1\le q\le\infty\). We fill the complementary fixed-parameter regime \(0<q<1\), including its exact leading constant. With natural logarithms and
\[
 I_q=\int_0^\infty x^{-q}\bigl[-\log(1-e^{-x})\bigr]^q\,dx ,
\]
we prove
\[
 H_q(\operatorname{ord}\pi_n)\sim
 \frac{\min_{B>0}\{q/B+(2-q)I_q B^{1-q}\}}{1-q}\,
 \frac{n^{(1-q)/(2-q)}}{(\log n)^{1/(2-q)}}.
\]
The mechanism differs from the arithmetic subsequences and few-cycle collisions governing \(q>1\). Marking cycles that witness the prime-power factors of an order partitions those powers into blocks. A Hölder tilt makes all medium-prime blocks negligible on the entropy scale, even though there can be many groupings into composite cycle lengths. Only isolated high-prime factors contribute to the leading term, and their cycle cofactors produce the logarithm inside \(I_q\). For the lower bound a canonical independent prime/cofactor model concentrates total cycle length at the saddle, and a residual macroscopic cycle completes it to an exact permutation. The proof uses the prime number theorem and elementary exact cycle factorial moments; it does not assume Beker's recent theorems.

## 1. Exact result, source and scope

Let \(\pi_n\) be uniform in \(S_n\), and \(O_n=\operatorname{ord}(\pi_n)\), the least common multiple of its cycle lengths. Let \(p_n(m)=\Pr(O_n=m)\). For fixed \(0<q<1\) define
\[
 P_q(n)=\sum_{m\ge1}p_n(m)^q,\qquad H_q(O_n)=\frac{\log P_q(n)}{1-q}.
 \tag{1}
\]
We use natural logarithms. The support is finite.

Adrian Beker, *The Rényi entropy of the order of a random permutation*, arXiv:2605.15063v1 (May 14, 2026), explicitly states in its abstract that it obtains the asymptotic in the range \(1\le q\le\infty\). For \(1<q<\infty\), Corollary 1.8 gives \(H_q(O_n)=(q\log n+O_q(\log(\log^*n)))/(q-1)\), whereas Theorem 1.9 gives \(H_1(O_n)\sim(\log n)^2/2\). These are earlier results, not claims here. The exact range \(0<q<1\) is outside the range addressed in that paper.

Put
\[
 g(x)=-\log(1-e^{-x})=\sum_{c\ge1}e^{-cx}/c,
 \qquad I_q=\int_0^\infty x^{-q}g(x)^q\,dx .
 \tag{2}
\]
The integral is finite and strictly positive: near zero \(g(x)\sim\log(1/x)\), and near infinity \(g(x)\sim e^{-x}\).

**Theorem 1.** For every fixed real \(0<q<1\), with
\[
 s_q(n)=n^{(1-q)/(2-q)}(\log n)^{-1/(2-q)},\quad
 B_q=\left(\frac{q}{(2-q)(1-q)I_q}\right)^{1/(2-q)},
 \tag{3}
\]
one has
\[
 \boxed{\displaystyle
 \log P_q(n)\sim
 \left(\frac{q}{B_q}+(2-q)I_q B_q^{1-q}\right)s_q(n)}
 \tag{4}
\]
and hence
\[
 \boxed{\displaystyle H_q(O_n)\sim
             \frac{q(2-q)}{(1-q)^2B_q}\,s_q(n).}
 \tag{5}
\]
The coefficient in (4) is the minimum of \(q/B+(2-q)I_q B^{1-q}\) over \(B>0\). The derivative vanishes uniquely at \(B_q\), and the objective diverges at both ends. At this point the second term equals \(q/((1-q)B_q)\), which gives (5).

The asymptotic is along all integers \(n\to\infty\), not arithmetic subsequences. It is for fixed \(q\); no uniform moving-\(q\) transition or new Hartley \(q=0\) theorem is asserted.

## 2. Scales and prime summation

Fix \(q\in(0,1)\), and choose constants
\[
 0<\alpha<1-q,\quad
 0<\varepsilon<\min\{\alpha/2,q/8,(1-q)/8,1/8\},\quad
 0<\eta,\quad \frac{q\eta}{1-q}<\frac{(1-q)\varepsilon}{2}.
 \tag{6}
\]
For a fixed \(B>0\) put \(L=B(n\log n)^{1/(2-q)}\), \(t=L^{-1}\). Then
\[
 n/L=B^{-1}s_q(n),\quad
 L^{1-q}/\log L\sim (2-q)B^{1-q}s_q(n),\quad
 L^{2-q}/(n\log L)\to(2-q)B^{2-q}.
 \tag{7}
\]
Also \(L=o(n)\), \(L^{1+3\varepsilon}=o(n)\), and \(L^{2(1-\varepsilon)}>n\) eventually, by \(1+3\varepsilon<2-q\) and \(2(1-\varepsilon)>2-q\).

**Lemma 2.** Let \(f\) be a positive continuous function on \((0,\infty)\), bounded for \(x\le1\) by \(Cx^{-q}(1+|\log x|)^A\), and for \(x\ge1\) by \(C(1+x)^Ae^{-cx}\), for constants \(C,A,c>0\). Then for fixed \(0<\varepsilon<1\),
\[
 \sum_{p\text{ prime},\,p\ge L^{1-\varepsilon}} f(p/L)
  \sim \frac L{\log L}\int_0^\infty f(x)\,dx .
 \tag{8}
\]
The same holds if \(p\le L^{1+\varepsilon}\) is imposed additionally.

*Proof.* On a fixed compact subinterval of \((0,\infty)\), this is the prime number theorem by approximation with step functions. For the small tail, split into dyadic bands \(2^{-j-1}<p/L\le2^{-j}\), retaining only \(p\ge L^{1-\varepsilon}\). The PNT upper bound \(\pi(y)\ll y/\log y\) gives at most \(C_\varepsilon 2^{-j}L/\log L\) primes in any intersecting band, because its upper endpoint logarithm is at least \((1-\varepsilon)\log L\). After division by \(L/\log L\), the small tail is bounded by a constant times the tail of \(\sum_j2^{-j(1-q)}(1+j)^A\). For the large tail use bands \(j\le p/L<j+1\); even the crude prime upper bound \(C(j+1)L/\log L\) times the exponential envelope gives a summable uniformly vanishing tail. This also handles deletion of \(p>L^{1+\varepsilon}\). \(\square\)

For any positive integer \(b\), define the weight
\[
 w_b=w_b(t)=\sum_{\ell\ge1:\ b\mid\ell}e^{-t\ell}/\ell=g(b/L)/b.
 \tag{9}
\]
In particular (8) gives
\[
 \sum_{p\ge L^{1-\varepsilon}} w_p^q
 \sim I_q L^{1-q}/\log L,\qquad
 \sum_{p\ge L^{1-\varepsilon}}\log(1+w_p^q)
 \sim I_q L^{1-q}/\log L.
 \tag{10}
\]
Apply the lemma to \(x^{-q}g(x)^q\). The largest \(w_p^q\) on this range tends to zero, since \(w_b\) decreases with \(b\) and \(w_{L^{1-\varepsilon}}=O(L^{-1+\varepsilon}\log L)\); hence the logarithm substitution incurs relative \(o(1)\). The same estimates hold with the prime upper cutoff of Lemma 2.

## 3. Upper bound: exact witness-cycle blocks

Call the large-prime profile \(S\) of an integer order \(m\) the set of its maximal prime powers \(p^{v_p(m)}\) for primes \(p\ge L^\alpha\) dividing \(m\). There is at most one power of each prime, and every such power is at most \(n\) when the order is attained by a permutation.

If these powers all divide the permutation order, choose for each power a specific actual cycle whose length is divisible by it. Group together powers assigned to the same cycle. This yields a partition \(\mathcal P\) of \(S\) into nonempty blocks, with distinct cycles witnessing distinct blocks. For each block \(D\), put \(b_D=\prod_{a\in D}a\). Its factors come from distinct primes, so the witness length must be a multiple of \(b_D\). Necessarily \(b_D\le n\).

For a fixed block partition, the exact cycle factorial moment formula gives
\[
 \Pr(\text{distinct witness cycles for all blocks})
 \le \sum_{\substack{\ell_D\ge1,\ b_D\mid \ell_D\\
                      \sum_D\ell_D\le n}}\prod_D1/\ell_D.
 \tag{11}
\]
Indeed for prescribed lengths \((\ell_D)\), the expected number of ordered choices of distinct cycles of these lengths in the uniform permutation is exactly \(\prod_D1/\ell_D\) if the sum of lengths is at most \(n\), and zero otherwise. Select ordered disjoint vertex sets, choose the cyclic ordering on each, and an arbitrary permutation of the remaining vertices, then divide by \(n!\). This remains true when chosen lengths coincide, because cycles are still distinct and the corresponding counts are falling factorials. Probability of at least one such choice is bounded by its expectation; sum over the possible lengths. On the feasible region \(e^{t(n-\sum_D\ell_D)}\ge1\). Inserting this factor and dropping the total-length restriction bounds (11) by \(e^{tn}\prod_Dw_{b_D}\).

A union bound over the partitions of \(S\) therefore gives for each attained order \(m\)
\[
 p_n(m)\le e^{tn}\sum_{\mathcal P\text{ partition of }S}
                            \prod_{D\in\mathcal P}w_{b_D}.
 \tag{12}
\]
Partitions with some \(b_D>n\) are omitted. The empty profile has one empty partition of weight one. This is an upper bound only; it does not require the witness lengths to divide the exact \(m\), and uses no independence of cycle counts.

There are at most \(K_{\rm low}=(1+\lfloor\log_2 n\rfloor)^{\lceil L^\alpha\rceil}\) possible profiles of prime factors \(p<L^\alpha\) among attained orders. An exponent can be zero or at most \(\lfloor\log_2 n\rfloor\), and there are at most \(\lceil L^\alpha\rceil\) such primes. Thus
\[
      \log K_{\rm low}=O(L^\alpha\log\log n)
                   =o(L^{1-q}/\log L).
 \tag{13}
\]
We may sum the upper bound (12) over all large profiles and multiply by this factor.

### 3.1. Isolating high primes

Call a prime high if \(p\ge L^{1-\varepsilon}\), medium if \(L^\alpha\le p<L^{1-\varepsilon}\). Call a block mixed if it contains a high prime power and at least one other power (including two high powers). Its product \(b\) is at least \(L^{1-\varepsilon+\alpha}\), so \(b/L\ge L^{\alpha-\varepsilon}\). There are at most \(n\) possible distinct block integers \(b\le n\), and their representation as blocks of powers of distinct primes is unique by factorization. The exponential decay in (9) gives
\[
 \sum_{b\text{ mixed},\, b\le n}w_b^q
          =O(n e^{-c_q L^{\alpha-\varepsilon}})=o(1).
 \tag{14}
\]

For a medium profile \(T\) (set of powers of distinct medium primes) write
\[
 W(T)=\sum_{\mathcal P\text{ partition of }T}
                         \prod_{D\in\mathcal P}w_{b_D},
 \tag{15}
\]
with the same block bound \(b_D\le n\) and \(W(\varnothing)=1\). A partition of a large profile consists of a family of mixed blocks, high singleton powers not already in that family, and a partition of the remaining medium profile. For fixed original profile and fixed mixed family, summing all possible remaining partitions gives exactly the product of the mixed and high singleton weights and (15). Use subadditivity of the \(q\)-power, \(0<q<1\), on the sum over mixed families.

Then sum over all original profiles. A mixed family together with the two leftover profiles determines the original profile uniquely by union of the prime-power factors, and in valid configurations their underlying primes are disjoint. Dropping those disjointness restrictions gives a factorized upper bound; allowing arbitrary subsets of possible high prime powers likewise only overcounts. Thus, summing (12) to its \(q\)-power and using (13),
\[
 P_q(n)\le
 K_{\rm low}e^{qtn}
 \prod_{\substack{b\le n\\ b\ {\rm mixed}}}(1+w_b^q)
 \prod_{\substack{p\ {\rm high},\,a\ge1\\p^a\le n}}(1+w_{p^a}^q)
 \sum_{T\ {\rm medium}} W(T)^q.
 \tag{16}
\]
The first product over arbitrary subsets of mixed block integers overcounts the valid mixed families; no block integer can repeat in a valid family. No multiplicity factor is missing in (16): (11) already counted ordered choices of witness cycles for a fixed partition, and the partition and its mixed family are now indexed uniquely by their sets of block products. We have **not** applied concavity to the internal medium partition sum \(W(T)\); keeping it grouped is crucial.

The first product's logarithm is \(o(1)\) by (14). In the second product, powers \(p^a\) for \(a\ge2\) contribute \(o(1)\), because \(p^a/L\ge L^{1-2\varepsilon}\) and there are at most \(n\) such distinct integers. The prime terms are bounded via (10) by
\[
 \log\prod_{p\ {\rm high},\,a\ge1,\,p^a\le n}(1+w_{p^a}^q)
      \le (I_q+o(1))L^{1-q}/\log L.
 \tag{17}
\]
It remains to bound arbitrarily grouped medium factors without losing the leading constant.

### 3.2. Medium-prime Hölder tilt

For a medium profile \(T\), set the positive weight
\[
 A(T)=\prod_{p^a\in T}\bigl((p^a)^{1-q}L^{-\eta}\bigr),
 \qquad A(\varnothing)=1 .
\]
Hölder with conjugate exponents \(1/q\) and \(1/(1-q)\) gives
\[
 \sum_T W(T)^q
 \le\left(\sum_T W(T)A(T)\right)^q
      \left(\sum_T A(T)^{-q/(1-q)}\right)^{1-q}.
 \tag{18}
\]
For the first sum, a block product \(b\) receives the multiplicative tilted weight \(w_b b^{1-q}L^{-\eta\omega(b)}\), where \(\omega(b)\ge1\) is the number of different prime factors. Each medium profile partition corresponds to a unique set of its block products. Drop restrictions that their prime sets are pairwise disjoint, bounding the sum by a product over admitted block integers \(2\le b\le n\). Taking logarithms and enlarging this sum to all positive integers gives
\[
 \begin{split}
 \log\sum_T W(T)A(T)
 &\le\sum_{\substack{2\le b\le n\\b\text{ only medium prime factors}}}
                 w_b b^{1-q}L^{-\eta\omega(b)}\\
 &\le L^{-\eta}\sum_{b\ge1} b^{-q}g(b/L)
 \le C_q L^{1-q-\eta}.
 \end{split}
 \tag{19}
\]
The last summand is decreasing in \(b>0\), and its integral from zero to infinity is \(L^{1-q}\int_0^\infty x^{-q}g(x)\,dx<\infty\) because \(q<1\); this bounds its sum. No estimate for the number of rough composite integers is needed.

For the second sum in (18), allow arbitrary subsets of medium prime powers, rather than one exponent per prime. This yields
\[
 \begin{split}
 \log\sum_T A(T)^{-q/(1-q)}
 &\le L^{q\eta/(1-q)}
   \sum_{L^\alpha\le p<L^{1-\varepsilon},\ a\ge1}p^{-aq}\\
 &\le C_q L^{q\eta/(1-q)}\sum_{j\le L^{1-\varepsilon}}j^{-q}\\
 &\le C'_q L^{(1-\varepsilon)(1-q)+q\eta/(1-q)}.
 \end{split}
 \tag{20}
\]
For large \(L\), the sum over \(a\ge1\) is at most \(2p^{-q}\) uniformly for these primes. The last exponent is strictly below \(1-q\) by (6). Combining (18)–(20) yields
\[
          \log\sum_T W(T)^q=o(L^{1-q}/\log L).
 \tag{21}
\]
This is the key step controlling the combinatorial grouping of medium primes, whose naive separate-partition \(q\)-power bound need not be subleading.

### 3.3. Upper saddle

Equations (13), (14), (16), (17) and (21) now give, for each fixed \(B>0\),
\[
 \log P_q(n)\le q n/L+(I_q+o(1))L^{1-q}/\log L.
\]
Using (7),
\[
 \limsup_{n\to\infty}\frac{\log P_q(n)}{s_q(n)}
       \le q/B+(2-q)I_q B^{1-q}.
 \tag{22}
\]
In particular take \(B=B_q\). This is the sharp candidate constant upper bound, with no assumption that prime factors of the actual order are independent.

## 4. Independent prime/cofactor lower saddle

Choose the finite prime list and cofactor cutoff
\[
 \mathcal P_L=\{p\text{ prime}:L^{1-\varepsilon}\le p\le L^{1+\varepsilon}\},
 \qquad C_L=\lfloor L^{2\varepsilon}\rfloor.
\]
Define
\[
 \widetilde w_p=\sum_{1\le c\le C_L}e^{-tpc}/(pc),
 \qquad Z=\prod_{p\in\mathcal P_L}(1+\widetilde w_p^q).
 \tag{23}
\]
Allowed cofactors are smaller than every prime in the list, since \(2\varepsilon<1-\varepsilon\). All allowed cycle lengths \(pc\) are at most \(L^{1+3\varepsilon}=o(n)\). Each listed prime has square exceeding \(n\) by (6)–(7), so different listed primes cannot share an allowed cycle length and no prime exponent above one is possible for those primes in any attained order.

Use independent random variables indexed by \(\mathcal P_L\): select \(p\) with probability \(\lambda_p=\widetilde w_p^q/(1+\widetilde w_p^q)\); if selected, choose \(c\in[1,C_L]\) with law
\[
             e^{-tpc}/(pc\,\widetilde w_p).
 \tag{24}
\]
If not selected, the contribution is zero. Let \(S\) be the chosen prime set and \(T_S\) the total chosen cycle lengths \(pc\). This auxiliary model has
\[
                    \Pr(S)=Z^{-1}\prod_{p\in S}\widetilde w_p^q .
 \tag{25}
\]
It is a weighted-sum device; it is not the actual permutation-cycle distribution.

**Lemma 3.** Put
\[
 J_q=\int_0^\infty\frac{x^{1-q}g(x)^{q-1}}{e^x-1}\,dx
             =\frac{1-q}{q}I_q.
 \tag{26}
\]
Then
\[
 \log Z\sim I_q L^{1-q}/\log L,\quad
 E T_S\sim J_q L^{2-q}/\log L,\quad
 \operatorname{Var}T_S=O_q(L^{3-q}/\log L).
 \tag{27}
\]
All parameters are fixed as above.

*Proof.* Write \(x=p/L\). For the truncated cofactor sum, \(x\ge L^{-\varepsilon}\) and \(C_Lx\ge\tfrac12 L^\varepsilon\) eventually. The full denominator is \(g(x)=\sum_{c\ge1}e^{-cx}/c\), and its omitted tail is at most \(e^{-(C_L+1)x}/(C_L(1-e^{-x}))\). Since \(g(x)\ge e^{-x}\), the relative error is at most \(e^{-C_Lx}/(C_L(1-e^{-x}))=o(1)\) uniformly on the prime interval. Indeed for \(x\le1\) the denominator is at least a constant times \(C_Lx\), and otherwise at least a constant times \(C_L\). Hence \(\widetilde w_p=(1+o(1))w_p\) uniformly. The omitted tail for \(\sum_{c\ge1}e^{-cx}\) is likewise a relative factor \(e^{-C_Lx}=o(1)\). Formula (10), with the truncated prime range, gives the partition function estimate.

The selection probability satisfies \(\lambda_p=(1+o(1)) w_p^q\) uniformly because the maximum weight tends to zero. Conditional on selection the mean length is
\[
 p\,\frac{\sum_{c\le C_L}e^{-cx}}{\sum_{c\le C_L}e^{-cx}/c}
       =(1+o(1))\frac{p}{(e^x-1)g(x)}.
\]
The mean contribution per prime is therefore
\((1+o(1))p^{1-q}g(x)^{q-1}/(e^x-1)\). The function
\(x^{1-q}g(x)^{q-1}/(e^x-1)\) satisfies the bounds in Lemma 2: near zero it behaves as \(x^{-q}(\log(1/x))^{q-1}\), and near infinity as \(x^{1-q}e^{-qx}\). Summation gives the asserted mean. The identity for \(J_q\) follows by integration by parts, using \(g'(x)=-1/(e^x-1)\); the boundary values \(x^{1-q}g(x)^q\) vanish at both ends.

The independent contributions to \(T_S\) have total variance at most the sum of their second moments. Using \(\sum_{c\le C_L}c e^{-cx}\le e^{-x}/(1-e^{-x})^2\), the uniform denominator comparison and the bound on selection probabilities gives per-prime second moment at most
\[
       C\,p^{2-q}g(x)^{q-1}\frac{e^{-x}}{(1-e^{-x})^2}.
\]
Its rescaled function satisfies the same Lemma 2 envelopes: near zero it is \(O(x^{-q}(\log(1/x))^{q-1})\), near infinity \(O(x^{2-q}e^{-qx})\). Summing proves \(O_q(L^{3-q}/\log L)\). \(\square\)

## 5. Transfer of the saddle to exact order probabilities

Fix \(0<\delta<1/4\). For the lower bound take
\[
 B_\delta=\left(\frac{1-\delta}{(2-q)J_q}\right)^{1/(2-q)},\qquad
 L=B_\delta(n\log n)^{1/(2-q)} .
\]
Equations (7) and (27) imply \(E T_S\sim(1-\delta)n\), and
\[
 \operatorname{Var}T_S/n^2=O_q(L^{3-q}/(n^2\log L))
                         =O_q(L/n)\to0.
\]
Thus, for the window
\[
              \mathcal W_n=[(1-2\delta)n,(1-\delta/2)n],
 \tag{28}
\]
Chebyshev gives \(\Pr(T_S\in\mathcal W_n)\to1\) in the auxiliary model.

For a fixed deterministic prime subset \(S\subseteq\mathcal P_L\), define \(\mathcal E_S\) in the **actual uniform permutation** to be the event that its cycle lengths consist of one length \(pc_p\) for each \(p\in S\), with \(1\le c_p\le C_L\), and exactly one residual cycle of length \(\ell=n-\sum_{p\in S}pc_p\), with the sum in the window (28). Thus \(\ell\) lies between \(\delta n/2\) and \(2\delta n\), much larger than every allowed \(pc_p=o(n)\) for large \(n\). The smaller cycle lengths are all distinct, as no length at most \(n\) can be divisible by two different listed primes, whose product exceeds \(n\). All cycle lengths in \(\mathcal E_S\) are therefore distinct.

Different admissible cofactor assignments for fixed \(S\) give different cycle types: the unique residual macroscopic cycle is identified by size; each other length has its unique prime from \(\mathcal P_L\), so its cofactor is recovered. This also shows the events \(\mathcal E_S\) are pairwise disjoint over different \(S\). The exact uniform permutation probability of each such cycle type is \(1/(\ell\prod_{p\in S}pc_p)\), by the classical cycle-index counting formula since all lengths are distinct. Accordingly,
\[
 \begin{split}
 \Pr(\mathcal E_S)
 &=\sum_{\substack{c_p\in[1,C_L]\\\sum pc_p\in\mathcal W_n}}
        \frac1{\ell\prod_{p\in S}pc_p}\\
 &\ge n^{-1}e^{t(1-2\delta)n}
          \prod_{p\in S}\widetilde w_p\ Q_S ,
 \end{split}
 \tag{29}
\]
where \(Q_S\) is the conditional probability of the window in the independent auxiliary cofactor model (24) given selection of \(S\). We used \(\ell\le n\) and \(e^{t\sum pc_p}\ge e^{t(1-2\delta)n}\) in the window to undo the exponential weights in (24). If the window contains no permitted sum, the inequality holds with \(Q_S=0\).

An order does not necessarily identify the underlying cycle cofactor assignments. This is why we summed them before taking the \(q\)-power, and why the leading integral involves \(g\). We still must control how many different \(S\)'s can yield a common order. Let \(U(m)=\{p\in\mathcal P_L:p\mid m\}\). On \(\mathcal E_S\) with order \(m\), each selected cycle contributes its own high prime \(p\); its cofactor is smaller than the whole prime list and cannot contribute another. The residual \(\ell\le n\) contains at most one listed prime, because two have product exceeding \(n\). It follows that
\[
                      S\subseteq U(m),\quad|U(m)\setminus S|\le1 .
 \tag{30}
\]
Therefore at most \(|U(m)|+1\le n+1\) different \(S\)'s can contribute to a given \(m\).

Put \(p_{S,m}=\Pr(\mathcal E_S,\ O_n=m)\). Disjointness of the \(\mathcal E_S\)'s implies \(\sum_S p_{S,m}\le p_n(m)\). By (30) and the concave power inequality on at most \(n+1\) terms,
\[
 \sum_S p_{S,m}^q
 \le (n+1)^{1-q}(\sum_S p_{S,m})^q
 \le (n+1)^{1-q}p_n(m)^q.
\]
Also \(\sum_m p_{S,m}^q\ge(\sum_m p_{S,m})^q=\Pr(\mathcal E_S)^q\) by subadditivity of the \(q\)-power. Summing both ways gives
\[
 P_q(n)\ge (n+1)^{q-1}\sum_S\Pr(\mathcal E_S)^q .
 \tag{31}
\]
This establishes a polynomial multiplicity penalty at the actual order level, without assuming order determines the full cycle type.

Finally raise (29) to the \(q\)-power and sum over all prime sets \(S\). By (25) and \(Q_S^q\ge Q_S\) for \(Q_S\in[0,1]\),
\[
 \begin{split}
 \sum_S\Pr(\mathcal E_S)^q
 &\ge n^{-q} e^{qt(1-2\delta)n}
                  \sum_S\prod_{p\in S}\widetilde w_p^q Q_S^q\\
 &\ge n^{-q} e^{qt(1-2\delta)n}
                  Z\,\Pr(T_S\in\mathcal W_n).
 \end{split}
 \tag{32}
\]
The last probability tends to one by the auxiliary cost concentration. Since \(\log n=o(s_q(n))\) for every fixed \(q<1\), taking logarithms in (31)–(32) and applying (7) and (27) with \(B_\delta\) yields
\[
 \liminf_{n\to\infty}\frac{\log P_q(n)}{s_q(n)}
       \ge \frac{q(1-2\delta)}{B_\delta}
                  +(2-q)I_q B_\delta^{1-q}.
 \tag{33}
\]
Let \(\delta\downarrow0\). By (26) and (3), \(B_\delta\to B_q\). Thus the limiting lower bound matches the minimized upper bound (22), proving (4) and (5).

## 6. Interpretation and scope

The order distribution and the finer cycle-type distribution cannot be substituted for each other below Rényi parameter one: merging cycle types sharing an order lowers the fractional moment. The upper proof accounts for this through exact-order prime powers, witness-cycle partitions and the medium-profile tilt before summing over profiles. Bounding by the entire cycle-type Rényi moment would not yield the logarithmic factor in (3). The lower proof groups permitted cofactors of each selected prime and controls the residual ambiguity of the large-prime subset via (30). The cofactor sum \(g(x)\), not merely the prime-cycle weight \(e^{-x}\), is therefore present in the leading constant.

The competing scales \(n/L\) and \(L^{1-q}/\log L\) balance at \(L^{2-q}\asymp n\log n\); the exact saddle coefficient is determined by (26). Unlike the arithmetic oscillations of collision moments for \(q>1\), the leading term below one is universal along the whole integer sequence. The theorem is pointwise for fixed \(q\in(0,1)\); the proof's thresholds depend on \(q\), and do not imply a uniform transition at either endpoint.

## Exact finite diagnostic

The companion JavaScript file BekerPrimeCofactorSaddleDiagnostic.js enumerates all cycle types for n=1 through 14, computes attained orders and exact type probabilities with integer factorials, and verifies ordered witness-cycle factorial equalities for all partitions of the maximal prime-power profiles. It also independently verifies the lower residual-order ambiguity bound on finite fixtures for n=20 through 100. Local replay gave PASS: 507 cycle types, 173 attained-order checks, 298 witness partitions and factorial equalities, 519 lower cycle types and 519 lower-order fixtures. All finite arithmetic affecting these checks is exact BigInt. These tests are not premises of the asymptotic proof.

## References and prior scope

- Adrian Beker, *The Rényi entropy of the order of a random permutation*, arXiv:2605.15063v1 (May 14, 2026), https://arxiv.org/pdf/2605.15063v1. Actual abstract p.1 specifies \(1\le q\le\infty\); Corollary 1.8 and Theorem 1.9 p.4 give \(q>1\) and Shannon results. Theorems 1.1–1.7 establish mode and higher moments, including shifted-factorial subsequences. The present proof treats only the complementary fixed \(0<q<1\) regime.
- H. Acan, C. Burnette, S. Eberhard, E. Schmutz and J. Thomas, *Permutations with equal orders*, Combinatorics, Probability and Computing (2021), arXiv:1809.10912, https://arxiv.org/abs/1809.10912. Their collision probabilities and associated Erdős–Turán questions are distinct.
- The classical Erdős–Turán log-order laws and historical support questions are discussed in Beker; no new support-size or log-order CLT is claimed.
- Standard permutation cycle-index and factorial moments, proved directly as needed in (11). The only asymptotic arithmetic input is the prime number theorem (8).

The related own-repository manuscript *Beker permutation-order collision profinite limit*, Probability/Beker-Permutation-Order-Collision-Profinite-Limit-0301/proof.tex, was inspected at the initial broad own-repository gate and concerns \(q>1\) normalized collision moments; it is not duplicated. Current targeted searches for sub-Shannon/fractional Rényi entropy of permutation order found Beker and unrelated ordinal-pattern permutation entropy literature, not the theorem above. Independent broad own/current and raw WRS/AIRR catalog review found no matching fixed sub-Shannon order-entropy asymptotic.
