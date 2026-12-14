# Sharp selected displacement on a seven-vertex diameter path (3119)

**Abstract.** The odd-path optimizer for the diameter ratio also maximizes the displacement of a selected fan on seven vertices. The two optimization problems are different: increasing the selected turn can compensate for a loss of diameter. We bound the possible increase by combining the tangent inequalities for consecutive turns with a lower bound for the shorter row's closing chord at fixed turn sum.

Let a finite planar set have greatest and second-greatest distinct distances \(D>1\) and one. Suppose seven distinct sites \(P_0,\ldots,P_6\) form an induced diameter path: successive distances are \(D\) and all other distances among them are at most one. Suppose a diameter-isolate \(Y\) has unit distances to \(P_{j-1}\) and \(P_{j+1}\) for some \(1\le j\le5\). Put \(q=YP_j\).

Let \(z\) be the unique root in \((\cos(\pi/7),\cos(\pi/8))\) of
\[
 (16z^4-12z^2+1)^2-4z\bigl(z-(16z^5-20z^3+5z)\bigr)=0.
\]
Define
\[
 D_*^2=1+\frac1{4z^2-1},\qquad
 q_*=\sqrt{D_*^2-\frac1{16z^2}}-\sqrt{1-\frac1{16z^2}}.
\]

**Theorem.** One has \(q\le q_*\), with
\[
       .19879851123<q_*<.19879851125<1/5.
\]
Equality holds precisely for the seven-vertex extremal path of [3055] with \(j=2\) or \(4\), and \(Y\) the near unit-circle intersection for that pivot. This specifies the marked eight sites up to isometry and reversal, not the other sites of an ambient set. Both marked positions are realizable. No cardinality, palette, forest assumption beyond inducedness of this path, or multiplicity bound is needed. This is a sharp geometric scale, not a two-rare-distances theorem for seven-vertex paths.

## 1. Reference path and turn notation

Use [3055, §§1–3,5][3055] at \(h=3\). It gives the root above, \(D\le D_*\), and the unique extremal path up to isometry and reversal. Explicitly for \(\theta=\arccos z,\ e(v)=(\cos v,\sin v)\) its sites are
\[
 P_k^*=\begin{cases}
       e(k\theta)/(2\sin 3\theta), & k\ \text{even},\\
       -e(k\theta)/(2\sin 2\theta), & k\ \text{odd}.
       \end{cases}
\]
The oriented diameter vectors \(E_k=(-1)^k(P_{k+1}-P_k)\), \(0\le k\le5\), rotate in one sense through successive angles \(t_1,\ldots,t_5\) between zero and \(\pi/3\). Write \(T=\sum t_i<\pi\). These path facts in [3055] require only the seven specified sites. From the two row closings,
\[
     2D\sin(T/2)=|E_0-E_5|
       \le |P_0P_6|+|P_1P_5|\le 2,\qquad T\le V(D):=2\arcsin(1/D).
\]
For the reference path the two closing vectors in this difference are equal unit vectors. Its turns are \(a,b,a,b,a\) with
\[
 a+b=2\theta,\quad 2D_*\sin(a/2)=1/(4z^2-1),\quad
 2D_*\sin(b/2)=1/(2z),\qquad T_*=3a+2b=V(D_*).
\]
In particular both the shorter row's closing chord \(P_1^*P_5^*\) and each three-edge chord have length one.

For an actual selected turn \(t=t_j\), the span \(x=|P_{j-1}P_{j+1}|=2D\sin(t/2)\) is at most one. Thus
\[
 q=Q(D,t):=D\cos(t/2)-\sqrt{1-D^2\sin^2(t/2)},\qquad
 D^2=1+q^2+2q\sqrt{1-x^2/4}.                                     \tag{1}
\]
The far intersection lies more than one from \(P_j\), since the two square roots in the sum \(\sqrt{D^2-x^2/4}+\sqrt{1-x^2/4}\) are each at least \(\sqrt3/2\); \(Y\) is an isolate. At fixed \(D>1\), \(Q\) increases strictly in \(t\) in this range: its rationalized numerator is \(D^2-1\) and its denominator is that decreasing sum. We have \(q_*=Q(D_*,b)\).

## 2. How far can the turns move?

Suppose \(q\ge q_*\). By (1), \(D^2\ge1+q_*^2+\sqrt3\,q_*\), so \(D>1.17\). Put \(d=D_*-D\). The bounds used below are
\[
\begin{gathered}
 1.19251098<D_*<1.19251099,\qquad 0\le d<.03,\qquad t_i<.90,\\
 a<.36,\qquad .45<b<.47,\qquad a+b<.82 .
\end{gathered}                                                       \tag{2}
\]
The actual turn bound follows from \(2(1.17)\sin(.45)>1\). All scalar comparisons are detailed in §5.

Write
\[
 t_1=a+A_1,\quad t_3=a+A_2,\quad t_5=a+A_3,\qquad
 t_2=b+B_1,\quad t_4=b+B_2,\qquad \Delta=T-T_* .
\]
Since \(-V'(D)=2/(D\sqrt{D^2-1})<K:=2.85\), we have \(\Delta\le Kd\). For each incident odd and even turn we also have
\[
                  R A_i+B_j\ \ge\ -Ld,\qquad
             4/3<R<1.35,\quad L=2.5 .                               \tag{3}
\]
Here is the quantitative version of the supporting line of [3055]. Put
\[
 f(u,v)=\log\sin(u/2)+\log\sin(v/2)+\log\cos((u+v)/2),\qquad
 R=f_u(a,b)/f_v(a,b).
\]
The squared three-edge chord is \(D^2[1-8\exp(f(u,v))]\), by expanding three consecutive alternating vectors. Hence \(f(u,v)\ge\log((1-D^{-2})/8)\); equality holds at the reference pair with \(D_*\). The function \(f\) is concave on the turn square, so its upper tangent gives (3), using \(f_v(a,b)>1.9\) and
\[
             \frac{2}{D(D^2-1)f_v(a,b)}<L.
\]
The numerator here before division by \(f_v\) is the derivative of \(\log(1-D^{-2})\).

We will show that if \(d>0\), **each** turn is less than \(b+17d\). First consider an odd position. Deleting that turn leaves two adjacent pairs. Each pair costs at least \(2\tau(D)\), where \(\tau(D)=\arccos((D+1)/(2D))\). Indeed by symmetry and concavity \(f((u+v)/2,(u+v)/2)\ge f(u,v)\), and for equal turns the chord length is \(D(2\cos((u+v)/2)-1)\) on this range. Now \(\tau(D_*)>.4\), and \(\tau'(D)=1/(2D^2\sin\tau(D))<1\) for \(D\ge1.17\) in our range. Thus every odd turn is bounded by
\[
 V(D)-4\tau(D)\le T_*-4\tau(D_*)+(K+4)d<b+17d .
\]

## 3. A closing-chord bound for the two even turns

Let \(u=t_2,\ v=t_4,\ W=u+v,\ W_*=2b,\ m=t_3+W/2\). The two steps of the odd row, from \(P_1\) to \(P_3\) to \(P_5\), have lengths \(2D\sin(u/2),2D\sin(v/2)\). Their directions differ by \(m\), since each is the difference of successive oriented diameter vectors with the same choice of sign. These formulas give
\[
\begin{aligned}
 \frac{|P_1P_5|^2}{4D^2}
   &=1-\cos(W/2)\cos((u-v)/2)
      +\bigl(\cos((u-v)/2)-\cos(W/2)\bigr)\cos m\\
   &\ge (1-\cos(W/2))(1+\cos m).
\end{aligned}
\]
Indeed \(W/2<m<\pi\), so the coefficient of \(\cos((u-v)/2)\) is negative, and replacing this cosine by one gives a lower bound. Thus
\[
                     1\ge4D\sin(W/4)\cos(m/2).                    \tag{4}
\]
This comparison loses nothing at \(u=v\). In particular (4) is equality throughout at the reference path.

Since \(m=T-t_1-t_5-W/2\), (3) at both ends gives
\[
 m\le a+b+c(W-W_*)+(K+2L/R)d,\qquad c=1/R-1/2\in(0,1/4).
\]
Write \(k=K+2L/R\le6.6\). We claim
\[
                              W-W_*\le8.25d.                      \tag{5}
\]
It suffices to consider \(W\ge W_*\). On the rectangle \(W_*\le w\le W,\ 0\le e\le d\), put
\[
 M=a+b+c(w-W_*)+ke,\qquad
 H(w,e)=\log\bigl(4(D_*-e)\sin(w/4)\cos(M/2)\bigr).
\]
By (2), \(0<M<.82+.25(.9)+6.6(.03)<1.25\). We have \(H(W_*,0)=0\), while (4) and \(M(W,d)\ge m\) give \(H(W,d)\le0\). Throughout the rectangle \(\tan(M/2)<.73\) and \(\cot(w/4)>2\). Therefore
\[
 H_w=\tfrac14\cot(w/4)-\tfrac c2\tan(M/2)>.4,\qquad
 H_e=-1/(D_*-e)-\tfrac k2\tan(M/2)>-3.3.
\]
Integrating along two sides gives \(0\ge .4(W-W_*)-3.3d\), as required.

For \(B_1\) sum (3) on pairs \((1,2),(3,4),(5,4)\) of turn indices. As \(A_1+A_2+A_3=\Delta-(B_1+B_2)\), this yields
\[
 B_1\le R\Delta+(2-R)(B_1+B_2)+3Ld .
\]
The same holds for \(B_2\) by reversal. By (5), both are bounded above by
\[
        \bigl(RK+(2-R)8.25+3L\bigr)d\ \le\
        \bigl(1.35(2.85)+\tfrac23(8.25)+7.5\bigr)d .
\]
The coefficient on the right is less than 17. This proves the claimed turn bound for \(d>0\).

## 4. The selected turn would have to grow faster

Suppose \(d>0\). Since \(D-1<q_*\le Q(D,t)\), the turn \(v(D)\le t\) for which \(Q(D,v(D))=q_*\) exists uniquely. By (1), throughout \(D\le s\le D_*\) it continues as
\[
 v(s)=2\arccos\frac{s^2+q_*^2-1}{2s q_*}.
\]
Indeed the argument increases with \(s\) and ends at \(\cos(b/2)<1\), so \(b=v(D_*)\le v(s)\le t\). Hence \(\sin(v(s)/2)\le1/(2D)<.43\). Differentiating gives
\[
 -v'(s)=\frac{1+(1-q_*^2)/s^2}{q_*\sin(v(s)/2)}
   >\frac{1+(1-.2^2)/1.2^2}{.2(.43)}>19 .
\]
This forces \(t\ge v(D)>b+19d\), contrary to the bound \(t<b+17d\). Therefore \(D=D_*\). The equality theorem in [3055] now gives the reference path, and strict increase of \(Q(D_*,t)\) leaves exactly the turns \(b\), at positions 2 and 4.

Conversely take the reference path and choose either of these positions. With \(U=P_j,\ L=P_{j-1},\ R=P_{j+1}\), the near intersection \(Y\) lies strictly inside the segment from \(U\) to the midpoint of \(LR\). Its distances to \(L,R\) equal one, and \(UY=q_*<.2\). For \(P_{j\pm2}\), the distance to \(U\) is \(2D_*\sin(a/2)=1/(4z^2-1)<.43\), so their distances to \(Y\) are less than one. Every further path vertex has distance at most one from all three of \(U,L,R\), hence less than one from \(Y\) by strict convexity of the disk. All seven path vertices are strictly exposed by diameter disks, so the interior point \(Y\) is distinct from them. This is a genuine eight-site configuration with the required top two distance values, and \(Y\) is an isolate. The near intersection is forced by (1). This proves existence and the marked equality classification.

## 5. Scalar checks

The exact [rational checker](verify.py) locates \(z\) in \((.917769770570,.917769770571)\) by the polynomial's signs and uniqueness from [3055]. For \(D_*,q_*\) it uses the displayed root formulas with outward square-root bounds: the lower root of a nonnegative rational \(x\) is \(\lfloor\sqrt{\lfloor10^{32}x\rfloor}\rfloor/10^{16}\), and one last-place unit is added for the upper bound. It checks the trigonometric comparisons in (2) by monotonicity and alternating sine and cosine bounds on \([0,1]\). For (3), the formulas from the half-angle sines or [3055, §3][3055] are
\[
 k_0=2z-\frac1{2z},\quad c_0=2z-\frac1z,\quad
 R=\frac{k_0+c_0}{1/k_0+c_0},\qquad
 f_v(a,b)=\frac12\left(\sqrt{(4D_*z)^2-1}-\frac{\sqrt{1-z^2}}z\right).
\]
Every decimal in the comparisons is rational. The proof uses no optimization by sampling or assumption of stationarity.

    set -o pipefail
    sha256sum -c 3119.sha256
    python3 -IB verify.py | diff -u replay.txt -

The reference source is pinned in [antecedents.tsv](antecedents.tsv). This proof concerns a selected fan displacement, not uniqueness of an entire ambient set. No claim of novelty, formal verification or external peer review is made.

[3055]: https://github.com/blakestone-x/math/blob/e10426bede68a52dc9f0df8520f66baa08d2bd78/Erdos-132-convex-lattice/sharp-odd-path-diameter-ratio-3055/theorem.md
