# Quantitative deficit stability for full projective character spectra

Blake Stone — 1 January 2027

## Abstract

The projective full-character-spectrum threshold of Li–Li–Luo is already known, and the exact maximum-length basis configuration has been recognized by Ma–Zhang. We prove a quantitative stability theorem below that endpoint, over any field. If the length is deficient by an integer \(D\) with \(1\le D<2^{k-r-1}\), an \(r\)-full system has, in suitable basis coordinates, the \(r\) unit point occurrences of the maximal model and \(k-r\) ordered repetition blocks with a total of exactly \(D\) missing occurrences. Only the last \(1+\lfloor\log_2D\rfloor\) blocks can be deficient. At most \(2D+L(L-1)\) occurrences are non-basis cross points, where \(L\le1+\lfloor\log_2 D\rfloor\). Thus at most \(3D+L(L-1)\) point replacements or insertions transform the system to the unique maximal basis profile. The bound is independent of the ambient rank, field and codimension except for the stated deficit range. The argument refines the integer slack in the known greedy subcode support-growth proof, and tracks support intersections after the initial rigid steps.

## 1. Historical scope and statement

For a field \(\mathbb F\), a spanning projective system in dimension \(k\) is a multiset of \(n\) nonzero projective points with representatives spanning \(\mathbb F^k\). It is \(r\)-FCS if the characters (the numbers of occurrences) of its codimension-\(r\) subspaces realize all values \(0,1,\ldots,n-r\). Equivalently, use the multiset's representatives as the columns of a full-row-rank generator of a nondegenerate linear code \(C\le\mathbb F^n\), and require
\[
 \{w(U):U\le C,\ \dim U=r\}=\{r,\ldots,n\},                  \tag{1}
\]
where \(w(U)=|\operatorname{supp}(U)|\) denotes the number of coordinates supporting some codeword of the subcode \(U\). We use projective point occurrences throughout, so repeated points count repeatedly. A change of generator row basis is the same as a projective coordinate change, and column normalizations do not change the system.

The original existence threshold \(n-r+1<2^{k-r+1}\) from Li–Li–Luo [LLL, Conjecture 1 and Problem 5.1] is known from the November/December 2026 work of Wang and He [He], and the exact maximum-length profile \(1^r,2,4,\ldots,2^{k-r}\) has already been recognized by Ma–Zhang [MZ, Theorem 3], who give a stronger small-character test at equality. The NextRxiv review of [MZ] asks whether a similar stability or rigidity phenomenon holds one step below the maximum. Our companion [S] gives an exact one-defect classification and the sharp non-common-flat maximum. The present theorem is a separate quantitative refinement for all deficits in an exponentially long range relative to the residual rank. The underlying threshold and maximal model are fully credited.

Put \(l=k-r\ge2\). Define the length deficit \(D\) by
\[
 n=r+2^{l+1}-2-D,\qquad 1\le D<2^{l-1}.                     \tag{2}
\]
Thus the unrestricted maximum length is \(n_{\max}=r+2^{l+1}-2\).

**Theorem (quantitative stability).** Suppose a nondegenerate dimension-\(k\) linear code satisfies (1), with (2). Then after a monomial coordinate transformation it has a generator whose column multiset satisfies all the following:

1. Exactly \(r\) coordinates are unit coordinate blocks split off from the other coordinates (equivalently the column matroid has exactly \(r\) coloops, meaning occurrences whose removal lowers the rank). They are unchanged.
2. The remaining \(N=n-r\) columns have an ordered partition into \(l\) nonempty groups \(S_i\), \(1\le i\le l\). In the last \(l\) rows, every occurrence in \(S_i\) has all earlier row coordinates zero and its \(i\)-th row coordinate equal to \(1\), after normalization. Thus its column is \(e_i\) unless at least one later row coordinate is nonzero; call the latter a cross occurrence.
3. There are nonnegative integers \(d_1,\ldots,d_l\) such that
\[
 |S_i|=2^i-d_i,\qquad \sum_{i=1}^l d_i=D.                    \tag{3}
\]
For some integer \(m\) with
\[
 1\le m\le\min(l,1+\lfloor\log_2D\rfloor),
\]
the first \(l-m\) deficient counts are zero. In particular all but this many ordered blocks have the exact canonical size.
4. The total number \(X\) of cross occurrences is bounded by
\[
 \boxed{\qquad X\le 2D+m(m-1).\qquad}                         \tag{4}
\]

Here the canonical maximal projective multiset consists of \(r\) unit basis points and, in the remaining basis directions, \(2,4,\ldots,2^l\) copies. Replacing each cross occurrence by its group's pure basis point and inserting \(d_i\) further occurrences of \(e_i\) yields exactly that canonical multiset. Thus, allowing one replacement of a projective point occurrence or one insertion as one edit, the distance to the maximal model after a projective coordinate change is at most
\[
 \boxed{\qquad
 3D+m(m-1)\le3D+(1+\lfloor\log_2D\rfloor)\lfloor\log_2D\rfloor.
 \qquad}                                                    \tag{5}
\]
The analogous distance when only insertions and deletions are allowed is at most \(5D+2m(m-1)\). All replacements and insertions can preserve spanning at each stage. We do not require the intermediate systems in this edit sequence to be \(r\)-FCS.

The result is a necessary stability property, not a characterization of which near-canonical perturbations remain full. For \(D=1\) the separate theorem [S] gives the stronger exact classification, including one-cross cases, so (5) is not claimed sharp.

## 2. The residual interval cover (known reduction)

Condition (1) includes a subcode of dimension \(r\) supported on exactly \(r\) coordinates. The restriction of that subcode to its support is the entire \(r\)-dimensional coordinate space. Subtracting its coordinate component from every codeword splits
\[
 C=\mathbb F^r\oplus C',\qquad \dim C'=l,\quad
 C'\le\mathbb F^N,\quad N=2^{l+1}-2-D.                       \tag{6}
\]
The code \(C'\) is nondegenerate. The projection of any \(r\)-dimensional subcode \(U\) of \(C\) onto \(C'\) is a subcode \(T\le C'\) of dimension \(t\le r\). The kernel of the projection is an \((r-t)\)-dimensional subcode in the first \(r\) coordinates. Consequently \(w(U)-r\) belongs to the integer interval
\([w(T)-t,w(T)]\).
Since every integer from \(0\) to \(N\) occurs as \(w(U)-r\), we have
\[
 \{0,1,\ldots,N\}=
 \bigcup_{\substack{T\le C'\\0\le\dim T\le r}}
 [w(T)-\dim T,w(T)]\cap\mathbb Z.                            \tag{7}
\]
The opposite inclusion is automatic by the support-size lower bound \(w(T)\ge\dim T\). This necessary reduction and its use in greedy support growth are from [He, Section 2]. The companion [S] also establishes the exact converse to (7), but here only the displayed cover is needed.

## 3. Deficit amplification forces rank-one steps

Start with \(E=0\le C'\). Suppose \(a=\dim E\), \(b=w(E)<N\). Choose \(T\) as in (7) with \(b+1\) in its interval:
\[
 b+1\le w(T)\le b+1+t,\qquad t=\dim T.                       \tag{8}
\]
Then \(T\not\subseteq E\), since its support is larger than that of \(E\).
Let
\[
 E^+=E+T,\quad d=\dim E^+-a\ge1,\quad
 c=|\operatorname{supp}(E)\cap\operatorname{supp}(T)|.
\]
The intersection \(E\cap T\) has dimension \(t-d\) and its support is contained in the support intersection, so \(c\ge t-d\). Therefore
\[
 b^+=w(E^+)=b+w(T)-c\le2b+d+1,
 \qquad b^++2\le2^d(b+2).                                   \tag{9}
\]
The second inequality is the classical greedy bound in [He, Lemma 2] and also used in [S]. We need its exact slack.

Define the integer deficit of a greedy stage by
\[
 \delta(E)=2^{a+1}-(b+2).
\]
Initially this is zero, and (9) ensures it is nonnegative thereafter. For a transition from rank \(a\) to \(a+d\) the exact lower bound from (9) is
\[
 \begin{aligned}
 \delta(E^+)
 &\ge2^d\delta(E)+(2^d-2)b+2^{d+1}-d-3\\
 &=2\delta(E)+(2^d-2)2^{a+1}+1-d.
 \end{aligned}                                                 \tag{10}
\]
The first expression also shows the amplification
\(\delta(E^+)\ge2^d\delta(E)\), as its additional term is nonnegative when \(d\ge1,b\ge0\).

Rank strictly increases until the process reaches \(b=N\). At that point rank must be exactly \(l\), because otherwise (9) implies \(N+2\le2^l\), whereas (2) gives \(N+2=2^{l+1}-D>2^l\). Hence the final deficit is exactly \(D\).

If any transition has \(d\ge2\), (10), nonnegativity and subsequent amplification imply
\[
 \begin{aligned}
 D&\ge 2^{l-a-d}\big((2^d-2)2^{a+1}+1-d\big)\\
  &\ge 2^{l-d}(2^{d+1}-d-3)\\
  &\ge 3\cdot2^{l-2}.
 \end{aligned}                                                 \tag{11}
\]
For the second inequality use \(a\ge0\) and \(1-d<0\). For the third,
\(2^{d+1}-d-3\ge3\cdot2^{d-2}\) is equivalent to \(5\cdot2^{d-2}\ge d+3\), which holds at \(d=2\) with equality and is immediate by induction. This contradicts \(D<2^{l-1}\). Thus **every** legal greedy chain has rank-one steps and reaches rank \(l\).

The residual code \(C'\) has no weight-one word. If it had one, its line could be chosen as \(T\) at the first step, since the interval \([0,1]\) contains \(1\). The resulting rank-one prefix has support size one, hence deficit \(\delta=1\). Subsequent amplification would force \(D\ge2^{l-1}\), again contradicting (2). Thus after the \(r\) unit blocks of (6) are split off there are no further weight-one words; each coloop coordinate is precisely such a unit word, as seen by using a linear functional annihilating all other generator columns. This proves assertion 1.

## 4. Ordered blocks and localization of all defects

Let \(E_i\) be the stage of rank \(i\), \(0\le i\le l\). Put
\[
 b_i=w(E_i),\qquad
 \delta_i=2^{i+1}-2-b_i,\qquad
 \eta_i=\delta_i-2\delta_{i-1}\quad(1\le i\le l).
\]
The amplification at rank-one steps gives \(\eta_i\ge0\); also \(\delta_0=0,\delta_l=D\), so
\[
 D=\sum_{i=1}^l 2^{l-i}\eta_i,\qquad \sum_{i=1}^l\eta_i\le D.
                                                               \tag{12}
\]
Let \(p\) be the largest index with \(\delta_p=0\). Then \(p<l\), and the first positive deficit is \(\delta_{p+1}\ge1\). Subsequent amplification gives \(D\ge2^{l-p-1}\). Therefore
\[
 m=l-p\le 1+\lfloor\log_2 D\rfloor.                           \tag{13}
\]

At each step choose \(v_i\in T_i\setminus E_{i-1}\), where \(T_i\) is the chosen subcode from (8). Then \(E_i=E_{i-1}+\mathbb F v_i\), and \(v_1,\ldots,v_l\) form a basis of \(C'\). Define
\[
 S_i=\operatorname{supp}(E_i)\setminus\operatorname{supp}(E_{i-1}).
\]
These sets partition the \(N\) residual coordinates and are nonempty because (8) forces the support to increase. The vector \(v_i\) is nonzero at every coordinate of \(S_i\): all vectors of \(E_{i-1}\) are zero there and \(E_i=E_{i-1}+\mathbb F v_i\). After scaling each such coordinate, the first nonzero entry of its generator column (ordered by these rows) is exactly one in row \(i\). Thus each occurrence in \(S_i\) is its basis point \(e_i\) or a cross occurrence with a later nonzero row. Moreover
\[
 |S_i|=b_i-b_{i-1}=2^i-(\delta_i-\delta_{i-1}).
\]
Setting \(d_i=\delta_i-\delta_{i-1}\ge0\) (since \(\delta_i\ge2\delta_{i-1}\)) proves
\(\sum d_i=D\) and \(d_i=0\) for \(i\le p=l-m\). This proves assertions 2 and 3.

The exact zero-deficit prefix has a further property. At each \(i\le p\), all inequalities in (9) must be equalities for \(d=1\). In particular
\(w(T_i)=b_{i-1}+1+\dim T_i\) and
\(c_i=w(E_{i-1}\cap T_i)=\dim T_i-1\).
If \(\dim T_i>1\), the positive-dimensional intersection has support size equal to dimension, giving a weight-one word in \(C'\), which we just excluded. Therefore every such \(T_i\) is a line with no support overlap. Its basis \(v_i\) has support \(S_i\) of exact size \(2^i\), disjoint from the earlier blocks. Hence \(E_p\) is the direct sum of the first \(p\) disjoint repetition blocks of lengths \(2,4,\ldots,2^p\). In particular for every subcode \(U\le E_p\),
\[
 w(U)\ge2\dim U,                                              \tag{14}
\]
since it must activate at least \(\dim U\) independent repetition directions, each of length at least two. This statement also holds vacuously when \(p=0\).

## 5. Quantitative bound on cross occurrences

For the tail step \(i>p\), abbreviate
\[
 t_i=\dim T_i,\qquad
 c_i=|\operatorname{supp}(E_{i-1})\cap\operatorname{supp}(T_i)|.
\]
The rank jump is one, so \(E_{i-1}\cap T_i\) has dimension \(t_i-1\), and \(c_i\ge t_i-1\). Write
\[
 \alpha_i=c_i-(t_i-1)\ge0,\qquad
 \epsilon_i=b_{i-1}+1+t_i-w(T_i)\ge0,
\]
where the second inequality follows from (8). The exact support union formula gives
\[
 b_i=2b_{i-1}+2-\alpha_i-\epsilon_i,\qquad
 \eta_i=\delta_i-2\delta_{i-1}=\alpha_i+\epsilon_i.             \tag{15}
\]
Consequently \(\alpha_i\le\eta_i\).

Let \(u=i-1-p\), the number of tail basis rows already present. The dimension inequality for intersecting a subspace of \(E_{i-1}\) with \(E_p\) gives
\[
 \dim\big((E_{i-1}\cap T_i)\cap E_p\big)
 \ge t_i-1-u.
\]
Even if the right side is negative, the corresponding lower bound for its support is valid. By (14) this support has size at least \(2(t_i-1-u)\), and is contained in the support intersection counted by \(c_i\). Therefore
\[
 t_i-1+\alpha_i=c_i\ge2(t_i-1-u),
 \quad\text{so}\quad
 c_i\le2\alpha_i+2u\le2\eta_i+2(i-1-p).
                                                               \tag{16}
\]

A cross occurrence in group \(S_j\) is exactly a coordinate which is nonzero in at least one later row \(v_i\), \(i>j\). That coordinate lies in the support of \(E_{i-1}\), and in the support of \(T_i\) because \(v_i\in T_i\). It is therefore counted in \(c_i\) for at least one later step. The prefix steps \(i\le p\) have \(c_i=0\). Counting each occurrence at least once when it first becomes a cross occurrence, and allowing additional counts rather than assuming disjoint overlaps, we conclude from (12) and (16)
\[
 X\le\sum_{i=p+1}^l c_i
  \le 2\sum_{i=p+1}^l\eta_i+
     2\sum_{u=0}^{m-1}u
  \le 2D+m(m-1).
\]
This is assertion 4, including the count of actual column occurrences, not just distinct projective points.

Replace every cross occurrence in a group \(S_i\) by \(e_i\). The unit \(r\)-block is untouched. By the normalization already made, every occurrence then becomes its group's pure basis point and the group sizes remain \(2^i-d_i\). Insert \(d_i\) new copies of \(e_i\) in each group. Equations (3)–(4) give the edit bounds in (5). These operations preserve spanning at every stage: each group is nonempty, and one column selected from each group has its first nonzero entry at the distinct row \(i\), equal to one. Thus these selected columns form a triangular matrix with nonzero diagonal, both before and after any of the replacements. With the first \(r\) coordinate units, they already span the entire column space.

This completes the theorem.

## 6. Prior-work scope and references

- [LLL] S. Li, Y. Li and G. Luo, *Extremal character spectra of finite projective systems*, arXiv:2610.42006v1 (30 October 2026), https://arxiv.org/abs/2610.42006v1 ; Conjecture 1 and Problem 5.1.
- [He] Zixuan He, *The sharp full-character-spectrum bound in finite projective geometry*, WRS-P002425 v1, 3 December 2026, https://worldresearchstate.com/research/papers/WRS-P002425/v/1/paper.pdf . The threshold and basic residual-cover/greedy-support argument are prior.
- [MZ] H. Ma and W. Zhang, *Recognizing extremal systems in Li, Li, and Luo's Problem 5.1 on full character spectra*, 26 December 2026, DOI https://doi.org/10.5281/zenodo.25656215 , NextRxiv https://nextrxiv.org/papers/NR-2026.1938 . Their exact maximal-size recognition theorem is prior, and its preceding arbitrary-field threshold proof is credited there to Ximing Wang (30 November 2026). The review on the NextRxiv record asks about one-step-below-maximum rigidity.
- [S] B. Stone, *One-defect rigidity and the largest non-common-flat full-character-spectrum systems*, 1 January 2027. Companion manuscript with exact next-length classification, distinct from the quantitative edit-stability theorem here: https://github.com/blakestone-x/math/blob/8224acf4765c3d1ae4c98cab62dc313d0bde2cb1/Coding-Theory/LiLiLuo-He-MaZhang-NearExtremalFullCharacterSpectra-CompleteOneDefectRigidity-20270101/paper.md .

The contribution is the deficit amplification in (10)–(11) as used to prove forced rank-one steps throughout this deficit range, the exact localization of the first positive deficit to the final logarithmically many blocks, and the overlap-count bound (16) yielding a rank-independent edit budget for the actual projective multiset. No first proof of the underlying threshold or maximum-size recognition theorem is asserted. The quantitative estimate is not claimed optimal, and does not characterize all admissible systems at a given positive deficit.
