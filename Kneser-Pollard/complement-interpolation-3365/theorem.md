# Complement and dual thresholds in the Kneser–Pollard problem

**Scope.** We use a dual threshold, complementation of either summand and a quadratic interpolation in the threshold to transfer [Grynkiewicz and Wang, Theorem 1.8 and (1.8)][GW] to an enlarged range. This addresses their numerical questions (2.42) and (2.43), not the structural conjunction in Conjecture 2.2: [2828][R] shows the latter can fail. No claim is made here that the full numerical questions are settled.

## 1. Statement

Let \(A,B\) be finite nonempty subsets of an abelian group, \(a=|A|\), \(b=|B|\), \(1\le t\le\min(a,b)\), \(r(z)=|\{(x,y)\in A\times B:x+y=z\}|\), \(S_i=\{z:r(z)\ge i\}\), and
\[
X=S_t,\quad x=|X|,\qquad
D=t(a+b-t)-\sum_z\min(t,r(z)).
\]
Assume \(D>0\); then \(X\ne\varnothing\). Let \(s=a+b-x-t\) and set
\[
k_\infty=\min(t,s,a-t,a-s,b-t,b-s),\qquad
e(k)=\max\bigl(0,\lfloor k(k-2)/3\rfloor\bigr).
\]
Use \(k=k_\infty\) in an arbitrary abelian group. If the ambient group is finite of order \(N\) and \(X\ne G\), one may instead use
\[
k=\min(k_\infty,N-a-b+t,N-a-b+s).
\]

Put \(\Delta=|t-s|\). For \(k=1\) take \(J=1,\ E=0\); for \(k\ge2\) choose the nearest integer \(J\) to \((6k+3\Delta+2)/8\) (either in case of a tie), and set
\[
E=\left\lfloor\frac{J(J-2)}3\right\rfloor-(J-k)(k+\Delta-J).
\]

**Theorem.** All parameters in the minima defining \(k\) are positive integers. If \(D>E\), let \(H=\operatorname{Stab}(X)\), \(h=|H|\), and write \(t=mh+u,\ 1\le u\le h\). There are finite \(H\)-periodic sets \(U,V\) with total outliers and holes
\[
\ell=|A\setminus U|+|B\setminus V|,\qquad
\rho=|U\setminus A|+|V\setminus B|
\]
such that
\[
\begin{gathered}
\ell<u<h-\rho,\qquad D\le(u-\ell)(h-\rho-u)\le u(h-u),\\
|X|=|U|+|V|-(2m+1)h,\\
r(z)\ge(m+1)h-\rho\ \ (z\in X),\qquad
r(z)\le mh+\ell\ \ (z\notin X).
\end{gathered}
\]
In particular \(S_t=S_{t+1}\). The periodic sets can be written \(U=(A\cap U)+H,\ V=(B\cap V)+H\) since \(\rho<h\). They do not generally give \(\operatorname{Stab}(S_u)=H\).

For \(k\ge2\),
\[
 E\le e(k),\qquad
 E\le\frac{(2(k-1)-\Delta)(2(k-1)+3\Delta)}{16}.
\]
Indeed for integral \(j\ge2\) the test expression
\[
 e(j)-(j-k)(k+\Delta-j)
 =\left\lfloor\tfrac43j^2-(2k+\Delta+\tfrac23)j+k(k+\Delta)\right\rfloor
\]
is minimized at \(j=J\), where \(2\le J\le k+\Delta\). Compare with \(j=k\) for the first bound. For the second, the unrounded quadratic is at most \(1/3\) above its real minimum \(k(k+\Delta)-(6k+3\Delta+2)^2/48\) at the nearest integer. In particular (2.42) holds whenever \(k\le2\) or \(\Delta\ge2(k-1)\), including every threshold at most two below the smaller summand size. At \(t=\min(a,b)\) the deficit is zero. Any violation for a nonempty proper top level requires \(k\ge3,\ \Delta<2(k-1)\) and \(0<D\le E\). In the balanced case \(\Delta=0\) this last upper bound is at most \((k-1)^2/4\).

## 2. Threshold transformations

For finite \(G\) first assume \(\varnothing\ne X\ne G\). For any positive integer \(q\), any pair \(P,Q\) of sizes \(p,b_0\), and any test set \(Y\), write
\[
F_q(P,Q;Y)=\sum_{y\in Y}(r_{P,Q}(y)-q)-(p-q)(b_0-q).
\]
Its maximum over \(Y\) is \(D_q(P,Q)\), the analogous deficit at threshold \(q\); maximizers contain every sum with \(r_{P,Q}>q\) and omit every sum with \(r_{P,Q}<q\). Either choice is allowed at equality. Also
\[
F_q=q(p+b_0-|Y|-q)-\sum_{z\notin Y} r_{P,Q}(z).
\]
Thus replacing \(q\) by \(q'=p+b_0-|Y|-q\) does not change \(F\) for this specific \(Y\), whether or not \(Y\) maximizes at \(q'\).

Use the following four rows, with bars denoting complements in \(G\):
\[
\begin{array}{c|c|c|c|c}
P&Q&Y&q&q'\\\hline
A&B&X&t&s\\
A&\bar B&\bar X&a-t&a-s\\
\bar A&B&\bar X&b-t&b-s\\
\bar A&\bar B&X&N-a-b+t&N-a-b+s
\end{array}
\]
Every row satisfies \(F_q(P,Q;Y)=D\) and \(Y\) maximizes at \(q\). Indeed the transformed representation counts are respectively \(r,a-r,b-r,N-a-b+r\). Substitution gives the equalities, and the use of a strict rather than weak superlevel after one complementation only changes the treatment of ties.

Since \(D>0\), \(t<\min(a,b)\); since \(X\ne G\), the pigeonhole bound \(r(z)\ge a+b-N\) implies \(N-a-b+t>0\). These give \(0<q<\min(p,b_0)\) in each row. The second expression for \(F_q\) implies \(q'>0\). Because \(r_{P,Q}\le p\), the first expression gives \(0<D\le(p-q)(|Y|-b_0+q)\), hence \(q'<p\); likewise \(q'<b_0\).

## 3. Transferring the structural bound through the dual threshold

Pick a row in which \(k=\min(q,q')\). Every row has \(|q-q'|=\Delta\), hence for the selected row \(\{q,q'\}=\{k,k+\Delta\}\), and \(1\le J\le\max(q,q')<\min(p,b_0)\). Now
\[
 F_J(P,Q;Y)=D+(J-k)(k+\Delta-J)>e(J).
\]
In particular \(D_J(P,Q)\ge F_J(P,Q;Y)>e(J)\). This works even if \(J<k\).

Put \(Z=P+_J Q\), \(H_0=\operatorname{Stab}(Z)\), \(h_0=|H_0|\). We claim there are \(H_0\)-periodic supersets \(P_0,Q_0\) of cores of \(P,Q\), with outlier and hole counts
\[
\lambda_P=|P\setminus P_0|,\quad \eta_P=|P_0\setminus P|,
\quad \lambda_Q=|Q\setminus Q_0|,\quad \eta_Q=|Q_0\setminus Q|,
\quad \lambda=\lambda_P+\lambda_Q,\quad \eta=\eta_P+\eta_Q,
\quad g=h_0-\eta,
\]
having
\[
\begin{aligned}
&\lambda<J<g,\quad Z=P_0+Q_0,\quad
|Z|=|P_0|+|Q_0|-h_0=p+b_0-\lambda-g,\\
&D_J(P,Q)\le(J-\lambda)(g-J),\\
&r_{P,Q}(z)\ge g\ \text{on }Z,\qquad r_{P,Q}(z)\le\lambda\ \text{off }Z.
\end{aligned} \tag{1}
\]

For \(J\ge2\), \(D_J>e(J)\) is exactly the strict threshold of [Theorem 1.8][GW]. Take its core subsets \(P',Q'\) with their total deletions less than \(J\), \(P'+Q'=Z\), \(|Z|<|P'|+|Q'|-J\) and the deficit estimate (1.8). Put \(P_0=P'+H_0,\ Q_0=Q'+H_0\). The exact small-sumset case of [Kneser's theorem, Theorem 1.3 and §1.3][GW] gives \(|Z|=|P_0|+|Q_0|-h_0\). The actual outlier and hole counts can only decrease from those for the chosen cores. In (1.8) both factors are positive because the deficit is positive and the first factor is positive; hence the inequality survives these decreases. This proves the first two lines of (1). For \(J=1\), \(D_1>0\) means \(|P+Q|\le p+b_0-2\); take \(P'=P,\ Q'=Q\) and use Kneser directly, obtaining \(\lambda=0,\ D_1=g-1>0\). In either case a point of \(Z\) has at least \(h_0\) representations from the filled cosets in \(P_0,Q_0\), losing at most \(\eta\) of them to holes, and a point outside requires an outlier in each representing pair (at least one of its two coordinates must be an outlier). This proves (1).

For any integer \(j\) with \(\lambda\le j\le g\), the set \(Z\) maximizes \(F_j\) by the last line of (1), allowing ties at either endpoint. Here we extend the same formulas to \(j=0\) if necessary. Using \(p+b_0-|Z|=\lambda+g\) gives
\[
 D_j(P,Q)
 = D_J(P,Q)+(j-\lambda)(g-j)-(J-\lambda)(g-J)
 \le (j-\lambda)(g-j).
\]
In particular \(D_\lambda(P,Q)\le0\) and \(D_g(P,Q)\le0\). On the other hand \(j\mapsto F_j(P,Q;Y)\) is a concave quadratic positive at \(J\), \(q\) and \(q'\). Since \(J\in(\lambda,g)\), neither \(q\) nor \(q'\) can lie outside this open interval: an intervening endpoint would give \(F_j(P,Q;Y)>0\) there, impossible. Thus \(Z\) is the unique maximizer at \(q\), and §2 yields \(Y=Z\), \(H_0=H,\ h_0=h\), and
\[
 D\le(q-\lambda)(g-q). \tag{2}
\]

## 4. Returning to the original summands

Undo the row's complementations on \(P_0,Q_0\) to obtain \(U,V\). Put \(R\) equal to the sum of \(\eta_i-\lambda_i\) over the complemented coordinates \(i\in\{P,Q\}\); the original outlier and hole counts are then \(\ell=\lambda+R,\ \rho=\eta-R\). Define \(M\) and \(u_0\) by this table:
\[
\begin{array}{c|c|c}
\text{complemented coordinates}&M&u_0\\\hline
\varnothing&0&q\\
Q& |P_0|-h& h-q+\lambda_P-\eta_P\\
P& |Q_0|-h& h-q+\lambda_Q-\eta_Q\\
P,Q&N-|P_0|-|Q_0|&q+R
\end{array}
\]
Then \(t=M+u_0\) by substitution into §2, and \(M\) is a multiple of \(h\). In rows of even parity \((u_0-\ell,h-\rho-u_0)=(q-\lambda,g-q)\); in odd parity the pair is reversed. Thus \(\ell<u_0<h-\rho\), proving \(u_0=u,\ M=mh\) and the deficit estimate by (2).

The identity for \(|X|\) follows from \(|Z|=|P_0|+|Q_0|-h\) and complementation of \(Z\) in the two odd rows. For representation counts, \(r_{P_0,Q_0}\) is at least \(h\) on \(Z\) and zero elsewhere. In row order the original filled-pair representation function \(r_{U,V}\) is, respectively,
\[
r_{P_0,Q_0},\quad |P_0|-r_{P_0,Q_0},\quad |Q_0|-r_{P_0,Q_0},\quad
N-|P_0|-|Q_0|+r_{P_0,Q_0}.
\]
It is therefore at least \(M+h\) on \(X\) and at most \(M\) off \(X\). Removing holes loses at most \(\rho\) representations at any point, and adding outliers gains at most \(\ell\).

## 5. Arbitrary abelian groups and full levels

When \(G\) is finite and \(X=G\), take \(H=U=V=G\), \(m=0,\ u=t,\ \ell=0,\ \rho=2N-a-b\). Here \(D=t(a+b-N-t)>0\), so all conclusions hold directly. In particular \(s=a+b-N-t>0\), and \(s<\min(a,b)\) since \(a,b\le N\) and \(t\ge1\).

For an infinite ambient group, replace it by the finitely generated subgroup generated by \(A\cup B\), which contains \(\operatorname{Stab}(X)\) because \(X\ne\varnothing\). If this subgroup is finite, the finite conclusions already apply with \(k_\infty\) (use the first three rows in §2 or the full-level argument). Otherwise write it as \(\mathbb Z^d\oplus F\) with \(F\) finite and \(d>0\). Reduce each free coordinate modulo a sufficiently large common integer, so the quotient map \(\pi\) is injective on the finite set
\[
A\cup B\cup (A+B)\cup (X-X)\cup [X+(X-X)]
\]
and the finite image group has size greater than \(a+b\). All nonzero representation counts are preserved. Every period of \(\pi X\) belongs to \(\pi(X-X)\), and each such period lifts to a period of \(X\) by injectivity on \(X\cup[X+(X-X)]\). Thus the stabilizer corresponds exactly. The finite periodic hulls from the theorem are unions of cosets meeting \(\pi A\) or \(\pi B\), respectively, since their holes total less than \(h\). Lift them as unions of the corresponding \(H\)-cosets through points of \(A,B\). To ensure those cosets and their overlaps are faithfully represented, include \(A+H\) and \(B+H\) in the finite injectivity set when choosing \(\pi\). This choice is available beforehand since \(H=\operatorname{Stab}(X)\) is finite. Hence all sizes, error counts and representation inequalities asserted for \(A,B\) are preserved. Here §2 can use the first three rows alone, retaining exactly the original \(k_\infty\), \(\Delta\) and \(J\). \(\square\)

[GW]: https://arxiv.org/html/2601.17922v1
[R]: https://github.com/blakestone-x/math/blob/3856b08d2c32d80afc6410f1dc3a5649f9f39d1c/Kneser-Pollard/stabilizer-counterexample-2828/theorem.md
