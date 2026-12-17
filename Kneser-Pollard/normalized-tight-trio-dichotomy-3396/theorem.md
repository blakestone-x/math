# A Kemperman dichotomy for normalized tight trios

**Scope.** [Grynkiewicz and Wang, §2.1 following (2.43)][GW] ask about structure beyond a numerical Pollard bound. For the aperiodic quotients in the [all-threshold model][Pair] we give a reduction to two alternatives: a completely described progression case, or a single partial subgroup slice in **each** coordinate. The subgroup in the second alternative is not asserted to be the same for all coordinates. The theorem extends a Kemperman dichotomy at parameter zero; it is not a full recursive structure theorem.

## 1. The quotient problem

Let \(G\) be a finite abelian group of order \(N\), and let \(A,B,C\) be nonempty proper subsets of sizes \(a,b,c\), each with trivial stabilizer. A degree at \(x\) in one coordinate is the number of pairs from the other two with sum \(-x\). Let \(T\) count the ordered zero-sum triples. Call this an **\(m\)-tight trio**, for an integer \(m\ge0\), if
\[
 a+b+c=N+2m+1,\qquad T=m(m+1),
\]
and in each coordinate the points of degree at most \(m\) are exactly the members (all other degrees are at least \(m+1\)).

This is precisely the normalized form of the model in [Pair, Theorem 2][Pair]. If its common exact period has order \(h\), pass to the quotient by that period and put \(m=M/h\). Degrees divide by \(h\), and the triple count divides by \(h^2\), since each quotient triple lifts to \(h^2\) triples. In the other direction, taking full inverse images of a tight trio through a finite kernel gives the model identities.

A set has the **single-slice property** if, for some nontrivial proper subgroup \(K<G\), exactly one \(K\)-coset is partially occupied and all others are full or empty. We allow there to be no full coset; this convention makes the property invariant under complementation.

**Theorem.** Suppose \(m\ge1\) and \(a,b,c\ge2m+1\). Then either

1. \(G\) is cyclic and the three coordinates are arithmetic progressions with one common generating difference \(d\); or
2. each of \(A,B,C\) has the single-slice property.

More precisely, if **any one** coordinate lacks the single-slice property, the first conclusion holds. In the first case, writing the initial points as \(\alpha,\beta,\gamma\) respectively with the same orientation \(d\), one has
\[
 \alpha+\beta+\gamma=(1-m)d .
\]
Conversely the specified progression data with the required sizes and this alignment give an \(m\)-tight trio.

A general tight trio reduces to this large-size regime or to \(m=0\) by repeatedly complementing the two coordinates opposite a small one, as explained next. This reduction preserves the single-slice property of each coordinate and the property of being a progression of generating difference \(d\).

## 2. A complement step

Each size is at least \(m+1\): take an absent point in an opposite coordinate and use its degree lower bound. Replacing \(B,C\) by their complements while retaining \(A\) gives an \(m'\)-tight trio with \(m'=a-m-1\). Indeed its size excess becomes \(2a-(2m+1)=2m'+1\), and
\[
 T'=T+a(N-b-c)=m(m+1)+a(a-2m-1)=m'(m'+1).
\]
The first degree function gains \(N-b-c=a-2m-1\); the second and third are replaced by \(a\) minus their previous values. Thus all degree tests and aperiodicity hold. If \(a<2m+1\) then \(0\le m'<m\), so repeated small-coordinate reductions terminate. When \(m=0\), the triple is a classical critical configuration: \(A+B=-(G\setminus C)\) has size \(a+b-1\), and the analogous equalities hold cyclically.

## 3. The integer lift of a transform

**Lemma.** Suppose \(A,B,C\) are an \(m\)-tight trio, \(C\) lacks the single-slice property and \(q=|A\cap B|\ge m+1\). Then
\[
 (P,Q,C)=(A\cup B,\ A\cap B,\ C)
\]
is itself an \(m\)-tight trio. Translates of the three inputs summing to zero may be chosen first, with \(q\) measured after translation.

**Proof.** Form \(G'=G\times\mathbb Z/2\mathbb Z\) and replace each coordinate by its full inverse image, using a superscript \(+\) for these sets. Write \(\Lambda=\{0\}\times\mathbb Z/2\mathbb Z\). Use the **integer** threshold \(t=2m+1\). The size excess doubles to \(2t\), the count becomes \(4m(m+1)\), and the defect is \(t^2-4m(m+1)=1\). The original lifted coordinates are the strict degree responses at \(t\), since degrees are doubled. The transformed trio \(P^+,Q^+,C^+\) still has positive defect: union/intersection preserves the size excess and can only decrease the count, by
\[
 r_{A,B}=r_{P,Q}+r_{A\setminus B,B\setminus A}.
\]
All transformed sizes exceed \(t\). Therefore [Pair, Theorem 2][Pair] gives the transformed model with common exact period \(H\) of order \(h\), total holes \(E\), outliers \(L\) and \(E+L<h\).

We have \(\Lambda\le H\). In fact for each actual transformed coordinate \(D\) and model coordinate \(D_0\), and any \(\lambda\in\Lambda\),
\[
 D_0\setminus(D_0+\lambda)
 \ \subseteq\ (D_0\setminus D)\ \cup\ ((D\setminus D_0)+\lambda),
\]
since \(D+\lambda=D\). The left side is \(H\)-periodic and its size is less than \(h\), so it is empty.

We use the intermediate conclusion of [the proper-transform proof, §§3 and 7][Proper], not just its final assertion about a nontrivial period. Its hypotheses hold: the initial lift has positive defect and exact responses, \(Q^+\) has size at least \(t\), the transformed model has just been obtained, and the smaller-group assertions follow from [Pair][Pair]. Thus \(C^+\) lies in its model coordinate and **at most one** of that coordinate's \(H\)-cosets is incomplete in \(C^+\). Also \(H\) is proper by [Proper, §3][Proper]. If \(H>\Lambda\), there must be an incomplete slice since the exact stabilizer of \(C^+\) is \(\Lambda\). Descending to \(G\) gives the single-slice property under \(H/\Lambda\), a contradiction.

Therefore \(h=2\). The model residue of \(t\) modulo \(h\) is one; \(L<1<2-E\) gives \(E=L=0\). The transformed lift is exactly its model, which has parameter \(M=2m\). Quotienting by \(\Lambda\) gives the desired \(m\)-tight trio. \(\square\)

## 4. Classifying an arbitrary fixed coordinate

We prove that if \(C\) lacks the single-slice property, it is a progression with generating difference. For induction allow \(m=0\) and impose
\[
 \min(a,b,c)\ge\max(2,2m+1).
\]
At \(m=0\), [Kemperman's theorem, as stated by Lev, Theorem 1, p. 318][Kemp] says that \(A+B\) is an arithmetic progression or quasi-periodic. Here \(A+B=-(G\setminus C)\) is aperiodic. A quasi-period would give a single partial slice in \(C\), which is excluded. A progression with nongenerating difference would be contained in a coset of a proper cyclic subgroup and likewise give a single partial slice, since the progression has size at least two and is aperiodic. Thus \(A+B\) has generating difference and so does \(C\).

For \(m\ge1\) induct first on \(m\), then on decreasing \(a^2+b^2+c^2\) for fixed \(m,G\). Assume \(a\ge b\). Some translate of \(B\) has overlap \(q\) with \(A\) satisfying \(1\le q<b\). Otherwise every nonempty overlap would contain the entire translate, implying \(x+(y'-y)\in A\) for every \(x\in A,\ y,y'\in B\); as \(b\ge2\), this contradicts aperiodicity of \(A\). Translate \(B\) accordingly and compensate in \(C\); its progression and single-slice properties are unchanged.

**Large overlap \(q\ge m+1\).** The lift lemma gives an \(m\)-tight trio \((P,Q,C)\). If \(q\ge2m+1\), its sum of squared sizes increases by \(2(a-q)(b-q)>0\), with all sizes still in range. Apply induction. If \(m+1\le q<2m+1\), complement the two coordinates opposite \(Q\). The resulting parameter is \(m'=q-m-1<m\). The three sizes are
\[
 q,\qquad N-|P|=c-2m-1+q\ge q,\qquad N-c=a+b-2m-1\ge2m+1.
\]
All are at least \(\max(2,2m'+1)\). The new third coordinate is the complement of \(C\), still without the single-slice property. By induction it is a progression of generating difference and hence so is \(C\).

**Small overlap \(1\le q\le m\).** First complement \(B,C\) while retaining \(A\), obtaining parameter \(m'=a-m-1\). For this trio, the overlap of the first two coordinates is \(|A\setminus B|=a-q\ge m'+1\). The third coordinate still lacks the single-slice property, so the lift lemma applies. The transformed trio is
\[
 \bigl(G\setminus(B\setminus A),\ A\setminus B,\ G\setminus C\bigr).
\]
Now complement opposite the middle coordinate. The resulting trio, up to exchange of the first two coordinates, is
\[
 (A\setminus B,\ B\setminus A,\ C),\qquad m''=(a-q)-m'-1=m-q .
\]
The two changed sizes are at least \(2m+1-q\ge\max(2,2m''+1)\); \(C\) is unchanged. This is a strict parameter reduction, so induction again finishes the proof for the fixed coordinate.

## 5. All three progressions

Suppose \(m\ge1\) and \(C\) is a progression with generating difference \(d\). The sequence \(r_{A,C}\) in cyclic order with stride \(d\) changes by at most one per step, since the moving interval loses and gains one site. The low labels \(r_{A,C}\le m\) are exactly \(-B\), and the sum of counts on them is \(T=m(m+1)\).

In a low run of length \(l\), each of its two neighboring high sites has count at least \(m+1\). Hence for \(j=1,\ldots,m\) at least \(\min(l,2(m+1-j))\) sites of the run have count at least \(j\), by the unit step bound from both ends. If the \(b\ge2m+1\) low sites formed more than one run, their total count of sites at level at least \(j\) would be strictly larger than \(2(m+1-j)\): either a run already reaches that length and another is nonempty, or all are shorter and their lengths sum to \(b\). Summing over \(j\) would exceed \(m(m+1)\). Thus \(B\) is one progression, and using \(r_{B,C}\) instead gives the same for \(A\).

Since \(a+b\le N\), the counts for these progressions give
\[
 \{r_{A,B}\ge m+1\}=\alpha+\beta+[m,a+b-2-m]d=-(G\setminus C),
\]
where integer intervals are taken inclusively. This forces \(\alpha+\beta+\gamma=(1-m)d\). Conversely that alignment, the size identity, and the same interval calculation in all three orientations give the exact degree tests. The two tails of the progression counts contribute \(2(1+\cdots+m)=m(m+1)\), and proper progressions of generating difference are aperiodic. This proves the theorem. \(\square\)

[GW]: https://arxiv.org/html/2601.17922v1#S2.SS1
[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md
[Proper]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/proper-transform.md
[Kemp]: https://www.numdam.org/article/AST_1999__258__317_0.pdf#page=3