# Rigidity for three independently chosen planar digit systems

**Abstract.** We describe all asymptotically optimal triples of planar transversals. The three systems share a single integer grid up to a vanishing proportion of errors. Their origins can differ, but their translations must be compatible with addition.

## 1. Statement

Let \(b\to\infty\) through integers \(b\ge2\), and let \(X_1,X_2,X_3\) each contain one point of \(\mathbb Z^2\) per residue modulo \(b\mathbb Z^2\). Use the **zero-sum convention**
\[
 T(X_1,X_2,X_3)=\#\{(x_1,x_2,x_3)\in X_1\times X_2\times X_3:x_1+x_2+x_3=0\}.
\]
Thus for the original input-input-output formulation one negates the output system first. For \(p=(x,y)\) write \(z(p)=(2x-y,2y-x,-x-y)\). Define
\[
 D_b=\{p\in\mathbb Z^2:-b\le z_1(p)<b,\ -b<z_i(p)\le b\ (i=2,3)\}.
\]

**Theorem.** We have \(T(X_1,X_2,X_3)/b^4\to7/12\) if and only if there exist a common integer \(2\times2\) matrix \(M\) and integer translation vectors \(a_i\), all allowed to depend on \(b\), with
\[
 \gcd(\det M,b)=1,\qquad a_1+a_2+a_3=0,\qquad
 \sum_i |X_i\triangle (a_i+M D_b)|=o(b^2).
\]
The compatible translations are part of the assertion. Equivalently, in input-input-output notation the output translation is the sum of the two input translations; changing the sign of the reference hexagon alters only \(O(b)\) boundary points. No exact finite-base classification is asserted here.

We use the [mixed bound][Mix] (Mix), the [one-system inverse theorem][Rig] (Rig), and the [continuous bound][Cont] (Cont). In particular Mix gives the sharp limiting value. The reverse implication follows from the hexagon lower bound there: the common matrix is injective over the integers, compatible translations preserve zero sums, and fixing one position leaves at most \(b^2\) choices for the two other positions of a triple of digits. Thus \(o(b^2)\) edits cost \(o(b^4)\) triples.

For necessity we may pass to subsequences: otherwise there would be a sequence on which every choice of matrix and compatible translation vectors has total error bounded below by a fixed positive multiple of \(b^2\).

## 2. Recovering the three projected profiles

Start with the input-input-output systems \(X_1,X_2,-X_3\); until the end of this section the relation is addition to the third slot. Put \(n=b^2\). We summarize the equality consequences of [Mix, §§5–6][Mix]. The simultaneous affine descent there gives systems \(Y_i\) with distinct residues in each, total deleted proportion \(s=\sum_i(1-|Y_i|/n)<0.02\), and normalized retained count at least \(7/12-o(1)-s/60\) when divided by \(n^2\). Indeed the first-crossing comparison has fixed positive margin. The bounded-order exclusion is unchanged since the constants in (10) there also give strict margins. The sign triple after fractional completion has average at least \(4/9-o(1)\), so [Mix, §3][Mix] supplies a common additive projection
\[
 \chi:\mathbb Z^2\longrightarrow\mathbb Z/m\mathbb Z,\qquad
 m\mid 2b,\quad m\ {\rm even},\quad m\to\infty
\]
onto this cyclic group. Its rows \(Y_{i,j}=\{y\in Y_i:\chi(y)=j\}\) have profiles
\[
 B_{i,j}=m|Y_{i,j}|/n,\qquad
 A_{i,j}=B_{i,j}+(2-B_{i,j}-B_{i,j+m/2})/2.
\]
Thus \(0\le B_{i,j}\le A_{i,j}\le2\), opposite \(A\)-heights sum to two, and the mean over the three profiles of the first Fourier coefficient moduli exceeds \(0.525\) by a fixed positive margin.

Write \(\psi\) for the centered three-interval integral as in Mix and \(L(A)=\mathbb E_{j,l}\psi(A_{1,j},A_{2,l},A_{3,j+l})\), and likewise for \(B\). By the chain, completion and compactification bounds in [Mix, §6][Mix],
\[
 7/12-s/60-o(1)\le L(B)+o(1)\le L(A)-0.22s+o(1)
 \le7/12-0.22s+o(1).
\]
Therefore \(s=o(1)\), and the normalized retained count, \(L(B)\), and \(L(A)\) all tend to \(7/12\). The ignored \(m^2/(4n^2)\) error tends to zero.

On a limiting compactification let \(A_i^0(t)\) be the mean height of slot \(i\) over first coordinate \(t\in\mathbb T\) as in [Mix, §6][Mix]. All inequalities from the conditional fiber bound through the profile optimization in [Mix, §2][Mix] are equalities. In particular the three rearranged profiles coincide: equality in (4) there forces each deviation to vanish. Indeed for a deviation the bound
\(\int_0^1 U^2\le\tfrac12\int_0^1(1-t^2)u^2\)
is strictly smaller than \(\tfrac12\int_0^1u^2\) unless \(u=0\) almost everywhere, and then the remaining square forces \(v=0\) as well, in the notation of that proof. For the common profile the strict diagonal bound when \(\int_0^1 g(t/3)\,dt>0\) and the negative square when it is zero in [Cont, §5][Cont] force
\[
 (A_i^0)^*(t)=2f(2\|t\|_{\mathbb T}),\qquad
 f(x)=\min(1,(2-3|x|)_+). \tag{1}
\]
Here the star denotes symmetric decreasing rearrangement on the circle, and \(\|t\|_{\mathbb T}\) is distance to zero.

### Unrearranging different slots

Put \(E_{i,u}=\{t:A_i^0(t)>2u\}\), \(0<u<1\), of measure \((2-u)/3\). Equality in horizontal rearrangement gives equality in the circle Riesz–Sobolev inequality for
\[
 (E_{1,u},E_{2,v},E_{3,u+v})\quad(u,v>0,\ u+v<1),
 \qquad
 (E_{1,u},E_{2,v},E_{3,u-v})\quad(0<v<u<1)
\]
for almost every pair in the indicated regions. This follows by integrating the nonnegative deficits at signed vertical heights, exactly as in [Rig, §2][Rig]. All measures are strictly between \(1/3\) and \(2/3\), giving strict triangle inequalities and sum less than two. [Christ–Iliopoulou, Theorem 1.3][CI] gives compatibly centered parallel rank-one Bohr sets for almost every such triple.

These sets are arc preimages under multiplication by a common positive integer, recovered from each nontrivial set as its first positive nonzero Fourier frequency. The integer is common to almost all levels of all three slots: for almost every pair \(u,u'\) in slot 1 use a common \(v<1-\max(u,u')\) in slot 2 in the plus triples. Then almost every slot-2 level is covered, and almost every slot-3 level by writing it as \(u+v\) and using Fubini. Since at least one \(A_i^0\) has nonzero first Fourier coefficient by the average modulus bound, integration of its level indicators forces this common integer to be one.

Let \(c_i(u)\) be the arc center, recoverable measurably by the first Fourier phase. Comparing the two identities for \(0<v<u,\ u+v<1\) gives
\[
 c_3(u+v)=c_1(u)+c_2(v)=c_3(u-v).
\]
The map \((u,v)\mapsto(u+v,u-v)\) covers the ordered pairs \(0<t<s<1\) in the order \((s,t)\) with nonsingular Jacobian. Thus \(c_3\) is constant almost everywhere. The plus identity, comparing \(u,u'\) at common \(v\) as above, forces \(c_1,c_2\) constant as well. We obtain centers \(\theta_i\in\mathbb T\) with \(\theta_1+\theta_2=\theta_3\) and
\[
 A_i^0(t)=2f(2\|t-\theta_i\|_{\mathbb T})\quad\text{a.e.} \tag{2}
\]

### Eliminating hidden fluctuations

The conditional height law of slot \(i\) over \(t\), averaging over the kernel of the first projection, is deterministic wherever the mean in (2) is zero or two. For almost every \(t\) where it is intermediate, there is a positive-length choice of the other index putting the other two coordinates in their open plateaus of height two. Indeed after subtracting the compatible centers, one has \(\|t\|_{\mathbb T}<1/3\) and each plateau has radius \(1/6\); this works whether the given slot is input or output. Equality of the fiber bounds holds almost everywhere because their gaps integrate to zero. With the other heights fixed at two, it yields equality of the mean of \(\psi(a,2,2)=2a-a^2/4\) with its value at the mean. Hence the variance vanishes. This argument includes the output slot: conditioning on the two first coordinates, the sum of the two independent uniform kernel variables is uniform.

The functions in (2) have continuous versions. Weak convergence of the joint laws and \(\mathbb E_j(A_{i,j}-B_{i,j})=o(1)\) therefore give convergence in mean absolute error of the discrete heights to the indicated profiles. Choose integer vectors \(t_1,t_2\) with \(\chi(t_i)\) nearest to \(m\theta_i\) modulo \(m\), put \(t_3=t_1+t_2\), and translate \(Y_i\) by \(-t_i\). Now negate the third system, returning to the zero-sum convention. Retain the notation \(Y_i,Y_{i,j}\) for these recentered systems and rows. Writing \(N=2n/m\), we have
\[
 \frac1m\sum_j\left|\frac{|Y_{i,j}|}{N}-f(2\|j/m\|_{\mathbb T})\right|=o(1)
 \quad (i=1,2,3). \tag{3}
\]
Also, except on \(o(m^2)\) triples \(j_1+j_2+j_3=0\) modulo \(m\),
\[
 T(Y_{1,j_1},Y_{2,j_2},Y_{3,j_3})
 =\psi(|Y_{1,j_1}|,|Y_{2,j_2}|,|Y_{3,j_3}|)+o(N^2). \tag{4}
\]
Indeed the chain upper bound is \(\psi+1/4\) for each triple. Its nonnegative gaps total \(o(n^2)\), by convergence to equality of \(L(B)\) before recentering. These estimates use uniform errors outside the indicated exceptional sets by choosing thresholds tending slowly to zero.

## 3. Recovering a common arithmetic grid

Use the three-set inverse lemma of [Rig, §3][Rig]: if three finite subsets of \(\mathbb Z^2\) have sizes \((1+o(1))N\) and at least \((3/4-o(1))N^2\) additive triples, the target is \(o(N)\)-close to a vector arithmetic progression of length \((1+o(1))N\). In zero-sum notation this applies to every slot, by negating the chosen target. Choose a good triple from (3)–(4) with all indices in the central plateau \(|j|\le m/6\), using centered indices; there are \(\gg m^2\) such triples before exceptions. All three sizes are \((1+o(1))N\), and \(\psi(N,N,N)=3N^2/4\). Each progression meets any one system in at most \(b\) points by reduction modulo \(b\). Since \(N=(2b/m)b\) is a positive integer multiple of \(b\), we get \(m=2b\), \(N=b\) eventually.

Set \(P=\lfloor b/3\rfloor\), \(I=[-P,P]\cap\mathbb Z\). Each plateau index has \(\gg b\) ways to complete it to a zero-sum triple of indices in \(I\). Thus all but \(o(b)\) rows of each slot in \(I\) differ in \(o(b)\) points from an arithmetic progression of length \(b\), adjusting its length by \(o(b)\) if needed. As in [Rig, §4][Rig], the qualitative inverse lemma applies uniformly on the good cases by the subsequence criterion.

For all but \(o(b^2)\) triples with indices in \(I\) summing to zero the three steps agree up to sign. Otherwise two length-\(b\) progressions with different steps up to sign would intersect in at most \(b/2+1\) points after any translation or reflection: nonparallel lines intersect at most once, and on the same line the least common multiple of distinct primitive step multiples is at least twice the smaller one. Fixing the third slot would contradict (4) after the \(o(b^2)\) cost of the replacements. In the middle third of \(I\) any two indices in different slots complete to a triple in \(I\). Thus the step classes of independent uniform indices there agree with probability \(1-o(1)\). In particular each distribution has an atom of mass \(1-o(1)\), and these atoms agree. Since each index in \(I\) has \(\gg b\) partners in that middle third with the third index also in \(I\), a common oriented step \(v\ne0\) works in all but \(o(b)\) rows of each slot on \(I\).

Choose middle progression terms \(c^a_j\in\mathbb Z^2\) for slot \(a\) and row \(j\), arbitrary on exceptions. Write \(u\approx w\) when \(u-w=kv\) for an integer \(k=o(b)\). This notation is used for families with uniform error, and only a bounded number of such errors will be combined. By triangular representation weights, as in [Rig, (5)][Rig],
\[
 c^1_i+c^2_j+c^3_k\approx0
 \quad\text{for all but }o(b^2)\text{ triples } i+j+k=0,\quad i,j,k\in I . \tag{5}
\]
Indeed if the total is not in \(\mathbb Zv\) there are no progression triples, and a displacement of at least \(\epsilon b\) steps loses \(\gg_\epsilon b^2\) from the central count, contrary to (4).

### A common slope with three intercepts

Let \(R=\lfloor P/8\rfloor\). For each \(|h|\le2R\) consider the differences
\[
 D^a_h(x)=c^a_{x+h}-c^a_x,\qquad x\in[-2R,2R]\cap\mathbb Z .
\]
For any two distinct slots \(a,d\), \(D^a_h(x)\approx D^d_h(y)\) except on \(o(b^2)\) pairs \(x,y\), uniformly in \(h\). Indeed apply (5) at the pairs \((x+h,y)\) and \((x,y+h)\) with the same remaining index \(-x-y-h\); for fixed \(h\) each map into triples is injective and all indices lie in \(I\). By averaging there is an integer vector \(g_h\) with \(D^a_h(x)\approx g_h\) off \(o(b)\) exceptional \(x\) in each of the three slots, uniformly in \(h\). Take a reference difference in slot 1 agreeing with almost all in slots 2 and 3, then compare almost all differences in slot 1 via a common good difference in slot 2.

For \(|i|,|j|,|i+j|\le R\) telescope the three differences with starting points \(x,x+i,x\), \(x\in[-R,R]\), avoiding the three exceptional sets in a fixed slot. This gives \(g_i+g_j\approx g_{i+j}\) **uniformly**. Modulo \(\mathbb Zv\) the identity is exact, so \(g_j=jp+k_j v\) with \(p=g_1\), \(k_j\in\mathbb Z\), for \(|j|\le R\). As in [Rig, §4][Rig], put \(\sigma=k_R/R\), \(q_j=k_j-\sigma j\). Then \(q_R=0\) and the \(q_j\) have uniform additive error \(o(b)\). On \(0,\ldots,R-1\) the same holds for sums modulo \(R\), since for \(i+j\ge R\) one can split \(j=(R-i)+(i+j-R)\). Averaging over the second index in this cyclic group shows \(q_i=o(b)\) uniformly. The same follows on negative indices by adding opposites.

For each slot and almost every pair \(x,y\in[-R/2,R/2]\cap\mathbb Z\) in the sense of \(o(b^2)\) exceptions,
\[
 c^a_y-c^a_x\approx g_{y-x}.
\]
This follows by summing the exceptional bounds over \(h=y-x\). Fix a good reference \(x\) separately for each slot by averaging. Taking \(a'_a=c^a_x-xp-\lfloor\sigma x\rfloor v\) for that reference gives
\[
 c^a_j=a'_a+jp+l^a_jv,\qquad l^a_j\in\mathbb Z,\qquad
 l^a_j=\sigma j+o(b) \tag{6}
\]
except on \(o(b)\) indices in this interval. By one good zero-sum triple in (5), \(\sum_a a'_a\approx0\). Subtract that sum from \(a'_3\) and adjust its coefficients in (6), obtaining \(\sum a'_a=0\) exactly. Now (6) extends to \(I\) outside \(o(b)\) indices per slot. Enlarge the interval by factors \(3/2\), truncating at \(I\); each new index has \(\gg b\) completions by two old indices, so all but \(o(b)\) have a good completion in (5) with both other slots already controlled. Only a bounded number of enlargements is needed.

Adjacent actual points on a good approximating progression show \(\chi(v)=0\); hence \(\chi(c^a_j)=j\) on good rows. Two consecutive good indices in (6) imply \(\chi(p)=1\), then \(\chi(a'_a)=0\) for each slot. Modulo \(b\) the resulting linear functional on \((\mathbb Z/b)^2\) is onto \(\mathbb Z/b\), with kernel of size \(b\). In this kernel \(v\) has order at least \(b-o(b)\) by the distinct residues on a good progression, so its order is exactly \(b\) since it divides \(b\). Therefore \(p,v\) are a basis modulo \(b\).

## 4. Outer rows and completion

The predicted row in slot \(a\), for centered indices \(-b\le j<b\), is
\[
 \{a'_a+jp+kv:k\in\mathbb Z,\ |k-\sigma j|\le b f(j/b)/2\}
 \quad (|j|\le 2b/3)
\]
and empty otherwise. These rows have total symmetric difference \(o(b^2)\) from the actual rows in that slot. The plateau follows from (6), and the region outside the support from (3). For \(P<|j|\le(2/3-\epsilon)b\), \(\epsilon>0\) fixed, there are \(\gg_\epsilon b\) completions by plateau indices in the two other slots. Off \(o(b)\) target indices take a good completion with (4), (6), both input progressions available and target size \(bf(j/b)+o(b)\). Their negated sum line has the predicted intercept and center up to \(o(b)\) steps since the intercepts sum to zero. As in [Rig, §5][Rig], the triangular representation weights on this line force the target to be \(o(b)\)-close to the central interval of its size. Indeed the central count is \(\psi(b,b,|Y_{a,j}|)+O(b)\); a fixed positive proportion of \(b\) misplaced points loses \(\gg b^2\), by considering missing terms a fixed positive proportion of \(b\) in from the ends. The omitted edge bands cost \(O(\epsilon b^2+b)\) as row sizes are at most \(b\) by the opposite-row condition, and one lets \(\epsilon\downarrow0\).

In any one slot choose \(0.45b\le j\le0.55b\) with both \(j,j-b\) having \(o(b)\) errors. Modulo \(b\) the predicted rows lie on the same cyclic line with complementary lengths up to \(O(1)\), both between \(0.35b-O(1)\) and \(0.65b+O(1)\). Their overlap must be \(o(b)\) since actual residues are distinct. Thus \(\|\sigma-1/2\|_{\mathbb T}=o(1)\): any subsequential limits of the scaled intervals are complementary arcs of positive lengths with antipodal centers, and their center difference is \(\sigma\) modulo one. Absorb the integer adjustment into the common \(p\) by adding an integer multiple of \(v\), and replace the remaining slope by \(1/2\) at \(o(b)\) cost per row. This gives the desired approximation by \(a'_a+[p\ v]D_b\): the closed hexagon has precisely those section lengths and slope, with boundary choices affecting \(O(b)\) points.

Undoing the initial translations preserves the zero-sum condition on intercepts. Each inverse affine descent likewise adds compatible translations and multiplies the common matrix by an integer matrix of determinant \(\pm2\). For even \(b\) no descent starts, since every index-two coset contains half of each original system. For odd \(b\) these matrices are invertible modulo \(b\). Restoring the \(o(b^2)\) deleted points finishes the proof. \(\square\)

[Mix]: https://github.com/blakestone-x/math/blob/2dc5a124d62ad3827f84b1f1e6f388a7be59d4ab/Kneser-Pollard/sharp-mixed-planar-carries-3462/theorem.md
[Rig]: https://github.com/blakestone-x/math/blob/84d68d13f830d0937eb456e90de13f65994f1949/Kneser-Pollard/asymptotic-rigidity-planar-discrete-carries-3460/theorem.md
[Cont]: https://github.com/blakestone-x/math/blob/91a0fd43f097cf2837b600c762ce1261d8bbc87a/Kneser-Pollard/sharp-unrestricted-continuous-carries-3449/theorem.md
[CI]: https://arxiv.org/pdf/1808.08368#page=4
