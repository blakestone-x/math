# Exponential finite-condition length in Kolmogorov complexity: a sharp answer to Question 4's polynomial-length proposal

## One-sided oracle simulation with logarithmic precision

**Abstract.** Romashchenko, Shen and Zimand's Question 4 asks whether a finite condition can reproduce all relativized plain Kolmogorov complexities up to \(O(\log n)\) on strings of length at most \(n\), and specifically whether the condition can always have polynomial length. We refute this polynomial-length proposal for a single oracle, even after discarding the lower-approximation requirement. At every fixed positive rational logarithmic tolerance \(t(n)=\lceil c\log_2 n\rceil\), the sharp worst-case length of a one-sided simulating condition on all \(n\)-bit strings is \(\Theta_c(2^n/n^c)\). The lower bounds at every such tolerance hold simultaneously for one oracle and all sufficiently large \(n\); the one-sided upper bound holds for every oracle and also all strings of length at most \(n\). The proof combines a counting argument for sets not covered by conditional low-complexity sets with nonuniform tables of finite covering designs. It settles the explicit polynomial-length subquestion negatively. We do not claim to decide the existence of an unrestricted-length two-sided simulating condition.

## 1. The question and conventions

Fix an optimal plain conditional description machine \(U\), and an optimal plain oracle description machine \(V\), as in standard algorithmic information theory. Optimality means that any other fixed partial conditional machine (respectively oracle machine) can be simulated with an additive constant overhead in program length; in the oracle case the overhead is uniform in the oracle. Write \(C(x\mid z)\) for the former complexity with finite condition \(z\in\{0,1\}^*\), and \(C^X(x)\) for the latter complexity with arbitrary infinite binary oracle \(X\). Plain, not prefix-free, complexity is important in the upper-bound decoding: the program length can be read.

Question 4 of [RSZ], §2, printed p.7, explicitly asks whether a finite string \(x_0\) can make the conditional complexities of every string of length at most \(n\) coincide, up to \(O(\log n)\), with complexities relativized to a fixed arbitrary oracle \(X\). It then asks how long \(x_0\) must be, in particular whether polynomial length always suffices, and separately poses a variant involving only polynomially many test strings. We will answer the polynomial-length proposal for the full set of test strings. We do not answer the separate polynomial-size-test-set version or the unrestricted two-sided existence question.

Call a condition \(z\) an *upper simulator* at tolerance \(t\) on a test set \(S\) if
\[
 C(x\mid z)\le C^X(x)+t\qquad(x\in S).
\tag{1}
\]
This is only the upper half of the desired absolute-error approximation. A two-sided simulator must satisfy (1), so a lower bound with only this constraint is stronger as an obstruction.

For positive rational \(c\) let
\[
 t_c(n)=\lceil c\log_2 n\rceil.
\tag{2}
\]
We use ceiling to avoid irrelevant integer rounding. All logarithms below except where explicitly indicated are base 2.

**Theorem 1 (one oracle, all logarithmic tolerances).** There exists an infinite binary oracle \(X_*\) with the following simultaneous property. For every positive rational \(c\) there exist constants \(A_c>0,n_c\) such that for every \(n\ge n_c\), if a finite condition \(z\) satisfies (1) at tolerance \(t_c(n)\) for every \(x\in\{0,1\}^n\), then
\[
                  |z|\ \ge A_c\,2^n/n^c .
\tag{3}
\]

**Theorem 2 (universal matching one-sided upper bound).** There exist absolute machine-dependent constants \(q_0,A\) such that for every oracle \(X\), \(n\ge1\), and integer \(t\) with \(q_0\le t\le n\), there is an upper simulator \(z\) for every binary string of length at most \(n\) satisfying
\[
            |z|\le A\big(2^{n-t}+n^2+1\big).
\tag{4}
\]
For every fixed rational \(c>0\), this gives an upper simulator of length \(O(2^n/n^c)\) at tolerance (2) for all sufficiently large \(n\). The same upper bound applies if the test set contains only strings of length exactly \(n\).

Thus for each such \(c\), the worst-case minimum one-sided simulation length is \(\Theta_c(2^n/n^c)\), even on the exact-length test set. The single oracle \(X_*\) witnesses the lower bound for all these \(c\). In particular, if any finite conditions at all reproduce the two-sided complexities for this oracle with an arbitrary fixed \(O(\log n)\) error, their lengths grow as at least \(2^n/\operatorname{poly}(n)\); no polynomial-length choice is possible. Neither uncomputability of the condition nor a lack of algorithmic construction time circumvents the obstruction.

## 2. Finite counting lemma

For positive integers \(n,k\) with \(k\le n-3\), put \(N=2^n\), \(a=2^k\), and let
\[
 L_n(z)=\{x\in\{0,1\}^n:C(x\mid z)\le n-3\}.
\]
For every \(z\), counting all plain binary programs of lengths 0 through \(n-3\) gives
\[
 |L_n(z)|\le 2^{n-2}-1<N/4. \tag{5}
\]
This uses the fixed machine \(U\) and requires no computability of its complexity function.

**Lemma 3.** For each such \(n,k\) there is a set \(B\subseteq\{0,1\}^n\), \(|B|=a\), for which
\[
 |z|<a\ \Longrightarrow\ B\not\subseteq L_n(z). \tag{6}
\]

Choose \(B\) uniformly among all \(a\)-subsets of the \(N\)-element universe. If \(|L_n(z)|<a\), its containment probability is zero. Otherwise (5) gives
\[
 \Pr[B\subseteq L_n(z)]
 =\frac{\binom{|L_n(z)|}{a}}{\binom Na}
 =\prod_{i=0}^{a-1}\frac{|L_n(z)|-i}{N-i}
 \le (1/4)^a .
\tag{7}
\]
There are \(2^a-1\) binary strings of length less than \(a\). The union bound gives a probability smaller than \(2^a4^{-a}<1\) that any one of them contains \(B\) in its low set. Hence a set satisfying (6) exists. One may, without requiring effectiveness, choose the lexicographically first such finite set. \(\square\)

For our construction \(k\) will depend on \(n\) and on an indexed tolerance. We arrange that the entire family of hard sets can be placed at disjoint addresses in one oracle, while every element is describable relative to that oracle by its \(k\)-bit index with overhead depending only on the tolerance and a fixed auxiliary parameter, not on \(n\).

## 3. A single oracle with uniform short indexes

Use positive integers \(r,s\) to encode the rational \(c=r/s>0\). Define \(t_{r,s}(n)=\lceil (r/s)\log n\rceil\) exactly. It is computable: it is the least nonnegative integer \(t\) such that \(2^{st}\ge n^r\). Introduce another positive integer \(d\), to be chosen depending only on \(r,s\) later, and set
\[
 k_{r,s,d}(n)=n-t_{r,s}(n)-d. \tag{8}
\]

Choose a computable integer \(M(r,s)>4(r/s)+4\). For \(n\ge M(r,s)\), the difference of the underlying real values \((r/s)\log(n+2)-(r/s)\log n\) is less than 1, by \(\ln(1+2/n)\le2/n\). Consequently
\[
 0\le t_{r,s}(n+1)-t_{r,s}(n)\le1,\quad
 0\le t_{r,s}(n+2)-t_{r,s}(n)\le1.
\]
On this range \(k_{r,s,d}(n)\) is nondecreasing, tends to infinity, and \(k_{r,s,d}(n+2)\ge k_{r,s,d}(n)+1\). Each integer \(k\) therefore has at most two preimages \(n\ge M(r,s)\). The complete list of preimages is computable from \(r,s,d,k\) by increasing search up to the first \(n\) with \(k_{r,s,d}(n)>k\). For large \(n\) we have \(1\le k_{r,s,d}(n)\le n-3\), since \(t_{r,s}(n)\to\infty\).

For every quadruple \(r,s,d,n\) with \(n\ge M(r,s)\) and \(1\le k=k_{r,s,d}(n)\le n-3\), choose a hard set \(B_{r,s,d,n}\) as in Lemma 3, of cardinality \(2^k\). It is unnecessary and in general impossible to make these choices uniformly computable without an oracle. Order each set lexicographically, assigning a \(k\)-bit index \(i\) to each element. Fix any computable injective pairing of tuples of nonnegative integers with natural numbers. Define the infinite binary oracle \(X_*\) at address \((r,s,d,n,i,j)\) by the \(j\)-th bit of that indexed \(n\)-bit element (using integer index \(i\) and \(0\le j<n\)), and put zero at all unassigned addresses. Different arrays and entries have disjoint addresses. This defines one oracle, not a changing oracle for different \(n\) or different \(c\). All hard sets are selected using the ordinary conditional machine \(U\), never using the resulting oracle. Thus there is no circularity.

Consider the following fixed auxiliary oracle machine \(W\). Its input consists of self-delimiting encodings of \(r,s,d\), one selector bit, and then \(k\) remaining index bits. Plain description conventions allow the machine to read the remaining input length \(k\). The header encoding can be any fixed computable self-delimiting positive-integer code, for example Elias gamma; let its combined length be \(H(r,s,d)\). For each fixed \(r,s\) this is \(O_{r,s}(\log(d+1))\). The machine computes the complete list of preimages of \(k\) under (8) on \(n\ge M(r,s)\), and chooses the indicated first or second entry (rejecting if absent). It checks \(1\le k\le n-3\). It then reads the \(n\) bits at addresses \((r,s,d,n,i,j)\) and outputs that string. This is one machine defined uniformly for every input and every oracle. In particular, for \(X_*\), every element of \(B_{r,s,d,n}\) has an oracle program of length \(k+H(r,s,d)+1\) for \(W\).

By uniform oracle-machine optimality, there is a constant \(b_0\) such that
\[
 C^{X_*}(x)\le k+H(r,s,d)+1+b_0
             \qquad(x\in B_{r,s,d,n}).
\tag{9}
\]
The constant depends on \(W,V\), not on the indexed parameters. The parameter \(d\) is part of the machine input, not hard-coded into its definition. This avoids a circular choice of additive simulation overhead.

For any fixed rational \(c=r/s\), choose a positive integer \(d=d(r,s)\) large enough that
\[
 d\ge H(r,s,d)+1+b_0+3.
\tag{10}
\]
Such a \(d\) exists by the logarithmic growth of the header length and remains fixed as \(n\) increases. Combining (8)–(10), for every large enough \(n\),
\[
 C^{X_*}(x)\le n-t_c(n)-3
             \qquad(x\in B_{r,s,d,n}). \tag{11}
\]
If \(z\) satisfies (1) on all \(n\)-bit strings at tolerance \(t_c(n)\), then (11) implies \(B_{r,s,d,n}\subseteq L_n(z)\). Lemma 3 forces
\[
 |z|\ge 2^{k_{r,s,d}(n)}
        =2^{-d}2^{n-t_c(n)}
        \ge 2^{-d-1}2^n/n^c.
\]
This proves (3), with \(A_c=2^{-d-1}\). Since \(X_*\) was defined for all quadruples, the conclusion holds simultaneously for every fixed positive rational \(c\), and for all sufficiently large \(n\) at each such \(c\). No enumeration of finite simulators or computation of \(C(\cdot\mid z)\) by the oracle decoder is required.

## 4. Finite covering families with an economical index

We next prove the upper bound. The finite condition can be much more economical than a raw table of all the outputs of low-length oracle programs: the permitted tolerance permits us to use supersets of those outputs.

**Lemma 4.** Let a universe have \(N\) elements, and suppose \(1\le a\le B/2\), \(B\le N\). There is a finite family of \(B\)-subsets covering every \(a\)-subset by containment, with at most
\[
 R=\left\lceil\frac{(a n+1)\binom Na}{\binom Ba}\right\rceil
\tag{12}
\]
members whenever \(N\le2^n\), \(n\ge1\). Such a family of exactly \(R\) members, with repetitions allowed, can be computed from \(N,a,B,n\) by finite exhaustive search, in a prescribed canonical order. Its index length can be bounded by
\[
 \lceil\log R\rceil
 \le a\big(\log(N/B)+1\big)+O(\log(a+1)+\log(n+1)+1).
\tag{13}
\]

Indeed, a uniform random \(B\)-subset contains any given \(a\)-subset with probability \(p=\binom Ba/\binom Na\). With \(R\) independent choices, the probability of missing at least one \(a\)-subset is at most
\[
 \binom Na(1-p)^R\le
 \exp(a n\ln2-pR)<1
\]
by (12). Hence there exists a cover; exhaustive search over all \(R\)-tuples of subsets and checking all contingencies terminates. Finally
\[
 \frac1p=\prod_{i=0}^{a-1}\frac{N-i}{B-i}
        \le(2N/B)^a
\]
since \(a\le B/2\). Negative binomial parameters do not arise. Taking the logarithm of (12) proves (13), with an absolute additive constant. \(\square\)

No efficiency of the covering-family search is asserted: the resource measured in Question 4 is the **length of the condition**, not the decoding time.

## 5. Exact-length one-sided upper simulation

First take only \(n\)-bit output strings. We describe a fixed auxiliary conditional machine \(M\) and the format of its condition; a machine-dependent constant will then be chosen to account for universal simulation.

A condition of the specified format begins with self-delimiting encodings of matching parameters \(n,t,q\), where \(q\) is a positive integer. Assume \(q+2\le t\le n\). Put
\[
 k_0=n-t+q-1\ge0,\quad
 a_k=2^{k+1},\quad B_k=2^{k+t-q},
 \qquad 0\le k\le k_0 .
\tag{14}
\]
Here \(a_k\le B_k/2\) because \(t-q\ge2\), and \(B_k\le 2^{n-1}\) by the choice of \(k_0\). In particular the hypotheses of Lemma 4 are fulfilled for \(N=2^n\). For each \(k\) use the canonical covering family of the prescribed size \(R_k\) from (12). The condition stores an index of one member of that family, in a field of exactly \(\lceil\log R_k\rceil\) bits, for each \(k\) in increasing order. The field lengths and locations are computable from the header, so no further delimiters are needed.

Given this condition \(z\), machine \(M\) takes a plain program \(p\). If \(|p|=n\), it outputs \(p\) literally. Otherwise let \(k=|p|-t+q\). If \(0\le k\le k_0\), it locates the field of the condition for this \(k\), computes the indexed canonical covering block (rejecting if an index is out of range), orders the block lexicographically and uses the \(|p|=k+t-q\) bits as an index in that \(B_k\)-element block. It outputs the indexed \(n\)-bit string. Other program lengths can be rejected. The literal case never conflicts with a block case because \(B_k\le 2^{n-1}\). This is a single fixed computable machine; \(q\) is part of the condition header, not part of the machine definition.

For the given oracle \(X\), define the genuine finite low-complexity sets
\[
 S_k=\{x\in\{0,1\}^n:C^X(x)\le k\}.
\]
Since descriptions are plain, \(|S_k|\le2^{k+1}-1<a_k\). Pad it to an \(a_k\)-subset of the universe; by Lemma 4 there is a covering block of size \(B_k\) containing it. Choose the condition's field index at each \(k\) to specify one such block. This is a finite existence construction, and need not compute \(S_k\) from \(X\). Every \(x\) of \(X\)-complexity \(k\le k_0\) has an \(M\)-program of length \(k+t-q\) (its block index). Every other \(n\)-bit string has an \(M\)-program of length \(n\) by the literal rule.

Let \(b_1\) be the universal simulation constant for \(M\) on \(U\). Select \(q\ge\max(1,b_1)\) once and for all. Since the machine parses \(q\) rather than hard-coding it, this is not a circular definition. For \(t\ge q+2\), optimality gives
\[
 \begin{aligned}
 C(x\mid z)&\le k+t-q+b_1\le C^X(x)+t,
                      &&C^X(x)=k\le k_0,\\
 C(x\mid z)&\le n+b_1\le C^X(x)+t,
                      &&C^X(x)\ge k_0+1=n-t+q .
 \end{aligned}\tag{15}
\]
Thus the exact tolerance, not an additional \(O(\log n)\) decoding error, is achieved.

We bound the condition length. Its header is \(O(\log(n+1))\), since \(q\) is fixed and \(t\le n\). Equation (13) gives for the total index bits an upper bound
\[
 \begin{aligned}
 \sum_{k=0}^{k_0}\lceil\log R_k\rceil
 &\le \sum_{k=0}^{k_0} 2^{k+1}(n-k-t+q+1)
       +O\left(\sum_{k=0}^{k_0}(k+\log(n+1)+1)\right)\\
 &=O_q(2^{n-t}+n^2+1).
 \end{aligned}\tag{16}
\]
For the first sum, use \(n-t+q=k_0+1\), substitute \(j=k_0-k\), and sum the convergent numerical series \(\sum_{j\ge0}(j+2)2^{-j}\). The other sum is at most quadratic. This proves the exact-length version of (4).

## 6. All lengths at most \(n\) without an extra decoding overhead

A direct concatenation of tables for each output length would require describing which length is wanted. We can avoid any such extra program information by using one universe of variable-length strings, and a literal rule for the high-complexity cases.

Take the universe
\[
          \mathcal U_n=\bigcup_{j=0}^n\{0,1\}^j,\qquad
          N'=2^{n+1}-1.
\]
Enumerate it canonically by increasing length and then lexicographically. For \(0\le k\le k'_0=n-t+q\), again choose \(a_k=2^{k+1}\), \(B_k=2^{k+t-q}\). Because \(t-q\ge2\), \(a_k\le B_k/2\) and \(B_k\le2^n<N'\). Apply Lemma 4 with the universe size \(N'\) and the parameter \(n+1\) in place of \(n\), obtaining canonical covering families and storing their chosen indices in a finite condition exactly as above.

Now use the following fixed machine \(M'\), distinct from \(M\), with a header specifying \(n,t,q\) and the indexed covering blocks for this variable-length scheme. The empty program may be rejected. For a nonempty program, inspect its first bit. If it is 0, output the entire remaining input literally, provided its length is at most \(n\). If it is 1, let the remaining length be \(\ell\), put \(k=\ell-t+q\), and if \(0\le k\le k'_0\), interpret the remaining input as the index in the chosen \(B_k\)-element block, outputting the corresponding variable-length string. The two branches are disjoint, and the intended value of \(k\) is encoded in the remaining program length, not transmitted separately.

For any oracle \(X\), its low sets on \(\mathcal U_n\) have size at most \(2^{k+1}-1\), so each is contained in one of the covering blocks, exactly as before. If \(C^X(x)=k\le k'_0\), machine \(M'\) describes \(x\) in \(1+k+t-q\) bits. Otherwise, it describes \(x\) literally in \(1+|x|\le1+n\) bits. Let \(b_2\) be the optimality overhead for this machine. Choose \(q\ge\max(1,b_1+1,b_2+1)\) once and for all, and \(q_0=q+2\). Both machines accept the parameter \(q\), so the overheads are independent of this choice. When \(q_0\le t\le n\),
\[
 \begin{aligned}
 C(x\mid z)&\le1+k+t-q+b_2\le C^X(x)+t,
                                  &&k\le k'_0,\\
 C(x\mid z)&\le1+n+b_2\le C^X(x)+t,
                                  &&k\ge k'_0+1=n-t+q+1.
 \end{aligned}
\]
This achieves the exact upper tolerance for every binary string of length at most \(n\).

The length estimate (16) is unchanged up to an absolute constant: replace \(\log N\) in (13) by its upper bound \(n+1\), and sum through \(k'_0=n-t+q\) rather than \(k_0\). The first sum is still \(O_q(2^{n-t})\) using the same convergent geometric series, and the remaining overhead is \(O(n^2+1)\). Thus (4) follows, with fixed machine-dependent constants. This proves Theorem 2.

Remarks on the tolerances: if \(t>n+O(1)\), a constant condition with literal descriptions would also suffice for (1). Our stated range is the one containing every fixed logarithmic tolerance (2) at sufficiently large \(n\). No assertion about exact tolerance zero is needed.

## 7. Consequences for Question 4 and the distinction between one and two sides

Suppose Question 4's proposed polynomial-length choice were possible for every oracle with an \(O(\log n)\) approximation constant (even one depending on the oracle). Take \(X_*\). Enlarge the asserted constant to some positive integer \(c\); then for all sufficiently large \(n\) any proposed condition would satisfy (1) at tolerance \(t_c(n)\), because every two-sided approximation includes its upper half. Theorem 1 would force length at least \(A_c2^n/n^c\), a contradiction to any polynomial bound.

Moreover Theorems 1 and 2 identify the sharp length scale of the one-sided problem for every fixed positive rational \(c\). On all strings of length at most \(n\), arbitrary oracles admit a condition of length \(O_c(2^n/n^c)\) satisfying (1), while \(X_*\) requires \(\Omega_c(2^n/n^c)\) even on strings of length exactly \(n\). The condition in Theorem 2 can reveal additional information about some strings, so no lower inequality \(C(x\mid z)\ge C^X(x)-t\) is asserted. Conversely the lower bound in Theorem 1 applies to any putative two-sided simulation. It remains open here whether every oracle has any two-sided finite simulator at logarithmic precision without a restriction on its length.

The contrast also explains why merely truncating an oracle cannot be treated as a proof of the two-sided claim. For example, for any oracle \(X\), let \(x_n\) be the lexicographically first \(n\)-bit string having \(C^X(x_n)\ge n\), which exists by plain program counting. If one is given a prefix \(X\upharpoonright L\) for very large \(L\) as a finite condition, one can simulate all oracle programs of length below \(n\) for \(L\) steps, abandoning a computation if it requests a bit outside the prefix, and output the first \(n\)-bit string not produced. For fixed \(n\), once \(L\) is sufficiently large, every halting program in this finite collection has completed using only available bits, and nonhalting computations cannot produce spurious outputs, since all queried available bits are correct. Thus the output is \(x_n\), implying \(C(x_n\mid X\upharpoonright L)\le O(\log n)\) uniformly for all sufficiently large \(L\) depending on \(X,n\). The finite prefix can therefore disclose \(n-O(\log n)\) bits beyond the oracle-relative complexity. This elementary observation rejects that particular naive finite-prefix route, not the existence of other finite conditions.

## 8. Sources and exact scope

[RSZ] Andrei Romashchenko, Alexander Shen and Marius Zimand, *27 Open Problems in Kolmogorov Complexity*, SIGACT News, also [arXiv:2203.15109v1 (2022)](https://arxiv.org/abs/2203.15109), actual [author-hosted PDF](https://www.cs.umd.edu/~gasarch/open/kolm.pdf), Question 4 printed p.7 in the relativization subsection of §2. Their explicit problem includes the polynomial-length proposal and the distinct polynomial-size-test-set variant. Our exact negative answer concerns the former on all short strings. The full unrestricted two-sided problem remains beyond the proof.

[AIT] Alexander Shen, Vladimir A. Uspensky and Nikolay Vereshchagin, *Kolmogorov Complexity and Algorithmic Randomness*, AMS, 2017, [author-hosted English text](https://mccme.ru/shen/kolmbook/kolmbook-eng.pdf), conditional and oracle complexity definitions. Optimal description machines and program-counting bounds are standard inputs, not new theorems. The finite covering-family estimate is the elementary probabilistic covering-design argument; no new covering-design existence theorem is claimed.

Broad own-repository and current exact source/topic searches for Q4, finite-condition oracle simulation, relativized complexity and finite advice-length bounds returned the source question, the classical conditional/oracle complexity literature, and adjacent work on other questions from [RSZ], not the stated sharp length result. Raw WRS (14,045 records) and AIRR (5,212 records) exact-source and semantic searches returned no matching theorem. Independent internal mathematical reconstructions checked the hard-set count, single-oracle encoding, noncircular universal overhead, canonical covering-family index size and variable-length simulation; no gap was found. The source gate is scoped to the sharp length result and the negative polynomial-length proposal, not the unrestricted two-sided existence question.
