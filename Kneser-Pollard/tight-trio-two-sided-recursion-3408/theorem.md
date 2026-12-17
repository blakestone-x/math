# Closing the recursion: the quotient is a second tight trio

The marked quotient test in [the common-slice theorem, §2](https://github.com/blakestone-x/math/blob/19a73a68a990eeb723d28940c8eb688e1f6195bc/Kneser-Pollard/common-subgroup-recursive-tight-trios-3403/theorem.md) can be replaced by another ordinary tight trio with a distinguished boundary triple. Thus **both** factors of a common-slice decomposition can be constructed recursively on smaller groups. One must allow a two-coordinate complement *away from the mark*: before this change the visible whole-coset sets need not themselves be tight.

## 1. Marked triples and orientations

Let \(Q\) be a finite abelian group of order \(n\ge2\). For subsets \(A,B,C\subseteq Q\setminus\{0\}\), write their sizes as \(a,b,c\), set \(D_A(x)=r_{B,C}(-x)\) cyclically, and let \(T\) count zero-sum triples. The **marked test** at an integer \(s\ge0\) is
\[
 a+b+c=n+2s-1,\qquad T=s(s-1),\qquad D_A(0)=D_B(0)=D_C(0)=s,
\]
together with the rule for every \(x\ne0\), and cyclically,
\[
 x\in A\quad\Longleftrightarrow\quad
 D_A(x)<s\quad\text{or}\quad [D_A(x)=s\ \text{and}\ -x\notin B\cup C].
 \tag{1}
\]
These are exactly the tests for the whole cosets; empty sets are permitted here. Write \(\widetilde B=(Q\setminus\{0\})\setminus B\), and similarly for other coordinates. The **four orientations** retain \(A,B,C\) or complement two coordinates by this operation.

An ordinary \(p\)-tight trio on \(Q\), \(p\ge0\), means nonempty proper aperiodic sets of size sum \(n+2p+1\), with \(T=p(p+1)\), in which membership in each coordinate is exactly the degree test \(D\le p\). A **boundary mark at zero** means zero is absent from all three and every \(D(0)=p+1\).

**Theorem.** The marked triples are exactly the four orientations of ordinary tight trios with a boundary mark at zero. More precisely:

* For a marked triple at \(s\), the orientation \((A,\widetilde B,\widetilde C)\) passes the marked test at \(a-s\), and similarly in the other two cases. At least one of the four orientations is an ordinary \((s'-1)\)-tight trio with boundary mark at zero, where \(s'\ge1\) is that orientation's marked parameter.
* Conversely every ordinary \(p\)-tight trio with a boundary mark at zero passes the marked test at \(p+1\), and therefore so do its other orientations at the adjusted parameters.

The ordinary trio need not be uniquely oriented. A boundary mark at a triple of points summing to zero is equivalent by translation to the convention used here.

## 2. Stability under changing orientation

The parameter \(s'=a-s\) is nonnegative since \(D_B(0)=s\). For the new triple \((A,\widetilde B,\widetilde C)\) the size excess is \(2s'-1\) and the degrees at zero are \(s'\), by direct counting. For \(x\ne0\) the new degrees satisfy
\[
 D'_A(x)=a-2s-1+D_A(x)+1_B(-x)+1_C(-x),\qquad
 D'_B(x)=a-D_B(x)-1_A(-x),
\]
with the corresponding formula for \(C\). These follow by removing the origin from each complemented set. Summing the first identity over \(A\) gives
\[
 T'=a(a-2s-1)+s(s-1)+2s=s'(s'-1),
\]
since \(|A\cap(-B)|=|A\cap(-C)|=s\).

For the first degree, let \(j=1_B(-x)+1_C(-x)\). Rule (1) after the change becomes \(D_A(x)+j<s+1\), or equality with \(j=2\); this is equivalent to (1) for \(j=0,1,2\). For the second degree the new rule is
\[
 D_B(x)+1_A(-x)>s,\quad\text{or equality with }-x\notin A,\ -x\in C.
\]
It states exactly that \(D_B(x)>s\), or \(D_B(x)=s\) with \(-x\in A\cup C\), the negation of the old membership rule. The third case is identical. This proves invariance of the test.

## 3. Four simultaneous estimates

In each orientation we construct a subgroup \(H\) of order \(h\) and three \(H\)-periodic subsets \(Y_A\subseteq A,\ Y_B\subseteq B,\ Y_C\subseteq C\), using the notation of that orientation. For
\[
 e_A=|A\setminus Y_A|,\qquad e_B=|B\setminus Y_B|,\qquad e_C=|C\setminus Y_C|,
\]
we will have
\[
 e_A+e_B+e_C=h-1, \tag{2}
\]
and no two errors in different coordinates sum to zero. If \(h=1\), the orientation will be ordinary tight with a boundary mark.

For \(s=0\), take \(H=Q\) and all three periodic subsets empty. The assertions follow from the size identity and the zero degrees at the mark. For \(s\ge1\), all three sizes are at least \(s\). Double every set by full inverse image in \(Q\times\mathbb Z/2\mathbb Z\) and use [the all-threshold model, Theorem 2][Pair] at the integer threshold \(t=2s-1\). The size excess is \(2t\), the triple count \(4s(s-1)\), and the defect is one. Every point outside an actual coordinate has degree at least \(2s\), by the marked rule and the degrees at zero. Since all points inside a model coordinate have actual degree below \(t\), the model coordinates are subsets of the actual ones.

The vertical subgroup of order two stabilizes each model coordinate. Indeed, translating a model set by the vertical flip changes it in one direction by at most its number of outliers in the actual set, less than the order of its period; that difference is itself periodic and must be empty. Descend the model to \(Q\), writing its coordinates as \(Y_A,Y_B,Y_C\), with exact common period \(H\) and parameter \(M\) (half the upstairs parameter). Thus
\[
 |Y_A|+|Y_B|+|Y_C|-n=2M+h,\qquad
 T(Y_A,Y_B,Y_C)=M(M+h).
\]
Outside these sets the model degrees are at least \(M+h>s-1/2\), since there are no holes. In particular this holds at zero, whose actual degrees are exactly \(s\); the model counts are no larger than the actual ones. Therefore \(M+h=s\), and every model degree at zero equals the actual degree there. This excludes any zero-sum pair using an error. The size identity gives (2). For \(h=1\) there are no errors, \(M=s-1\), and the model itself gives the required ordinary tight trio.

## 4. The smallest period has order one

Choose an orientation with smallest \(h\), calling its actual sets \(A,B,C\). Compare it with the orientation \((A,\widetilde B,\widetilde C)\), denoting the latter's parameters and subsets by primes. Write
\[
 Z_B=Q\setminus Y'_B,\qquad Z_C=Q\setminus Y'_C.
\]
These are **full** complements, periodic under \(H'\) and containing the origin. Then
\[
 Y_B\subseteq B\subseteq B\cup\{0\}\subseteq Z_B,\qquad
 |Z_B\setminus Y_B|=e_B+1+e'_B,
\]
and similarly for \(C\). The sum of these two difference sizes is \(h+h'-e_A-e'_A\), by (2).

Each difference has size at least \(h\). Indeed if \(H\subseteq Z_B\), then all of \(H\) lies outside \(Y_B\), which is periodic and omits zero. Otherwise \(Y_B\cap H'=\varnothing\): any point in this intersection would put its entire \(H\)-coset in \(Z_B\), and translating back by that point would put \(H\) in \(Z_B\). In this second case the difference contains \(H'\), of size \(h'\ge h\). The same argument works for \(C\).

If either \(Z_B\) or \(Z_C\) fails to contain \(H\), the two differences therefore have total size at least \(h+h'\). This forces \(e_A=0\). If both contain \(H\), take any \(x\in H\setminus\{0\}\). Either \(x\in B\) or \(-x\in C\), since otherwise \(x,-x\) would be two opposite errors in the primed orientation. Thus
\[
 h-1\le |B\cap H|+|C\cap H|\le e_B+e_C=h-1-e_A,
\]
again giving \(e_A=0\).

The same two comparisons retaining \(B\) and retaining \(C\) give \(e_B=e_C=0\). By (2), \(h=1\). Since \(n\ge2\), this was not the \(s=0\) construction, and §3 supplies the desired ordinary tight trio.

## 5. A boundary mark suffices

Start with a \(p\)-tight trio with boundary mark, writing \(s=p+1\). The only possible failure of the marked test is a nonzero \(x\) with \(D_A(x)=s\) and \(-x\notin B\cup C\), or a cyclic counterpart. In particular \(x\notin A\). Add \(0,x\) to \(A\) and \(0\) to each of \(B,C\). The new size excess is \(2s+3\). Each of the four added points contributes \(s\) triples with two old points. No triple has exactly two new points, by the missing origins and the assumption on \(-x\). There is just one all-new triple, \((0,0,0)\). Thus the count is
\[
 s(s-1)+4s+1=(s+1)(s+2)-1.
\]
At threshold \(s+1\) all sizes are at least the threshold and the defect is one. Yet the first coordinate's degree at zero is exactly \(s+1\), since the opposite sets have only acquired the pair \((0,0)\) there. This contradicts the strict degree gap of [Pair, Theorem 2][Pair]. Hence the test always holds. \(\square\)

## Consequence for the full construction

In a common slice \(K<G\), choose an ordinary tight trio in \(G/K\) with a boundary mark, orient it as above and let \(s\) be its resulting marked parameter. Use the three sets of that orientation for the whole cosets and insert any \(r\)-tight trio in \(K\) as the partial slices, \(0\le r<|K|\). The assembled parameter is \(m=s|K|+r\). The [composition rule](https://github.com/blakestone-x/math/blob/19a73a68a990eeb723d28940c8eb688e1f6195bc/Kneser-Pollard/common-subgroup-recursive-tight-trios-3403/theorem.md) proves sufficiency and the theorem here proves necessity. Both ordinary tight trios live in strictly smaller groups; small-coordinate complements and the singleton and progression bases proceed as in the main note.

[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md