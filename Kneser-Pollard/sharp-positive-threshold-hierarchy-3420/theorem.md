# A sharp hierarchy for all positive-defect Pollard levels of one pair

**Abstract.** For fixed finite summands in an abelian group, consider every threshold at which the ordinary Pollard bound fails. The exact stabilizers of those popular sumsets form one chain, recoverable by a common translation-distance function. If there are \(d\ge2\) distinct stabilizers, the largest has order at least \(3\cdot2^{d-1}\) and the input sizes sum to at least \(2^{d+1}\). Both estimates are sharp simultaneously. We classify all equality pairs for the second bound: the two summands are translates of the same alternating union of subgroup shells. We also give an inverse description of all positive levels by exact perturbation windows; it depends only on coset occupancies, not on the placement of errors inside those cosets.

## 1. Levels and completions

Let \(A,B\) be finite nonempty subsets of an abelian group \(G\), of sizes \(a,b\). Put \(r(z)=r_{A,B}(z)\), counting ordered representations, and for integers \(1\le t\le\min(a,b)\) put
\[
 S_t=\{z:r(z)\ge t\},\qquad
 D_t=t(a+b-t)-\sum_z\min(t,r(z)).
\]
Call \(t\) **active** if \(D_t>0\), and call \(H=\operatorname{Stab}(S_t)\) its period. We make no assertion that the same inverse description applies to \(D_t=0\).

Here is a consequence of [the all-threshold theorem][Pair]. At each active level \(S_t\ne\varnothing\); its period has finite order \(h\ge2\). There are sets \(U,V\) with **exact** period \(H\), and with \(M=mh\) for an integer \(m\ge0,\ u=t-M\),
\[
 \ell=|A\setminus U|+|B\setminus V|<u<h-\rho,\qquad
 \rho=|U\setminus A|+|V\setminus B|. \tag{1}
\]
The quotient data \((U/H,V/H;S_t/H)\) are a [tight pair][Tight] of order \(m\). In particular, writing \(X=S_t\), the filled representation counts are \(\ge M+h\) on \(X\) and \(\le M\) elsewhere. We call \(U,V\) the completion.

For clarity, in finite groups this is Theorem 2 and §7 of [Pair], with the third set exactly \(-(G\setminus X)\): divide the three degree cuts, size excess and outside count by \(h,h,h^2\), respectively, with the representation cut interpreted integrally after division. The full-output case gives \(U=V=G,\ m=0\) and a singleton quotient. For arbitrary groups the same conclusion follows in the final finite-quotient argument of [Pair]. Indeed each filled coset meets its original input since \(\rho<h\); the lifted sets therefore lie in \(A+H,B+H\). Enlarging the finite injectivity list there to include \(X-B-H,\ X-A-H\) and their unions with the two filled supports preserves input degree cuts: any translate meeting \(X\) is tested by its overlap as a difference multiplicity, and zero overlap gives degree at least \(M+h\) by the filled sizes. The input periods are exact also because any period of a filled summand stabilizes \(X\) by the filled representation cut.

## 2. The chain and its sharp bounds

Define, for \(x\in G\),
\[
 \Delta(x)=|(A+x)\setminus A|+|(B+x)\setminus B|.
\]

**Theorem.** Each active period of order \(h\) satisfies
\[
 H=\{x:\Delta(x)<h\}. \tag{2}
\]
Consequently the distinct active periods can be ordered by strict inclusion as \(H_1<\cdots<H_d\), of orders \(h_i\). If \(d\ge2\), then
\[
 h_d\ge3\cdot2^{d-1},\qquad a+b\ge2^{d+1}. \tag{3}
\]
Equality in the **size-sum** bound holds precisely as follows, allowing independent translations of the two inputs. Take a chain
\[
 h_1=2,\qquad h_i=3\cdot2^{i-1}\quad(2\le i\le d).
\]
Use \(A=B=P\), where
\[
 P=
 \begin{cases} H_1,&d\text{ odd},\\ H_2\setminus H_1,&d\text{ even}\end{cases}
 \ \cup\
 \bigcup_{\substack{3\le i\le d\\ i\equiv d\pmod2}}(H_i\setminus H_{i-1}). \tag{4}
\]
Every such pair attains both bounds. Equality only in the period-order bound is not asserted to force (4).

**Proof of (2).** For any finite sets \(Y,Z\), the quantities \(|(Y+x)\setminus Y|\) and \(|(Z+x)\setminus Z|\) differ by at most \(|Y\triangle Z|\), by writing each as half a symmetric difference and using the triangle inequality. Thus replacing \(A,B\) by the completion changes \(\Delta\) by at most
\[
 e=\ell+\rho=|A\triangle U|+|B\triangle V|\le h-2.
\]
For the completion this function vanishes on \(H\); off \(H\) both terms are nonzero multiples of \(h\), since both stabilizers are exact. This proves (2), even with a gap from \(e\) to \(2h-e\). Its sublevel sets are nested, regardless of the order of the thresholds.

**Proof of (3).** Choose one completion \(U_i,V_i\) for each distinct period, and let \(e_i\) be its total edit count. For consecutive periods both \(U_i\triangle U_{i+1}\) and \(V_i\triangle V_{i+1}\) are nonempty unions of \(H_i\)-cosets. Hence
\[
 2h_i\le e_i+e_{i+1}\le h_i+h_{i+1}-4. \tag{5}
\]
In particular \(h_2\ge6\), and further orders at least double. Also
\[
 a+b\ge 2h_d-e_d\ge h_d+2 \tag{6}
\]
by nonemptiness and periodicity. Unless \(h_d<2^{d+1}\) this proves the second bound strictly. In the remaining case \(h_2<8\), but \(7\) has no proper divisor \(\ge2\), so \(h_2=6\), forcing \(h_1=2\) by (5). Every further index is two, since even one index of three or more gives \(h_d\ge6\cdot3\cdot2^{d-3}>2^{d+1}\) when \(d\ge3\).

We claim that in this minimal-order chain, for each \(i\ge2\), the errors of **each** input relative to its completion are confined to a single \(H_i\)-coset, with exactly \(h_i/3\) errors per input. At \(i=1\) there are no errors. At \(i=2\), (5) forces \(e_2=4\); each change is a single \(H_1\)-coset, as required. Suppose the claim holds at \(i\), and put \(h=h_i\). The two completion differences together have size at most \(e_i+e_{i+1}<3h\), so each is exactly one \(H_i\)-coset. Flipping membership on such a coset changes the error count of that input from \(h/3\) to \(2h/3\) if it contains its old errors, or to \(4h/3\) if disjoint. The latter is impossible since even the smaller change on the other side would give \(e_{i+1}\ge2h\). Thus both changes occur on the exceptional cosets, proving the claim and the nesting of these cosets.

Now (6) gives \(a+b\ge4h_d/3=2^{d+1}\). Equality requires that each last completion be a single \(H_d\)-coset and every error there a deletion. Translate the two inputs separately so the original flipped \(H_1\)-coset in each is \(H_1\). Then every higher exceptional coset is centered at zero. On each transition \(i\to i+1\) both completions flip exactly \(H_i\). Starting from the top full \(H_d\), this determines both actual inputs by successive flips through \(H_{d-1},\ldots,H_2,H_1\). The result is (4).

**Sharpness and converse.** For (4) one has \(P=-P\), \(a=b=2h_d/3\). For \(2\le i\le d\) the only partial \(H_i\)-coset is \(H_i\), containing \(n_i=2h_i/3\) points if \(i\equiv d\pmod 2\), and \(n_i=h_i/3\) otherwise. Replace this slice by its majority status, full or empty, obtaining \(P_i\). This costs \(h_i/3\) edits. Its exact period is \(H_i\): if \(i<d\), \(H_{i+1}\) is now its unique partial \(H_{i+1}\)-coset and the slice there is a single \(H_i\)-coset, while \(P_d=H_d\). Likewise \(P\) itself has exact period \(H_1\), since its unique partial \(H_2\)-coset is a single \(H_1\)-coset or its complement there.

Write \(f(z)=|(P+z)\setminus P|\), so \(r_{P,P}(z)=a-f(z)\). Comparison with \(P_i\) gives \(f\le h_i/3\) on \(H_i\) and \(f\ge2h_i/3\) outside it. Thus at \(t_i=a-h_i/2\), a positive integer, \(S_{t_i}=H_i\). Moreover
\[
 \sum_{z\in H_i} f(z)=n_i(h_i-n_i)
\]
by counting ordered moves inside the only partial coset from an occupied point to an unoccupied one. Since \(\sum_z r(z)=a^2\),
\[
 D_{t_i}=-(a-t_i)^2+h_i(a-t_i)-n_i(h_i-n_i)=(h_i/6)^2>0.
\]
At \(t_1=a-1\), exact \(H_1\)-periodicity gives \(S_{t_1}=H_1\) since \(f\) is a positive multiple of two elsewhere; the same calculation with zero internal loss gives \(D_{t_1}=1\). These are \(d\) distinct periods and (3) precludes more. Chains of the required orders exist, for instance in cyclic groups of order \(3\cdot2^{d-1}\). \(\square\)

## 3. Inverse windows for arbitrary perturbations

Here is an exact way of recovering **all** active levels, including those at the same period. Start with a finite subgroup \(H\) of order \(h\ge2\) and the full inverse images \(U,V,X\) of any normalized tight pair of order \(m\) in \(G/H\). In particular
\[
 |U|+|V|-|X|=2M+h,\qquad
 \sum_{z\notin X}r_{U,V}(z)=M(M+h),\qquad M=mh.
\]
The input degrees counting sums outside \(X\) are \(\le M\) on the corresponding filled set and \(\ge M+h\) off it. The output and both inputs have exact period \(H\). Use arbitrary actual sets \(A,B\) with errors \(\ell,\rho\) from (1), and set
\[
 W=\sum_{z\notin X}r_{A,B}(z)-(M+\ell)(M+h-\rho). \tag{7}
\]
This is nonnegative. Indeed, deleting \(\rho\) holes removes at most \(M\rho\) outside pairs; each added outlier creates at least \(M+h-\rho\) outside pairs with surviving filled points of the other coordinate. This is also the slack in [the sharp stability identity, §2][Sharp].

**Window rule.** The thresholds obtained from this completion are exactly the integers \(t=M+u\) satisfying
\[
 \ell<u<h-\rho,\qquad (u-\ell)(h-\rho-u)>W. \tag{8}
\]
They form a possibly empty interval of consecutive integers symmetric under \(u\mapsto h+\ell-\rho-u\). At every such threshold
\[
 S_t=X,\qquad D_t=(u-\ell)(h-\rho-u)-W.
\]
Both (7) and (8) depend only on the counts of \(A,B\) in the \(H\)-cosets. In particular all placements with the same counts give the same window and defects there.

To see this, the first inequalities of (8) imply \(1\le t<\min(a,b)\) since both filled sets have at least \(M+h\) points. Starting from the filled representation bounds, actual counts on \(X\) are at least \(M+h-\rho>t\), and those off it at most \(M+\ell<t\), as every outlier gives at most one extra representation of a fixed sum. Thus
\[
 D_t=t(2M+h+\ell-\rho-t)-\sum_{z\notin X}r_{A,B}(z),
\]
which gives the rule and symmetry. Outside membership depends only on the sum of the coset labels. Conversely every active level arises by §1.

**Uniqueness and multiplicity.** For any active \(t\), \(H\) is determined by the actual \(S_t\), and (1) fixes \(M=h\lfloor t/h\rfloor\). The occupied cosets of \(U,V\) are exactly those with strictly more than \(u\) actual points in the respective input, since the others have fewer than \(u\). Hence distinct choices of the full model data do not yield overlapping active windows.

At a fixed \(H\) there are at most **two** different pairs \(U,V\) across all the windows. Indeed each pair is at combined symmetric-difference distance \(<h\) from \(A,B\). Two different candidates are thus at mutual distance \(<2h\), necessarily one whole coset in one tagged coordinate. Three binary membership patterns cannot differ pairwise in exactly one position. The bound two is sharp: take \(G=H\times\mathbb Z\) with \(|H|=5\), \(B=H\times\{0\}\), and \(A\) equal to \(B\) with two points added at height one. The counts at heights zero and one are five and two respectively, vanishing elsewhere. At \(t=1,3\) the defects are one and two, with the same period but first-coordinate completions having respectively two cosets and one. This bound counts completions, not the number of distinct values of \(m\) or of active thresholds.

[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md
[Sharp]: https://github.com/blakestone-x/math/blob/1a97e71cbfb7408bf96a29fbf4078fd1534152f4/Kneser-Pollard/equality-and-sharp-stability-3384/theorem.md
[Tight]: https://github.com/blakestone-x/math/blob/f4edf3dc8dd48959565880b5a37836211265ea06/Kneser-Pollard/tight-models-arbitrary-abelian-groups-3412/theorem.md
