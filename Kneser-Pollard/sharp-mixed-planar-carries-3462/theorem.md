# A mixed planar carries inequality: independent input and output systems

**Abstract.** Allow the two inputs and the output of addition to use three independently chosen digit systems. Even with this freedom the sharp limiting probability of no carry in the plane is \(7/12\). We also prove the sharp inequality for three arbitrary measurable lattice fundamental domains. The new ingredients are a mixed profile inequality which contracts the variance of three rearranged profiles, and a common-direction Fourier estimate that tolerates independent phases and bounded-order obstructions.

## 1. Statement and conventions

For three digit sets \(X_1,X_2,X_3\subset\mathbb Z^2\), each a complete set of representatives modulo \(b\mathbb Z^2\), write
\[
 N(X_1,X_2,X_3)=\#\{(x,y)\in X_1\times X_2:x+y\in X_3\}.
\]
Addition is in the integer lattice. For three measurable fundamental domains \(F_1,F_2,F_3\) for \(\mathbb Z^2\) in \(\mathbb R^2\), up to null sets, put
\[
 P(F_1,F_2,F_3)=\int_{F_1}\int_{F_2}1_{F_3}(x+y)\,dy\,dx .
\]

**Theorem.**
\[
 \sup_{F_1,F_2,F_3} P(F_1,F_2,F_3)=\frac7{12},\qquad
 \lim_{b\to\infty}\max_{X_1,X_2,X_3}\frac{N(X_1,X_2,X_3)}{b^4}=\frac7{12}.
\]
Here \(b\) runs through all positive integer bases \(b\ge 2\). The continuous supremum is attained. By simultaneous linear change of coordinates the continuous assertion applies to any common full-rank planar lattice, with the probability normalized by the square of its covolume.

This extends the same-system problem of [Diaconis–Shao–Soundararajan, §7][DSS]. The matching lower bounds use the same hexagon in all slots, as in [the continuous theorem, §6][Cont] and [the discrete limit, §6][Disc]. We will use specific lemmas and constructions from those proofs, denoted Cont and Disc respectively. No exact mixed finite-base formula is asserted here.

On a compact group with Haar probability write \(T(a_1,a_2,a_3)=\int a_1(x)a_2(y)a_3(x+y)\,dx\,dy\). A hat denotes a Fourier coefficient with the negative exponential convention. Write \(\psi(a,d,c)\) for the area of pairs in centered real intervals of lengths \(a,d\) whose sum is in a centered interval of length \(c\). It is symmetric in its three arguments and homogeneous of degree two.

## 2. A mixed profile bound

Let \(A_i:\mathbb T\to[0,2]\), \(1\le i\le3\), be measurable functions on the probability circle with \(A_i(t)+A_i(t+1/2)=2\) almost everywhere. Suppose
\[
 r=\frac13\sum_i |\widehat A_i(1)|>0.525 .
\]
We claim that
\[
 \int_{\mathbb T^2}\psi(A_1(t),A_2(s),A_3(t+s))\,dt\,ds\le7/12 . \tag{1}
\]

As in [Cont, §3][Cont], use bodies over the circle with centered interval fibers of the indicated lengths. Circle Riesz–Sobolev on horizontal slices replaces each \(A_i\) by its symmetric decreasing rearrangement \(A_i^*\), without decreasing the integral. Double the horizontal coordinate and halve the vertical one. This preserves area and the triple integral, giving centered vertical sections of lengths \(f_i(t)=A_i^*(t/2)/2\) on a period-two circle with ordinary length. Write \(g_i=1-f_i\) on \([0,1]\). Then \(g_i\) are nondecreasing with values in \([0,1]\), and \(g_i(t)+g_i(1-t)=1\) almost everywhere. If \(g=(g_1+g_2+g_3)/3\), the cosine layer comparison in [Cont, (4)][Cont] gives
\[
 r\le 2/\pi-4\int_0^{1/2}g(t)\cos(\pi t)\,dt . \tag{2}
\]

Let \(\Delta=\{(x_1,x_2):x_1,x_2\ge0,\ x_1+x_2\le1\}\), \(x_3=1-x_1-x_2\), and put \(a_i=g_i(x_i)\). As in [Cont, §4][Cont], take the horizontal coordinates of the inputs and the **negative** of the output, which sum to zero modulo two. The regions without wrap have two coordinates of one sign, the third of opposite sign, giving the three choices of which slot is singled out, each twice by central reflection. The two wrap regions have all signs equal. Using the reflection rule for each profile, the rearranged integral is
\[
 J=2\int_\Delta
 \left(\psi(a_1,a_2,a_3)+\sum_{\rm cyc}\psi(1-a_i,1-a_j,a_k)\right).
\]
In a nonwrapping sector use \(x_i,x_j\) as the magnitudes of the two coordinates of like sign. In a wrapping sector use magnitudes \(1-x_i\) in all three slots. These changes have absolute Jacobian one.

Use \(4\psi(a,d,c)=2(ad+dc+ca)-a^2-d^2-c^2+\sum_{\rm cyc}(a-d-c)_+^2\) from interval clipping. In the four terms the mixed polynomial parts cancel, and each of the four possible positive-part expressions occurs three times. Thus
\[
 J=2\sum_i\int_0^{1/2}g_i(1-g_i)
 +\frac32\int_\Delta
 \left(\sum_{\rm cyc}(a_i-a_j-a_k)_+^2+
 (a_1+a_2+a_3-2)_+^2\right). \tag{3}
\]
We used \(\int_\Delta g_i(x_i)(1-g_i(x_i))=\int_0^{1/2}g_i(1-g_i)\).

Let \(w\) index the largest \(x_i\), breaking ties arbitrarily; let \(u,v\) be the remaining indices. At most one positive-part term in (3) is nonzero. Its value is at most
\((a_w-a_u-a_v)^2\)
even when the largest \(a_i\) is not \(a_w\). For instance \(a_u-a_w-a_v\le a_u+a_v-a_w\), and \(\sum a_i-2\le a_u+a_v-a_w\) since \(a_w\le1\). Call the resulting full-square upper bound \(\mathcal P(g_1,g_2,g_3)\).

**Variance contraction.** We have
\[
 \mathcal P(g_1,g_2,g_3)\le\mathcal P(g,g,g). \tag{4}
\]
To see this put \(d_i=g_i-g\) and \(R=\{(x,y)\in\Delta:x,y\le1-x-y\}\). The terms linear in the deviations cancel by symmetry and \(\sum d_i=0\). Since \(d_i(1-t)=-d_i(t)\),
\(\int_\Delta d_i(x)d_j(y)=0\)
by reflection to the full unit square, and
\(\int_\Delta d_i(x)^2=\int_0^{1/2}d_i^2\).
For each pair \(i,j\) the cross coefficient in the full square is \(-2+4\,1_{\{w\notin\{i,j\}\}}\). Expanding and using the symmetry of \(R\) yields
\[
 \mathcal P(g,g,g)-\mathcal P(g_1,g_2,g_3)
 =\sum_i\left(\tfrac12\int_0^{1/2}d_i^2+
 3\int_R d_i(x)d_i(y)\,dx\,dy\right).
\]
Each summand is nonnegative. Indeed for \(d=d_i\) set \(u(t)=d(t/3)\), \(v(t)=d((1-t/3)/2)\), \(U(t)=\int_0^t u\). Using the square and two wings of \(R\) as in [Cont, §5][Cont], three times the summand is
\[
 U(1)^2+\tfrac12\int_0^1u^2+\tfrac14\int_0^1v^2+\int_0^1vU
 =U(1)^2+\tfrac14\int_0^1(v+2U)^2+\tfrac12\int_0^1u^2-\int_0^1U^2.
\]
The last difference is nonnegative by
\(\int_0^1U^2\le\tfrac12\int_0^1(1-t^2)u(t)^2\,dt\)
from Cauchy–Schwarz. This proves (4).

The diagonal full-square bound is exactly the bound leading to [Cont, (7)][Cont]. The sole use of the coefficient cutoff in its optimization in [Cont, §5][Cont] is to obtain
\[
 \int_0^1 g(t/3)\,dt\le\frac{\sqrt3}{2}(2/\pi-r)<1/10
\]
from the cosine estimate. This follows from (2) even with the present \(r>0.525\), using \(\pi>3.14\), \(\sqrt3<1.75\). The full-square optimization there therefore gives \(\mathcal P(g,g,g)\le7/12\). This proves (1).

## 3. A common Fourier direction

Here the ambient group is either \(\mathbb T^2\) or \(G_b=(\mathbb Z/(2b))^2\) with \(b\to\infty\). Let \(a_1,a_2,a_3\) be real functions bounded in modulus by one, of mean zero. For each frequency \(k\) put
\[
 r_k=\tfrac13\sum_i|\widehat a_i(k)|.
\]
In the finite case assume for every sequence of frequencies of bounded order that \(r_k\le0.20+o(1)\). In the torus case all nonzero frequencies have infinite order.

**Claim.** If \(T(a_1,a_2,a_3)\ge4/9-o(1)\), some frequency satisfies
\[
 r_k>0.525
\]
with a fixed positive margin for all sufficiently large indices. This includes the constant sequence on the torus with \(T\ge4/9\).

First, if \(k,l\) both have order tending to infinity and \(l\ne\pm k\), then
\[
 r_k+r_l\le 2\sqrt2/\pi+o(1)<0.901 \tag{5}
\]
eventually. Here and below the torus case allows infinite orders. For each function choose independent phases to realize the moduli by real parts. The sum-to-product identity bounds the sum of its two moduli by
\[
 2\,\mathbb E|\cos\pi(U+\alpha)|\,|\cos\pi(V+\beta)|,
\]
where \(U,V\) are the values of the characters \(k+l,k-l\) in additive circle notation at a uniform group element; \(\alpha,\beta\) are constants. If one character has bounded order, the other has order tending to infinity. Pass to a subsequence with the bounded order fixed and phases converging modulo one. The joint law tends to the product of the uniform subgroup law of the bounded character and circle Haar measure, since every mixed Fourier coefficient with nonzero index on the latter eventually vanishes. The order of the former is at least two, so its shifted absolute cosine has mean at most \(1/\sqrt2\) by Cauchy–Schwarz and the mean of the square. The other mean is \(2/\pi\).

If both orders tend to infinity, use the absolute Fourier series estimate of [Disc, (10)][Disc], which is unaffected by phases in this case. Explicitly pass to a subsequence stabilizing all integer relations between \(U,V\). The subgroup of eventual relations has rank at most one because two independent ones would bound the orders. A generator \((j,h)\) in rank one has both indices nonzero and \(|j|\ne|h|\), as otherwise \(U,V\) or one of \(k,l\) has bounded order. The coefficient magnitudes of \(|\cos\pi t|\) are \(2/\pi\) at zero and \(2/(\pi(4q^2-1))\) at \(q\ne0\). Thus the absolute bound is maximal for index magnitudes 1 and 2, where the absolute series sum is realized by the mean of \(2|\sin t\sin 2t|\), namely \(8/(3\pi)\); in rank zero it is \(8/\pi^2\). This proves (5) by subsequence extraction. The argument also covers the torus, where distinct nonopposite nonzero frequencies always make both orders infinite.

By Fourier expansion, arithmetic-geometric mean and Parseval,
\[
 4/9-o(1)\le T(a_1,a_2,a_3)
 \le\sum_k r_k^3,\qquad
 \sum_k r_k^2\le1,\qquad r_k=r_{-k}. \tag{6}
\]
Let \(r\) be the largest \(r_k\) and \(s\) the largest remaining after removing that opposite pair, taking \(s=0\) if none. We have \(r\ge4/9-o(1)\); hence its frequency has growing order. Suppose on a subsequence \(r\le0.525+o(1)\). Take limits of \(r,s\), retaining the notation. If \(s\le0.2\) then
\(4/9\le2r^3+0.2(1-2r^2)\),
impossible for \(4/9\le r\le0.525\).

Thus the second pair also has growing order. We have \(s\le\min(r,0.901-r)\) by (5). Write \(t=\sqrt{1/2-r^2-s^2}\); this is greater than \(0.2\) throughout the range, since \(r^2+s^2\le0.525^2+0.376^2\) by maximizing at the endpoints of the two linear pieces. Every remaining frequency has limiting magnitude at most \(\min(s,t)\): non-self-opposite frequencies occur in pairs by (6) and self-opposite ones have order at most two. This argument applies in particular to the largest remaining magnitude, after extraction. Hence
\[
 4/9\le 2r^3+2s^3+2t^2\min(s,t).
\]
For fixed \(r\) the right side increases in \(s\), with derivative \(1-2r^2\) for \(s<t\) and \(6s(s-t)\) for \(s>t\). At \(s=\min(r,0.901-r)\) we have \(s>t\) throughout. Along the first piece the derivative in \(r\) is \(12r(r-t)\); along the second it is \(6(r-s)(r+s-t)\). The upper bound therefore occurs at \(r=0.525,s=0.376\), where \(t^2=0.082999\) and
\[
 2r^3+2s^3+2t^3<2(0.525^3+0.376^3+0.082999\cdot0.289)<4/9 .
\]
This contradiction proves the claim.

## 4. The continuous theorem

Halve both coordinates of each \(F_i\) and reduce modulo one to get a set of indicator \(p_i\) on the two-torus. Reduction is injective off null sets since two different lifts would differ in \(F_i\) by a nonzero vector of \(2\mathbb Z^2\). Each \(p_i\) selects one point on almost every orbit of the half-period subgroup \(K=\{0,1/2\}^2\). Actual sums yield modular sums, so \(P(F_1,F_2,F_3)\le16T(p_1,p_2,p_3)\).

For each nontrivial sign character \(\gamma\) of \(K\) put \(a_{i,\gamma}(x)=\sum_{h\in K}\gamma(h)p_i(x+h)\). Then \(4p_i=1+\sum_\gamma a_{i,\gamma}\); these are sign functions supported in Fourier space on the respective distinct nonzero parity classes. Thus
\[
 16T(p_1,p_2,p_3)
 =\tfrac14\left(1+\sum_\gamma T(a_{1,\gamma},a_{2,\gamma},a_{3,\gamma})\right). \tag{7}
\]
If the left side is at least \(7/12\), some sign triple has average at least \(4/9\). Apply §3 to obtain a common frequency \(k\) with the indicated average modulus. Its parity is nonzero, and \(\widehat a_{i,\gamma}(k)=4\widehat p_i(k)\).

Use unimodular torus coordinates with \(k\cdot x=nx_1\) for an odd positive integer \(n\). Set
\[
 A_i(t)=\frac4n\sum_{j=0}^{n-1}\int_{\mathbb T}p_i((t+j)/n,y)\,dy .
\]
Each \(A_i\) lies in \([0,2]\) and has opposite values summing to two, by vertical and horizontal half-period translation as in [Cont, §3][Cont]. Its first coefficient is \(4\widehat p_i(k)\). Moreover
\[
 16T(p_1,p_2,p_3)\le
 \int_{\mathbb T^2}\psi(A_1(t),A_2(s),A_3(t+s))\,dt\,ds .
\]
Indeed, the proof of [Cont, (3)][Cont] uses three possibly different vertical sections: apply circle rearrangement to each sheet triple, then the centered-interval bound on \(\mathbb Z/n\times\mathbb R\) to the three collections of intervals, translating the target sheet by the horizontal carry. The vertical lengths are at most \(1/2\), and multiplying them by four multiplies \(\psi\) by sixteen. No coincidence of the three sets is used. Now (1) proves the desired bound.

## 5. Finite systems: simultaneous affine descent

Argue by contradiction along bases \(b\to\infty\) with \(N(X_1,X_2,X_3)/n^2\ge7/12+\epsilon\) for fixed \(\epsilon>0\), where \(n=b^2\). We first remove a possible low-order concentration.

**Mixed disk bound.** For sets \(U_i\subset\mathbb Z^2\) with distinct residues within each set,
\[
 N(U_1,U_2,U_3)\le c_*\,(|U_1||U_2||U_3|)^{2/3}+o(n^2),
 \qquad c_*=1-\frac{3\sqrt3}{4\pi}<0.587 . \tag{8}
\]
This is [Disc, (2)–(3)][Disc] with a slightly tighter numerical rounding of the same constant. The proof of (2) there applies unchanged to the three systems: every arithmetic progression meets each of \(U_1,U_2,-U_3\) in at most \(b\) points, so their union meets any such progression in at most \(3b=o(n)\), as required in [Shao, Theorem 2.1][Shao]. The error is uniform. The exact mixed disk estimate (3) there depends only on the sizes.

Start with \(Y_i=X_i\). Whenever there is a common subgroup of index two and cosets \(C_1,C_2,C_3\) with \(C_1+C_2=C_3\) such that
\[
 \sum_i |Y_i\setminus C_i|\le0.05 n,
\]
retain \(Y_i\cap C_i\), translate the three cosets to that subgroup using representatives \(t_1,t_2,t_3=t_1+t_2\), and identify a common subgroup basis with the standard basis. This preserves the retained sum relations and distinct residues within each system: congruence after the change would mean the former difference was \(b\) times a subgroup vector.

If the step discards \(d_i n\) elements from slot \(i\), a lost triple must have at least two discarded positions by the quotient relation. With \(d=\sum d_i\le0.05\) the loss is at most
\[
 n^2\sum_{i<j}d_i d_j\le n^2 d^2/3\le n^2 d/60 .
\]
Write \(s_i=1-|Y_i|/n\), \(s=\sum s_i\), \(\rho_i=1-s_i\). Thus at every stage
\[
 N(Y_1,Y_2,Y_3)/n^2\ge7/12+\epsilon-s/60. \tag{9}
\]
We must have \(s<0.02\) for all large bases: at a first crossing \(0.02\le s\le0.07\), while \(7/12-s/60>0.587(1-s/3)^2\) throughout that interval with fixed positive margin, contradicting (8) and arithmetic-geometric mean. The descent terminates. There are only finitely many positive deletions; at any step without deletions the sum of the absolute determinants of \((x-y,z-y)\) over triples in \(Y_1\) halves. This is a positive integer, since a line contains at most \(b\) represented points and \(|Y_1|\ge0.98n\).

### The bounded-order estimate

Use the terminal systems. For any character of bounded order let \(\mu_i\) be the probability distribution of its values on \(Y_i\), indexed by a common finite cyclic group, and \(z_i\) its complex mean, \(r_i=|z_i|\), \(\bar r=(r_1+r_2+r_3)/3\). By (9) and \(\prod\rho_i^{2/3}\le(1-s/3)^2\) the count divided by \(\prod |Y_i|^{2/3}\) is at least \(7/12\). Applying (8) to the boundedly many fiber triples gives
\[
 7/12\le c_*\sum_{j,l}(\mu_1(j)\mu_2(l)\mu_3(j+l))^{2/3}+o(1).
\]
With \(k=j+l\), use the probability distributions \(P=\mu_1(j)\mu_2(l), Q=\mu_1(j)\mu_3(k), R=\mu_2(l)\mu_3(k)\) on the pair \((j,l)\). As in [Disc, (4)][Disc], the deficit of the sum on the right from one is at least
\[
 \tfrac16\sum_{\{D,E\}\subset\{P,Q,R\}}\|\sqrt D-\sqrt E\|_2^2
 \ \ge\ \frac{\sum_i r_i^2-3\operatorname{Re}(z_1 z_2\overline{z_3})}{12}
 \ \ge\ \frac{\bar r^2(1-\bar r)}4 . \tag{10}
\]
For clarity, use \((PQR)^{1/3}\le(\sqrt{PQ}+\sqrt{QR}+\sqrt{RP})/3\) pointwise. For \(P,Q\), condition on \(j\) and compare the unit complex test of the \(l\)-coordinate. The conditional means are \(z_2,\overline{\omega_j} z_3\) with \(\omega_j\) the root of unity of index \(j\). The mean squared difference is \(r_2^2+r_3^2-2\operatorname{Re}(z_1z_2\overline{z_3})\); divide by four for the lower bound on squared distance of the square roots, by Cauchy–Schwarz. The \(P,R\) comparison interchanges inputs. For \(Q,R\), condition on \(k\) and use the \(j\)-test with means \(z_1,\omega_k\overline{z_2}\). This proves the middle inequality, and the last follows by the quadratic and geometric mean bounds.

Consequently \(\bar r^2(1-\bar r)\le4(1-(7/12)/0.587)+o(1)<0.026\) eventually. This excludes the interval \([0.20,0.97]\) by checking the endpoints and the single interior maximum.

In particular take a bounded-order frequency of \(G_b\) with nonzero parity. If its order exceeds two, its square is a nontrivial character modulo \(b\). After any phase rotation, the squared real part then averages to \(1/2\) on a complete transversal, since it is a constant plus a multiple of that squared character's real part with a phase. By Cauchy–Schwarz \(r_i\le1/\sqrt{2\rho_i}\); thus \(\bar r>0.97\) is impossible. In order two the \(z_i\) are real. If \(\bar r>0.97\), each \(r_i>0.91\) and (10) forces \(z_1z_2z_3>0\). The majority cosets of this common character are compatible and the sum of the discarded proportions relative to \(n\) is at most \(\tfrac12\sum_i(1-r_i)<0.045\), contradicting termination. We have proved \(\bar r<0.20\) eventually for every such sequence.

## 6. A shared projection and the limit

Reduce each \(Y_i\) on \(G_b\), using the weight \(p_i\) equal to one at the retained representative of a base residue and zero at its other three lifts; for each missing residue put weight \(1/4\) at all four lifts. Condition on two uniform independent base residues and their sum. Sample independent input lifts using their respective weights, and score the output weight at the sum of these lifts. The score averaged over all residues and lifts is \(16T(p_1,p_2,p_3)\), by the four lifts per residue. Every actual retained success contributes; whenever any needed residue is missing, the conditional score is \(1/4\). The latter event has probability at least \(\max_i s_i\ge s/3\), disjoint from the former. Thus (9) gives
\[
 16T(p_1,p_2,p_3)\ge N(Y_1,Y_2,Y_3)/n^2+s/12\ge7/12+\epsilon .
\]
Apply (7) with \(K=\{0,b\}^2\). Now the functions \(a_{i,\gamma}\) take values zero or signs. At a frequency \(k\) in the corresponding parity class their coefficients are
\[
 \widehat a_{i,\gamma}(k)=4\widehat p_i(k)=
 n^{-1}\sum_{y\in Y_i}e^{-2\pi i k\cdot y/(2b)}.
\]
The average modulus at bounded-order frequencies is at most \(0.20+o(1)\) by §5. Some sign triple has average at least \(4/9\), so §3 gives a common frequency with average modulus greater than \(0.525\) by a fixed positive margin. Its order \(m\) tends to infinity, divides \(2b\), and is even since the frequency is nontrivial on \(K\).

Partition each \(Y_i\) into rows \(Y_{i,j}\) according to \(k\cdot y/(2b)=j/m\) modulo one. Set
\[
 B_{i,j}=m|Y_{i,j}|/n,\qquad
 A_{i,j}=B_{i,j}+\tfrac12(2-B_{i,j}-B_{i,j+m/2}).
\]
As in [Disc, §4][Disc], the character squared has order \(m/2\) modulo the base, so \(0\le B_{i,j}\le A_{i,j}\le2\); opposite \(A\)-entries sum to two. The added values on opposite rows are equal, so the average modulus of the first coefficients of the three \(A\)-profiles exceeds \(0.525\) by a fixed positive margin.

Write \(L(B)=\mathbb E_{j,l}\psi(B_{1,j},B_{2,l},B_{3,j+l})\) and likewise for \(A\). The chain estimate of [Disc, (11)][Disc] for three finite sets gives
\[
 N(Y_1,Y_2,Y_3)/n^2\le L(B)+m^2/(4n^2).
\]
Also \(L(A)-L(B)\ge0.22s\). Indeed interpolate linearly as in [Disc, (12)][Disc]. For each slot \(i\), at each interpolation parameter, pair its derivative at opposite indices while holding one other slot \(j\) fixed in index. The remaining slot \(l\) also takes opposite indices, by the sum relation. For the derivative \(D(a,d,c)=\partial_a\psi(a,d,c)\), use
\[
 D(a,d,c)+D(2-a,d,2-c)\ge d/2
\]
on \([0,2]^3\), its monotone decrease in \(a\), and the 1-Lipschitz bound in \(c\), all proved in that reference. Averaging over the index of slot \(j\), the paired derivative is at least \(\rho_j/2-2s_l\), since the mean shortfall of an opposite pair in slot \(l\) is at most \(2s_l\). The equal speeds on opposite entries in slot \(i\) have mean \(s_i\). After division by two for the pairing this contributes at least \(s_i(\rho_j/4-s_l)\ge0.22s_i\). Summing and integrating proves the claim.

Finally \(\limsup L(A)\le7/12\). We detail the mixed use of the compactification in [Disc, §5][Disc] to avoid relying on weak convergence alone. Pass to an upper-limit subsequence. In the common homomorphism from \(\mathbb Z/m\) to the countable torus keep the first coordinate \(j/m\) and list all ranked Fourier frequencies of **each** power of **each** of the three profiles. Stabilize integer relations by a diagonal subsequence and take the weak limit of the law of this point and the three simultaneous heights. The group marginal is Haar on a compact subgroup \(G\) projecting onto the first circle, as proved there. Write \(\nu_{i,x}\) for the conditional marginal law of height \(i\) at \(x\in G\). The limiting integral is
\[
 \int_{G^2}\int\psi(a,d,c)\,d\nu_{1,x}(a)\,d\nu_{2,y}(d)\,d\nu_{3,x+y}(c)\,dx\,dy .
\]
Indeed in the monomial proof of [Disc, (14)][Disc] keep the first \(M\) frequencies of the power of profile 1. The remaining two factors now use the corresponding powers of profiles 2 and 3. Parseval and Cauchy–Schwarz give exactly the same \(2^{p+q+r}/\sqrt M\) tail for exponents \(p,q,r\), in the finite and limiting sums. This explains the three separate conditional laws despite the initial joint weak limit.

Let \(A_i^0\) be the corresponding mean heights over each first-coordinate fiber, averaging both the conditional law and the fiber Haar measure. Each takes values in \([0,2]\) with opposite sum two by weak convergence, and their mean first-coefficient modulus is greater than \(0.525\). The fiber bound in [Disc, §5][Disc] is a three-set bound: over the kernel of the first projection, two auxiliary circle coordinates and one real coordinate, sample the first two laws by the first auxiliary input coordinates and the third law by the sum of the second auxiliary coordinates. These are independent uniform randomizers. The centered real intervals with those lengths have the indicated three fiber means as set measures. The [Satomi][Sat] step there therefore bounds the last display by the left side of (1) with profiles \(A_i^0\). This proves the asserted upper limit.

Combining these inequalities with (9), since \(s/60\le0.22s\) and \(m\le2b\), contradicts the fixed \(\epsilon>0\). The theorem follows. \(\square\)

[DSS]: https://arxiv.org/pdf/1309.0434v1#page=13
[Cont]: https://github.com/blakestone-x/math/blob/91a0fd43f097cf2837b600c762ce1261d8bbc87a/Kneser-Pollard/sharp-unrestricted-continuous-carries-3449/theorem.md
[Disc]: https://github.com/blakestone-x/math/blob/3122aee93a7daa414bb3f7bd1fc1b6ff1b034999/Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/theorem.md
[Shao]: https://arxiv.org/pdf/1308.2247#page=4
[Sat]: https://arxiv.org/pdf/2204.00742#page=1
