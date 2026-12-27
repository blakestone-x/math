# Smallest finite group obstruction and classification through order eight

Two independent internal mathematical/source audits passed ([A](groups-audit-a.md), [B](groups-audit-b.md)); priority provisional.

Companion to the cyclic and elementary abelian binary complete-coupling results for Lyons's 2003 §11 finite-group problem. Exact primary source: R. Lyons, *Determinantal probability measures*, Publ. Math. IHÉS 98 (2003), 167–212, §11 printed pp.205–206, https://numdam.org/item/10.1007/s10240-003-0016-0.pdf#page=39 and https://rdlyons.pages.iu.edu/pdf/bases.pdf printed pp.41–42. A complete coupling here means the union of every subfamily of random isotypic projection samples has the projection law of the corresponding direct sum.

**Theorem.** Every finite group of order strictly less than eight has a complete invariant-isotypic coupling. At order eight precisely the three groups \(C_8,D_8,Q_8\) admit complete couplings, whereas \(C_4\times C_2\) and \(C_2^3\) do not. Here \(D_8\) denotes the dihedral group of order eight and \(Q_8\) the quaternion group. Hence the smallest finite-group order with a negative answer to the complete-coupling proposal is eight (although the smallest *cyclic* order is nine).

The only new finite enumeration below is a 24-assignment support check on \(C_4\times C_2\), plus optional verification of the correct pair laws. The remaining positive cases follow by an explicit quotient construction.

## 1. One nonlinear block lifting lemma

Let \(G\) be a finite group whose irreducible regular-representation isotypic decomposition consists of its one-dimensional characters and at most one more isotypic component. Put \(H=G/[G,G]\), the abelianization, and assume \(H\) has a complete Fourier coupling. Then \(G\) has a complete invariant-isotypic coupling. Conversely a complete coupling of \(G\) induces one on \(H\). More generally the converse holds for any finite abelian quotient (the same projection argument as in the binary companion).

Proof: let \(q:G\to H\) be the quotient, with fiber size \(r=|G|/|H|\). The one-dimensional characters of \(G\) are exactly lifts of the characters of \(H\), each of which occurs once in the regular representation. Choose a random quotient permutation coupling the modes of \(H\). Independently choose one uniform representative \(g_x\) of every fiber \(q^{-1}(x)\), and lift every quotient singleton \(x\) to \(g_x\). For \(k\) selected characters the quotient projection law holds by hypothesis, and its distinct quotient sites have conditionally independent uniform lifts among \(r^k\) possibilities. Thus the probability of any lifted \(k\)-set with distinct quotient points is
\[
 r^{-k}|H|^{-k}|\det U|^2=|G|^{-k}|\det U|^2,
\]
where \(U\) is the unnormalized quotient character minor. Repeated quotient points give identical rows in that minor and zero probability, exactly as in the actual ground projection law for lifted characters. This verifies every partial union of the linear-mode singletons. If there is precisely one further isotypic component, assign to it the complement of the union of all chosen singleton points. A projection law for a subspace and that for its orthogonal complement are related by set complementation: choose a full orthonormal basis adapted to the decomposition, and use equality of complementary minor moduli for a unitary matrix (the inverse-minor identity). Hence every subfamily containing the nonlinear component is correct because its complement contains only linear modes. The case with no further component is automatic.

Conversely, any complete coupling of \(G\), restricted to the lifted one-dimensional characters of \(H\), chooses ground singletons. Rank-two support excludes equal quotient projections, while each rank-\(k\) sample of lifted modes has zero mass on sets with repeated quotient projections (identical rows). For each prescribed \(k\)-set of distinct quotient points, sum its identical ground determinant masses over the \(r^k\) possible representatives, obtaining the quotient determinant mass. Thus the projected singleton selection realizes a complete coupling on \(H\). This proves the lifting lemma; it does not claim sufficiency when more than one nonlinear block is present.

## 2. Explicit four-mode obstruction on \(C_4\times C_2\)

Encode \((a,b)\in\mathbb Z/4\times\mathbb Z/2\) by \(a+4b\), enumerating elements \(0,\ldots,7\). For two encoded elements write \(i\ominus j\) for subtraction in this product group, and for coordinates define the pairing exponent
\[
 [ (a,b),(c,e) ]=ac+2be \pmod4.
\]
The normalized character matrix entries are \(8^{-1/2}\,\mathsf i^{[u,j]}\) where \(\mathsf i^2=-1\). As before, any complete coupling is a random permutation. Its two-mode union law for distinct \(i,j\) and distinct \(u,v\) has mass
\[
 \frac{2}{64}\left(1-\cos\left(\frac{\pi}{2}[i\ominus j,u\ominus v]\right)\right).
\]
In particular every permutation in its almost-sure support must satisfy
\[
 [i\ominus j,\pi(i)\ominus\pi(j)]\ne0\pmod4
 \qquad\text{for every distinct }i,j. \tag{1}
\]

Set \(J=(0,1,4,5)\), \(X=(0,1,4,7)\). The unnormalized Fourier minor on rows \(X\), columns \(J\) is
\[
 \begin{pmatrix}
 1&1&1&1\\
 1&\mathsf i&1&\mathsf i\\
 1&1&-1&-1\\
 1&-\mathsf i&-1&\mathsf i
 \end{pmatrix}.
\]
Its determinant equals 8: subtract the first column from the second, and the third from the fourth; expand along the two zero-containing columns, or directly use the determinant expansion. Thus the required rank-four event has positive mass
\[
 \Pr(\pi(J)=X)=64/8^4=1/64. \tag{2}
\]

But (1) excludes every permutation with \(\pi(J)=X\). Here is a tiny complete integer certificate. Enumerate all 24 ordered bijections \(b=(\pi(0),\pi(1),\pi(4),\pi(5))\) of \(J\) onto \(X\), retaining only those whose six internal pairs meet (1). Exactly eight remain. For a remaining input \(i\in R=(2,3,6,7)\), let \(E_i\) be the set of candidate remaining outputs \(u\in Y=(2,3,5,6)\) such that all four pair constraints of \(i\) against \(J\) hold. The following table lists every retained tuple, and its four sets in that input order:

| b | E2 | E3 | E6 | E7 |
|---|---|---|---|---|
| (0,1,4,7) | ∅ | {6} | ∅ | {2} |
| (0,7,4,1) | {5} | ∅ | {3} | ∅ |
| (1,0,7,4) | {6} | ∅ | {2} | ∅ |
| (1,4,7,0) | ∅ | {3} | ∅ | {5} |
| (4,1,0,7) | {3} | ∅ | {5} | ∅ |
| (4,7,0,1) | ∅ | {2} | ∅ | {6} |
| (7,0,1,4) | ∅ | {5} | ∅ | {3} |
| (7,4,1,0) | {2} | ∅ | {6} | ∅ |

Every row has empty candidate sets, so no extension to a permutation meeting (1) exists. This contradicts (2). The check uses integer pairing exponents only. To reproduce the table without any floating-point computation, for each ordered tuple \(b\), first test the six residues \([J_k\ominus J_l,b_k\ominus b_l]\) for \(k<l\). If all nonzero, for each \(i\in R,u\in Y\) test the four residues \([i\ominus J_k,u\ominus b_k]\); include \(u\) in \(E_i\) exactly when all four are nonzero.

Optional precise distinction: the correct simultaneous pair laws themselves are feasible on this group. Enumerate all 8! permutations, retain those satisfying (1), and choose one uniformly. The exact enumeration gives 256 retained permutations; for each of the 784 ordered choices of an unordered input pair and unordered target pair, the number of retained permutations with that pair image equals \(256\) times the required mass above (that is, respectively 0,8,16,8 for a pairing exponent 0,1,2,3). A separate integer checker verifies all equations and the preceding eight-row table. Therefore, as on \(C_2^3\), the additional rank-four event, not the two-mode marginals alone, is essential to this particular obstruction.

Exact checker: Lyons-C4TimesC2-Exact-PairSupport-FourMode-Obstruction-Checker-20261228.js (1343 bytes, SHA 141b91703edd73b42c6c778e5c24fa3cc08a212b240d672b51b08660ef268be6). Its execution independently of the table display reproduced the eight rows, count 256, all 784 pair equations. It is an authored reproducibility certificate, not a separate third-party audit.

## 3. Apply the finite group classifications

We use the classical elementary classification of groups of order at most eight. For orders below eight the only noncyclic groups are the Klein four group \(C_2^2\) and the symmetric group \(S_3\). All cyclic groups of these orders and indeed order eight have complete couplings by the separate explicit cyclotomic minor certificates; the source itself computationally tested through seven. The Klein four group has the explicit binary linear mixture of the companion theorem. The group \(S_3\) has two one-dimensional irreducible representations and one dimension-two irreducible, hence one nonlinear regular-representation isotypic block of dimension four (the other two dimensions are the characters). Its abelianization is \(C_2\). It admits a complete coupling by §1.

At order eight the abelian groups are \(C_8,C_4\times C_2,C_2^3\), while the nonabelian groups are \(D_8,Q_8\). Both nonabelian groups have abelianization \(C_2^2\) and one dimension-two irreducible; this follows directly from their four distinct linear characters and the sum-of-squared-dimensions identity \(8=4+4\). Therefore both positive by §1. The cyclic order-eight certificate is positive, the elementary binary group \(C_2^3\) is negative by the analytic plane obstruction in the separate companion, and \(C_4\times C_2\) is negative by §2. This exhausts all cases.

The converse half of §1 also immediately extends the new negative result to every finite group admitting a quotient \(C_4\times C_2\), in addition to the previously proved quotient obstructions \(C_2^3\) and \(C_9\).

## 4. Dependencies, source and priority boundary
This companion requires the separately frozen positive cyclic orders through eight (exact full-minor certificate SHA 349c3853306a1b09bb95f5f29c18f27f108b680421ffcd08e3dadff6a8557015) and binary all-dimension theorem (pair-marginal editorial SHA 035608f1ef3bab9e8ae3be3ececcab8849c9a0d841f2803687749fc31ee58fc4). Its proof of quotient lift and mixed group obstruction is independent of the cyclic-nine disproof. The classical small group classification, regular-representation multiplicities, and complementary minors are standard, not novelty. The source specifically states computational cyclic feasibility through seven but does not state the classification of all groups of these orders. Direct focused searches on the source and modern complete-coupling terminology disclosed no precise small noncyclic classification; the priority status is provisional. The results are all one program addressing the source's complete-coupling question, with no new named-problem count. Independent proof and exact-checker audits passed before publication. No claim is made to classify finite groups of larger order.

