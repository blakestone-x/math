# One-defect rigidity and the largest non-common-flat full-character-spectrum systems

Blake Stone — 1 January 2027

## Abstract

Li, Li and Luo's full-character-spectrum conjecture asks when a spanning projective multiset of rank \(k\) and length \(n\) has all codimension-\(r\) characters \(0,\ldots,n-r\). The length bound \(n-r+1<2^{k-r+1}\) is already known, and Ma–Zhang's December 2026 work establishes stronger recognition results at the maximum length. We study the next length, one less than the maximum, and classify every full-spectrum system up to projective equivalence. Put \(l=k-r\ge2\). There are only two possible structural types: the basis multiplicities \(1^r,2,4,\ldots,2^{l-1},2^l-1\), or a system obtained from that one by replacing exactly one occurrence of a previous repeated basis point \(e_j\) by the cross point \(e_j+e_l\). The cross types all attain the full spectrum when \(r\ge2\); for \(r=1\) only the last-index cross over fields with at least three elements does. We also classify which of these systems admit the common-flat realization discussed in the source. In particular the maximum length of a full-spectrum system without any such common flat is exactly one less than the maximum unrestricted length, whenever \(r\ge2\) and either \(l\ge3\) or \(l=2\) over \(\mathbb F_2\). In the other parameter regimes no non-common-flat example exists. The proof tracks an integer deficit in the known subcode-support growth argument; a single unit of final deficit forces every earlier step to be exact.

## 1. Source, definitions and prior results

Let \(\mathbb F\) be a field (possibly infinite). A spanning projective system is a finite multiset of nonzero vectors in \(\mathbb F^k\), up to scalar normalization of each vector and order, whose representatives span \(\mathbb F^k\). Its length is its total multiplicity \(n\). For a codimension-\(r\) vector subspace \(H\le\mathbb F^k\), its character counts the occurrences inside \(H\). It is \(r\)-FCS if these characters attain every integer from \(0\) to \(n-r\), or equivalently the complementary characters attain \(r,r+1,\ldots,n\). This terminology is from Li–Li–Luo [LLL, Definition 1.1]; the field there is finite.

Equivalently, use the multiset as the columns of a \(k\times n\) generator, forming a nondegenerate (no identically zero coordinate) linear code \(C\le\mathbb F^n\) of dimension \(k\). If \(D\le C\) is a subcode, define
\[
 \operatorname{supp}(D)=\{j:\text{some }c\in D\text{ has }c_j\ne0\},
 \qquad w(D)=|\operatorname{supp}(D)|.
\]
By orthogonal complementation between the message space and the column space, the \(r\)-FCS condition is exactly
\[
 \{w(D):D\le C,\ \dim D=r\}=\{r,r+1,\ldots,n\}.               \tag{1}
\]
The universal containment follows because a \(t\)-dimensional subcode has at least \(t\) support coordinates. Projective equivalence of the multiset means the same as monomial equivalence of the associated code (coordinate permutations and nonzero coordinate scalings, together with change of generator basis).

[LLL, Conjecture 1 and Problem 5.1] proposes the exact existence condition
\[
 n-r+1<2^{k-r+1}.
                                                               \tag{2}
\]
The sufficient direction is in [LLL, Theorem 1.2(i)]. The full arbitrary-field threshold was subsequently established in the manuscript of Ximing Wang (30 November 2026) cited by Ma–Zhang [MZ]; He [He, Theorem 1] also proves the threshold and uses a subcode interval-cover and greedy-support argument. At the exact maximum length, the binary one-dimensional case of uniqueness goes back to Haily–Harzalla [HH, Theorem 4], and Li–Li–Luo [LLL, Proposition 3.6] treats the point-spectrum case. Ma–Zhang [MZ, Theorem 3] obtains a stronger recognition theorem: a small specified subset of characters already forces the basis weight profile \(1^r,2,4,\ldots,2^{k-r}\). A review on their 26 December 2026 NextRxiv record asks explicitly whether a similar stability or rigidity statement holds one step below the maximum. We answer that distinct next-length question. We do not claim novelty for the general threshold (2), for the maximal-length class, or for the original greedy-support lemma.

Another structural question in [LLL, Proposition 3.3 and Problem 5.1] concerns a common projective \((k-r)\)-flat \(\Lambda\), containing all but \(r-1\) point occurrences, such that the entire spectrum is realized by the hyperplanes of \(\Lambda\). Call such systems **common-flat**. The source proves the necessary bound (2) in this case. We determine the exact maximum length among valid systems which have no common-flat realization, and the parameter regimes where any such system exists. This is not a counterexample to the now-proved bound (2).

## 2. Main results

Write \(l=k-r\). For positive integer \(a\), let \(\operatorname{Rep}_a\) denote the one-dimensional length-\(a\) repetition code over \(\mathbb F\).

**Theorem A (one-defect classification).** Suppose \(l\ge2\), and let
\[
 n=r+2^{l+1}-3.
\]
Every nondegenerate dimension-\(k\) \(r\)-FCS linear code of this length is monomial-equivalent to one of the following codes:

* **Type I:** the direct sum
\[
 \mathbb F^r\oplus\operatorname{Rep}_2\oplus
 \operatorname{Rep}_4\oplus\cdots\oplus
 \operatorname{Rep}_{2^{l-1}}\oplus\operatorname{Rep}_{2^l-1}.
                                                               \tag{3}
\]
* **Type II\(_j\):** remove one occurrence of the \(j\)-th repeated basis vector \(e_j\) (with multiplicity \(2^j\), \(1\le j\le l-1\)) in the last \(l\)-dimensional block of (3), and replace it by \(e_j+e_l\). Thus the last \(l\)-dimensional block has point multiplicities
\[
 m(e_j)=2^j-1,\quad m(e_l)=2^l-1,\quad m(e_j+e_l)=1,\quad
 m(e_i)=2^i\quad (1\le i<l,\ i\ne j),
                                                               \tag{4}
\]
and all other projective points absent. The \(r\) unit coordinate blocks are unchanged.

Type I always is \(r\)-FCS. For every \(r\ge2\), every Type II\(_j\) also is \(r\)-FCS. For \(r=1\), Type II\(_j\) is \(1\)-FCS exactly when \(|\mathbb F|\ge3\) and \(j=l-1\). The types are genuinely different projective-equivalence classes: Type I has \(k\) support points, whereas Type II has \(k+1\); the cross index is determined by the multiplicity profile of the latter.

For the one-dimensional residual case \(l=1\), one below the maximum is \(n=k\); the full code \(\mathbb F^k\) is the unique class. For \(l=0\) one below the maximum length is inadmissible.

**Theorem B (exact non-common-flat maximum).** A full-character-spectrum system that is not common-flat exists over \(\mathbb F\) for ranks \(r,k\) if and only if
\[
 r\ge2,\qquad
 \big[l\ge3\ \text{ or }\ (l=2\ \text{and }|\mathbb F|=2)\big].
                                                               \tag{5}
\]
For every such parameter pair its largest possible length equals
\[
 \boxed{\qquad n_{\rm noncommon}=r+2^{l+1}-3.\qquad}           \tag{6}
\]
At that length the non-common-flat systems are exactly Type II\(_j\) of Theorem A with any \(j\) when \(|\mathbb F|=2\), and with \(j<l-1\) when \(|\mathbb F|\ge3\). All other allowed types are common-flat. In particular every \(r\)-FCS system at the unrestricted maximum length \(r+2^{l+1}-2\) is common-flat, in accordance with the previously known maximum-length recognition theorem [MZ].

## 3. Exact reduction to a residual interval-cover problem

Let \(C\) satisfy (1). In particular there is an \(r\)-dimensional subcode supported on exactly \(r\) coordinates. Permuting these coordinates to the first \(r\) positions, that subcode is the full subspace \(\mathbb F^r\oplus0\): its restriction to the first \(r\) coordinates is an injective map between two spaces of equal dimension. For every codeword, subtract the element of this subspace agreeing with its first \(r\) coordinates. It follows that
\[
 C=\mathbb F^r\oplus C',\qquad
 \dim C'=l=k-r,\qquad C'\le\mathbb F^N,\quad N=n-r.
                                                               \tag{7}
\]
The code \(C'\) is nondegenerate, since \(C\) is nondegenerate.

Consider an \(r\)-dimensional subcode \(U\le C\), and project it to \(C'\). Put \(D=\pi(U)\), \(t=\dim D\le\min(r,l)\). The kernel of this projection has dimension \(r-t\) in the first block, so the support of \(U\) on the first \(r\) coordinates has size \(s\) satisfying \(r-t\le s\le r\). The support on the remaining coordinates is exactly \(\operatorname{supp}(D)\). Thus
\[
 w(U)-r=w(D)+s-r\in[w(D)-t,w(D)].
\]
As \(w(U)-r\) takes every integer \(0,\ldots,N\), these intervals cover that range.

In fact the converse is exact. Given any subcode \(D\le C'\) of dimension \(t\le r\) and any \(0\le j\le t\), choose an \((r-t)\)-dimensional coordinate subspace \(K\) of the first block and a basis \(d_1,\ldots,d_t\) of \(D\). Span \(K\times0\) and \(t\) lifts of this basis whose first-block coordinates are distinct additional units for the first \(j\) lifts and zero for the others. The resulting \(r\)-dimensional subcode has first-block support \(r-t+j\) and residual support \(w(D)\). Hence it realizes \(w(U)-r=w(D)-t+j\). We obtain the exact equivalence
\[
 C\text{ is }r\text{-FCS}
 \quad\Longleftrightarrow\quad
 \bigcup_{\substack{D\le C'\\0\le\dim D\le r}}
 \big([w(D)-\dim D,w(D)]\cap\mathbb Z\big)
   =\{0,1,\ldots,N\}.
                                                               \tag{8}
\]
All intervals lie in this range because \(w(D)\ge\dim D\) and \(w(D)\le N\). The necessity direction is precisely the kind of reduction used in [He, Section 2, Lemma 2]; we give the converse for use in the structural proofs below.

## 4. Integer deficit in greedy support growth

Start with \(E=0\le C'\). At any step let \(a=\dim E\), \(b=w(E)\). If \(b<N\), the interval-cover property (8) supplies a subcode \(D\le C'\), dimension \(t\le r\), with
\[
 b+1\le w(D)\le b+1+t.                                       \tag{9}
\]
Since \(w(D)>b\), \(D\not\subseteq E\). Put \(E^+=E+D\) and \(d=\dim E^+-a\ge1\), so \(\dim(E\cap D)=t-d\). Write \(c=|\operatorname{supp}(E)\cap\operatorname{supp}(D)|\). We have \(c\ge w(E\cap D)\ge t-d\). Since the support of \(E+D\) is the union of the supports, its size \(b^+\) satisfies
\[
 b^+=b+w(D)-c\le2b+d+1,\qquad
 b^++2\le2^d(b+2).
                                                               \tag{10}
\]
The second inequality follows from
\(2^d(b+2)-(2b+d+3)=(2^d-2)b+2^{d+1}-d-3\ge0\) for all \(d\ge1\). This is the known greedy bound underlying [He, Lemma 2].

Define the nonnegative integer deficit
\[
 \Delta(E)=2^{a+1}-(b+2).
\]
It starts at zero. The inequalities in (10) show that it remains nonnegative and increases according to
\[
 \Delta(E^+)\ge 2^d\Delta(E)+(2^d-2)b+2^{d+1}-d-3.
                                                               \tag{11}
\]
The final slack is zero when \(d=1\), and at least three when \(d\ge2\). The process stops once \(b=N\), since rank increases at every step and full rank \(l\) has support all \(N\) coordinates. In particular \(N+2\le2^{l+1}\), recovering the known bound (2). We will use the exact integer slack, rather than merely this bound.

For the one-defect case \(N=2^{l+1}-3\) with \(l\ge2\), the final rank must equal \(l\): otherwise \(N+2\le2^{a+1}\le2^l\), impossible. Its final deficit equals \(1\). Because (11) doubles any positive previous deficit, and a jump \(d\ge2\) makes the immediate deficit at least three, **every step has \(d=1\) and every step before the last has deficit zero**. This conclusion holds for any legal choices of \(D\) in the greedy process.

There is no weight-one codeword in \(C'\). Otherwise its line \(D\) is a legal choice at the first step since its interval contains \(1\), giving \(a=1,b=1,\Delta=1\). As \(l\ge2\), another step is necessary, forcing final deficit at least two by (11). This is impossible.

Now consider any step before the last. Since all inequalities in (10) must be tight and \(d=1\), we have \(w(D)=b+1+t\) and \(c=w(E\cap D)=t-1\). If \(t>1\), the positive-dimensional subcode \(E\cap D\) has dimension equal to its support size, hence contains a weight-one word. This is impossible. Therefore \(t=1\), \(c=0\), and \(w(D)=b+2\). Each new basis vector has support disjoint from all earlier vectors, growing the support size by exactly \(b+2\). The penultimate \(E\) thus has dimension \(l-1\), disjoint repetition blocks of sizes
\[
 2,4,\ldots,2^{l-1},\qquad b=2^l-2.                           \tag{12}
\]

## 5. The last step forces one of two structural forms

In the final step let \(D,t,c\) be as above. Since \(d=1\) and \(N=2b+1\), (9) and support union show that for an integer \(\epsilon\ge0\)
\[
 w(D)=b+1+t-\epsilon,\qquad
 \epsilon+[c-(t-1)]=1.
                                                               \tag{13}
\]
The intersection \(E\cap D\) has dimension \(t-1\). Because of (12), any \(s\)-dimensional subcode of \(E\) has support at least
\(2+4+\cdots+2^s=2^{s+1}-2\): it must use at least \(s\) independent repetition coordinates. Thus
\[
 c-(t-1)\ \ge 2^t-2-(t-1)=2^t-t-1.
\]
When \(t\ge3\), the right-hand side is at least four, contradicting (13). So \(t=1\) or \(2\).

If \(t=1\), (13) says either \(c=0,\epsilon=1\) or \(c=1,\epsilon=0\). In the first case the final vector has support disjoint from (12), of size \(b+1=2^l-1\), giving Type I. In the second case it has exactly one coordinate of overlap with a previous block (say its \(j\)-th block) and outside support \(2^l-1\). Rescale the generator row and the coordinates by nonzero scalars so the overlapping coordinate is \(e_j+e_l\) and the old and new remaining block coordinates are normalized to basis points. This is exactly Type II\(_j\).

If \(t=2\), (13) and the lower support bound force \(\epsilon=0\), \(c=2\), and \(E\cap D\) the line on the first, length-two block: it has weight exactly two, the minimum possible in (12), achieved only there. The support intersection between \(E\) and \(D\) is precisely these two coordinates. Choose a generator of \(D\) outside \(E\), and subtract a scalar times the generator of \(E\cap D\) to set one of the two coordinates to zero. It then has either zero or one overlap with the length-two block. It generates the same sum \(E+D=C'\), and its outside support equals all \(N-b=2^l-1\) new coordinates. Thus it gives Type I or Type II\(_1\), respectively.

This proves necessity of the two forms in Theorem A over any field.

## 6. Every claimed type actually works

For Type I, the first \(l-1\) residual repetition blocks give every even ordinary codeword weight \(0,2,\ldots,2^l-2\), by binary subset sums. Their one-dimensional support intervals \([w-1,w]\) and the zero interval cover every integer through \(2^l-2\). With the last block active, the weights are \(2^l-1+s\), where \(s\) runs over the same even subset sums. Their intervals then cover the remainder up to \(N=2^{l+1}-3\), with no gap. Thus (8) holds using only subcodes of dimension zero or one, for every \(r\).

For Type II\(_j\), put
\[
 A=2^j,\qquad B=2^l,\qquad H=B/(2A)\ge1.
\]
The residual code is the direct sum of the other repetition blocks and a two-dimensional block \(J\) on the $j$-th and $l$-th basis coordinates, with multiplicities \(A-1,B-1,1\) on three distinct projective points. Its nonzero one-dimensional support weights include
\[
   A,\quad B,\quad B+A-2,
\]
from lines annihilating one of the three projective columns, and also the full block length \(B+A-1\) if and only if \(|\mathbb F|\ge3\) (a projective message can then avoid the three excluded lines). Its two-dimensional support weight is always \(B+A-1\).

The even subset sums of the other repetition blocks, with the $j$-th missing, are exactly
\[
 s=2Ah+2v,\qquad 0\le h<H,\quad 0\le v<A/2.                  \tag{14}
\]
Using \(J\) zero or a line of weight \(A\) together with any selected other blocks in a single codeword gives all even values \(0,2,\ldots,B-2\). Their dimension-one intervals cover all integers \(0,\ldots,B-2\).

For new high support weights, combine a line of \(J\) of weight \(B\) or \(B+A-2\) with any selected other blocks in the same codeword. For a fixed \(h\) in (14), their union gives the even weights
\[
 B+2Ah,\ B+2Ah+2,\ \ldots,\ B+2Ah+2A-4.
\]
Hence their dimension-one intervals cover
\[
 [B+2Ah-1,\ B+2Ah+2A-4]\cap\mathbb Z.                        \tag{15}
\]
Between this interval and the next one (if it exists), precisely two integers are unaccounted for:
\[
 g_1=B+2A(h+1)-3,\qquad g_2=B+2A(h+1)-2.                     \tag{16}
\]
After the last interval, only the first integer of this form remains, namely \(g_1=2B-3=N\).

Suppose \(r\ge2\). To realize \(g_1\), take the full two-dimensional block \(J\) and activate the repetition blocks with subset weight \(s=2Ah+A-2\). There is a dimension-two subcode with exactly this support: place the selected other repetition block coordinates nonzero in a lift of one of the two basis rows of \(J\), zero in the other. Its weight is \(B+A-1+s=g_1\), so its interval in (8) contains \(g_1\). To realize \(g_2\) when \(h+1<H\), take a line of \(J\) of weight \(B\) and, on the other blocks, an independent codeword of weight \(s=2A(h+1)>0\). Their disjoint direct sum has dimension two and weight \(B+2A(h+1)=g_2+2\); its interval contains \(g_2\). All gaps are filled, as required.

If \(r=1\), only dimension-one intervals may be used. When \(|\mathbb F|=2\), no line of the block \(J\) has full weight, so no residual codeword has full support \(N\); the value \(N\) is impossible. When \(|\mathbb F|\ge3\), the dimension-one full block weight \(B+A-1\) can be used with every \(s\) in (14), filling \(g_1\) in each group. It cannot fill \(g_2\) between groups: the largest weight in the preceding group is \(g_1=g_2-1\), and the smallest weight in the next group is \(g_2+2\), whose interval starts at \(g_2+1\). The other possible dimension-one weights are those already listed (including the low cases). There is such an internal gap precisely when \(H\ge2\), or \(j<l-1\). Thus \(r=1\) succeeds exactly when \(|\mathbb F|\ge3\) and \(H=1\), equivalently \(j=l-1\). This finishes the full classification.

The weighted-basis and cross support sizes stated in Theorem A follow immediately from (3)–(4). The cross multiplicity profile identifies the deleted power of two among the repeated basis points, so different \(j\)'s cannot be projectively equivalent. For \(j=1\) the old block and cross each have unit multiplicity but the point on the highest block and the other powers still distinguish this case. This establishes the classification up to projective equivalence.

## 7. Exact characterization of common-flat realizability

We first give an elementary structural criterion valid at any length.

**Lemma.** In the decomposition (7) of any \(r\)-FCS code \(C\), a common-flat realization exists if and only if the code \(\mathbb F\oplus C'\) is \(1\)-FCS. Equivalently the intervals from subcodes of \(C'\) of dimensions zero and one already cover \(\{0,\ldots,N\}\).

**Proof.** A coordinate column occurrence is a coloop if removing it lowers the rank of the entire spanning column family. It is a coloop if and only if the code contains the weight-one unit word on that coordinate: a linear functional can vanish on all the other columns while not vanishing on that one precisely in this case. All such coordinate units can be split off simultaneously from the code, by subtracting their coordinate components. Thus if there are \(c\) coloops, \(C\) is monomial-equivalent to \(\mathbb F^c\oplus C_{\rm core}\) where the latter has no coloops. In (7) at least \(r\) of the coloops have already been split off.

If a common flat \(\Lambda\) exists, it corresponds to a vector subspace of dimension \(k-r+1\) with exactly \(r-1\) column occurrences outside. These outside columns must have independent images in the quotient, whose dimension is \(r-1\): the images span because the system spans. Each of those occurrences is therefore a coloop in the entire system. Removing any \(r-1\) coloops from \(C\) leaves, up to monomial equivalence, the same shortened code \(\mathbb F^{c-r+1}\oplus C_{\rm core}\), hence \(\mathbb F\oplus C'\). The restriction of the column system to \(\Lambda\) spans it, as the source [LLL, Proposition 3.3] notes. All full characters are realized by its hyperplanes if and only if this remaining rank-\((k-r+1)\) system is \(1\)-FCS (complementary character weights are translated by \(r-1\)).

Conversely, if \(\mathbb F\oplus C'\) is \(1\)-FCS, choose as outside occurrences any \(r-1\) of the initially split unit coordinates in (7); the remaining columns span a flat of the required dimension. Its full hyperplane character spectrum gives the common-flat realization by the original direct-sum lifting [LLL, Proposition 3.2].

Finally, the ordinary nonzero codeword weights of \(\mathbb F\oplus C'\) are \(1\), all positive weights \(w\) of codewords of \(C'\), and their translates \(w+1\). These take every integer \(1,\ldots,N+1\) if and only if the reduced intervals \(\{0\}\) and \([w-1,w]\cap\mathbb Z\) from the nonzero lines in \(C'\) cover \(0,\ldots,N\). This proves the lemma. \(\square\)

By Section 6 and the lemma, at the one-defect length every Type I is common-flat and every Type II is common-flat exactly for \(|\mathbb F|\ge3,j=l-1\). Every other Type II supplies the asserted non-common-flat example, for \(r\ge2\).

At the unrestricted maximum length \(N=2^{l+1}-2\), the stronger results of [MZ] force the basis profile \(1^r,2,4,\ldots,2^l\). The residual repetition weights \(2,\ldots,2^l\) give ordinary one-dimensional intervals covering all \(0,\ldots,N\) (the nonzero weights are precisely the positive even integers through \(N\)). The lemma therefore shows that every maximum-length system is common-flat. Alternatively, our deficit argument (11) independently recovers this already known classification: every step must have \(d=1\) and zero slack, and the no-weight-one argument gives pairwise disjoint supports of sizes \(2,4,\ldots,2^l\). Together with the known threshold and the one-defect examples this proves the sharp maximum (6) wherever examples exist.

It remains to show that non-common-flat full-spectrum systems do not exist in the exceptional parameter regimes. When \(r=1\) the common flat is the entire projective space and the property is automatic. When \(l=0,1\), all subcodes of \(C'\) have dimension at most one, so (8) and the lemma again give the common-flat property.

Suppose \(l=2\) and \(|\mathbb F|\ge3\), with \(r\ge2\). In this case the only dimension-two residual subcode is \(C'\) itself. Its interval is \([N-2,N]\). If \(N\ge4\), the integer \(1\) must be realized by a dimension-one interval, hence some nonzero codeword of \(C'\) has weight at most two. A rank-two generator's columns thus have at least \(N-2\) occurrences on one projective point (the single point annihilated by that message). All other occurrences total at most two, so at most three distinct projective points occur. The projective line over a field with at least three elements has at least four points, and a message whose annihilator is unoccupied yields a full-support codeword of weight \(N\). Since \(C'\) has rank two there is at least one other occupied point, of multiplicity one or two; the corresponding message has weight \(N-1\) or \(N-2\). Together the dimension-one intervals from these weights cover \([N-2,N]\). All higher-dimensional contributions to (8) are therefore redundant, and the lemma again gives common-flat realizability.

If \(N=2,3\), the same conclusion follows directly: there are at most three occupied points, so a full-support message exists, and a nonzero message annihilating an occupied point has positive weight at most two. Their intervals, together with zero, cover \(0,\ldots,N\). A rank-two code cannot have \(N<2\).

This proves that every \(r\)-FCS system is common-flat in the exceptional cases, and completes Theorem B.

## 8. Exact finite-field diagnostic

A separate exhaustive implementation enumerated all row-reduced echelon subspaces of each candidate residual code, computed their support weights directly from the generator columns using exact finite-field addition and multiplication, and tested (8) for every residual projection cap r=1,...,l. It also tested the dimension-one interval criterion for a common-flat realization. The tested candidates comprise the weighted basis and every cross index in each rank, with extension fields represented by irreducible polynomial quotients. The full output is:

| q | Maximum residual rank | Candidate constructions | RREF subspaces | Exact support weights computed |
|---:|---:|---:|---:|---:|
| 2 | 6 | 20 | 3282 | 19126 |
| 3 | 5 | 14 | 2906 | 14250 |
| 4 | 5 | 14 | 12854 | 63638 |
| 5 | 4 | 9 | 1189 | 4679 |
| 7 | 4 | 9 | 3775 | 14967 |
| 8 | 4 | 9 | 6073 | 24125 |
| 9 | 4 | 9 | 9297 | 36983 |

All 84 candidate constructions, 39,376 RREF subspaces and 177,768 support-weight computations agreed with the stated sufficiency and common-flat classification. These are exact finite-field tests of the constructive part of the theorem; the necessity classification is the general argument in Sections 4–5. The accompanying replay is diagnostic.js, with output diagnostic.json.

## 9. References and exact novelty scope

- [HH] A. Haily and D. Harzalla, *On the automorphism group of distinct weight codes*, Intelligent Information Management **7** (2015), Theorem 4. https://file.scirp.org/pdf/IIM_2015032515385872.pdf . Binary maximum-length distinct-weight uniqueness is classical here.
- [LLL] S. Li, Y. Li and G. Luo, *Extremal character spectra of finite projective systems*, arXiv:2610.42006v1, 30 October 2026, https://arxiv.org/abs/2610.42006v1 . Definitions 1.1, Theorem 1.2(i), Proposition 3.2–3.3, Conjecture 1 and Problem 5.1 (Section 5). Their common-flat result concerns the threshold; our affirmative non-common-flat examples all lie below it.
- [He] Zixuan He, *The sharp full-character-spectrum bound in finite projective geometry*, WRS-P002425 v1, 3 December 2026, https://worldresearchstate.com/research/papers/WRS-P002425/v/1/paper.pdf . Theorem 1 resolves the general threshold and Lemma 2 provides the related subcode-cover and greedy-support argument. These antecedents are credited.
- [MZ] H. Ma and W. Zhang, *Recognizing extremal systems in Li, Li, and Luo's Problem 5.1 on full character spectra*, 26 December 2026, Zenodo DOI https://doi.org/10.5281/zenodo.25656215 , NextRxiv record https://nextrxiv.org/papers/NR-2026.1938 . Their actual Theorem 3 establishes the arbitrary-field recognition theorem at the exact maximum length, using only a small list of characters, and credits Ximing Wang's 30 November 2026 arbitrary-field solution as its predecessor. The review appearing on the same record explicitly asks about the length one below the maximum. We answer that restricted but complete structural problem and the distinct exact maximum for non-common-flat systems. No first-solution claim for the general bound or exact-maximum rigidity is made.

The argument is algebraic over arbitrary fields. It does not classify all feasible spectra at lengths further below maximum, determine intermediate maximum-spectrum thresholds for \(r>1\), or assert that all full-spectrum systems have a common-flat realization.
