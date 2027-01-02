# Binary subtrees of randomly labeled ternary trees: exponential bounds, deterministic language capacity, and exact biased greedy rate

**January 2, 2027.** A quantitative partial answer to the random-model question of Downey, Greenberg, Jockusch and Milans [DGJM, REGS Question 2]. The exact optimal random exponent and the unrestricted deterministic extremal question are **not** claimed here.

## 1. Statements and notation

Let \(T_n\) be the complete rooted ternary tree of depth \(n\), whose downward edges are labeled independently with uniform bits. For a complete rooted binary subtree \(B\) of full depth \(n\), write \(L(B)\subseteq\{0,1\}^n\) for the words read along its root-to-leaf paths. Define
\[
 F_n=\min_B |L(B)|.
\]
The REGS question asks about the expectation of this random minimum. The paper [DGJM] instead principally studies the deterministic worst-case maximum over all edge assignments, and proves its normalized density tends to zero with a stretched-exponential deficit from \(2^n\).

Put
\[
 \Lambda=\frac{182335}{100000}=1.82335,\quad
 A=\frac{16}{9},\quad s=\frac{\log 2}{\log A},\quad
 b=2^{1/(1+s)}=\exp\left(\frac{\log 2\log A}{\log 2+\log A}\right)>1.3694.
\]
All logarithms are natural except explicit base-2 logs.

**Theorem 1.** There are absolute constants \(c,C>0\) such that, for sufficiently large \(n\),
\[
 c\,b^n n^{-1/(1+s)}\ \le\ \mathbb E F_n\ \le\
 C\,n^{\log_2(2/\Lambda)}\Lambda^n. \tag{1}
\]
More precisely, the lower estimate holds with probability at least \(1-\exp(-c n m_n)\), where \(m_n=\lfloor c b^n n^{-1/(1+s)}\rfloor\) for a suitable positive absolute constant \(c\); the upper estimate holds with probability at least \(1-e^{-3n}\). In the natural coupling by one infinite iid-labeled ternary tree,
\[
 b\le\liminf_{n\to\infty} F_n^{1/n}
 \le\limsup_{n\to\infty} F_n^{1/n}\le\Lambda
 \quad\text{almost surely}. \tag{2}
\]
The corresponding liminf and limsup bounds hold for \((\mathbb EF_n)^{1/n}\). In particular the random optimum is exponentially smaller than \(2^n\), not merely \(o(2^n)\).

There is an intrinsically different predetermined-language problem. For \(q\in(1/2,1)\), let
\[
 a_n(q)=\min\left\{|S|:S\subseteq\{0,1\}^n,\
 \mathbb P( \exists B: L(B)\subseteq S)\ge q\right\}.
\]
Here \(S\) must be specified before observing the random labels, whereas \(B\) may depend upon the labels.

**Theorem 2.** For every \(q\in(1/2,1)\), the limit
\[
 \lambda_*=\lim_{n\to\infty} a_n(q)^{1/n} \tag{3}
\]
exists, is independent of \(q\), and satisfies
\[
 16/9\le\lambda_*\le1.82335. \tag{4}
\]
Moreover \(\limsup_n(\mathbb EF_n)^{1/n}\le\lambda_*\). For finite \(n\), \(a_n(q)\) is given exactly by the scalar dynamic program in Section 2, of \(O(4^n)\) arithmetic operations (not a polynomial-time bit-complexity claim).

For comparison consider the elementary online rule which, at each retained vertex, keeps two children so as to maximize the number of retained 0-edges; among ties use an arbitrary fixed child order independent of later labels. Write \(D_n\) for the number of words on this particular binary subtree.

**Theorem 3.** With
\[
 t_*=\frac{\log(8/5)}{\log(11/5)},\qquad
 H(t)=-t\log t-(1-t)\log(1-t),
\]
we have
\[
 \lim_{n\to\infty}(\mathbb ED_n)^{1/n}
   =e^{H(t_*)}<2. \tag{5}
\]
This concerns this particular rule; no claim that it is optimal is made.

## 2. A scalar recursion for a predetermined language

For a fixed \(S\subseteq\{0,1\}^n\), set \(P_n(S)=\mathbb P(\exists B:L(B)\subseteq S)\). Write \(S_0,S_1\subseteq\{0,1\}^{n-1}\) for its two suffix sections. The three children of the ternary root independently have a uniform edge bit and an independent depth-\((n-1)\) labeled tree. A child is usable precisely when its corresponding suffix section admits a complete binary subtree. Thus each child is usable independently with probability
\[
 u=\frac{P_{n-1}(S_0)+P_{n-1}(S_1)}{2}.
\]
The root admits the desired binary subtree if and only if at least two children are usable. Exactly
\[
 P_n(S)=g(u),\qquad g(u)=3u^2-2u^3,\qquad
 P_0(\{\epsilon\})=1,\ P_0(\varnothing)=0. \tag{6}
\]
In particular \(g\) is increasing on \([0,1]\), \(g(1-x)=1-g(x)\), and
\[
 g(x)\le (9/8)x,\qquad g(x)\le3x^2. \tag{7}
\]
The first follows from maximizing \(3x-2x^2\) at \(x=3/4\). It follows inductively that
\[
 P_n(S)\le (9/16)^n |S|=A^{-n}|S|. \tag{8}
\]

This recursion also gives an exact finite optimization for a fixed language. Let \(h_n(j)=\max_{|S|=j}P_n(S)\), for \(j=0,\ldots,2^n\). Then
\[
 h_0(0)=0,\ h_0(1)=1,\qquad
 h_n(j)=g\left(\frac12\max_{\substack{a+b=j\\0\le a,b\le2^{n-1}}}
     (h_{n-1}(a)+h_{n-1}(b))\right). \tag{9}
\]
Indeed any split with those sizes can be optimized independently in its two halves, and the probability only depends on their optimal values through an increasing function. A maximizing language can be reconstructed from maximizing splits. At each step a quadratic-size pair table suffices; summing the geometric sizes gives \(O(4^n)\) arithmetic operations. From (9), \(a_n(q)\) is the smallest \(j\) with \(h_n(j)\ge q\). Recursion (9) is not a calculation of the whole random adaptive minimum \(F_n\); the order of optimization and expectation differs.

## 3. A rational-state automaton with exponential sparse accepted language

We specify a deterministic partial binary automaton. Its nonzero states are the first column of the following table. State 0 is a dead state, and every other state accepts the empty suffix. Transitions on bits 0 and 1 lead to the second and third column, respectively. The fourth column contains positive integer weights.

| state | successor 0 | successor 1 | weight |
|---:|---:|---:|---:|
| 46 | 0 | 95 | 636577 |
| 47 | 0 | 96 | 645810 |
| 73 | 46 | 86 | 926288 |
| 75 | 47 | 88 | 943634 |
| 76 | 47 | 90 | 954564 |
| 77 | 47 | 91 | 964267 |
| 79 | 47 | 94 | 985467 |
| 80 | 47 | 96 | 1000000 |
| 82 | 73 | 73 | 1016030 |
| 85 | 75 | 77 | 1046373 |
| 86 | 76 | 77 | 1052367 |
| 87 | 76 | 79 | 1063994 |
| 88 | 75 | 82 | 1074762 |
| 90 | 75 | 86 | 1094691 |
| 91 | 77 | 87 | 1112383 |
| 94 | 85 | 86 | 1151037 |
| 95 | 86 | 87 | 1160701 |
| 96 | 86 | 90 | 1177537 |

For each nonzero state \(i\), define \(S_i(n)\) to be the words of length \(n\) that can be read without entering dead state 0. Let \(S_0(n)=\varnothing\) for all \(n\). A nonzero state accepts the length-zero word \(\epsilon\); the first/suffix split is exactly given by the two successors. Put \(w_0=0\).

The table satisfies two rational inequalities at each row \(i\) with successors \(j,k\):
\[
 g((j+k)/200)\ge i/100,\qquad
 100000(w_j+w_k)\le182335 w_i. \tag{10}
\]
Both are exact finite integer comparisons: the first is \(600(j+k)^2-2(j+k)^3\ge80000i\). The second is as written. A portable integer diagnostic accompanies this manuscript. No numerical search is required to use the construction or check (10).

By induction using (6) and the first inequality, \(P_n(S_i(n))\ge i/100\) for all nonzero states and \(n\ge0\): the initial probability is 1, the dead state has probability 0, and the suffixes satisfy the induction inequalities. Similarly if \(W=\min_{i\ne0} w_i>0\), then for all \(n\ge0\)
\[
 |S_i(n)|\le\frac{w_i}{W}\Lambda^n, \tag{11}
\]
by the exact cardinality recursion \( |S_i(n)|=|S_j(n-1)|+|S_k(n-1)|\) and the weight inequality. This remains true when the two successors are the same: the two suffix copies have different first bits. Starting at state 80 gives a predetermined language of cardinality at most \(2\Lambda^n\) with success probability at least \(4/5\) for every depth (since \(w_{80}/W<2\)).

To amplify, prepend \(l\) unconstrained bits, so that \(S'=\{0,1\}^l S_{80}(n-l)\). At depth \(l\) all suffix sections are identical predetermined languages but their labeled subtree instances are independent. Repeated use of (6) gives success probability \(g^{\circ l}(P_{n-l}(S_{80}(n-l)))\). If \(e_0=1-P_{n-l}(S_{80}(n-l))\le1/5\), the failure recurrence and (7) give
\[
 e_l\le\frac13(3e_0)^{2^l}\le\frac13(3/5)^{2^l}. \tag{12}
\]
Choose \(l=\lceil\log_2(10n)\rceil\), which is at most \(n\) for all sufficiently large \(n\). Then \(e_l\le e^{-5n}\) for large \(n\), since \(10\log(5/3)>5\). Hence except on an event of probability at most \(e^{-5n}\),
\[
 F_n\le |S'|\le2\,2^l\Lambda^{n-l}
       \le C n^{\log_2(2/\Lambda)}\Lambda^n. \tag{13}
\]
Always \(F_n\le2^n\) (there are only that many words), so (13) and \(2^n e^{-5n}=o(1)\) give the upper bound of Theorem 1 in expectation as well. The failure bounds are summable, giving the almost-sure upper bound in the natural infinite-tree coupling by Borel--Cantelli. This proof chooses a language before seeing the labels, then uses the permitted adaptive choice of the two surviving children. In particular it bounds the actual random optimum from above.

## 4. Lower bound against all adaptive choices

A predetermined-language bound alone cannot lower-bound \(F_n\), because the optimal support language may itself depend on the labels. We control the union over all small support languages using a second amplification in the opposite direction.

Fix an integer \(m\ge1\) and put \(a=\lceil\log_A(12m)\rceil\). Suppose \(a\le n\). If \(S\) has at most \(m\) words of length \(n\), every suffix section at depth \(n-a\) has at most \(m\) words of length \(a\). Equation (8) bounds its binary-subtree success probability by \(mA^{-a}\le1/12\). Apply the increasing recursion (6) upwards across the remaining \(n-a\) levels, bounding each independent child's usability probability by the preceding upper bound. Using \(g(x)\le3x^2\) repeatedly gives
\[
 P_n(S)\le\frac13(1/4)^{2^{n-a}}. \tag{14}
\]
Indeed if \(p\le1/12\) then \(3p\le1/4\), and at each upper level \(3g(p)\le(3p)^2\).

Since \(a\le1+\log_A(12m)\), we have
\[
 2^{n-a}\ge\frac{2^n}{2(12m)^s},\qquad s=\log_A2. \tag{15}
\]
The number of subsets of \(\{0,1\}^n\) with cardinality at most \(m\) is at most \((m+1)2^{nm}\), because \(\binom{2^n}{j}\le (2^n)^j\). If \(F_n\le m\), its actual binary subtree has a word set among these subsets, so a union bound with (14),(15) gives
\[
 \mathbb P(F_n\le m)\le
 (m+1)\exp\left(nm\log2-c_0\,2^n m^{-s}\right),
 \quad c_0=\frac{\log4}{2\,12^s}. \tag{16}
\]
Choose a fixed \(d>0\) small enough that \(c_0 d^{-(1+s)}\ge4\log2+4\) and let
\[
 m_n=\left\lfloor d (2^n/n)^{1/(1+s)}\right\rfloor.
\]
For large \(n\), \(m_n\ge1\) and \(a=\lceil\log_A(12m_n)\rceil\le n\), because \(\log_A m_n/n\to s/(1+s)<1\). Also \(2^n m_n^{-s}\ge d^{-(1+s)} n m_n\). Equation (16), absorbing \(\log(m_n+1)\le nm_n\), gives \(\mathbb P(F_n\le m_n)\le \exp(-c n m_n)\). This is summable. Consequently \(F_n>m_n\) eventually almost surely, and \(\mathbb E F_n\ge m_n(1-e^{-cnm_n})\). As \(m_n\) has exact exponential rate \(2^{1/(1+s)}=b\), this proves the lower bounds and completes Theorem 1.

## 5. Exact asymptotic rate for the predetermined-language optimization

The numerical bracket (4) already follows from (8) and the automaton (11) amplified by a bounded number of unrestricted levels to reach any prescribed fixed \(q<1\). We now prove the existence and independence of the limit, which is not simply submultiplicativity of \(a_n(q)\).

For a fixed language \(S\subseteq\{0,1\}^m\), let \(\Phi_S(x)\) be its success probability in a depth-\(m\) random labeled ternary tree whose physical leaves have additionally been marked independently usable with probability \(x\). Success now requires a complete binary subtree with all leaves marked and all words in \(S\). The same suffix recursion as (6) holds, replacing the base success 1 on the allowed word \(\epsilon\) by \(x\). Thus \(\Phi_S\) is increasing on \([0,1]\) and \(\Phi_S(1)=P_m(S)\). Coupling all leaf marks with the all-usable case and using a union bound over the \(3^m\) physical leaves yields
\[
 0\le \Phi_S(1)-\Phi_S(x)\le3^m(1-x). \tag{17}
\]
For two languages \(S,R\) of depths \(m,r\), independence of the depth-\(r\) subtree instances attached to distinct depth-\(m\) leaves gives the exact composition
\[
 P_{m+r}(SR)=\Phi_S(P_r(R)). \tag{18}
\]
More generally the corresponding marked transition functions compose. Here \(SR\) denotes the concatenation of all words in the two sets, and \(|SR|=|S||R|\). The physical leaf instances remain independent even for leaf nodes that share the same word.

Fix \(q,q'\) with \(1/2<q<q'<1\). A bounded number of unrestricted prefix levels transforms success at least \(q\) into success at least \(q'\), since \(g(x)>x\) for \(1/2<x<1\), and the increasing iterates tend to 1. Consequently for some fixed \(l_0=l_0(q,q')\),
\[
 a_{n+l_0}(q')\le2^{l_0}a_n(q),\qquad a_n(q)\le a_n(q'). \tag{19}
\]
It follows by shifting indices that the liminf exponential rates are equal for all \(q>1/2\), and separately that the limsup exponential rates are equal for all \(q>1/2\).

To identify the two rates, for each depth \(m\) choose a language \(S\) attaining \(a_m(q')\). Its marked transition at 1 exceeds \(q\) by at least \(q'-q\). Choose \(l=l(m)=O(\log(m+1))\) unrestricted suffix levels such that
\[
 1-g^{\circ l}(q)\le (q'-q)3^{-m}. \tag{20}
\]
This is possible: the initial fixed number of iterates makes the error \(<1/3\), and thereafter (12) applies with a fixed \(3e_0<1\). From (17),(18), the block language
\[
 R=S\{0,1\}^{l},\qquad |R|=a_m(q')2^l,\qquad
 \Phi_R(q)=\Phi_S(g^{\circ l}(q))\ge q.
\]
Iteration over concatenated blocks therefore preserves success at least \(q\) (starting with terminal value 1). For any total depth \(N=k(m+l)+r\), \(0\le r<m+l\), append an unrestricted suffix of depth \(r\) after \(k\) such blocks; that suffix has success 1 and the whole language has success \(\ge q\). Hence
\[
 a_N(q)\le (a_m(q')2^l)^k 2^r.
\]
Fix \(m,l\), send \(N\to\infty\), and obtain
\[
 \limsup_N a_N(q)^{1/N}
       \le (a_m(q')2^{l(m)})^{1/(m+l(m))}. \tag{21}
\]
Send \(m\to\infty\) along a subsequence attaining the liminf rate for \(q'\). Because \(l(m)=o(m)\) and \(1\le a_m(q')\le2^m\), the right side tends to that liminf rate. By (19) it equals the liminf rate for \(q\), proving (3). This separates the two limits; it does not assume exact block multiplicativity of the extremal cost at fixed success level.

Equation (8) gives \(a_n(q)\ge q A^n\), and Section 3 gives the upper bound \(\lambda_*\le\Lambda\) (fixed amplification costs a constant factor at fixed \(q\)). Finally choose for each \(n-l\) a language attaining \(a_{n-l}(q)\) and prepend \(l=O(\log n)\) unrestricted levels to make failure at most \(e^{-5n}\), as before. The bound \(\mathbb EF_n\le2^l a_{n-l}(q)+2^ne^{-5n}\) gives \(\limsup_n(\mathbb EF_n)^{1/n}\le\lambda_*\). There is no assertion that \(\lambda_*\) is the random adaptive exponent.

## 6. Exact expected exponential rate for the biased greedy binary subtree

At every retained vertex, let \(B\) denote the number of zero-labeled children (binomial with parameters 3 and \(1/2\)). The rule retains exactly \(\min(2,B)\) zeros and \(2-\min(2,B)\) ones. The expected retained counts are
\[
 u=11/8,\quad v=5/8,\quad u+v=2,\quad u>1>v.
\]
Unseen descendants of retained children remain independent iid fair label trees: the rule makes its choices using only the labels of the three outgoing edges and fixed child order, never labels farther below them.

For a deterministic word \(w=w_1\cdots w_n\), let \(Z_i\) count retained vertices at depth \(i\) with prefix \(w_1\cdots w_i\), starting with \(Z_0=1\). This is a branching process in a varying deterministic environment: each individual at step \(i\) has offspring count in \(\{0,1,2\}\), with mean \(\mu_i=u\) if \(w_i=0\), \(\mu_i=v\) if \(w_i=1\), independently of other individuals and prior history. If \(M_i=\prod_{j=1}^i\mu_j\), then \(\mathbb EZ_i=M_i\). Therefore
\[
 \mathbb P(Z_n>0)\le\min(1,M_n). \tag{22}
\]
There is a uniform lower bound for words whose every prefix mean product is at least 1. In fact conditional variance and the first moment give the exact identity
\[
 \frac{\mathbb E Z_n^2}{M_n^2}
   =1+\sum_{i=1}^n\frac{\sigma_i^2}{\mu_i^2 M_{i-1}}, \tag{23}
\]
where \(\sigma_i^2\) is the offspring variance and \(M_0=1\). To derive it, condition on \(Z_{i-1}\): its \(Z_{i-1}\) independent offspring counts have conditional second moment \(\mu_i^2 Z_{i-1}^2+\sigma_i^2 Z_{i-1}\). Divide by \(M_i^2\) and telescope. Since \(\sigma_i^2\le4\) and \(\mu_i\ge5/8\), if \(M_{i-1}\ge1\) for every prefix, (23) is at most \(1+Cn\). Cauchy--Schwarz applied to \(Z_n\mathbf 1_{Z_n>0}\) now gives
\[
 \mathbb P(Z_n>0)\ge (1+Cn)^{-1}. \tag{24}
\]

Write \(t_*=\log(1/v)/\log(u/v)\). This lies strictly between \(1/2\) and \(u/2=11/16\): the function \(t\mapsto t\log u+(1-t)\log v\) is strictly increasing, is negative at \(1/2\) since \(uv<1\), and is positive at \(u/2\) since \((u/2)\log u+(v/2)\log v=\log 2-H(u/2)>0\). It vanishes precisely at \(t_*\).

For a word with \(k\) zeros, its final mean product is \(u^k v^{n-k}\). Summing (22) over all words, and using \(\binom nk\le e^{nH(k/n)}\), gives
\[
 \mathbb ED_n\le\sum_{k=0}^n \binom nk\min(1,u^k v^{n-k})
 \le (n+1)e^{nH(t_*)}. \tag{25}
\]
For the last step maximize \(H(t)+\min(0,t\log u+(1-t)\log v)\) on \([0,1]\). For \(t\ge t_*>1/2\), this is \(H(t)\), decreasing. For \(t<t_*\), its derivative is \(\log((1-t)u/(tv))>0\) since \(t<t_*<u/2\). The maximum is exactly \(H(t_*)\).

Conversely take \(k=\lceil nt_*\rceil\). Every word with exactly \(k\) zeros has logarithmic increment sum \(k\log u+(n-k)\log v\ge0\). Every cyclic rotation class of these words contains at least one word with nonnegative partial sums of those increments. Indeed start just after a minimum of the original prefix sums over indices \(0,\ldots,n-1\): before wrap-around all subsequent prefix sums, including the last (which is nonnegative), remain above that minimum, and after wrap-around the nonnegative total sum gives the same conclusion. Each rotation class has at most \(n\) words, so at least \(\binom nk/n\) words have \(M_i\ge1\) for all prefixes. Applying (24) to those words yields
\[
 \mathbb ED_n\ge \frac1{n(1+Cn)}\binom n{\lceil nt_*\rceil}. \tag{26}
\]
Stirling's formula and (25),(26) prove (5), with upper and lower polynomial prefactors multiplying the exact exponential rate. As \(t_*>1/2\), the rate is strictly below 2. The sharper random optimum bound from Section 3 does not rely on this pruning rule.

## 7. Source, verification, and scope

[DGJM] Rod Downey, Noam Greenberg, Carl G. Jockusch, Jr., and Kevin G. Milans, *Binary Subtrees with Few Labeled Paths*, Combinatorica 31 (2011), actual full source https://homepages.ecs.vuw.ac.nz/~downey/publications/binarysubtrees.pdf . Printed §2 Problem 2.4 asks the worst-case deterministic limiting exponent; Theorem 3.7 proves the deterministic stretched-exponential deficit, and §4 gives the lower bound on the deterministic exponent. The added-in-proof note after Proposition 2.2 says the exact fifth value is 8. Those deterministic results, the monochromatic binary-subtree lemma Proposition 3.1, and the computability-theoretic motivation are credited. The explicit REGS 2008 Question 2, actual https://dwest.web.illinois.edu/regs/bintree.html, additionally asks for the expected value for a uniformly random assignment on the edges. Our Theorems 1--3 concern this random assignment, a related predetermined-language capacity, and a specified sequential rule. They do not resolve the exact random minimum expectation, its possible limiting exponent, or the deterministic no-three-equal-label extremizer question in the same REGS problem.

The author names, title, random/expectation and deterministic-language variants were screened against current direct sources and the WRS/AIRR registries (18:35 UTC, WRS 14,045 and AIRR 5,413), with no same scoped theorem found by the independent prior lane. The closest native result P007823 studies leaf-induced binary subtree shapes, not the present edge-word minimization. Own repository actual 665df2c61b05c73ed7f2dc17b6632c4be4899e16 was checked across the complete recursive Combinatorics (3,639), Graph-Theory (5,913), Discrete-Mathematics (894), Theoretical-Computer-Science (1,864), Logic (37), Computer-Science (567), Algebraic-Combinatorics (122), and independently root-checked Probability (14,454) trees, with only unrelated parity-path and determinant alias matches. The finite certificate (10) is an exact rational construction; no asymptotic theorem is inferred from empirical sampling. Independent cold reconstructions by all three research peers and the root checked the probability recursion, adaptive union bound, marked-leaf block limit, and greedy exponent. The exact integer diagnostic passed: 18 states (minimum probability slack 128, minimum weight slack 66,350), 101 language depths, 65,812 exact probability masks, and all 4,096 depth-two random assignments (adaptive count sum 5,632, greedy count sum 8,664). The finite-state comparison was independently replayed. No broader novelty or exact adaptive exponent is asserted.
