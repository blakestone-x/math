# Inverse Pollard at zero defect in abelian groups

**Abstract.** For finite nonempty summands in an arbitrary abelian group we characterize equality in the untruncated-by-group-order Pollard bound, including the case where neither adjacent half-integer threshold has positive defect. The answer uses closed perturbation windows around normalized tight pairs in a quotient. The key is exclusion of a strict aperiodic tangent: when the truncated-sum graph is tangent to the quadratic bound away from a representation count, the common top level must be periodic. In particular if both adjacent levels are aperiodic, equality requires an exact normalized model, without errors.

For comparison [Nazarewicz, O'Brien, O'Neill and Staples, Theorem 3][NOOS] classify equality for the prime cyclic Pollard bound with the group-order cap. Their [§4(1), p. 14][Direction] suggests extending the inverse result to general finite abelian groups along Kneser-type lines. We address that research direction for **two summands**, not a formally stated conjecture or a classification of equality in the multisummand interval comparison. The description here uses the [positive-defect model][Pair] and the [recursive classification of normalized pairs][Tight]. We use the uncapped quadratic throughout and make no historical priority claim.

## 1. Statement

Let \(G\) be abelian, \(A,B\) finite nonempty of sizes \(a,b\). Write \(r(z)=r_{A,B}(z)\) for ordered sum representations, \(S_t=\{r\ge t\}\), and
\[
 D_t=t(a+b-t)-\sum_z\min(t,r(z)).
\]
For integer \(t=\min(a,b)\), \(D_t=0\) always. In the sequel
\[
 1\le t<\min(a,b),\qquad t\in\mathbb Z .
\]
If \(S_t\) is empty then \(D_t=-(a-t)(b-t)<0\). If \(S_t=G\), equality means \(a+b=|G|+t\); this size condition conversely forces \(S_t=G\). In a finite group, above this size threshold the capped Pollard bound is an automatic equality while \(D_t>0\).

A **normalized tight pair** of order \(m\ge0\) consists of finite nonempty aperiodic \(U',V',X'\) satisfying
\[
 |U'|+|V'|-|X'|=2m+1,\qquad
 \sum_{z\notin X'}r_{U',V'}(z)=m(m+1).
\]
Its cuts are \(X'=\{r_{U',V'}\ge m+1\}\), and \(U'\) consists exactly of the \(x\) with \(|(x+V')\setminus X'|\le m\), likewise for \(V'\). These data have an independent recursive description in [Tight].

**Theorem.** Equality \(D_t=0\) holds if and only if the following construction is possible. Take a finite subgroup \(H\le G\), possibly trivial, of order \(h\), and full inverse images \(U,V,X\) of an order-\(m\) normalized tight pair on \(G/H\). Put
\[
 M=mh,\quad u=t-M,\qquad
 \ell=|A\setminus U|+|B\setminus V|,\quad
 \rho=|U\setminus A|+|V\setminus B|.
\]
Require
\[
 \ell\le u\le h-\rho,\qquad
 W=(u-\ell)(h-\rho-u), \tag{1}
\]
where
\[
 W=\sum_{z\notin X}r_{A,B}(z)-(M+\ell)(M+h-\rho).
\]
The slack \(W\) can be computed entirely from coset occupancies. More explicitly, tag the two inputs and call removed points holes and added points outliers. For each first-input point put \(d_0(x)=|(x+V)\setminus X|\), and use \(U\) in the other coordinate. Equivalently \(W\) is the following sum of nonnegative integers:
\[
 \sum_{\rm holes}(M-d_0)+\sum_{\rm outliers}(d_0-M-h)
 +n_{\rm hh}+n_{\rm oo}+\ell\rho-n_{\rm oh}, \tag{2}
\]
where each \(n\) counts pairs across the two inputs summing outside \(X\), of the indicated types (outlier–hole allows either orientation). Thus (1) is a condition on the types, labels and numbers of edits; no internal placement constraints are necessary.

In the necessity direction one can take **\(X=S_t\) or \(X=S_{t+1}\)** and \(H=\operatorname{Stab}(X)\). More precisely:

* Unless \(S_t=S_{t+1}\) and \(|S_t|=a+b-2t\), one can require \(\ell+\rho<h\).
* In that exceptional tangent case \(X=S_t=S_{t+1}\) has nontrivial period.

Consequently if \(S_t,S_{t+1}\) are both nonempty and aperiodic, equality is equivalent to \((A,B;S_t)\) being normalized tight of order \(t-1\) or \((A,B;S_{t+1})\) being normalized tight of order \(t\).

**Sufficiency and the error test.** The model has filled counts at least \(M+h\) on \(X\) and at most \(M\) elsewhere. The edits therefore leave counts \(\ge t\) on \(X\), \(\le t\) off it, by the weak inequalities in (1). Hence
\[
 D_t=t(a+b-|X|-t)-\sum_{z\notin X}r_{A,B}(z)
     =(u-\ell)(h-\rho-u)-W.
\]
Identity (2) follows by expanding the outside count around the filled value \(M(M+h)\): the linear terms are the signed model degrees, with positive corrections for two holes or two outliers and negative corrections for mixed pairs. This is the same expansion as in [the positive-defect stability identity, §2][Sharp]. Nonnegativity uses the model cuts and \(n_{\rm oh}\le\ell\rho\). All tests are constant on cosets as claimed.

## 2. Positive models and a one-edit principle

In a finite group of order \(N\) use the trial-trio notation
\[
 \sigma=|A|+|B|+|C|-N,\quad T=\#\{(x,y,z)\in A\times B\times C:x+y+z=0\},
 \quad F_\theta=\theta(\sigma-\theta)-T.
\]
In each coordinate the degree at a point counts representations of its negative by the other two. Call a coordinate **strict at \(t\)** if degrees are \(<t\) inside and \(>t\) outside.

We use the [positive-defect theorem][Pair] at positive integral and half-integral \(\theta\). For trios of sizes at least \(\theta\) with \(F_\theta>0\), it gives nonempty proper model sets with common exact period \(H\) of order \(h\) and parameter \(M\) a nonnegative multiple of \(h\); the model has \(\sigma_0=2M+h,\ T_0=M(M+h)\), degrees \(\le M\) inside and \(\ge M+h\) outside. With \(E,L\) the total tagged holes and outliers,
\[
 L<\theta-M<h-E,\qquad T\ge (M+L)(\sigma-M-L). \tag{3}
\]
The actual degrees are \(\le M+L\) on model members, \(\ge M+h-E\) off the model. Thus there are no ties and an actual maximizing coordinate, meaning it includes all points of degree below \(\theta\) and excludes all above, is exactly its model coordinate.

For pairs in any abelian group, \(D_\theta>0\) and \(\theta\le\min(a,b)\) give \(U,V,X\) as in §1, \(X=\{r\ge\theta\}\) and \(\ell<\theta-M<h-\rho\). The quotient is normalized tight by Theorem 2 and §7 of [Pair]: in a finite group the third coordinate is exactly \(-(G\setminus X)\), with a singleton quotient for full output. For infinite groups the finite reduction there preserves the input degree cuts as well: \(U\subseteq A+H,\ V\subseteq B+H\) because fewer than \(h\) holes occur. Enlarge the finite injectivity list by \(X-B-H,\ X-A-H\); any nonzero overlap with \(X\) is a difference multiplicity on those lists, while zero overlap gives degree at least \(M+h\) by the filled sizes.

For half-integral thresholds take full inverse images under projection from \(G\times\mathbb Z/2\mathbb Z\) and use the integer threshold \(2\theta\); defects multiply by four. Every model set is invariant under the vertical flip: the actual set is invariant, so the one-sided change in the model is at most its own number of holes plus outliers, less than the period order upstairs, whereas that change is a union of whole period cosets. Descend the model, halving \(h,M,E,L\) and all degrees and dividing triple counts by four. This proves precisely the stated assertions, without assuming a fractional extension as an input.

Consider now a trio with \(\sigma=2t,\ T=t^2\), all sizes \(>t\), which is not strict in some coordinate. If a member has degree \(>t\), delete it; if a nonmember has degree \(<t\), add it. Either edit gives \(F_t>0\). For a point of degree \(t\), switch its membership and use \(\theta=t+\epsilon/2\), where \(\epsilon=1\) for addition and \(-1\) for deletion. The new excess is \(2t+\epsilon\), the count \(t^2+\epsilon t\), and \(F_\theta=1/4\). Sizes suffice in every case. The point now agrees with its model membership, since the opposite degree at it is unchanged. Undo the edit, retaining the same model. The original errors satisfy the weak inequalities
\[
 L\le t-M\le h-E. \tag{4}
\]
Indeed a reversed addition creates only a hole and a reversed deletion only an outlier; use integrality in (3). This is the **weak model** used in [the proper-transform step](strict-transform.md).

Moreover, if \(C\) was strict and the edit was in another coordinate, then \(C\) is still maximizing at the edited threshold: a degree moves by at most one and only in the direction of the edit. Thus it is exactly the model's third coordinate. If \(C\) is also aperiodic, \(h=1\) and (3) forces a half-integral threshold with no edited-trio errors. The edited trio is itself ordinary tight of order \(t\) after an addition or \(t-1\) after a deletion. Undoing the edit now produces a tie at \(t\) in \(C\) by the [boundary lemma](boundary.md), a contradiction. We conclude that **a strict aperiodic third coordinate forces all three coordinates strict** in this tangent situation.

## 3. Excluding a strict aperiodic tangent

**Proposition.** In a finite abelian group there is no trio of excess \(2t\) and count \(t^2\), at a positive integer \(t\), with nonempty proper aperiodic third coordinate \(C\) strict at \(t\).

Choose a counterexample minimizing the group order, then \(t\), then maximizing the sum of squared sizes. An omitted third-coordinate point gives \(a,b>t\); the count on members gives \(c=|C|>t\) and excludes \(t=1\). By §2 all coordinates are strict. Each is aperiodic: a period of one input would preserve the third degree cut. None is full since a full input would give constant third degrees.

If \(a<2t\), retain \(A\) and complement \(B,C\) in the whole group. This preserves aperiodicity and strictness with parameter \(j=a-t\in[1,t-1]\): the first degree changes by \(a-2t\), and the other degrees \(d\) become \(a-d\). The excess becomes \(2j\) and the count \(a(a-2t)+t^2=j^2\), a contradiction. Thus all sizes are at least \(2t\), permuting coordinates as needed.

If two coordinates admit a translated overlap of size strictly above \(t\) but below both sizes, relabel them \(A,B\) and choose translations summing to zero to realize the overlap. Take \(P=A\cup B,\ Q=A\cap B\). The transformed excess is \(2t\), its count at most \(t^2\) by the union–intersection identity, and all sizes are \(>t\). If its count is smaller, (3) gives a weak model. At equal count the transformed trio cannot be entirely strict: otherwise the same \(C\) and a strictly larger sum of squared sizes contradict extremality. Thus §2 gives a weak model also in this case. The [proper-transform step](strict-transform.md) gives a contradiction, using the proposition only for strictly smaller groups.

## 4. No proper overlap above the threshold

It remains to treat the case in which **every** pair of coordinates has all translated overlaps at most \(t\) or equal to the smaller size. Order \(a\ge b\ge c\ge2t\), put \(X=-(G\setminus C)\) and abbreviate \(r=r_{A,B}\). Thus
\[
 |X|=a+b-2t,\quad r>t\text{ on }X,\quad r<t\text{ off }X,\quad
 \sum_{z\notin X}r(z)=t^2 .
\]

### The full shifts

Put \(J=\{x:x+B\subseteq A\},\ v=a-|J|,\ s=b-t\). For \(z\in X\), there are \(a-r(z)\) points of \(A\) and \(b-r(z)\) points of \(B\) unused in representations of \(z\). For a fixed \(x\in J\), every unused point \(y\in B\) gives an unused \(x+y\in A\): if \(z-x-y\in B\), then \(z-y\in A\). Pairs so obtained determine their shift \(x\). Hence
\[
 |J|s^2=|J|\sum_{z\in X}(b-r(z))
 \le\sum_{z\in X}(a-r(z))(b-r(z)).
\]
The energy identity, by counting equal sums as equal differences, gives
\[
 \sum_z r(z)^2=\sum_x |A\cap(x+B)|^2\le tab+bs|J|.
\]
Expanding the preceding unmatched-pair bound, then using Cauchy–Schwarz and \(c\le b\), gives
\[
 \frac{t^4}{b}\le\sum_{z\notin X}r(z)^2
 \le (a+b)t^2-abt+ts|J|=t\big[t^2+s(t-v)\big].
\]
Consequently \(v\le t+t^2/b\le3t/2<2t\), and \(J\ne\varnothing\).

Write \(A_0=J+B,\ K=\operatorname{Stab}(A_0),\ k=|K|,\ B_0=B+K\), and
\[
 m=|B_0|/k,\quad e=|B_0|-b,\qquad d=|A\setminus A_0|.
\]
We have \(A_0\subseteq A,\ J+K=J\). By Kneser's addition theorem, \(|A_0|\ge |J|+(m-1)k\). Strict inequality would add at least \(k\), contradicting \(v<b\). Thus
\[
 v=(m-1)k+d,\quad d+e<k. \tag{5}
\]

If \(k=1\), then \(v=b-1\), forcing \(t=2,\ b=c=4\) by the bound on \(v\). This small possibility is impossible. Indeed \(r_{B,C}\) exceeds two at exactly \(N-a=4\) points, with total there \(16-4=12\), giving value three on those points. The remaining four representations are single ones by strictness in \(A\). The energy is \(40\). Yet the \(B,C\) overlaps have sizes at most two except for at most one full overlap by aperiodicity, so energy \(40=2\cdot16+4(4-2)\) requires a full overlap. Thus \(C\) is a translate of \(B\), and at most four sums could have odd counts, by pairing the off-diagonal representations of \(B+B\). Here eight do. This proves \(k>1\), hence \(d,e>0\) by aperiodicity.

### Eliminating several cosets

We detail the weak-threshold variant of [Pair, §5][Pair]. Suppose \(m\ge2\), and use bars for quotient images modulo \(K\). The shifts \(z\notin\bar J\), with \(p_z=|\overline{A_0}\cap(z+\overline{B_0})|\), satisfy
\[
 n=\frac{N-|J|}{k}=\frac{b+c-2t+v}{k}<2m,\qquad
 \sum_{z\notin\bar J}p_z=m(m-1),\qquad kp_z-e\le t .
\]
The sum follows by subtracting the full shifts in \(\bar J\) and using (5); every other lift has actual overlap at most \(t\). As \(2t\le mk-e,\ e<k\), we have \(p_z\le\lfloor m/2\rfloor\). An odd \(m\) would give at most \((2m-1)(m-1)/2<m(m-1)\).

Let \(m=2l,\ t=lk-u_0\); thus \(0<e\le2u_0,\ d+2u_0<k\) by \(v<2t\). Call the shifts with \(p_z=l\) saturated and let \(R\) count the others outside \(\bar J\). We have \(2m-2\le n\le2m-1\); \(R=0\) if \(n=2m-2\), and otherwise \(R\le l\) by summing the shortfalls from \(l\).

Charge a shift for each hole in \(B_0\setminus B\) sent into \(A_0\), a number independent of the lift. Total charge outside \(\bar J\) is \((m-1)e\) by (5). At a saturated shift the charge is at least \(u_0\) plus the actual overlap on \(A\setminus A_0\), for every lift. Average over the \(k\) lifts. Each of the \(d\) extra points of \(A\) has \(m\) candidate shifts sending an occupied \(B_0\)-coset onto its coset, all outside \(\bar J\); at least \(m-R\) are saturated, and their summed average overlap is at least \(m-R-e/k\), since each coset misses just its own hole fraction. Thus
\[
 (n-R)u_0+(m-R-e/k)d\le(m-1)e.
\]
For \(n=2m-2\) this contradicts \(d>0,\ e\le2u_0\). For \(n=2m-1\), a saturated shift gives \(\delta=e-u_0\ge0\). Using \(c\le b\) in the formula for \(n\) gives \(d\ge2\delta\), so \(2e\le d+2u_0<k\). Substitution yields
\[
 (m-R)u_0+(m+1-2R-2e/k)\delta\le0,
\]
impossible since \(u_0>0,\ 2R\le m,\ 2e<k\).

### The single coset

Now \(B\) lies in one \(K\)-coset, \(A_0=J+B\) has size \(|J|\), and \(A_1=A\setminus A_0\) has size \(v\). On \(A_0+B\) there are \(b\) representations, all with first term in \(A_0\), since \(A_0\) is \(K\)-periodic. Elsewhere only \(A_1\) contributes. If \(v\le t\), strictness gives \(X=A_0+B\), contradicting aperiodicity. Thus \(j=v-t\) lies in \([1,t-1]\). Put \(Y=X\setminus(A_0+B)\), of size \(b+v-2t>0\). This lies in just one \(K\)-coset, since each point requires more than \(t\) elements of \(A_1\) in one coset and \(v<2t\). Every period of \(Y\) belongs to \(K\) and hence stabilizes \(X\); thus \(Y\) is aperiodic.

The trio \(A_1,B,-(G\setminus Y)\) has excess \(2t\), count \(t^2\) and strict third coordinate. Complement the latter two sets as in §3. This gives excess \(2j\), count \(j^2\) and strict nonempty proper aperiodic third coordinate \(-Y\), contradicting minimality of \(t\). This proves the proposition. \(\square\)

**Corollary.** No finite trio of excess \(2t\) and count \(t^2\) has all three coordinates nonempty proper and strict. Indeed use the exact period \(H\) of the third; the other two inherit it by their degree cuts. With \(h=|H|\) we have \(h^2\mid t^2\) by the count, so \(h\mid t\). Pass to the quotient, obtaining the excluded proposition at \(t/h\).

## 5. Returning to the equality pair

Suppose \(D_t=0\). Both \(S_t,S_{t+1}\) are nonempty since otherwise \(\sum\min(t,r)=ab>t(a+b-t)\). Directly,
\[
 D_{t-1/2}=\tfrac12(|S_t|-a-b+2t)-\tfrac14,\qquad
 D_{t+1/2}=\tfrac12(a+b-2t-|S_{t+1}|)-\tfrac14.
\]
Since \(S_{t+1}\subseteq S_t\), at least one is positive unless \(S_t=S_{t+1}\) has size \(a+b-2t\). A positive half-step gives the required model by §2, with \(\ell+\rho<h\); the strict inequalities at that half-step imply \(\ell\le u\le h-\rho\) by integrality. Section 1's identity then gives (1).

In the remaining case put \(X=S_t=S_{t+1}\). Its size gives \(a+b-|X|=2t\) and \(D_t=0\) gives outside count \(t^2\). In a finite group \(C=-(G\setminus X)\) is strict, nonempty and proper. The proposition gives a nontrivial period of \(X\). By the corollary one of the two input coordinates is not strict for the cut counting sums outside \(X\).

These conclusions hold for arbitrary \(G\). Work in the subgroup generated by \(A,B\), which contains every period of nonempty \(X\). If infinite, reduce the free coordinates of this finitely generated subgroup modulo a sufficiently large prime, preserving injectivity on the union of
\[
 A,\ B,\ X,\ A+B,\ X-B,\ X-A,\ X-X,\ X+X-X.
\]
Counts, excess and outside count persist. The input cuts transfer exactly since a translate meeting \(X\) is tested by its overlap as a difference multiplicity, and zero overlap gives degree \(b\) or \(a\), strictly above \(t\). Any period of the image of \(X\) lifts to a difference in \(X-X\), which is a period by injectivity on \(X\cup(X+X-X)\). Thus the finite conclusions apply. Restriction did not change the input cuts outside the generated subgroup, where overlap is zero.

Apply the one-point correction from §2 directly to the non-strict input of \(A,B\), keeping \(X\) fixed. If an input member has outside degree \(>t\), delete it; if a nonmember has outside degree \(<t\), add it, using \(\theta=t\) in both cases. At an outside degree equal to \(t\), switch membership and take \(\theta=t+\epsilon/2\) as before. For edited inputs the expression
\[
 \theta(a_{\rm new}+b_{\rm new}-|X|-\theta)
 -\sum_{z\notin X} r_{\rm new}(z)
\]
is positive by exactly the arithmetic of §2. It equals the edited \(D_\theta\), since \(r>t\) on \(X\) and \(r<t\) elsewhere before the edit, and each count moves by at most one in the edit direction. In case of a tie at \(\theta\) either output choice would have given this value; positivity in fact forbids ties at \(\theta\) by the strict filled bounds. Hence the edited model's high set is exactly \(X\).

The changed point now agrees with its model membership: its outside degree is unchanged by the edit, and is strictly on the edited side of the threshold. Actual outside degrees in a positive pair model separate the model inputs strictly at \(\theta\), since the model degrees are at most \(M\) or at least \(M+h\) and the opposite input changes cost at most \(\ell\) upward or \(\rho\) downward. Undo the edit as in (4). This proves the weak inequalities in (1), and the slack identity supplies the equality there.

Finally when both adjacent levels are aperiodic, the tangent case is impossible. In the half-step branch \(h=1,\ \ell+\rho<h\) forces no edits; the two half-steps give precisely the two orders in the theorem. The converse follows directly from (1). \(\square\)

**Example of the tangent case.** In \(G=\mathbb Z/8\mathbb Z\) put \(H=\{0,2,4,6\}\), \(A=H\), \(B=\{0,2,4,1\}\), \(t=2\). The counts are three on \(H\) and one outside, so \(S_t=S_{t+1}=H\), \(D_t=0\), and both adjacent half-step defects are negative. Thus the tangent branch is needed.

[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md
[Sharp]: https://github.com/blakestone-x/math/blob/1a97e71cbfb7408bf96a29fbf4078fd1534152f4/Kneser-Pollard/equality-and-sharp-stability-3384/theorem.md
[Tight]: https://github.com/blakestone-x/math/blob/f4edf3dc8dd48959565880b5a37836211265ea06/Kneser-Pollard/tight-models-arbitrary-abelian-groups-3412/theorem.md
[NOOS]: https://www.impan.pl/shop/en/publication/transaction/download/product/82135#page=2

[Direction]: https://www.impan.pl/shop/en/publication/transaction/download/product/82135#page=14
