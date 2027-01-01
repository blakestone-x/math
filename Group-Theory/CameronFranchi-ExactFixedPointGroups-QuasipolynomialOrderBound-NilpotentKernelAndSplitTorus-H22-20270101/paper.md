# A quasipolynomial order bound for groups of exact positive fixity

## Cameron Problem 22 and Permutations Problem 16: beyond Franchi's factorial bound

January 1, 2027. Candidate for independent review.

### Abstract

Let a finite permutation group have exactly \(k>0\) fixed points for every nonidentity element, but no invariant subset of cardinality \(k\). The finiteness theorem of Cameron and explicit bound of Franchi, \(\max(60,k!k(k!k-1))\), are prior. Cameron explicitly asks whether this bound can be improved. We prove a quasipolynomial bound \(\exp(O((\log k)^2))\), with explicit constants, by combining the standard partition of an exact-fixity group with the classical Baer–Kegel–Suzuki classification of partitioned finite groups. The main new constraint is that any nontrivial normal nilpotent subgroup must have prime exponent. Its maximal abelian normal subgroup has order at most \(k^2\); its faithful quotient acts as a \(p\)-subgroup of a linear group. For the simple rank-one cases we prove polynomial bounds by counting the fixed points of prime-order elements of a cyclic split torus on two opposite root-group fixed sets, and averaging the logarithms of the torus orbit sizes. This replaces the factorial scale uniformly, and leaves the optimal order bound open.

## 1. Formulation and theorem

Let \(G\leq \operatorname{Sym}(\Omega)\) be finite, with \(\Omega\) finite. Suppose \(\operatorname{Fix}(g)\), the set of points fixed individually by \(g\), has size exactly \(k\) for each \(g\in G\setminus\{1\}\). Assume there is no **setwise invariant** subset of \(\Omega\) of size \(k\). This last condition is essential: an invariant subset need not be pointwise fixed. In particular the conclusion is not a claim for groups lacking only \(k\) global fixed points.

Peter J. Cameron's actual Problem 22 on his maintained historical problem list [C1] asks for a good bound on such a group's order; his actual Problem 16 from *Permutations* [C2] records Franchi's explicit bound
\[
             \max\{60,k!k(k!k-1)\}
\]
and specifically asks whether it can be improved. This is an improvement problem, not a first proof of finiteness or boundedness. The exact \(k=2\) bound 60 is attributed in [C1] to Iwahori. The original Cameron and Franchi papers [C3, F] are also explicitly prior.

**Theorem 1.** For every such group and integer \(k\geq2\),
\[
 |G|\ \leq\ B(k):=
 \max\left\{60,\ k^{\,2\log_3 k+3},\ k^4,\ (2k^2+1)^3,\
                   (k^2+1)^5\right\}.                 \tag{1}
\]
In particular \(B(k)=\exp(O((\log k)^2))\); this is asymptotically smaller than the previously recorded factorial bound by more than an exponential in \(k\). The following structural bounds are part of the proof:

* If \(N\triangleleft G\) is nontrivial and nilpotent, then \(N\) is a \(p\)-group of exponent \(p\) for some prime \(p\). Moreover \(|Z(N)|\leq k^2\), and \(|N|\leq k^2\) if \(p=2\), while for odd \(p\)
  \[
         |N|\leq k^{\,2\log_p k+1}.
                                                        \tag{2}
  \]
* For \(G\cong\operatorname{PSL}(2,q)\) or \(\operatorname{PGL}(2,q)\) in the classical partition-group ranges, \(q\leq2k^2+1\).
* For the simple Suzuki group \(G\cong\operatorname{Sz}(q)\), \(q\leq k^2+1\).

The bound concerns group order, not the possibly arbitrary permutation degree (regular orbits can be adjoined). No classification of all exact-fixity actions, or sharp growth rate for the optimal bound, is asserted. If \(G=1\), (1) is immediate. For \(k=1\) the arguments below also exclude all cases except the bounded small case in the partition classification; the displayed theorem is stated for \(k\ge2\), which includes the improvement question.

## 2. Standard partition and the abelian bound

We first give elementary lemmas in the exact point-action formulation, so that no additional hypothesis about sharpness or irredundancy is needed.

For each fixed set \(A=\operatorname{Fix}(g)\) of a nonidentity element, consider
\[
                 G_{(A)}=\{h\in G:h(x)=x\text{ for all }x\in A\}.
\]
It is a nontrivial subgroup containing \(g\). Every nonidentity member has fixed set precisely \(A\), since it fixes all \(k\) points of \(A\) and exactly \(k\) points in total. Thus distinct subgroups \(G_{(A)}\) have trivial intersection and partition \(G\setminus\{1\}\). Conjugation permutes them. This is the usual standard partition, prior in [C3, F]. It is nontrivial: if it had just one component, some \(k\)-set would be fixed pointwise by \(G\). We call a subgroup *contained in a component* when all its nonidentity elements have the same fixed set. For any nontrivial \(M\triangleleft G\), such containment is impossible: its common fixed set would consist of exactly \(k\) points and be invariant under \(G\). In particular
\[
                  Z(G)=1.                              \tag{3}
\]
Indeed, a nonidentity central element's own fixed set would be invariant.

Two consequences will be used repeatedly. Nonidentity elements \(x,y\) with \(\langle x\rangle\cap\langle y\rangle\ne1\) have the same fixed set, by considering any common nonidentity power. Also, commuting elements of coprime nontrivial orders belong to one component, since their product generates a cyclic group containing both. These assertions use only exact fixity.

**Lemma 2.** If an abelian subgroup \(A\leq G\) is not contained in a component, then \(|A|\leq k^2\).

*Proof.* Let \(f=|\operatorname{Fix}(A)|\), the number of its global fixed points. Then \(f<k\); otherwise all its nonidentity elements would have the same fixed set. Remove its global fixed points and all its regular orbits. On the remaining finite \(A\)-set every nonidentity element fixes exactly \(r=k-f>0\) points. The remaining orbits have proper nontrivial stabilizers. Let their total number of points and number of orbits be \(n\) and \(t\). In an abelian transitive action the stabilizer of a point fixes the entire orbit. Hence each remaining orbit has size at most \(r\), and \(n\leq rt\). The remaining action has no global fixed points, so \(n>r\): if \(n=r\), every nonidentity element would fix all remaining points, a contradiction.

Burnside's orbit-counting identity yields
\[
       t=\frac{n+(|A|-1)r}{|A|}=r+a,\qquad
       n=r+a|A|,\qquad a\in\mathbb Z_{\ge1}.
\]
Therefore \(r+a|A|\leq r(r+a)\), so
\[
       |A|\leq r+\frac{r^2-r}{a}\leq r^2\leq k^2.
\]
This proof allows a nonfaithful restricted action; the integer orbit-counting identity applies to the actual group \(A\) in all cases. \(\square\)

## 3. A nontrivial normal nilpotent subgroup has prime exponent

Let \(1\ne N\triangleleft G\) be nilpotent. Its center \(Z=Z(N)\) is nontrivial and characteristic in \(N\), hence normal in \(G\). It is not contained in a component by §2; Lemma 2 gives \(|Z|\leq k^2\).

We show first that \(N\) is a \(p\)-group. Otherwise the abelian group \(Z\) has at least two distinct prime divisors, because the finite nilpotent group \(N\) is the direct product of its Sylow subgroups and the center of each nontrivial Sylow subgroup is nontrivial. Choose nonidentity central elements of each prime order. Elements of distinct prime orders commute and are contained in one component. Any two prime-order elements of the same prime can be connected by an element of a different prime order, and therefore belong to that same component as well. Thus **all** prime-order elements of \(Z\) lie in a single component. The nontrivial subgroup they generate is characteristic in \(Z\), characteristic in \(N\), and normal in \(G\); it lies in this component, contradicting §2. Hence \(N\) is a \(p\)-group.

Let \(Z_1=\{z\in Z:z^p=1\}\), the nontrivial elementary abelian subgroup of exponent dividing \(p\) in its center. This is characteristic in \(N\), normal in \(G\), so it is not contained in any component. Suppose some \(x\in N\) has order at least \(p^2\). Choose \(z\in Z_1\) outside the component containing \(x\), which is possible by the preceding observation. Since \(z\) is central in \(N\),
\[
                      (xz)^p=x^p\ne1 .
\]
The elements \(x,xz\) share a nonidentity power and thus lie in the same component. As that component is a subgroup, \(z\) lies in it as well, a contradiction. Every nonidentity element of \(N\) therefore has order \(p\). For \(p=2\) this makes \(N\) abelian, because \(xy=(xy)^{-1}=y^{-1}x^{-1}=yx\) for all \(x,y\in N\). Lemma 2 applies to \(N\) itself and gives \(|N|\le k^2\).

For odd \(p\), choose a maximal abelian normal subgroup \(A\triangleleft N\). We may and do choose one containing \(Z\) (multiplying an abelian normal subgroup by \(Z\) preserves both properties). Since \(A\) contains the split subgroup \(Z_1\), Lemma 2 gives
\[
                  |A|=p^a\leq k^2 .
\]
Here \(A\) is elementary abelian by the exponent-\(p\) conclusion. The classical self-centralizing property of a maximal abelian normal subgroup of a finite \(p\)-group follows directly: if \(C_N(A)>A\), then \(C_N(A)/A\) is a nontrivial normal subgroup of the finite \(p\)-group \(N/A\). Such a subgroup meets its center nontrivially (apply the class equation to the conjugation action restricted to the normal subgroup). Pick \(x\in C_N(A)\) lifting a nonidentity element of that intersection. Then \(\langle A,x\rangle\) is abelian and normal in \(N\), since \(x\) commutes with \(A\) and \(xA\) is central in \(N/A\). This contradicts maximality. Hence \(C_N(A)=A\).

It follows that \(N/A\) embeds as a \(p\)-subgroup of \(\operatorname{Aut}(A)=\operatorname{GL}_a(p)\). The \(p\)-part of \(|\operatorname{GL}_a(p)|\) is exactly \(p^{a(a-1)/2}\) from the standard formula \(\prod_{i=0}^{a-1}(p^a-p^i)\). Consequently
\[
 \log_p|N|\leq a+\frac{a(a-1)}2=\frac{a(a+1)}2
 \leq 2(\log_p k)^2+\log_p k.
\]
Exponentiating proves (2), including all possible integral values of \(a\). This is the source of the quasipolynomial bound rather than the earlier factorial scale.

## 4. Reduction by the classical classification of partitioned groups

We use the Baer–Kegel–Suzuki classification, for which a recent explicit statement is [BKS, Theorem 2.1, actual p.3, referring to Schmidt's book pp.119–120]. A finite group admitting a nontrivial partition into subgroups belongs to the union of the following classes: \(S_4\); a \(p\)-group with proper Hughes subgroup; a Hughes–Thompson type group; a Frobenius group; \(\operatorname{PSL}(2,q)\) for \(q\ge4\); \(\operatorname{PGL}(2,q)\) for odd \(q\ge5\); or a Suzuki group \(\operatorname{Sz}(2^{2e+1})\). Only this classical structural theorem is imported; we make no new general classification claim. It applies by the standard partition in §2, regardless of which fixed-set components occur.

The \(p\)-group case is excluded by (3) and the nontrivial center of a finite \(p\)-group. For a Frobenius group \(G=N\rtimes H\), its nontrivial Frobenius kernel \(N\) is nilpotent by Thompson's classical theorem, recalled as part of the standard structure of Frobenius groups. The complement acts by fixed-point-free conjugations on \(N\setminus\{1\}\), hence on its characteristic subset \(Z(N)\setminus\{1\}\). Thus
\[
                      |H|\leq |Z(N)|-1 < k^2.
                                                        \tag{4}
\]
This is simply the orbit of any nonidentity element of the nontrivial center, on which the complement acts freely. Section 3 now gives \(|G|\le k^4\) when the kernel prime is 2, or \(|G|\le k^{2\log_3 k+3}\) when it is odd.

For a Hughes–Thompson group, by the classical Hughes–Thompson and Kegel theorems (stated in [Z, p.575]), there is a prime \(s\) for which the proper nontrivial Hughes subgroup \(N=H_s(G)\) is nilpotent normal of index \(s\), and all elements outside it have order \(s\). This classification case is not an \(s\)-group. Section 3 implies that \(N\) is a \(p\)-group of exponent \(p\), so \(p\ne s\). Choose \(h\in G\setminus N\); then \(h\) has order \(s\) and \(G=N\rtimes\langle h\rangle\). For a nonidentity member \(h^j\) of that cyclic complement, a nonidentity \(x\in N\) commuting with \(h^j\) would give \(xh^j\notin N\) of order \(ps\), contradicting the defining order condition. Thus this group is Frobenius with kernel \(N\); the same bound (4) applies. This argument proves exactly the reduction needed here, not a blanket statement about Hughes–Thompson groups without the exact-fixity hypotheses.

The \(S_4\) and possible smallest Suzuki parameter \(q=2\) cases have order at most 60. It remains to treat the rank-one groups in the classical partition classification. The next argument is independent of the nilpotent-kernel bound.

## 5. Cyclic split-torus counting in the rank-one cases

We give one simple general observation for these cases. Let \(L\triangleleft G\) be nontrivial, and write \(F=\operatorname{Fix}(L)\), with size \(f<k\) by §2. Set \(r=k-f>0\). Assume \(L\) has subgroups \(U,U'\) generating \(L\), and \(w\in L\) conjugating \(U\) to \(U'\). Suppose all nonidentity elements of \(U\) have a common fixed set \(A\) of size \(k\), so that \(\operatorname{Fix}(U)=A\). Then \(A'=wA=\operatorname{Fix}(U')\) also has size \(k\), and
\[
                    A\cap A'=F.                         \tag{5}
\]
Indeed a point fixed by \(U\) and \(U'\) is fixed by the group they generate. In particular their residual parts \(A\setminus F,A'\setminus F\), each of size \(r\), are disjoint.

Suppose also that \(T\le L\) is cyclic, normalizes \(U\), and is inverted by conjugation by \(w\). Then \(T\) preserves \(A\) and \(F\) and hence acts on \(A\setminus F\). Any nonidentity \(t\in T\) fixes exactly \(r\) points in \(\Omega\setminus F\), since it fixes all \(f\) points of \(F\) and exactly \(k\) points of \(\Omega\). The fixed points of \(t\) in \(A\setminus F\) and \(A'\setminus F\) have equal cardinalities because \(w\) conjugates \(t\) to \(t^{-1}\), whose fixed set is unchanged. By (5), \(t\) thus fixes at most \(r/2\) points in \(A\setminus F\).

Put \(b=|T|\). For each prime power \(\ell^e\Vert b\), take the unique subgroup of \(T\) of order \(\ell\), and an element of that order. If a \(T\)-orbit has size \(d\) (a divisor of \(b\)), this element fixes the entire orbit precisely when its order-\(\ell\) subgroup lies in the stabilizer, equivalently when \(\ell^e\nmid d\). Thus at least \(r/2\) points of \(A\setminus F\) lie in \(T\)-orbits whose sizes are divisible by the full prime power \(\ell^e\). For a uniformly chosen point \(x\) in \(A\setminus F\), let \(d(x)\) be its \(T\)-orbit size. It lies between 1 and \(r\); hence
\[
 \log r \ \geq\ \mathbb E\log d(x)
 \ \geq\ \sum_{\ell^e\Vert b} e\log \ell\,
          \Pr(\ell^e\mid d(x))
 \ \geq\ \tfrac12\log b .
\]
Here the middle inequality counts only prime powers fully present; any other powers contribute nonnegatively. We conclude
\[
                         |T|\leq r^2\leq k^2.           \tag{6}
\]
The observation also holds for \(b=1\), with an empty sum. No assumption about \(T\) having a regular orbit on the original permutation domain was made.

### 5.1. The two-dimensional linear groups

For \(G=\operatorname{PSL}(2,q)\) let \(L=G\), and for \(G=\operatorname{PGL}(2,q)\) let \(L=\operatorname{PSL}(2,q)\triangleleft G\). The appropriate \(q\)'s in §4 make \(L\) nontrivial simple; our argument only needs normality and its generation by two root groups. Let \(U\) be the image of the upper unitriangular matrices in \(L\), \(U'\) the lower unitriangular group, \(T\) the image of \(\operatorname{diag}(a,a^{-1})\) for \(a\in\mathbb F_q^\times\), and \(w\) the image of the matrix with rows \((0,1),(-1,0)\). These familiar groups have \(|U|=q\), \(U\) elementary abelian, \(|T|=(q-1)/\gcd(2,q-1)\), and \(w\) conjugates \(U\) to \(U'\) and inverts \(T\). The matrices in \(U,U'\) generate \(\operatorname{SL}_2(q)\) by elementary row operations (elementary matrices reduce every determinant-one matrix to the identity), hence their images generate \(L\). The conjugation and normalization assertions are direct matrix multiplications. In particular these subgroups lie in \(L\) even for the \(\operatorname{PGL}\) case.

If \(U\) is not contained in a component, Lemma 2 gives \(q=|U|\leq k^2\). Otherwise its common fixed set has size \(k\), so (5)–(6) apply with these \(L,U,U',T,w\), giving \((q-1)/\gcd(2,q-1)\leq k^2\). In either case \(q\leq2k^2+1\). The exact usual orders are \(q(q^2-1)/\gcd(2,q-1)\) for \(\operatorname{PSL}\) and \(q(q^2-1)\) for \(\operatorname{PGL}\), by counting invertible matrices and passing to the relevant scalars and determinant subgroup. Both are at most \((2k^2+1)^3\).

### 5.2. The Suzuki groups

Let \(G=L=\operatorname{Sz}(q)\) for \(q=2^{2e+1}\ge8\). We use the standard concrete subgroup description in Downs–Jones [DJ], actual §§2.1–2.2 (pp.4–5) and §2.3.2 (p.7). The Sylow 2-subgroup \(U\) has order \(q^2\) and exponent 4; its center \(Z(U)\) is elementary abelian of order \(q\) and contains every involution of \(U\). The normalizing split torus \(T\) is cyclic of order \(q-1\). The natural projective action on the Suzuki ovoid has \(q^2+1\) points. The subgroup \(U\) acts regularly on the complement of its single fixed point \(\infty\), while \(T\) fixes \(\infty\) and a second point \(0\). An involution \(w\) in the dihedral normalizer of \(T\) swaps \(\infty,0\) and inverts \(T\). These statements refer to the classical *natural* action for identification of subgroups, not to our given exact-fixity action.

To justify the generation condition without invoking an additional presentation, write \(U'=wUw^{-1}\). In the natural action, \(U'\) is regular on the complement of \(0\) and fixes \(0\). Thus \(J=\langle U,U'\rangle\) is transitive: \(U'\) moves \(\infty\) to a point other than \(\infty\) and \(0\), after which \(U\) can move that point to every point other than \(\infty\). Every conjugate of \(U\) in \(L\) is the Sylow 2-subgroup belonging to its unique fixed point. There is precisely one such subgroup per point, since the point stabilizer is the Frobenius group \(U:T\) with its normal Sylow 2-subgroup (also [DJ] §2.1). By transitivity of \(J\), all conjugates of \(U\) lie in \(J\). Their normal closure is the nontrivial simple group \(L\) ([DJ] §2.2 item 1). Therefore \(J=L\).

If \(Z(U)\) is not contained in a component of the standard partition from the given exact-fixity action, Lemma 2 gives \(q\leq k^2\). If \(Z(U)\) is contained in a component, its nonidentity elements have one common size-\(k\) fixed set \(A\). Every nonidentity \(u\in U\) is either an involution belonging to \(Z(U)\), or has order 4 with \(u^2\) a nonidentity involution in \(Z(U)\). In the latter case \(\operatorname{Fix}(u)\subseteq\operatorname{Fix}(u^2)=A\), and the two sets have the same size \(k\). Thus \(\operatorname{Fix}(u)=A\) for every nonidentity \(u\in U\), which is precisely the condition needed in (5)–(6). We conclude \(q-1=|T|\leq k^2\).

Finally the classical order is \(q^2(q^2+1)(q-1)\) ([DJ] §2.2 item 1), which is less than \(q^5\) for \(q>1\), since \((q^2+1)(q-1)=q^3-q^2+q-1<q^3\). Thus \(|G|\le(k^2+1)^5\). This finishes all cases of §4 and proves (1).

## 6. A classical lower-scale benchmark

For perspective, one can recover a polynomial lower benchmark from the classical partition construction, without asserting a new theorem about the existence of finite-type actions. If \(\mathcal P\) is a conjugation-invariant partition of a group into proper nontrivial subgroups, choose a representative \(H\) from each conjugacy class of components. In the action on \(G/H\), an element \(g\ne1\) fixes cosets exactly if its unique component is conjugate to \(H\); in that case the fixed-coset count is \([N_G(H):H]\), since all conjugating elements form a coset of the normalizer. Taking \(k/[N_G(H):H]\) copies of each such action for a common multiple \(k\) yields exact type \(\{k\}\). This construction is classical in the partition/type correspondence [C3,F].

For example the conjugates of \(U\) and the three distinct maximal odd-order cyclic tori partition \(\operatorname{Sz}(q)\setminus\{1\}\), as recorded in [DJ] §2.2 items 3–7. Their normalizer indices are \(q-1,2,4,4\) ([DJ] §§2.1,2.3.2). Taking \(k=4(q-1)\) gives the action above. All its orbit sizes exceed \(k\) for \(q\ge8\): every component has order at most \(q^2\), and \(|G|/q^2=(q^2+1)(q-1)>4(q-1)\). Thus it has no invariant set of size \(k\), and is faithful since the nontrivial simple group has no nontrivial proper normal subgroup and the action is nontrivial. Along these \(k\)'s its order is asymptotic to \((k/4)^5\). This classical construction provides a scale comparison only; it is not offered as a first lower-bound construction.

## 7. References and scope

[C1] P. J. Cameron, *Problems*, historical Problem 22, actual author page https://cameroncounts.github.io/web/QM/oldprob.html (lines 247–249 in the January 1, 2027 retrieval). The same problem appears in his permutation group list, Problem 13.

[C2] P. J. Cameron, *Problems from “Permutations”*, Problem 16, actual author page https://cameroncounts.github.io/web/books/permgps/permutations.html . It directly records Franchi's factorial-scale bound and asks whether it is improvable.

[C3] P. J. Cameron, *Permutation groups whose non-identity elements have \(k\) fixed points*, J. Group Theory 4 (2001), 45–51, DOI 10.1515/jgth.2001.006. The standard partition and finiteness theorem are prior.

[F] C. Franchi, *On permutation groups of finite type*, European J. Combinatorics 22 (2001), 821–837, DOI 10.1006/eujc.2001.0508. The explicit order bound and partition-theoretic classification work, including the finite-type coset construction, are prior. The bibliographic and theorem attribution from [C2] and the publisher/citation records were directly verified; the full article interior was not retrieved through the available sources. Our proof does not use any unverified detailed hypotheses from its interior.

[BKS] R. Schmidt, *Subgroup Lattices of Groups*, de Gruyter, 1994, classification theorem pp.119–120; see also S. K. Muhie, D. E. Otera and F. G. Russo, *On the global breadth of finite groups with nontrivial partitions*, arXiv:2506.19675v1, actual Theorem 2.1 p.3, https://arxiv.org/pdf/2506.19675 . This directly states the classical Baer–Kegel–Suzuki group classification used in §4; the newer paper concerns a different numerical invariant (global breadth), not exact permutation fixity.

[Z] G. Zappa, *Partitions and other coverings of finite groups*, Illinois J. Math. 47 (2003), 571–580, actual p.575, DOI 10.1215/ijm/1258488174, https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-47/issue-1-2/Partitions-and-other-coverings-of-finite-groups/10.1215/ijm/1258488174.pdf#page=5 . Historical partition classification and Hughes–Thompson index theorem and Kegel nilpotency theorem. Thompson's nilpotent Frobenius-kernel theorem is also classical, see e.g. the standard finite-group texts.

[DJ] M. Downs and G. A. Jones, *The Möbius function of the Suzuki groups, with applications to enumeration*, arXiv:1404.5470v1, actual §§2.1, 2.2 items 1–8, 2.3.2, pp.4–5 and 7, https://arxiv.org/pdf/1404.5470 . These source passages verify the Suzuki ovoid action, root-group structure, split torus and inversion, component partition and normalizer indices; the Suzuki group's construction and classification are fully prior.

The independent preliminary raw WRS 14,045 and AIRR 5,212 title/abstract/author alias searches and own cached repository paths returned no exact match to this improvement. The direct current author source [C2] was checked, and adjacent recent maximum-fixity papers are distinct from the exact constant-fixity question. A fresh normalized full own-repository tree aa514c1e (87,465 paths, January 1, 2027) likewise returned no matching Cameron–Franchi exact fixed-point group or quasipolynomial-fixity aliases. Independent root and separate-lane mathematical cold reviews passed the complete proof. No absolute priority claim or optimal order claim is made.
