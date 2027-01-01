# The sharp gap above one for relative linear-extension ratios and the corrected uniform Chan–Pak bound

Blake Stone — 1 January 2027

## Abstract

Chan and Pak asked whether their upper bound \(\nu(c,d)\leq d/c+O(\log d\log\log d)\), proved for \(d\geq3c\), could be extended to every \(d\geq c\). Here \(\nu(c,d)\) is the minimum size of a poset with a distinguished element whose relative linear-extension ratio is \(d/c\). Ghodsi's recent overlap construction proves the fixed-gap version and identifies a barrier of that construction as \(d/c\downarrow1\). We show that the unrestricted proposed bound is false for a structural reason: for an \(n\)-element poset with marked element incomparable to exactly \(k\) others, its ratio is at least \(n/(n-k)\), with complete equality classification. More strongly, the number of admissible insertion positions minus one stochastically dominates the central count in a uniform weak composition of \(k\) into \(n-k\) parts. In particular \(\nu(c,c+1)=c+1\) exactly. A new boundary-marker inversion on Ghodsi's actual overlap construction gives the corrected uniform theorem, with absolute error constant, for every \(d>c\):
\[
 \max\left\{\frac dc,\frac d{d-c}\right\}
 \leq \nu(c,d)
 \leq \max\left\{\frac dc,\frac d{d-c}\right\}
       +O(\log(d+2)\log\log(d+3)).
\]
The upper bound is realized by posets of width at most two. Thus both singular size terms are necessary and sufficient up to the existing continued-fraction error scale. The proof of the new lower bound is elementary; the upper bound uses the established fixed-denominator continued-fraction tail estimate and width-two realizations, with the actual boundary structure of the recent overlap construction retained. We do not claim a resolution of the separate logarithmic-error conjecture in its original fixed-gap range.

## 1. Source question and statement of results

For a finite poset \(P\), let \(e(P)\) denote its number of linear extensions, with \(e(\varnothing)=1\). For a distinguished element \(x\in P\), put
\[
             \rho(P,x)=\frac{e(P)}{e(P-x)}.
\]
For positive integers \(c\leq d\), define \(\nu(c,d)\) as the minimum number of elements of such a poset having \(\rho(P,x)=d/c\), with no restriction that \(x\) be minimal. This is precisely the convention of Chan and Pak [CP24, §1.5, printed p.3, arXiv:2401.09723]. In particular it is a ratio problem, not a demand that \(e(P)=d\) and \(e(P-x)=c\) separately. Reducing a fraction does not change \(\nu\).

Theorem 1.8 of [CP24] proves the displayed upper bound \(d/c+O(\log d\log\log d)\) in the range \(d\geq3c\). The paragraph immediately after (1.6) explicitly asks whether the condition can be weakened to \(d\geq(1+\varepsilon)c\) or removed. It also separately conjectures the improved error term \(O(\log d)\) in (1.7). Earlier Chan–Pak [CP23, Proposition 8.8] records the basic bounds \(1\leq\rho\leq n\), and [CP24] cites this as the lower bound \(\nu(c,d)\geq d/c\). These are prior.

Ghodsi [G26, arXiv:2607.10084v1, July 2026] proves the fixed-gap relaxation in Theorem 1.2, including an absolute constant for \(d\geq2c\). Proposition 1.3 and §5 show that its particular continued-fraction overlap construction has a near-one barrier of order \(\lfloor c/(d-c)\rfloor\); §7 discusses the remaining question for small gaps. This is a lower bound on the size certified by that construction, not on arbitrary posets. Our first theorem gives the intrinsic obstruction, and our second shows it is the correct leading size term. We explicitly use and credit Ghodsi's existing overlap identity; its marked element need not be minimal (Remark 3.2), and that fact is important for the new inverse construction.

The detailed first theorem is as follows.

**Theorem 1 (sharp insertion gap law).** Let \(P\) have \(n\geq1\) elements, with distinguished element \(x\). Write
\[
 A=\{a:a<x\},\quad B=\{b:x<b\},\quad C=\{u:u\parallel x\},
 \quad k=|C|,\quad M=|A|+|B|=n-k-1.
\]
Take a uniformly random linear extension of \(P-x\). Let \(J\) count the members of \(C\) between the last member of \(A\) and the first member of \(B\), with the initial or final endpoint used when that set is empty. Let \(J_0\) be the count in one designated part of a uniform weak composition of \(k\) into \(M+1=n-k\) parts. Then, for \(0\leq j\leq k\),
\[
 \Pr(J\geq j)\ \geq\ \Pr(J_0\geq j)
      =\frac{\binom{k-j+M}{M}}{\binom{k+M}{M}}.       \tag{1}
\]
Consequently
\[
 \frac{n}{n-k}
      =1+\frac{k}{n-k}
      \ \leq\ \rho(P,x)\ \leq\ 1+k.                 \tag{2}
\]
Equality in the lower mean bound holds if and only if there is no comparable pair between \(C\) and \(A\cup B\). In that case the laws in (1) coincide. Equality in the upper bound holds if and only if \(a<u<b\) for all \(a\in A,u\in C,b\in B\), interpreted as the two separate cross-relation requirements \(A<C\) and \(C<B\), including empty-set cases. Both statements include \(k=0\) and \(M=0\).

**Theorem 2 (corrected uniform size theorem).** There is an absolute constant \(K\) such that, for all integers \(d>c\geq1\),
\[
 L(c,d):=\max\left\{\frac dc,\frac d{d-c}\right\}
 \leq \nu(c,d)
 \leq L(c,d)+K\log(d+2)\log\log(d+3).               \tag{3}
\]
The upper bound is achieved by a poset of width at most two. At \(d=c\), \(\nu(c,c)=1\).

For every positive integer \(u\geq1\) the ratio \(1+1/u\) has
\[
                  \nu(u,u+1)=u+1.                 \tag{4}
\]
Likewise \(\nu(1,v)=v\) for every positive integer \(v\). Thus (3) is sharp at both integer and reciprocal-integer ratios. The exact optimal posets at those ratios are described in §3. For \(d-c=o(c/(\log(d+2)\log\log(d+3)))\), equation (3) also gives the sharp leading asymptotic \(\nu(c,d)\sim c/(d-c)\). For \(d/c\) larger than the error scale it recovers the prior sharp leading asymptotic \(\nu(c,d)\sim d/c\).

## 2. The uniform insertion law

### 2.1. The insertion identity and three fixed internal orders

Every member of \(A\) is below every member of \(B\), by transitivity through \(x\). A linear extension \(L\) of \(P-x\) thus has all \(A\)-letters before all \(B\)-letters, although \(C\)-letters may occur on either side or between them. Inserting \(x\) after every \(A\)-letter and before every \(B\)-letter gives precisely \(1+J(L)\) admissible positions. Deletion of \(x\) is inverse to choosing this position and extending \(L\). Hence
\[
                       \rho(P,x)=1+\mathbb E J.     \tag{5}
\]
This insertion count itself is classical and is used in [CP23, CP24, G26].

Now fix the relative orders inside \(A,B,C\), each an arbitrary linear extension of the respective induced poset. Let
\[
 a_1,\ldots,a_s,\quad b_1,\ldots,b_t,\quad u_1,\ldots,u_k
\]
be those orders, so \(s+t=M\). The \(A,B\) backbone is necessarily the concatenation of its two fixed orders. It has \(M+1\) gaps numbered \(0,\ldots,M\); the central gap is \(s\). A placement of the already ordered \(C\)-letters is specified uniquely by weakly increasing gap indices \(g_1\leq\cdots\leq g_k\), or by their multiplicities \(N_0,\ldots,N_M\) with sum \(k\). No extra factorial weights occur: the three internal orders have been fixed.

There cannot be a relation \(u<a\) for \(u\in C,a\in A\), since it would imply \(u<x\). Similarly no \(b<u\) can occur for \(b\in B,u\in C\). Thus all cross-relations involving \(C\) are of the form \(a<u\) or \(u<b\). For each \(u_i\), the relations to the backbone impose precisely
\[
                    \ell_i\leq g_i\leq r_i,
 \qquad 0\leq \ell_i\leq s\leq r_i\leq M.           \tag{6}
\]
Indeed \(\ell_i\) is the largest index of a preceding \(A\)-letter, or zero if none; \(r_i\) is the index immediately before the first required succeeding \(B\)-letter, or \(M\) if none. Conditions internal to \(C\) are already respected by its fixed order. Therefore the accepted composition set consists exactly of those satisfying (6). In particular the all-central placement is always accepted, so every triple of internal extensions has a nonempty fiber. The conditional law in a fixed fiber is uniform on its accepted compositions, because the original \(L\) is uniform on the entire set of extensions.

Write the off-center vector as \(\mathbf m=(N_j:j\ne s)\), of length \(M\); its sum is \(m=k-N_s\). For every \(i\) with \(\ell_i>0\), condition \(g_i\geq\ell_i\) is the left prefix bound
\[
             \sum_{j<\ell_i} N_j\leq i-1.
\]
For every \(i\) with \(r_i<M\), condition \(g_i\leq r_i\) is the right suffix bound
\[
             \sum_{j>r_i} N_j\leq k-i .
\]
Both involve only off-center counts because \(\ell_i\leq s\leq r_i\). Hence the accepted off-center count vectors form a coordinatewise downward-closed family, intersected with the nonnegative integer vectors of sum at most \(k\). This is the decisive property.

### 2.2. A composition coupling

Assume first \(M\geq1\). For each \(m=0,\ldots,k\), let \(\mathbf U_m\) be uniform on the nonnegative integer \(M\)-vectors of sum \(m\). The following elementary coupling is useful: start at \(\mathbf U_0=0\), and from a vector \(\mathbf v\) of sum \(m\), add one to coordinate \(j\) with probability \((v_j+1)/(m+M)\). The new vector is uniform at total \(m+1\). To check this, for a given \(\mathbf w\) of total \(m+1\), sum the transition probabilities from \(\mathbf w-e_j\) over all positive coordinates \(w_j\). They give
\[
 \frac{1}{\binom{m+M-1}{M-1}}
       \frac{\sum_j w_j}{m+M}
   =\frac{1}{\binom{m+M}{M-1}}.
\]
Thus the process has the required uniform marginals and increases every coordinate monotonically. This is the elementary Pólya-urn coupling for uniform weak compositions.

Let \(p_m\) denote the probability that a uniform off-center composition of total \(m\) satisfies the fixed fiber's constraints. Because the constraints are downward-closed, the coupling implies \(p_0=1\) and \(p_m\) is nonincreasing. Before constraints, the uniform full weak composition has random off-center sum \(T\) with
\[
        \Pr(T=m)=
           \frac{\binom{m+M-1}{M-1}}{\binom{k+M}{M}},
              \qquad 0\leq m\leq k.               \tag{7}
\]
Its central count is \(k-T\). Conditioning on acceptance reweights the distribution of \(T\) by \(p_m\). For every nondecreasing real function \(\phi\) on the finite range, the covariance of \(\phi(T)\) and \(p_T\) is nonpositive: use an independent copy \(T'\) and expand
\[
 2\operatorname{Cov}(\phi(T),p_T)
     =\mathbb E[(\phi(T)-\phi(T'))(p_T-p_{T'})]\leq0.
\]
Thus \(\mathbb E[\phi(T)\mid\text{accepted}]\leq\mathbb E\phi(T)\). Taking threshold functions proves stochastic domination of the conditional central count over \(k-T\). The distribution of the latter is independent of all the fixed internal orders. Averaging the conditional stochastic inequality over the actual fiber probabilities therefore gives (1), irrespective of how those fibers are weighted.

The binomial ratio in (1) counts compositions after subtracting \(j\) from the central part. Its mean is \(k/(M+1)\) by symmetry of the uniform composition. Equation (5) proves the lower bound in (2). Since \(0\leq J\leq k\), the upper follows as well.

If \(M=0\), all \(C\)-letters necessarily occupy the sole central gap, so \(J=J_0=k\); if \(k=0\), both counts are zero. These cases also satisfy (1) and (2).

### 2.3. Equality

Suppose \(M,k>0\). If there is no relation between \(C\) and the backbone, no constraints are imposed and the central count is exactly uniform-composition distributed, in every fiber. Conversely suppose, for example, some \(a<u\) holds. In every fixed internal-order fiber, the placement of all \(C\)-letters in gap zero is forbidden by that relation, while the all-central placement is accepted. If some \(u<b\) holds, the placement of all \(C\)-letters in the final gap is forbidden instead. Therefore in either case \(p_k<1=p_0\). The distribution (7) gives positive probability to both \(0\) and \(k\); the covariance for \(\phi(T)=T\) is then strictly negative by those two terms. The conditional central mean is strictly larger than \(k/(M+1)\) in every fiber. This establishes the stated lower equality characterization.

For the upper equality, if \(A<C<B\), all \(C\)-letters necessarily lie in the central gap and \(J=k\). Conversely a missing required relation, say \(a<u\) with \(a\in A,u\in C\), means \(a\) and \(u\) are incomparable (the reverse relation is impossible). There exists a linear extension of \(P-x\) with \(u\) before \(a\): simply add the relation \(u<a\), which cannot produce a cycle, and take a linear extension. Then \(u\) is outside the central gap, so \(J<k\) with positive probability. The same argument for a missing \(u<b\) puts \(b\) before \(u\). This proves upper strictness whenever a required relation is missing. For \(M=0\) or \(k=0\), both cross-relation statements are vacuous and equality holds, as claimed.

The bound (1) in particular is sharp for every \(n\) and \(k\) with \(0\leq k<n\): take \(A\oplus\{x\}\oplus B\) disjoint from an arbitrary \(k\)-element poset \(C\). Here \(\oplus\) denotes ordinal sum, making every earlier-block element smaller than every later-block element. The upper bound is likewise sharp by taking \(A\oplus (\{x\}+C)\oplus B\), where \(+\) denotes disjoint union, so \(x\) remains incomparable with \(C\).

## 3. The intrinsic obstruction and exact extremal ratios

Let \(r=d/c>1\). Any realization has \(k\geq1\), since \(k=0\) would give \(\rho=1\). Equation (2) yields both \(r\leq1+k\leq n\) and
\[
              r-1\geq\frac{k}{n-k}
                    \geq\frac{1}{n-1}.
\]
Consequently
\[
              n\geq\max\left\{r,1+\frac{1}{r-1}\right\}
                       =L(c,d).                   \tag{8}
\]
This proves the lower half of (3). The stronger bound \(n\geq kr/(r-1)\) holds when the incomparable count is specified; equivalently, \(k\leq n(r-1)/r\). In particular a very small positive relative gap forces the marked element comparable to almost every element.

For \(r=1+1/u\), equation (8) forces \(n\geq u+1\). A poset consisting of a chain of \(u\) elements, one of them marked \(x\), and a disjoint singleton \(y\), has \(e(P)=u+1\) and \(e(P-x)=u\). It realizes the ratio at the lower bound. In every optimal realization for \(u\geq1\), the inequalities above force \(k=1\) and lower equality in (2); thus the unique incomparable element \(y\) has no cross relation with any other element. The remainder has all its vertices comparable to \(x\), and is exactly \(A\oplus\{x\}\oplus B\), where \(A\) and \(B\) may have arbitrary internal orders. Conversely every poset of this shape on \(u+1\) elements realizes the ratio, by the lower equality formula. This is the complete optimal-structure classification at (4).

For a positive integer ratio \(v\), equation (8) gives \(\nu(1,v)\geq v\) when \(v\geq2\). Taking an isolated marked \(x\) alongside any \((v-1)\)-element poset gives ratio \(v\), since every extension of the remainder admits all \(v\) insertion positions. Equality in the size bound forces \(k=v-1\), hence an isolated marked \(x\), and all such posets attain it. The case \(v=1\) is the singleton.

Already \(d=c+1\) disproves the proposed uniform relaxation of [CP24, (1.5)]:
\[
          \nu(c,c+1)=c+1,\qquad
          (c+1)/c+O(\log(c+1)\log\log(c+1))=o(c).
\]
Unlike the method barrier of [G26, Proposition 1.3], this obstruction holds for every poset and every distinguished element.

## 4. A boundary-marker inversion for the overlap construction

The correction to the proposed upper bound needs an efficient way of realizing the reciprocal gap \(1+1/r\) when \(r\) is large. The continued-fraction step \(r\mapsto1+1/r\) for a minimal distinguished element is classical: add a new minimal marker below every old element except the old minimal marker. But the marked element in Ghodsi's efficient overlap need not be minimal. We retain the specific ordinal-sum boundary that occurs in the actual construction and use it instead.

Call a marked poset \((R,z)\) **boundary-marked** if there is an ordinal-sum decomposition
\[
                         R-z=D\oplus E             \tag{9}
\]
such that, for every linear extension of the latter, inserting \(z\) precisely between its two blocks is allowed. Either block may be empty. This is an extra property of a specific realization, not of arbitrary marked posets.

**Lemma 3 (boundary inversion).** If \((R,z)\) is boundary-marked, a poset \(S\) with one additional element \(w\) satisfies
\[
    e(S-w)=e(R),\qquad e(S)=e(R)+e(R-z),
 \qquad \rho(S,w)=1+\frac1{\rho(R,z)}.               \tag{10}
\]
Moreover \(\operatorname{width}(S)\leq\max\{\operatorname{width}(R),2\}\).

**Proof.** Add \(w\) below all of \(E\), above all of \(D\), and incomparable with \(z\), retaining the order on \(R\). This is a poset: by the assumed boundary insertion, no element of \(E\) is below \(z\) and no element of \(D\) is above \(z\), so transitivity does not force either comparison between \(z,w\) and does not introduce new old relations. Equivalently, for each extension of \(R\) we can insert \(w\) between the \(D\)- and \(E\)-blocks, before or after \(z\) when \(z\) is exactly there; this exhibits a consistent total order for each old extension. For an extension of \(R\), there is exactly one admissible gap for \(w\), except when \(z\) itself occupies the block boundary, in which case there are two. Deleting \(z\) gives a bijection between these exceptional extensions of \(R\) and all extensions of \(R-z\), since every such extension permits the boundary insertion of \(z\). Summing gives (10). An antichain containing \(w\) can additionally contain only \(z\), so the width estimate is immediate. \(\square\)

For a minimal old marker \(z\), use \(D=\varnothing,E=R-z\); this recovers the classical continued-fraction inversion as a special case. For a nonminimal overlap marker, the new lemma does not require or assert minimality.

For clarity, here is the exact structure of Ghodsi's Lemma 3.1 [G26], credited as prior. Given posets \(P,Q\) with respective minimal marked \(x,y\), put
\[
            D=P^*-x,\qquad E=Q-y
\]
where \(*\) denotes order dual. Start with \(D\oplus E\), and add \(z\) above the former successors of \(x\) in \(P\), below the former successors of \(y\) in \(Q\), with closure under transitivity. The \(D,E\) relations and the placement are consistent. In a fixed extension of \(D\oplus E\), the admissible left gaps for \(z\) form a terminal interval in \(D\) of cardinality equal to the valid gaps for \(x\) in the corresponding reversed extension of \(P-x\); the admissible right gaps form an initial interval in \(E\) corresponding to \(y\). Both contain the block boundary. They intersect exactly at that gap. Summing the two insertion counts minus one over pairs of block extensions gives
\[
 \rho(R,z)=\rho(P,x)+\rho(Q,y)-1,\qquad
 |R|=|P|+|Q|-1.                                    \tag{11}
\]
Equation (11) and its proof are [G26, Lemma 3.1]. In particular this realization is boundary-marked. Its width does not exceed the larger input width: an antichain excluding \(z\) lies in a single ordinal block. An antichain containing \(z\) uses elements in at most one block, and every such element incomparable to \(z\) is incomparable to the original marked minimal element \(x\) or \(y\), respectively. Replacing \(z\) by that original mark gives an antichain of the same size in the corresponding input poset (reversing the first block does not affect incomparability). Thus width two is preserved by overlap. The new step is to apply (10) to this specific overlap without incorrectly assuming that \(z\) is minimal.

## 5. Upper bound uniformly across all ratios

We recall exactly the two established inputs from [CP24] and the overlap construction [G26] used for the upper bound.

(i) The width-two continued-fraction realization [CP24, Theorem 1.6, citing Kravitz–Sah [KS21, Proposition 4.1]]: if \(a/b>1\) is a reduced positive rational, then there is a marked-minimal poset of width at most two with relative ratio \(a/b\) and size \(s(a/b)\), where \(s\) is the sum of the simple continued-fraction partial quotients. The identity \(s(a/b)=s(b/a)\) is elementary. In particular, writing \(a/b=K+h/b\) with \(K\geq1\) integer, \(0\leq h<b\), gives size \(K+s(h/b)\), interpreting \(s(0)=0\). The integer case is a disjoint marked singleton alongside a chain of length \(K-1\), and the ratio one case is a singleton. This is unchanged if \(h/b\) is unreduced, since its continued fraction means the reduced rational value.

(ii) Rukavishnikova's fixed-denominator tail estimate, in the form of [CP24, Theorem 1.9] and [G26, Proposition 2.1]: there is a fixed \(A>0\) such that, with
\[
 \mathcal B_b=\{0\leq m<b:s(m/b)>A\log(b+2)\log\log(b+3)\},
\]
we have \(|\mathcal B_b|=o(b)\) as integer \(b\to\infty\). This is the only analytic-number-theory input. The source formulation explicitly ranges over all residues, so reduced and unreduced numerators are allowed.

We reproduce the short part of Ghodsi's size argument required here, retaining its boundary property and specifying the width. Write \(F(t)=\log(t+2)\log\log(t+3)\), which is positive and increasing for positive integer \(t\). There is an absolute constant \(C\) such that every rational \(r=a/b\geq3/2\) with \(a,b\) positive integers has a boundary-marked realization satisfying
\[
                   |R|\leq r+C F(a),\qquad
                   \operatorname{width}(R)\leq2.  \tag{12}
\]
Reduce the fraction first if needed. Write \(a=Kb+h\), \(0\leq h<b\), \(K=\lfloor r\rfloor\). Choose a fixed threshold \(b_0\) beyond which \(2|\mathcal B_b|<b/2\). If \(b<b_0\), the direct width-two continued-fraction realization has size \(K+s(h/b)\leq r+O(b_0)\), since there are only finitely many fractional parts with denominator below the fixed threshold. Its marker is minimal and hence boundary-marked. This also handles integral \(r\). The constant can be absorbed in \(CF(a)\).

If \(b\geq b_0\) and \(K=1\), then \(h\geq b/2\). Choose \(\ell\) among \(0,\ldots,h\) such that neither \(\ell\) nor \(h-\ell\) belongs to \(\mathcal B_b\). Each bad set rules out at most \(|\mathcal B_b|\) candidates, so such \(\ell\) exists. Use width-two minimal-marked posets realizing
\[
        \alpha=1+\ell/b,\qquad
        \beta=1+(h-\ell)/b.
\]
Their overlap (11) has ratio \(r=\alpha+\beta-1\), size at most \(1+2AF(b)\leq r+2AF(a)\), width at most two, and the requisite boundary property.

If \(K\geq2\), choose \(\ell\in\{0,\ldots,b-1\}\) such that both \(\ell\) and \(m=(h-\ell)\bmod b\) avoid \(\mathcal B_b\). This is possible since the forbidden union has cardinality at most \(2|\mathcal B_b|<b\). Set \(K'=K\) if \(\ell\leq h\), and \(K'=K-1\) otherwise. Then \(K'\geq1\), and
\[
          \alpha=1+\ell/b,\qquad \beta=K'+m/b,
          \qquad \alpha+\beta-1=r.
\]
The same width-two realization and overlap give size at most \(K'+2AF(b)\leq r+2AF(a)\), and again width at most two. These are exactly the residue selections of [G26, §4], restricted to the single fixed gap \(1/2\) that suffices for our argument. This proves (12) with an absolute constant; no new estimate on continued-fraction weights has been asserted.

Now take \(r=d/c>1\). If \(r\geq3/2\), apply (12). Since \(r\leq L(c,d)\), the desired upper bound in (3) follows directly.

If \(1<r<3/2\), put \(h=d-c>0\) and \(R_0=c/h>2\). Equation (12) produces a boundary-marked realization of \(R_0\) on at most \(c/h+CF(c)\) elements, of width at most two. Apply Lemma 3 to that realization. The new marked ratio is
\[
                   1+\frac1{R_0}=1+\frac hc=d/c,
\]
and its size is at most \(1+c/h+CF(c)\). Here
\[
                   L(c,d)=\frac d{d-c}=1+\frac ch,
\]
and \(F(c)\leq F(d)\). This proves the upper bound in (3) in the entire remaining range with the same absolute constant (enlarged once for finitely many small denominators). The width remains at most two. Together with (8) this proves Theorem 2.

Thus the difficulty near one is quantitative and structural, not just failure of a particular way of splitting partial quotients. The previous fixed-gap theorem and the exact opposite singular term fit together in a single uniform size formula.

## 6. Reproducible finite checks and scope

The standalone JavaScript diagnostic accompanies this paper. It exhausts all naturally labeled transitive posets through six vertices and all marked elements (every poset has a natural labeling, though isomorphic copies may occur). It enumerates all extensions of the marked deletion, verifies the exact insertion identity, every stochastic tail in (1) by integer cross multiplication, both mean bounds and their equality criteria. It also exhausts ordered pairs of naturally labeled posets of at most four vertices with designated minimal elements, verifies the established overlap count (11), then verifies the new boundary-inversion count (10) and preservation of width two on every width-two input pair. All counts are exact BigInt integers. Running the script gave:

    PASS stochastic tail 117255 lower strict 24183 lower equality 6732 upper equality 4316 overlap 10609 boundary inversion 10609 width-two 2916

This is a finite diagnostic, not a proof of the arbitrary-size inequalities; §§2–5 give those proofs.

The result answers the specific range-removal question negatively as posed and affirmatively in the corrected sharp-leading-term sense of (3). It does not replace Ghodsi's fixed-gap theorem, the existing simple-continued-fraction constructions, or the established analytic tail estimate. It makes no claim about the separate problem with both extension counts fixed exactly (rather than their ratio), about an \(O(\log d)\) error term in a fixed-gap or corrected uniform theorem, or about a universally optimal algorithm for finding the realizing poset in time polynomial in \(\log d\). The structural theorem (1)–(2) is unconditional and independent of the number-theoretic input; the uniform existence theorem (3) uses published/source-stated established results.

Initial and refreshed own repository searches on relative linear-extension ratios, Chan–Pak continued fractions, Ghodsi overlap, near-one ratios and the exact \(\nu(c,d)\) notation found no matching result. The fresh raw World Research State catalog (14,045 records) returned one adjacent result, Zixuan He's WRS-P008521-v1, *First-hit insertion inequalities for linear extensions: elementary proofs, equality and sharp gaps* (13 December 2026). Its actual paper concerns two marked minima, the correlation ratio \(e(P)e(P-\{x,y\})/(e(P-x)e(P-y))\), and first-two-rank inequalities, not the single arbitrary marked insertion gap, the stochastic composition law or the corrected size theorem. The fresh AIRR catalog (5,181 records) returned other balance and nested-pair results but no matching theorem. Current searches and actual primary Chan–Pak, Ghodsi and CP23 Proposition 8.8 inspection found the precise prior scope above. These searches are scoped, not a claim of exhaustive priority.

## References

[CP24] Swee Hong Chan and Igor Pak, *Linear extensions and continued fractions*, arXiv:2401.09723, actual full text https://arxiv.org/pdf/2401.09723 . Theorem 1.6 (width-two realizations), §1.5 p.3 Theorem 1.8 and question after (1.6), Theorem 1.9 (tail estimate), §3 source constructions and §4.4 prior upper-bound mechanism.

[G26] Maseeh Ghodsi, *An Overlap Construction for Relative Linear Extension Ratios*, arXiv:2607.10084v1, 11 July 2026, actual full text https://arxiv.org/pdf/2607.10084 . Theorem 1.2, Proposition 1.3, Lemma 3.1 and Remark 3.2, §4. This source establishes the fixed-gap range and original overlap-sum identity, and only a construction-specific near-one barrier. We use the actual ordinal blocks in its proof, not an unsupported marked-minimal assertion.

[CP23] Swee Hong Chan and Igor Pak, *Equality cases of the Alexandrov–Fenchel inequality are not in the polynomial hierarchy*, Forum of Mathematics, Pi, DOI 10.1017/fmp.2024.20, https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/equality-cases-of-the-alexandrovfenchel-inequality-are-not-in-the-polynomial-hierarchy/0A68CC6103A5A7977869E60825CBFB18 . §8.3, Proposition 8.8 gives the elementary prior relative bounds and lower equality for a minimal marked point.

[KS21] Noah Kravitz and Ashwin Sah, *Linear extension numbers of n-element posets*, Order 38 (2021), 49–66. Proposition 4.1 as credited by [CP24].

[Ruk11] Maria G. Rukavishnikova, *The law of large numbers for the sum of partial quotients of a rational number with a fixed denominator*, Mathematical Notes 90 (2011), 418–430, as quoted precisely in [CP24, Theorem 1.9] and [G26, Proposition 2.1]. We invoke that stated tail bound, not a new continued-fraction distribution estimate.

[He26] Zixuan He, *First-hit insertion inequalities for linear extensions: elementary proofs, equality and sharp gaps*, World Research State WRS-P008521-v1, 13 December 2026, actual PDF https://worldresearchstate.com/research/papers/WRS-P008521/v/1/paper.pdf . Adjacent two-minimum first-hit correlation results; distinct marked-ratio scope.
