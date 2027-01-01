# A finite resonance theorem for four-integer additive-square-free alphabets: density one at every diameter

Blake Stone — January 1, 2027

## Abstract

The Brown–Freedman additive-square problem was answered by recent constructions, culminating in Liu and Liu's four-letter word with minimum possible alphabet cardinality. Their manuscript (Hexagon 2612.04047v1) explicitly leaves open which four-integer alphabets admit an infinite additive-square-free word, up to translation, reflection and integral normalization. We prove that one fixed symbolic word, their already constructed word, works after increasing relabellings of all four-element real or integer alphabets outside a single **finite rational hyperplane arrangement**. The finite arrangement is effective and independent of the magnitude of the labels. As a consequence, at each exact normalized diameter \(M\), all but \(O(M)\) alphabets \(\{0,a,b,M\}\), \(0<a<b<M\), are certified to support an infinite avoiding word. The fraction of noncertified primitive alphabets is \(O(1/M)\), including modulo reflection, and every sufficiently large diameter occurs. More strongly, for each fixed \(a\ge1\), all but a bounded number of integers \(b\) between \(a\) and any sufficiently large \(M\) give certified alphabets, so the two smallest labels may be required to differ by exactly one. There is even a finite, although not determined here, prefix length that detects every possible failure of this *fixed* symbolic word under any increasing numerical relabelling. The key is that the two bounded integral count-discrepancies in Liu and Liu's Lemma 5.1 have a common-kernel direction uniformly separated from every increasing alphabet's weight plane. This yields uniformly bounded collision vectors, not just bounded fibers for a fixed labelling. We do not determine the global least diameter, classify which exceptional alphabets admit other avoiding words, or claim a new symbolic construction.

## 1. Statement and source question

An additive square in a word is two adjacent nonempty blocks of equal length with equal sums of their numerical labels. An Abelian square is the stronger occurrence in which the two blocks have equal symbol count vectors. For increasing four-element real alphabets, translation and positive scaling reduce the weights to \((0,a,b,M)\) with \(0<a<b<M\). For integer alphabets we take
\[
 {\cal A}_M=\{\{0,a,b,M\}:1\le a<b\le M-1,\ a,b\in\mathbb Z\},
 \qquad M\in\mathbb Z,\quad M\ge3 .
\]
Its primitive subfamily \({\cal A}^{\rm prim}_M\) imposes \(\gcd(a,b,M)=1\). Adding a constant to all labels preserves every equal-length block-sum comparison; multiplying by a nonzero scalar and reflection also preserve avoidance. Every nonconstant four-element integer alphabet can thus be normalized, by subtracting its minimum and dividing by the gcd of all differences, to a unique primitive alphabet up to reflection. Its normalized diameter is \(M\). Translation by one makes the labels positive without changing that diameter or the avoidance property.

Liu and Liu [1] construct an infinite symbolic word \(Z\) on exactly four symbols \(0,1,2,3\). Their Theorem 1.1 labels it by four specific positive integers, proves avoidance, and achieves the minimum possible number of distinct letters. On page 10 under “Two open questions”, they explicitly ask for the least possible diameter (Question 1) and a characterization of all four-element integer alphabets, up to the above equivalences (Question 2). The earlier Brown–Freedman existence question and Green's Problem 15 have already been answered by the antecedents [1,2]; we address new structural consequences for their quantitative alphabet question, not the earlier existence problem.

Here is the strongest exact statement in terms of their fixed word.

**Theorem 1 (finite resonance).** There is an explicitly specified finite set \(S\subset\mathbb Z^3\setminus\{0\}\), independent of numerical labels, with the following properties. For every increasing four-element real alphabet, subtract the smallest label and write the resulting weights as \((0,a,b,M)\), \(0<a<b<M\). Let \(w=(a,b,M)\). Assign these labels to the symbols \(0,1,2,3\) of the same word \(Z\) from [1], in increasing order.

(a) If \(w\cdot z\ne0\) for every \(z\in S\), then the relabelled infinite word is additive-square-free. The finite set, and hence this sufficient certification procedure, depend only on the actual integral rows and bounds in [1, Lemma 5.1].

(b) For this fixed symbolic word \(Z\), there is a (possibly smaller) subset \(S_Z\subseteq S\) such that its increasing relabelling is additive-square-free **if and only if** \(w\cdot z\ne0\) for every \(z\in S_Z\). We prove existence of this finite subset, identify it intrinsically by actually realized count differences, but do not compute its membership. In the chamber \(0<a<b<M\), the successful labels for \(Z\) therefore form exactly the complement of finitely many proper rational hyperplanes. This set is open, dense and of full measure in the chamber.

(c) There is a finite integer \(L_Z\), depending only on the symbolic word, such that checking for additive squares in its first \(L_Z\) symbols after increasing labelling decides whether that same labelled infinite word has an additive square, for *every* increasing four-element real alphabet. This is an existence result for an alphabet-independent finite cutoff; no numerical value or effective bound on \(L_Z\) is proved.

**Theorem 2 (density one at every diameter).** There is an absolute constant \(C\), depending only on the fixed explicit bounds of [1], such that for every \(M\ge3\), all but at most \(CM\) members of \({\cal A}_M\) pass the sufficient test in Theorem 1(a). In particular, as \(M\to\infty\),
\[
 \frac{\#\{A\in{\cal A}^{\rm prim}_M:
                \text{the test certifies avoidance on }A\}}{|{\cal A}^{\rm prim}_M|}
      \ge 1-O(1/M).
\]
The corresponding density-one statement with exceptional proportion \(O(1/M)\) holds after identifying primitive alphabets modulo reflection. Consequently every sufficiently large integer \(M\) is the normalized diameter of a primitive alphabet supporting an infinite avoiding word. Among all normalized primitive alphabets of diameter at most \(X\), the noncertified count is \(O(X^2)\) out of \(\Theta(X^3)\).

**Theorem 3 (any prescribed first gap).** Fix any positive integer \(a\). For each sufficiently large integer \(M\), all but at most an absolute constant number of choices \(a<b<M\) pass the sufficient test. The sufficiently large threshold may depend on \(a\); the exceptional count can be chosen independent of \(a,M\). In particular for every sufficiently large \(M\) there exists an integer \(b\), \(1<b<M\), such that the **primitive positive** alphabet \(\{1,2,b+1,M+1\}\) of diameter exactly \(M\) supports an infinite avoiding word. More generally every fixed first gap \(a\) admits primitive good alphabets at every sufficiently large normalized diameter.

All upper counts refer to alphabets failing a sufficient test, so also bound the alphabets that support no avoiding word at all. The theorem does not assert impossibility for every noncertified alphabet, determine the global minimum diameter or solve the exact existence classification for all exceptional alphabets. The exact finite characterization in Theorem 1(b) applies to the *specified word* \(Z\), not to all possible words.

## 2. Two exact discrepancy bounds from the known symbolic word

Use the particular symbolic word \(Z\) already defined in [1, §2]. The only properties of its construction required here are the following lemmas of that manuscript. Write \(P_Z(t)\in\mathbb Z_{\ge0}^4\) for the count vector of the prefix \(Z[0,t)\), in symbol order \(0,1,2,3\). For any equidistant cuts \((i,i+h,i+2h)\) with \(i\ge0,h\ge1\), put
\[
 d=P_Z(i)-2P_Z(i+h)+P_Z(i+2h),\qquad
 z=(d_1,d_2,d_3).
\tag{1}
\]
The vector \(d\) is the right block's counts minus the left block's. Its coordinates sum to zero, so \(d_0=-d_1-d_2-d_3\), and \(d=0\) if and only if \(z=0\).

First [1, Lemma 4.1, p.6] explicitly proves that the symbolic word \(Z\) is Abelian-square-free. Consequently
\[
 z\ne0\quad\text{for every choice of cuts in (1)}.
\tag{2}
\]
Second [1, Lemma 5.1, p.7, Eqs. (5.1)–(5.2)] gives the simultaneous integral inequalities
\[
 \begin{split}
 |Fz|&\le B_1=6757920,\qquad F=(59,-88,243),\\
 |Gz|&\le B_2=5338320,\qquad G=(331,88,147).
 \end{split}
\tag{3}
\]
These bounds hold for every equidistant symbolic cut in \(Z\), before any numerical labelling. The source derives them by pulling two periodic count observations through its correction morphisms and bounding finite prefix errors. They are independent of its final specific numerical labels. Our arithmetic argument uses (2)–(3) as established black-box inputs; it does not reproduce the symbolic construction or its large finite/computational verifications. In fact the final arithmetic elimination of the source's eight candidate collisions for its specific labels is not required here.

Assigning \((0,a,b,M)\) to the four symbols turns the difference of the two block sums in (1) into \(w\cdot z\), where \(w=(a,b,M)\). Thus a failure of avoidance can occur only if some nonzero integer vector satisfying (3) is orthogonal to \(w\). The key new observation is that **the possible integer vectors are bounded independently of all such increasing weights**.

## 3. Uniform bounds on collision vectors for the whole increasing-label chamber

The two rows in (3) are independent and their cross product is
\[
 F\times G=(-34320,71760,34320)=3120(-11,23,11).
\]
Their common kernel is the line of the primitive integer vector \(v=(-11,23,11)\). For every increasing alphabet in the normalized chamber,
\[
 w\cdot v=-11a+23b+11M
       \ge 12b+11M\ge23b, \qquad
 w\cdot v\ge11M.
\tag{4}
\]
Here \(a<b<M\) ensures both inequalities. In particular the chamber stays uniformly away, in angular terms, from \(v^\perp\): \(\|w\|_2\le\sqrt3 M\), whereas the inner product in (4) is at least \(11M\). This is special to the actual pair of discrepancy rows and the increasing labelling.

One way to see the uniform finiteness is to separate the discrepancy strip into affine lattice lines. For each possible pair of integral values \(u=Fz,t=Gz\) in (3), its integer solution set is either empty or a coset \(z_0+\mathbb Z v\). Indeed the real differences lie on \(\mathbb R v\), and primitivity implies that any integral difference is an integer multiple of \(v\). There are only finitely many such cosets, at most \((2B_1+1)(2B_2+1)\). For the zero coset \(z_0=0\), no nonzero orthogonal solution exists by (4). On any nonzero coset, an orthogonal vector \(z=z_0+kv\) would satisfy
\[
 |k|=\frac{|w\cdot z_0|}{|w\cdot v|}
       \le\frac M{11M}\|z_0\|_1=\frac{\|z_0\|_1}{11}.
\tag{5}
\]
This bound is independent of \(a,b,M\), even for real labels and arbitrarily large diameters. Thus only finitely many vectors in the entire discrepancy strip can contribute any collision anywhere in the chamber.

For clarity and reproducibility we give an entirely explicit rectangular bound without choosing any coset representatives. Let \(z=(z_1,z_2,z_3)\) be an integer vector satisfying (3) and \(w\cdot z=0\) with \(0<a<b<M\). Define the two integers
\[
 A=z_1+z_3,\qquad B=11z_2-23z_3 .
\]
Adding the two rows of (3) gives \(Fz+Gz=390A\), so
\[
 |A|\le A_0=\left\lfloor\frac{B_1+B_2}{390}\right\rfloor=31016 .
\tag{6}
\]
Substitute \(z_1=A-z_3\) into \(Fz\) to obtain exactly
\[
  Fz=59A-8B .
\]
Thus
\[
 |B|\le B_0=\left\lfloor\frac{59 A_0+B_1}{8}\right\rfloor=1073483 .
\tag{7}
\]
The equation \(w\cdot z=0\) becomes
\[
 0=11aA+bB+(-11a+23b+11M)z_3 ,
\tag{8}
\]
after multiplying by 11 and expressing \(11z_2=B+23z_3\). By (4) and \(a<b\),
\[
 |z_3|
 \le\frac{11a A_0+bB_0}{-11a+23b+11M}
 \le\frac{b(11 A_0+B_0)}{23b}.
\]
Since \(z_3\) is integral, this yields
\[
 |z_3|\le C_3=\left\lfloor\frac{11A_0+B_0}{23}\right\rfloor=61506 .
\tag{9}
\]
From \(z_1=A-z_3\) and \(11z_2=B+23z_3\) it follows that
\[
 |z_1|\le C_1=A_0+C_3=92522,\qquad
 |z_2|\le C_2=\left\lfloor\frac{B_0+23C_3}{11}\right\rfloor=226192 .
\tag{10}
\]
All constants here are computed by integer arithmetic directly from (3), and the inequalities apply to *every* increasing numerical labelling. They are deliberately conservative; they are not claimed sharp.

We may therefore take the explicit finite set
\[
 S=\{z\in\mathbb Z^3\setminus\{0\}:
       |Fz|\le B_1,\ |Gz|\le B_2,\ 
       |z_1|\le C_1,\ |z_2|\le C_2,\ |z_3|\le C_3\}.
\tag{11}
\]
It is a well-defined set with a straightforward finite enumeration, independently of all labels and of the entire infinite word. It can be reduced by the fact that some vectors in it may be orthogonal to no weight in the increasing chamber, but such a reduction is unnecessary. If \(w=(a,b,M)\) is in the chamber and (3) has a nonzero integer solution orthogonal to \(w\), then by (6)–(10) that vector belongs to (11). Conversely any element of (11) orthogonal to \(w\) is a nonzero solution of (3), by definition. Thus the sufficient test \(w\cdot z\ne0\) for all \(z\in S\) is exactly equivalent, throughout the chamber, to excluding all nonzero integer solutions in the entire infinite discrepancy strip, not just a finite subcollection guessed from sample prefixes.

By (1)–(3), an actual additive square necessarily gives such an integer solution. This proves Theorem 1(a).

## 4. Exact finite feasibility arrangement for the fixed word

Let \({\cal D}_Z\) be the set of all three-coordinate count differences in (1) actually realized in the word \(Z\), over all \(i\ge0,h\ge1\). Define
\[
 S_Z=S\cap{\cal D}_Z .
\]
This is a finite subset of an explicitly described finite set. Independently of the numerical labels, membership of a vector in \({\cal D}_Z\) means that at least one pair of adjacent nonempty equal-length blocks realizes exactly that difference. The definition neither assumes all strip vectors are realized nor assumes their occurrence is decidable by a manageable computation.

For any increasing weight \(w\), if the labelled word has an additive square, the corresponding vector belongs to \(S_Z\) by (1)–(3) and the uniform bound in §3, and \(w\cdot z=0\). Conversely if some \(z\in S_Z\) is orthogonal to \(w\), take its actual realizing pair of equal-length adjacent blocks in \(Z\). Their difference of numerical sums is \(w\cdot z=0\), so they form an additive square in that labelled word. This establishes the exact finite arrangement
\[
 \{w=(a,b,M):0<a<b<M,\ Z\text{ relabelled by }(0,a,b,M)
                       \text{ is additive-square-free}\}
   = \{0<a<b<M\}\setminus\bigcup_{z\in S_Z}\{w:w\cdot z=0\}.
\tag{12}
\]
Each hyperplane is proper because \(z\ne0\). A finite union of proper hyperplanes is closed, has Lebesgue measure zero, and has empty interior in the open increasing chamber. Thus this exact successful set is open and dense there and has full Lebesgue measure. The *effective sufficient* set obtained by using \(S\) in place of \(S_Z\) has the same three topological/measure properties. In contrast to merely invoking full measure for generic real labels, (12) proves a finite rational arrangement; its local openness is significant for nearby rational/integer relabellings, and the discrete counting consequence is proved explicitly below rather than inferred from measure zero.

For every vector \(z\in S_Z\), choose one actual occurrence (1) with finite end position \(i+2h\). Since \(S_Z\) is finite, the maximum \(L_Z\) of these finitely many end positions exists (set it to zero if \(S_Z\) is empty). Any numerical labelling that fails by (12) has a witness additive square already within the first \(L_Z\) symbols, namely the chosen occurrence of one orthogonal vector. The converse is immediate: an additive square in this prefix is also one in the word. Thus there is a single alphabet-independent finite test length for the actual avoidance property of this known word, for every increasing real alphabet. We do not determine the finite membership list \(S_Z\) or its witnesses, so this cutoff is not a numerical algorithmic bound. The computable sufficient test in Theorem 1(a), by contrast, uses just (11) and needs no knowledge of these actual occurrences. This proves Theorem 1(b),(c).

One could also test the sufficient condition without enumerating the entire rectangular set (11). Since the matrix with rows \(F,G,w^{\mathsf T}\) is nonsingular by (4), solve
\[
 \begin{pmatrix} F\\G\\w^{\mathsf T}\end{pmatrix}z
      =\begin{pmatrix}u\\t\\0\end{pmatrix}
\tag{13}
\]
for every integral pair \(|u|\le B_1,|t|\le B_2\). The zero pair gives zero. Every nonzero pair gives a nonzero rational vector when \(w\) is integral. The sufficient test succeeds precisely when none of these latter vectors is integral, by §3. This is an ordinary exact determinant/Cramer's-rule certificate; the operation count depends only on the explicit source constants, and each operation has polynomial bit complexity in the label encoding (fixed dimension). The naive enumeration of the many pairs is not claimed practical. These arithmetic forms clarify that we do not rely on an empirical finite-prefix success test as evidence of infinite avoidance.

## 5. Exact-diameter counting and primitive equivalence classes

For each integer diameter \(M\ge3\), write \(w=(a,b,M)\), \(1\le a<b\le M-1\). For a fixed nonzero \(z\in S\), the obstruction equation is
\[
 z_1 a+z_2 b+z_3 M=0 .
\tag{14}
\]
If \(z_1=z_2=0\), then \(z_3\ne0\) and this equation cannot hold for \(M>0\). Otherwise at least one of the two variable coefficients is nonzero, so once the other variable is specified the first has at most one possible value, whether integral or not. There are at most \(M-1\) choices for that other variable. Hence every fixed nonzero vector in the finite set (11) eliminates at most \(M-1\) of the possible ordered pairs \(a<b\) at this same prescribed diameter. Their finite union has cardinality at most
\[
 |S|(M-1).
\tag{15}
\]
This proves the \(O(M)\) bad count, with an entirely explicit constant (one may use the crude product \((2C_1+1)(2C_2+1)(2C_3+1)-1\) in place of \(|S|\)). The density bound counts all alphabets that fail the sufficient strip test; some of them may still work for \(Z\) according to (12).

The total number of normalized alphabets at diameter \(M\) is \(\binom{M-1}{2}\). For the primitive parameters, elementary Möbius inversion gives
\[
 \begin{split}
 |{\cal A}^{\rm prim}_M|
 &=\sum_{d\mid M}\mu(d)\binom{M/d-1}{2}\\
 &=\frac{M^2}{2}\prod_{p\mid M}(1-p^{-2})+O(M\tau(M)).
 \end{split}
\tag{16}
\]
Here \(\mu(d)\) denotes the integer Möbius function and \(\tau(M)\) the number of divisors. The binomial term counts pairs \(a,b\) that are both multiples of \(d\) strictly between zero and \(M\); expansion of the quadratic gives the main term and the stated uniform error. The product is bounded below by \(1/\zeta(2)>0\). Since \(\tau(M)=O_\epsilon(M^\epsilon)\) for every fixed \(\epsilon>0\), for all sufficiently large \(M\) we have \(|{\cal A}^{\rm prim}_M|\ge cM^2\) with absolute \(c>0\). Restricting to primitive alphabets cannot increase the total bad count (15). Consequently the exceptional primitive proportion is at most \(C/M\), and there are good primitive representatives at every sufficiently large diameter.

Modulo reflection, the normalized alphabet is identified with \(\{0,M-b,M-a,M\}\). Each orbit has one or two representatives; thus the total primitive orbit count is at least \(|{\cal A}^{\rm prim}_M|/2\), and the number of orbits with no certified representative is at most the number of bad primitive alphabets. Their exceptional proportion is therefore also \(O(1/M)\). If a representative supports an avoiding word, its reflection does as well, by replacing each numerical letter \(x\) by \(M-x\) in that word; the increasing-symbol certificate after this reflection need not be identical, but existence transfers. Translation and normalization by a common divisor preserve avoidance, as noted in §1. Summing (15) over \(M\le X\) gives \(O(X^2)\) exceptions, while summing (16)'s uniform lower bound gives \(\Theta(X^3)\) total primitive alphabets. This proves all of Theorem 2, including the statement modulo the source's affine-equivalence conventions.

## 6. Fixed first gap and every sufficiently large diameter

Fix \(a\ge1\). Equation (14) with \(z_2\ne0\) determines at most one \(b\) for each given \(M\). If \(z_2=0\) but \(z_3\ne0\), the equation instead requires \(M=-az_1/z_3\), hence \(M\le a C_1\) whenever \(M>0\), by (10). If \(z_2=z_3=0\), the nonzero-vector condition gives \(z_1\ne0\), and \(az_1=0\) is impossible. Thus for every
\[
 M>aC_1
\]
at most \(|S|\) choices \(a<b<M\) fail the sufficient test, independent of \(M\) or \(a\). If \(a=1\), every such alphabet is primitive automatically, so there is a certified primitive alphabet once \(M-2>|S|\) and \(M>C_1\). Translating by one gives the claimed positive alphabet with two smallest entries \(1,2\).

For any other fixed \(a\), choose \(b\in(a,M)\) satisfying \(b\equiv1\bmod a\). There are \(\Theta_a(M)\) such choices and each gives \(\gcd(a,b,M)=1\). Since at most \(|S|\) fail, all sufficiently large \(M\) have a primitive good alphabet with that prescribed first gap. This also supplies an effective though extremely large diameter threshold by bounding \(|S|\) crudely as after (15). It gives no improvement on the previously exhibited minimal-diameter upper bound. This proves Theorem 3.

## 7. Historical scope and references

The original existence question was answered by recent work culminating in [1]; the bound of four on the number of letters is optimal and already proved there. The integer alphabet question on their p.10 is not answered in its entirety here: some numerical alphabets on the finite sufficient resonance arrangement may admit \(Z\), and others may admit a different avoiding word. We do not determine the global least diameter or improve its known explicit upper bound \(241774790\). What is established is the exact finite resonance property (12) for the known fixed word, a fully effective finite sufficient certificate, a density-one class of all integer alphabets **uniformly at every exact diameter**, and the fixed-first-gap consequence. These strengthen the known existence theorem by characterizing almost all numerical labels without redesigning the underlying word.

Earlier finite-length classification antecedents include Freedman–Brown's endpoint-sum obstruction and Zhang's classification below length 139. Those results classify finite maximal-length regimes, not infinite avoidance for a density-one family of integer labels. They are compatible with our theorem: endpoint-sum alphabets \(\{0,a,b,M\}\) with \(a+b=M\) form an \(O(M)\) exceptional-sized family at fixed diameter.

[1] C. Liu and C. Liu, *Four integers suffice for an infinite additive-square-free word*, Hexagon 2612.04047v1, December 2026, https://hexagonmath.org/pdf/2612.04047v1. Actual Lemma 4.1 (symbolic Abelian avoidance), Lemma 5.1 Eqs. (5.1)–(5.2) (two discrepancy rows and constants), and p.10 “Two open questions” are the exact antecedents and target. Their Theorem 1.1 and verification work are credited, not independently redone here.

[2] D. Gabrić and J. Shallit, *An additive-square-free word on five integers*, arXiv:2611.24441, https://arxiv.org/abs/2611.24441. The five-letter construction (v2 December 2, 2026, cited by [1], and subsequent v3) and earlier six-letter result are direct antecedents.

[3] E. Zhang, *The additive-square-free spectrum below 139*, arXiv:2610.02215, https://arxiv.org/abs/2610.02215. Finite-length classification, distinct from the present infinite-alphabet statement.

[4] T. C. Brown and A. R. Freedman, *Arithmetic progressions in lacunary sets*, Rocky Mountain J. Math. 17 (1987), 587–596. Original additive-square conjecture after Theorem 9, as cited in [1]. B. Green, *100 open problems*, Problem 15, https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf (January 2026 revision).

Priority scope: directly inspected the current Liu–Liu source and exact statements of both used lemmas and the two open questions; current source, author, integer alphabet/diameter and generic-density variants were searched. The earlier Zhang finite spectrum, Shallit/Gabrić–Shallit constructions, and five-integer diameter example (Hexagon 2612.06613v1) are distinct. Broad own-repository searches under source IDs, names, additive-square alphabets and diameter yielded no matching theorem; raw WRS (14,045 records) and AIRR (5,191 records) searches under source IDs and additive-square semantic variants returned no matching record. The claim is the finite-arrangement and density-one consequence above of the explicit antecedent lemmas as proved in [1], not a first solution of Brown–Freedman. The exact finite-arrangement, counting and fixed-gap proofs received completed independent internal mathematical review.
