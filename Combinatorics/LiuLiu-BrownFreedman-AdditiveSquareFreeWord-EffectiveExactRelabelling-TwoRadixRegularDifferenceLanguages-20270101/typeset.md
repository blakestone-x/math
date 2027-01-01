# Effective numerical relabelling classification of the Liu–Liu infinite word by two-radix finite automata

Blake Stone — January 1, 2027

## Abstract

Liu and Liu's recent four-letter additive-square-free word settles the minimum-cardinality version of the Brown–Freedman problem, and leaves open the characterization of four-integer alphabets. We give an effective exact relabelling classification for their *particular* symbolic word \(Z\), including arbitrary algebraic numerical labels and arbitrary assignments to its four symbols. The complete set of its possible equal-length adjacent-block count differences admits an effective description as a finite union of affine integer lines, with the allowable integer parameter on each line given by a regular language in ordinary radix 45 (with sign). This follows from the source's radix-68 auxiliary substitution, its prefix recursion with multiplier 45, the finite row/repair tables, and exact arithmetic carry automata. Thus additive-square avoidance of this fixed word under any given algebraic numerical labelling is decidable. In the increasing-label chamber the companion finite resonance theorem shows that only a label-independent finite set of difference vectors could cause a square. Applying the decision algorithm to this finite set effectively computes its exact realized sublist, the exact finite rational hyperplane arrangement of successful increasing labels, and a uniform finite prefix cutoff valid for all of them. We do not report having executed the enormous exhaustive computation, nor characterize alphabets admitting some *other* infinite word. The new result is an effective exact algorithm and two-radix description, using the source word and its proved structural identities as antecedents.

## 1. Statements and scope

Write \(Z\) for the fixed infinite symbolic word with four symbols \(0,1,2,3\) constructed in Liu and Liu [1, §2], Hexagon 2612.04047v1. For a word \(W\), let \(P_W(t)\in\mathbb Z_{\ge0}^4\) denote its prefix symbol-count column at length \(t\). For three indices \(t_0,t_1,t_2\), the notation \(\Delta F=F(t_0)-2F(t_1)+F(t_2)\) will always refer to the indicated three values of a function (with the relevant indices specified). Define the full set of four-coordinate differences
\[
 {\cal D}_Z=\{P_Z(t_0)-2P_Z(t_1)+P_Z(t_2):
       0\le t_0<t_1<t_2,\ t_0+t_2=2t_1,\ t_j\in\mathbb Z\}.
\tag{1}
\]
The expression is exactly the right block's count vector minus the adjacent left block's, with both lengths positive and equal. For numerical labels \(\lambda=(\lambda_0,\lambda_1,\lambda_2,\lambda_3)\), an additive square occurs if and only if \(\lambda\cdot d=0\) for some \(d\in{\cal D}_Z\).

**Theorem 1 (effective complete count-difference representation).** There is a finite, effectively obtainable collection of vectors \(d_r\in\mathbb Z^4\) and sets \(C_r\subseteq\mathbb Z\), one for each of finitely many explicitly parameterized data types \(r\), such that
\[
 {\cal D}_Z=\bigcup_r\{d_r+kV:k\in C_r\},\qquad
 V=231(23,11,-23,-11).
\tag{2}
\]
Both the nonnegative and negative-magnitude parts of every \(C_r\) have ordinary radix-45 representations forming effectively constructible regular languages. In particular emptiness and membership in every \(C_r\) are decidable. For every realized vector in (2), an actual triple of cuts realizing it can be recovered by a finite automaton witness search. Empty data types are harmless and may be retained.

As a consequence (2) gives the exact numerical-label failure criterion
\[
 Z_\lambda\text{ contains an additive square}
 \iff \exists r,\ k\in C_r:\ \lambda\cdot(d_r+kV)=0 ,
\tag{3}
\]
valid for every real labelling, with no ordering assumption. This criterion is effectively decidable for algebraic real labels supplied by an exact standard representation (in particular for rational or integer labels). If \(\lambda\cdot V\ne0\), it suffices to test the single candidate \(k=-\lambda\cdot d_r/(\lambda\cdot V)\) for each \(r\), requiring it to be an integer and a member of \(C_r\). If \(\lambda\cdot V=0\), test whether a type with \(\lambda\cdot d_r=0\) has \(C_r\ne\varnothing\). These procedures do not depend on the magnitude of the labels or require searching an unbounded sequence of cuts.

**Theorem 2 (effective finite resonance arrangement and uniform prefix cutoff).** For increasing real four-element weights \((0,a,b,M)\), \(0<a<b<M\), let \(S\subset\mathbb Z^3\setminus\{0\}\) be the explicit finite candidate set from the companion [2, Eq. (11)]. Then the exact subset
\[
 S_Z=S\cap\{(d_1,d_2,d_3):d\in{\cal D}_Z\}
\tag{4}
\]
is effectively computable by a finite procedure from the printed source tables, and so is an integer \(L_Z\) with the following property: for **every** increasing four-element numerical labelling, \(Z\) has an additive square if and only if its first \(L_Z\) symbols contain one. The exact successful chamber is the complement of the computable finite union of hyperplanes \((a,b,M)\cdot z=0\) for \(z\in S_Z\).

Theorem 2 strengthens the existence-only assertion about \(S_Z,L_Z\) in [2]; it does not report the numerical values of the computed list or cutoff. The automata can be enormous, and no practical complexity bound or actual full execution is claimed. Theorems 1–2 apply to the fixed symbolic word from [1]. They do not decide existence of some different infinite additive-square-free word on an arbitrary alphabet. The original Brown–Freedman existence and minimum-cardinality questions were answered in [1] and its antecedents, and are not claimed anew.

## 2. Elementary effective regular-relation conventions

We describe the finite-automaton constructions explicitly, to avoid relying on an unjustified claim that all prefix-count questions for automatic words are decidable. They are not needed in that generality here.

A tuple of nonnegative integers is represented by their synchronized digit columns in a fixed base \(b\ge2\), padded with leading zeros to a common length. We allow any positive common length sufficient for all entries. A deterministic finite automaton with output (DFAO) reading most significant digits gives a finite-valued function of such an index; if leading zeros are permitted we require the output to be unchanged by such padding. Standard finite automata may be nondeterministic: their languages are effectively closed under finite union, intersection, reversal of digit order and projection of some finite symbols, by ordinary disjoint unions, product automata, edge reversal and relabelling of transitions. We will use only finite systems of these operations.

For clarity, every fixed integral affine equation
\[
 c_0+\sum_{\ell=1}^s c_\ell n_\ell=0
\tag{5}
\]
among synchronized nonnegative-integer variables is recognized by an effective finite automaton. Read their digits from least significant to most significant. Maintain a carry \(C\), starting at \(c_0\). On a column of digits \(e_\ell\), require that \(C+\sum_\ell c_\ell e_\ell\) be divisible by \(b\), and replace the carry by
\[
 C'=\frac{C+\sum_\ell c_\ell e_\ell}{b}.
\]
At the end require carry zero. The exact invariant after \(j\) columns is \(C_j=(c_0+\sum_\ell c_\ell(n_\ell\bmod b^j))/b^j\), so the test is equivalent to (5), not merely to a congruence. All carries satisfy the uniform integer bound \(|C|\le \max(|c_0|,\sum_\ell |c_\ell|)\) by the update and \(0\le e_\ell<b\). This also handles negative coefficients. Reversing the automaton language gives the equivalent most-significant-digit regular relation. Inequalities such as \(x<y\) are handled by an extra nonnegative integer slack variable \(s\) and the equation \(y-x-1=s\); constants and fixed remainders are special cases of (5).

Euclidean division by fixed \(L\) is expressed by \(t=Lq+r,\ 0\le r<L\). Its remainder can simply be one of \(L\) finite choices, or a nonnegative variable with the indicated bound. Fixed shifts, including \(p-1,p+1\) when the shifted index is nonnegative, are also instances of (5). To evaluate a DFAO at different indices in a tuple, read the corresponding digit columns in parallel with the arithmetic automata. Conditions on its final output are regular predicates (accepting-state sets). One can combine any finite number of such conditions including auxiliary variables into one synchronized finite automaton. For existential questions we never have to treat an unbounded witness as a fixed-size field: all variables are padded to a common length, and emptiness over all finite lengths is the exact existence question. A nonempty regular language has a finite accepting word found by finite graph search, which decodes to an actual tuple. If one projects to a visible subset of integer variables, their possible padded representations can be normalized by removal of leading zeros using regular-language closure; the existence of extra leading padding introduces no mathematical restriction.

These elementary facts justify all linear-arithmetic and finite-valued-output operations below. The one non-finite-valued prefix function will be treated separately by its actual recurrence, not posited as automatic.

## 3. The source row sequence is finite-state in radix 68

We use the exact word of [1] and its printed data. The source notation \(A\) for the 15 auxiliary symbol values is retained in this section, but is unrelated to the repair matrices in §4.

### 3.1. Auxiliary symbol and prefix recurrence

In [1, §2.1, p.3], the auxiliary word \(a=(a_n)_{n\ge0}\) is the fixed point of the length-68 substitution \(\sigma\) beginning with 30 on the finite set
\[
 A=\{0,1,2,5,8,11,14,15,16,17,20,23,26,29,30\}.
\]
The arrays in Appendix D define
\[
 H_x(r)=G_r+15\min(T_r,3x),\quad
 \sigma(x)_r=H_x(r+1)-H_x(r),\quad 0\le r<68.
\]
In particular \(\sigma(30)_0=30\). The actual auxiliary digit rule and prefix identity (source Eq. (2.2)) are
\[
 a_{68n+r}=\sigma(a_n)_r,\qquad
 P(68n+r)=150n+45P(n)+H_{a_n}(r),
 \quad P(n)=\sum_{j=0}^{n-1} a_j ,
\tag{6}
\]
with \(a_0=30,\ P(0)=0\). The identity follows from \(H_x(68)=150+45x\), the sum of the 68 output symbols under the substitution. All \(a_n\) lie in the nonnegative set \(A\), and \(H_x(0)=0\). Thus \(H_x(r)\) is a nonnegative prefix sum at most \(150+45x\le1500\) for \(0\le r\le68\). These bounds will fix the later finite radix-45 digit alphabet.

The recursion on \(a_n\) means simply that reading the base-68 digits of \(n\) from most significant to least significant, starting in state 30, updates the state by \(x\mapsto\sigma(x)_r\). Leading zeros preserve the start state. This is the explicit DFAO for \(a_n\).

### 3.2. All row bits have a common finite-state description

The source [1, §§2.2–2.3] has a fixed row template of length
\[
 N_0=153252
\]
with 394 fixed disjoint slots. Each slot has one of two printed fillings (a low/high bit). All row choices are encoded by 394 bits split into finitely many stages \(t=0,\ldots,30\). The two endpoint stages are fixed functions of \(a_n\): stage zero is four copies of \([a_n>0]\), stage 30 three copies of \([a_n=30]\). For each interior stage there is a first string \(D_t\) of length \(k_t\) and an auxiliary second string \(E_t\) of length 18, with finite tables in Appendix D.

At row \(n=68m+r\), the direct entry for each interior stage \(t\) is indexed by the finite data
\[
 (t,\beta_t(a_n),r,m\bmod 2),
\]
where \(\beta_t(x)=0,1,3\) depending on \(x<t,x=t,x>t\). The only recursive case in source Eq. (2.3) is stage 15 with \(r=2j,\ 1\le j\le29\). In that case consult the second string \(E_j\) of stage \(j\) at row \(m\), using it for **both** strings of stage 15 at row \(n\), as specified in [1]. If \(j=15\) the recursive rule simply repeats at the earlier row \(m\); when \(j\ne15\) its stage pair is direct. Direct entries at stage 15 have \(E_{15}=D_{15}\). This explicit recursion is exactly what our finite state stores; no assumption that all row choices are independent is made.

Define the row state at \(n\) to consist of \(a_n\), the parity of \(n\), and all finite stage pairs (including their first strings, which determine the 394 bits). At row zero the recurrence uses \(m=0,r=0\), so all stages are direct, \(a_0=30\), and the parity is zero; this computes a definite initial state without any recursive query. From the row state at \(m\), appending digit \(r\) gives the row state at \(n=68m+r\) as follows.

* update \(a_n\) by (6) and set the new parity, using the stored old parity for the table;
* compute all direct pairs at row \(n\) from their finite table entries;
* if the specified recursive case occurs, replace the pair at stage 15 by the old state's stored second string at stage \(j\).

These operations use only the finite old state and digit \(r\). Thus they define a deterministic finite automaton with output the full row state. Appending a zero to the initial row-zero state gives the identical row-zero state by the same direct rule and \(\sigma(30)_0=30\), so leading zero padding is legitimate. This proves the exact finite-state assertion even for a long string of trailing recursive digits; they never cause an unbounded stack in the automaton, because all required earlier pairs have been stored in the single old state. Its alphabet and state set are finite, though very large, and it can be built from the printed source tables alone.

### 3.3. Raw letters and within-row prefix data

Concatenating these completed rows gives the raw word \(X\). For a raw position \(p\ge0\), divide
\[
 p=N_0 n+o,\qquad 0\le o<N_0 .
\tag{7}
\]
From the row state of \(n\) and the finite offset \(o\), the entire row is prescribed by the source template/slot substitutions, so each of the following is a finite-valued function:
\[
 X(p),\quad B_{\rm loc}(n,o),\quad C_{\rm loc}(n,o),\quad D_{\rm loc}(n,o),
\tag{8}
\]
where the last three count symbols \(1,3,2\), respectively, within the row prefix of length \(o\). Division (7) is the regular relation of §2, and the row state is a DFAO in radix 68 by §3.2. All functions in (8) therefore have effective synchronized regular relations for their values. There is no need to actually create an infinite row sequence or unbounded prefix table.

For the **full raw prefix**, the source [1, §3.1, p.4] gives the all-low (symbols \(1,3,2\)) totals \((30051,41013,38699)\). Its Lemma 3.2 states that the number of completed high slots in row \(n\) is \(97+7a_n\), each adding 11 to the count of 2 and subtracting 11 from the count of 0 while leaving symbols 1 and 3 unchanged. The exact completed-row total of 2 is consequently \(39766+77a_n\) because \(38699+11\cdot97=39766\). Summing all preceding completed rows and then the current raw row prefix gives
\[
 \begin{split}
 B(p)&=30051 n+B_{\rm loc}(n,o),\\
 C(p)&=41013 n+C_{\rm loc}(n,o),\\
 D(p)&=39766 n+77P(n)+D_{\rm loc}(n,o).
 \end{split}
\tag{9}
\]
The complete four-coordinate column \(P_X(p)\) has these as its symbol-1, symbol-3 and symbol-2 counts, and its symbol-0 count is \(p-B(p)-C(p)-D(p)\). The only non-finite-valued term beyond the linear position and row-index terms is \(P(n)\) in (6). We will handle *differences* of that function by an explicit regular transduction. We have not asserted that \(P(n)\) itself has finite range or is an ordinary radix-68 automatic function.

## 4. The two repairs: all boundary and error data are finite-state

The source [1, §§2.4–2.5, 4.1] applies a repair of base length \(L_J=27\) to \(X\), obtaining \(Y\), and then a repair of base length \(L_K=114\) to \(Y\), obtaining \(Z\). The repair takes a maximal constant run (singleton or double) of a symbol \(x\) and replaces it with a fixed tile \(T_R(x,d)\), where \(R=J,K\) and \(d=0\) for a singleton, otherwise the next letter minus \(x\) modulo four for a double. Its output length is the run width times \(L_R\). The source's Proposition 3.1 and the proof of Lemma 4.1 ensure the input runs are of length at most two at both stages, with the prescribed allowed \(d\) values (for the K layer a double has \(d=3\)). All tiles are from the printed finite tables. We use the actual source's drop of the first exactly \(2L_R\) output symbols after each repair, not a block-boundary approximation.

For a single layer with input \(U\), output \(W\) after the drop, and length \(L=L_R\), put
\[
 t+2L=Lp+r,\qquad 0\le r<L.
\tag{10}
\]
Thus \(p=2+\lfloor t/L\rfloor\ge2\). The source's rule locates the input run containing \(p\): if \(U(p)=U(p-1)\), its origin is \(q=p-1\) and \(p\) is the second of a double; otherwise \(q=p\) is the beginning of a singleton or double. It is a double precisely when its next letter is also \(x=U(q)\); if double, the letter after its two positions determines the nonzero \(d\). Thus the **four** input letters at \(p-1,p,p+1,p+2\) suffice for all cases. They are at nonnegative indices even for \(t=0\). The source's half-open boundary convention assigns a whole-tile start to the tile on its right. This is obtained exactly by the quotient and remainder in (10), including \(r=0\); if the nominal letter \(p\) is the second member of a double, \(r=0\) is its second nominal half, not the start of the next run.

The offset inside that actual tile is
\[
 j=t+2L-Lq=r+L(p-q).
\tag{11}
\]
It lies in the interval from zero to one less than the full tile length, as required to read its current symbol and its prefix of length \(j\). Denote the tile prefix count by \(Q(j)\). If \(A_R\) is the repair's integer symbol-incidence matrix, the exact prefix error in [1, Eq. (4.1)] is
\[
 E_R(t)=Q(j)-\lfloor j/L\rfloor A_R e_x,\qquad
 P_W(t)=A_R P_U(p)+E_R(t)-C_R,
\tag{12}
\]
where \(e_x\) is the symbol-coordinate unit column and \(C_R\) is a fixed constant column due to the initial drop. Indeed each complete maximal run tile has exactly its width times the column \(A_R e_x\), as verified in the source, so subtracting the count contribution of the nominal earlier letter in the same double is exactly correct even when the two halves of that tile separately have unequal counts. The correction \(E_R(t)\) can have negative entries, but is in a fixed finite set. The output letter at \(t\) is the tile's symbol at offset \(j\). Both the letter and \(E_R(t)\) are consequently finite functions of the four input letters, \(r\), and the finite tile tables.

Starting with the regular raw letter relation (8), we can construct the corresponding regular relation for the output letter and \(E_J(t)\) of the J layer: impose (10) by linear arithmetic and test all four indicated input letters at their shifted indices; use the deterministic tile lookup and finite union over all possibilities. Then apply exactly the same construction to the K layer using the now obtained Y-letter relation. This gives the regular K-letter and \(E_K(t)\) relations. One may either work with projected regular predicates or simply keep every auxiliary index in a larger synchronized tuple. In the latter description their shifted indices, division equations, and finite data are all covered by §2; no unbounded recursive dependence remains after unrolling the two fixed layers.

For any cut \(t\ge0\) in the final word \(Z\), write
\[
 u(t)=2+\lfloor t/114\rfloor,\qquad
 p(t)=2+\lfloor u(t)/27\rfloor.
\tag{14}
\]
These are its nominal Y and raw X cuts respectively. Composing (12) gives the exact formula
\[
 P_Z(t)=A_KA_J P_X(p(t))
        +A_K E_J(u(t))+E_K(t)+C_*
\tag{15}
\]
for a fixed column \(C_*\). This is the composition of the source Eq. (4.1) in its actual nominal variables; shifting by a complete tile or confusing a double's half would change the error and is not done here.

For an equidistant final triple \(t_0,t_1,t_2\), let \(u_j=u(t_j),p_j=p(t_j)\) and write \(p_j=N_0 n_j+o_j\) as in (7). Taking differences in (10), if \(|\Delta t|\le1\) then
\[
 L|\Delta p|\le |\Delta t|+2(L-1)<2L
\]
so the nominal input cut difference is an integer in \(\{-1,0,1\}\) (exactly the source Eq. (4.2)). Apply this at both repairs, and likewise for division by \(N_0\). Thus the three integer carries
\[
 \Delta u,\quad \Delta p,\quad \Delta n
\tag{16}
\]
each lie in \(\{-1,0,1\}\), where \(n=n_j\) are the raw row indices. The raw cuts and row indices need not be equidistant; the nonzero carries are retained explicitly. The source points out their necessity even for zero difference in (4.2), so we do not infer or impose \(\Delta p=\Delta n=0\).

## 5. Finite data types and exact separation of one scalar

We now make the finite family in (2) precise. For every final equal-spacing triple choose its finite data type \(r\) to record:
* the carries \(\Delta p,\Delta n\) in (16);
* for each of its three raw cuts the local prefix counts from (8);
* for each of the three cuts the corresponding \(E_J(u_j)\) and \(E_K(t_j)\).

All these values range over finite effectively known sets. Their Cartesian product can be taken as the finite list of types; some combinations will not actually occur and give empty accepting languages. The exact condition that a triple has a specified type is an effectively constructible regular relation on synchronized radix-68 integer tuples consisting of its final cuts, nominal intermediate and raw cuts, row indices, all offsets and any needed auxiliary letter indices. Indeed impose \(0\le t_0<t_1<t_2,\ t_0+t_2=2t_1\) by §2, impose the actual division and offset equations in (7),(10),(14), impose the carries (16) by linear equations, and use the exact finite-state predicates (8),(12) for the finite type data in the respective positions. All these conditions are *equalities or exact predicates*, not supersets constructed by discarding correlations between offsets or bits. Because the same row state supplies all local values at its corresponding row index, the use of independent automaton copies for different variables does not create false independent bit assignments: if the row indices coincide their deterministic DFAO outputs must coincide. Repeated raw positions or nominal cuts are likewise allowed and treated exactly. Every true triple yields an accepted integer tuple in its type, and conversely forgetting the auxiliary variables of any accepted tuple gives actual final cuts with exactly that type. This follows from the determinism of the division, row-state, local-tile and error formulas just verified.

For a fixed type, write \(\rho=\Delta n\) and \(\delta=\Delta p\). From (9) the raw four-coordinate count difference has the exact form
\[
 \Delta P_X=b_r+77k(e_2-e_0),
 \qquad
 k=P(n_0)-2P(n_1)+P(n_2),
\tag{17}
\]
where \(b_r\in\mathbb Z^4\) is fixed by the type. In symbol order \(0,1,2,3\) its coordinates are
\[
 \begin{split}
 (b_r)_1&=30051\rho+\Delta B_{\rm loc},\\
 (b_r)_3&=41013\rho+\Delta C_{\rm loc},\\
 (b_r)_2&=39766\rho+\Delta D_{\rm loc},\\
 (b_r)_0&=\delta-(b_r)_1-(b_r)_2-(b_r)_3 .
 \end{split}
\]
The symbol-zero correction in \(e_2-e_0\) is necessary because the raw total count difference is \(\delta\); it is included in (17). Taking differences in (15) cancels the constant column, giving
\[
 \Delta P_Z=d_r+kV,\quad
 d_r=A_K A_J b_r+A_K\Delta E_J+\Delta E_K,\qquad
 V=77A_KA_J(e_2-e_0).
\tag{18}
\]
As in source §4, the first columns of \(A_J,A_K\) are respectively \((7,11,4,5)^{\mathsf T}\) and \((22,34,31,27)^{\mathsf T}\), with subsequent columns shifted cyclically down one coordinate. Thus
\[
 A_J(e_2-e_0)=(-3,-6,3,6)^{\mathsf T},\qquad
 A_KA_J(e_2-e_0)=(69,33,-69,-33)^{\mathsf T},
\]
so \(V=(5313,2541,-5313,-2541)^{\mathsf T}=231(23,11,-23,-11)^{\mathsf T}\). It is nonzero. Notice that its projection to the last three coordinates is \(-231(-11,23,11)\), precisely the common-kernel direction of the two discrepancy rows in the companion [2]. The latter uniform angular separation for increasing labels is therefore also visible in this full count recursion.

Let \(C_r\) be all scalar values \(k\) in (17) attainable by accepted tuples of type \(r\). From the exact correspondence of tuples with true cut triples, (18) proves (2) with this definition of \(C_r\). The point of the next section is to give a finite-state description of these sets; defining them as the range of an unbounded prefix-count function alone would not be effective.

## 6. From radix-68 index digits to a finite radix-45 digit language

Consider the synchronized radix-68 digits of the three raw row indices \(n_0,n_1,n_2\) within any accepted tuple of a fixed type. Read them from most significant digit to least significant with common leading padding. After \(j\) digits let \(m_0,m_1,m_2\) be the three integer prefixes, and denote
\[
 r_j=m_0-2m_1+m_2,\qquad
 k_j=P(m_0)-2P(m_1)+P(m_2)
\]
where the prefixes at that digit step are understood. At the beginning all are zero, and the three auxiliary symbols are all \(a_0=30\). Appending the next digit column \((e_0,e_1,e_2)\), \(0\le e_i<68\), gives exactly by (6)
\[
 \begin{split}
 r_{j+1}&=68r_j+e_0-2e_1+e_2,\\
 k_{j+1}&=45 k_j+D_j,\\
 D_j&=150 r_j+H_{a_{m_0}}(e_0)
                   -2H_{a_{m_1}}(e_1)+H_{a_{m_2}}(e_2).
 \end{split}
\tag{19}
\]
The auxiliary symbols update by their DFAO rule \(x\mapsto\sigma(x)_{e_i}\). This is the actual row prefix identity applied to three indices, not an approximation to their recursion.

For a valid total triple (16) gives \(|r_{\rm final}|\le1\). At every prior digit step necessarily \(|r_j|\le1\) as well, by reverse induction: the absolute digit combination in the first line of (19) is at most 134; if \(|r_{j+1}|\le1\), then \(|r_j|\le135/68<2\) and \(r_j\) is integral. Therefore we can maintain \(r_j\) as just a **three-state** variable throughout the scan, rejecting a transition outside \(\{-1,0,1\}\) without rejecting any true triple. The three auxiliary symbols have finite alphabets. Since \(0\le H_x(e)\le1500\), the last two lines give the uniform integral signed-digit bound
\[
 |D_j|\le150+3000=3150 .
\tag{20}
\]

Take the regular tuple-relation automaton for type \(r\) from §5, reading synchronized radix-68 digit columns most significant first (using reversal for its arithmetic constraints as described in §2). Enlarge its finite states by the three auxiliary symbols and \(r_j\), updating them by (19). At every transition read the three relevant row-index digits from the current input column and attach the output integer label \(D_j\) in the finite alphabet \(\{-3150,\ldots,3150\}\). The input acceptance condition is exactly the tuple type; since all true tuples have bounded intermediate \(r_j\), the new state restriction does not change that language. Initial states have \(r_0=0\) and all auxiliary symbols 30. There is no need to store the possibly unbounded \(k_j\).

Relabel each transition of this product finite automaton by its output \(D_j\), forgetting the original input column but keeping its possible edge and target state. The result is an effectively specified nondeterministic finite automaton over the finite signed-digit alphabet. Its language \({\cal L}_r\) consists of exactly the digit strings \(D_0,\ldots,D_{L-1}\) produced by accepted tuples. Indeed every accepted tuple gives a path with those labels, and conversely any accepting path of the relabelled automaton can be lifted transition by transition to an original accepting path (choose an original input column for each of its edges). All retained finite state and type constraints are still enforced along that same path; choosing a label has not independently forgotten correlations between separate cuts.

Since \(k_0=0\), the second line of (19) gives at the end exactly
\[
 k=\sum_{j=0}^{L-1}D_j\,45^{L-1-j}.
\tag{21}
\]
The possible values of (21) over \({\cal L}_r\) are therefore precisely \(C_r\). This is the promised two-radix description: the indices are inspected in base 68, while the prefix-difference function generates a regular signed-digit language evaluated in base 45. It is not an assertion that every radix-68 regular sequence has a decidable zero or level problem; the single multiplier 45 and the bounded row-index difference in (19) are decisive.

For completeness, this description converts effectively to ordinary nonnegative radix-45 numerals (and ordinary numerals for absolute values of negative integers). Fix a sign \(\varepsilon\in\{+1,-1\}\). Prefix any valid word of \({\cal L}_r\) by arbitrarily many zero **output** digits (this is regular and does not change its signed-digit value), to allow simultaneous padding with an ordinary digit word \(b_0,\ldots,b_{L-1}\) in \(\{0,\ldots,44\}\). Require
\[
 \sum_j D_j45^{L-1-j}=\varepsilon\sum_j b_j45^{L-1-j}.
\tag{22}
\]
This equality of signed-digit and ordinary-digit values is a regular synchronized relation. Read the pair of strings from least significant to most significant with carry initially zero, update
\[
 C'=(C+D_j-\varepsilon b_j)/45
\]
when divisible and require final carry zero. Exactly the invariant of §2 gives equivalence to (22), and all carries satisfy the fixed integer bound \(|C|\le\lceil(3150+44)/44\rceil\), by the update. Reverse this automaton to read most significant digits, intersect with the padded regular language of \(D\)-digits, and project to the ordinary digits. This yields an effectively constructible regular language of padded ordinary radix-45 numerals for all nonnegative magnitudes with sign \(\varepsilon\) that occur in \(C_r\). Every actual integer value (21) has an ordinary numeral of its absolute value; the allowed leading zero padding ensures both strings can be taken of the same length, so the conversion loses none. Conversely equality with an accepted signed-digit word gives an actual value from \(C_r\). Strip leading zeros and retain the canonical numeral zero by the ordinary regular operations (or retain padded representations and test by a finite automaton allowing zero padding). For negatives one may omit zero from the negative-magnitude language if a disjoint sign convention is desired.

All transitions are effective from a **finite** tuple-relation automaton and the actual finite table data. Thus emptiness of \(C_r\) and membership of a specified integer in \(C_r\) are decidable. A witness tuple can also be obtained effectively by retaining the paths before the two projections and reversals, or by intersecting the original tuple automaton with a bounded target-difference test as follows. Given target integer \(k=T\), add \(k_j\) itself to the states of (19), but restricted to
\[
 |k_j|\le\max(|T|,72).
\tag{23}
\]
Any true scan with final \(k=T\) stays in this range by reverse induction: if \(|k_{j+1}|\le B\) and \(B\ge72\), then
\[
 |k_j|\le(B+3150)/45\le B
\]
because \(44B\ge3150\). Hence this finite restriction loses no witness. Requiring final \(T\) gives an exact regular witness language on the original synchronized tuple. If nonempty, finite graph search gives an accepting input word, and the original cuts \(t_0,t_1,t_2\) are among its decoded variables. Neither this target test nor the full signed-digit automaton relies on boundedness of the actual untrimmed prefix \(P(n)\).

This proves the effective radix-language assertion and witness claim of Theorem 1.

## 7. Exact decisions for arbitrary algebraic labels

For arbitrary labels \(\lambda\), (18) gives the exact failure criterion (3). If the labels are real algebraic, one can perform exact arithmetic and zero/equality tests in the finite field generated by them: standard minimal-polynomial-plus-isolating-data representations permit such operations effectively. In particular for any quotient of algebraic numbers it is decidable whether it belongs to \(\mathbb Q\) and, if rational, whether its denominator in reduced form is one. No numerical tolerance or unproved transcendence test is involved.

For each finite type \(r\), first compute the fixed value \(\lambda\cdot V\). If it is nonzero, the linear equation in (3) permits exactly one real scalar \(k\); compute it and reject that type if it is not an integer, otherwise test membership in the effective language \(C_r\). If \(\lambda\cdot V=0\), the equation is independent of \(k\), so the type produces a square precisely if \(\lambda\cdot d_r=0\) and the regular language has some value (equivalently is nonempty). In either case the automata decide the condition exactly, and if it holds recover actual cuts by the witness procedure in §6. For the zero-coefficient case any nonempty valid tuple language of that type gives a witness. This proves the decision statement for *all* algebraic assignments to the four symbols, not only the increasing order and not only \(\lambda\cdot V\ne0\). If one is given an unordered algebraic alphabet and wants to test whether this fixed symbolic word succeeds under at least one assignment, run the procedure on its at most 24 assignments. We do not assert an analogous decision for the existence of arbitrary infinite words.

For general real weights, (2)–(3) still hold as exact mathematical descriptions; without an effective representation of the weights no algorithmic assertion about their equality tests is made. The set of forbidden labelled weights is the specified union of hyperplanes \(\lambda\cdot(d_r+kV)=0\) with \(k\) in effective integer languages \(C_r\). This includes the possible degenerate hyperplanes when a type contains a zero difference; here the source's Abelian-square-free property implies that no actual \(d=0\) occurs, consistently with (1). Degenerate \(\lambda\cdot V=0\) is handled by the exact criterion rather than discarded.

## 8. Effective exact finite arrangement for increasing labels

In [2, Eqs. (6)–(11)] we proved a uniform collision bound for all increasing normalized labels \(0<a<b<M\), using exactly [1, Lemmas 4.1 and 5.1]. Its effective finite set \(S\subset\mathbb Z^3\setminus\{0\}\) includes every possible three-coordinate difference vector that could be orthogonal to any such increasing weight vector. For recall, the two bounds in the latter source lemma are \(Fz,Gz\) with rows \(F=(59,-88,243),G=(331,88,147)\), constants 6757920, 5338320, and their cross product is proportional to \(v=(-11,23,11)\). On increasing weights \(w=(a,b,M)\) one has \(w\cdot v\ge11M\), so every possible collision vector satisfying the strip bounds and \(w\cdot z=0\) has uniform coordinates
\[
 |z_1|\le92522,\quad |z_2|\le226192,\quad |z_3|\le61506,
\]
as proved there by the exact integer linear relations \(z_1+z_3\) and \(11z_2-23z_3\). The set \(S\) consists of the nonzero integer points satisfying these rectangular bounds and the two source discrepancy bounds. Its enumeration is finite independently of every possible numerical alphabet. The previous companion identified the *exact* successful chamber for this word as the complement of hyperplanes associated to the actually realized sublist \(S_Z\), but did not establish effective membership or a computable cutoff.

We can now compute that list. Enumerate \(z\in S\), and restore its symbol-zero coordinate to get \(d=(-z_1-z_2-z_3,z_1,z_2,z_3)\). For each of the finitely many data types \(r\), determine whether \(d=d_r+kV\) for an integer \(k\) (at most one, since \(V\ne0\)); check all four coordinates, and if it is an integer test membership in \(C_r\) by §6. The vector belongs to \({\cal D}_Z\) if and only if some type succeeds, by the exact representation (2). Therefore the list (4) is computed by finitely many of these decisions, including the negative decisions. For every positive decision, recover a realizing final-cut triple using (23). Take \(L_Z\) to be the maximum final index \(t_2\) over these finitely many witnesses, with zero if the list is empty. All these procedures terminate by finite automaton emptiness or witness search. Their resulting list and integer are determined effectively by the source tables and finite bound (11) of [2]; this provides a computable cutoff, not just an existence argument. Alternatively an upper bound on the shortest accepting word length is the number of states in the relevant effective finite automaton, giving crude computable upper bounds before carrying out its search.

If an increasing relabelled word ever has a square, its difference belongs to \(S_Z\) by [2]; the recovered witness for that same vector gives an equal-sum square in the first \(L_Z\) symbols under this labelling, since equality depends only on its numerical inner product with the vector. Conversely a square in that prefix is a square in the infinite word. The exact finite hyperplane arrangement now also has an effective membership list, not merely a finite sufficient superset. This proves Theorem 2. It does not say every exceptional label alphabet fails for *all* symbolic words.

The execution of these finite-state constructions on the very large printed source data and the resulting full integer list \(S_Z\) is left open here as a computational task. We do not present any numerical minimal diameter, actual maximal cutoff, or completed enumeration as having been obtained. The algorithmic theorem is exact regardless of whether this naive construction is computationally practical.

## 9. Finite arithmetic diagnostic

The companion Python diagnostic `LiuLiuTwoRadixCarryDiagnostic.py` transcribes the source auxiliary arrays G,T, checks all 15 substitution images and 69 prefixes, checks 75,646 sampled three-cut recurrence and signed-digit conversions against exact finite auxiliary prefix counts, and computes the two circulant matrix columns' product [69,33,-69,-33]. Its exact replay exits successfully. This is a finite diagnostic of the recurrence and carry arithmetic, not execution of the full row/repair DFA or an enumeration of the realized difference list.

## 10. References and scope

[1] C. Liu and C. Liu, *Four integers suffice for an infinite additive-square-free word*, Hexagon 2612.04047v1 (December 2026), https://hexagonmath.org/pdf/2612.04047v1. The exact substitution and row rule (§2.1–2.3, Eq. (2.2)–(2.3)), finite corrected-run construction and index rule (§2.4–2.5), row count identity (Lemma 3.2 and §3.1), repair incidence matrices and exact prefix/carry identities (§4.1, Eq. (4.1)–(4.2)), run restrictions (Proposition 3.1 and Lemma 4.1) and the explicit two open alphabet questions (p.10) are directly used and credited. The input word, its four-letter cardinality result, its specific numerical labelling proof and source finite computation are not re-proved here.

[2] B. Stone, *A finite resonance theorem for four-integer additive-square-free alphabets: density one at every diameter*, January 1, 2027, companion manuscript, https://github.com/blakestone-x/math/blob/8b882c8d43e8aa10a5cc853a97f63de14ef27e78/Combinatorics/LiuLiu-BrownFreedman-AdditiveSquareFreeWords-FiniteResonanceEveryLargePrimitiveDiameter-20270101/paper.md. Section 3 gives the explicit uniform bound and finite set \(S\) for the increasing-labelling chamber; Section 4 proves finite arrangement existence without knowing its realized sublist. The present paper is an effective strengthening using the source's prefix recursion beyond its individual strip bounds.

Ordinary finite automata closure, bounded-carry addition and radix representation conversion are classical and their exact required constructions are supplied in §2 and §6. We do not claim a general decidability theorem for arbitrary morphic-word prefix sum equalities. Here the finite row data, precise source repair lengths and one multiplier 45 in (6), together with bounded index carries from equidistant final cuts, are essential.

Current/source scope: the actual source uses a finite inverse catalogue and a forward exclusion table for its eight specific candidate vectors, projecting one raw count to its residue modulo 11 in §7 and explicitly retaining necessary rather than sufficient configurations. That antecedent is distinct from the present *exact* regular language of all count differences. Its full prefix identity is credited, and here no residue projection, dropping of three-cut correlations or assumption of equidistant repaired parent cuts is made. The preceding companion records the direct own/current/WRS/AIRR review of the original alphabet question. Current searches for the exact radix-68/radix-45 count-difference language and effective numerical relabelling test are a scoped review, not a claim of absolute historical priority. The exact two-radix construction, including the printed source row recursion and both repair boundary rules, received completed independent internal mathematical review.
