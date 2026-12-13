# Minimum-distance charge with sibling edges

Continue with the [notation](theorem.md), [ledgers](active.md) and [level result](level.md). The numbering continues across these files.

## 8. Scale and surviving places

By (8) and the bound on $D$,
$$
 0<\theta\le\pi/h<.242,\quad x=\theta/2,\quad
 G=\cos x,\quad A_0=\sqrt{1-D^2\sin^2 x},\quad M=w(\theta).
$$
All reserved junctions are selected, so $m\le M$. The identities and bounds of [2167 §2](../large-simple-odd-diameter-cycles-2167/theorem.md) use exactly (5), (8), these scale bounds and the two mate circles, giving
$$
 \sigma<M<\sigma/.991<.063,\qquad
 \delta=2M\cos(3x)-M^2=p(1-2MG/D),\qquad
 \frac{\delta}{m}>2-\frac{13m}4>1.795,\qquad D-d>1.88m .
                                                               \tag{11}
$$
In particular
$$
         \rho=1-2MG/D=(1-M^2)/D^2>1/(D+p).
$$
Indeed $2DGM=p+M^2$ and $M^2<\sigma/(D+p)$ since $M<\sigma/.991$, $\sigma<.062$ and $D+p<1.2$. As $d^2=1-p\rho$ this says $\rho>d^2/D$. Thus (7) now **excludes every far substitution**. All extras are gone: $W_i=E_i$ at every index. Write
$$
  z=j-r,\qquad w_1=|\{i:s_i=1\}|,\qquad
  L_{\rm ord}=\sum_{\ell_i=0}(1-v_i)_+,\qquad L_{\rm load}=L-L_{\rm ord}.
$$

### Paying for the missing interfaces

Let $K$ count the missing interfaces incident to at least one loaded index. We have
$$
               \kappa\le K+e+2L_{\rm ord}+w_1+z .           \tag{12}
$$
Discard first the $K$ interfaces, then every remaining short interface, then those incident to $v_i\le0$, at cost at most $2L_{\rm ord}$ in the last step. The surviving interfaces are between ordinary indices. Each incident vertex has $v_i=1$ since (5) excludes value two, hence $s_i\le1$.

If $s_i=0$, a missing interface gives no opposite payment on that side by §4. Thus there is exactly one missing interface there and the other flank pays at the selected junction indexed by the adjacent vertex on the missing side. This uses the effective unit test for that other flank: if its neighbor is loaded then no far target can pay. The paying junction is unreserved. Indeed if the missing side had angle $\theta$, then $F(\theta_i,\theta)=p+\delta$ would force $\theta_i>\theta$, so the facing gap $u$ on the unit side would be less than $\theta$. The paying length would be $\Phi(\theta,u)<\Phi(\theta,\theta)=d$.

Consequently such a zero-single vertex is an end of a residual path certifying an unreserved selected junction **inside the same path**. A path of $k$ edges has $k+1$ vertices. Pay one per vertex with one single, and only if both ends have zero singles use the certificate from one end. This works for one edge too. Different paths use disjoint index sets, including across the cyclic seam, and the singles and junctions are separate resources. This proves (12).

### Paying for the leaves

Set $R_s=\sum_{\ell_i>0}(\ell_i-1)$, an upper bound on the number of minimum edges between sibling leaves since only consecutive ones can attain a minimum. We claim
$$
                   K+\ell+R_s\le 2E+2L_{\rm load}.           \tag{13}
$$
Charge each of the $K$ edges to one of its loaded ends, and let $k_i$ count those charged at $i$. At a loaded index with $t'=\ell_i\ge2$, §2 gives $E_i\ge2(t'-1)+k_i$. Thus $k_i+2t'-1\le2E_i$. At $t'=1$ and $E_i\ge1$, $k_i\le E_i$ gives $k_i+1\le2E_i$.

It remains to handle $t'=1,E_i=0$, for which $k_i=0$. Both second contacts are present, and just as in §5 the two subangles at $i$ are equal, say $A,A$, with common facing gap $B$ on the neighboring lists. They satisfy
$$
 F(A,B)=p,\qquad F(2A,B)=p+\delta,\qquad
          1-\rho=4\sin^2(A/2)+\frac{p}{4D^2\cos^2((A+B)/2)} .
$$
We have $A>\theta>B$. Otherwise $A\le\theta$ would give
$$
   1-\rho\le\sigma/D+\frac{p}{4D^2\cos^2((.242+\pi/3)/2)}
              <1.81\sigma ,
$$
using $4\sin^2(\theta/2)=\sigma/D$, $p/D^2\le2\sigma$ and $\cos((.242+\pi/3)/2)>.79$. But $1-\rho=2MG/D>1.86\sigma$ by (11). Strict increase of $F$ now forces $B<\theta$.

Neither opposite junction can pay, since the active contact with the **full** opposite core end on each side is now $d$ and projection strictly shortens it. If the selected position were a single paying both flanks it would have to be at displacement $A$ by symmetry and (3). But
$$
 J_{B/2}(A)=p/D-4D\sigma\sin^2(B/2)
       > J_{\theta/2}(\theta)
       > J_{\theta/2}(\theta-\epsilon_\theta)=\delta .
$$
Here $J_{u/2}(v)=F(u,v)/D-4D\sigma\sin^2(u/2)$, and the last equality uses a value-two arc. Thus $v_i\le0$. This supplies at least one in $L_{\rm load}$ and proves (13).

## 9. Minimum edges

For clarity we state exactly which minimum estimates of [2167 §§2–4](../large-simple-odd-diameter-cycles-2167/theorem.md) are used. Keep the full-set minimum $m$, even if it does not occur after removing some sites. Among the centers and isolates all distances are **at least** $m$. Set $Y=I_1\cup I_2$. Let $A_m$ count minimum edges from a core vertex to an isolate, and $B_2$ those between $B$ and $I_2$. Then
$$
 \begin{gathered}
 A_m=0\quad(m<\sigma),\qquad B_2\le c,\quad A_m+B_2\le j,
 \qquad c\le h-r\quad(m\ge\sigma),\\
 E_m(B,B)\le t-w_1,\quad E_m(B,I_1)\le b,\quad
 E_m(Y,Y)\le b+c,\quad E_{0,m}\le4a+3 .                   \tag{14}
 \end{gathered}
$$
Here the first $B$ in $E_m(B,B)$ denotes the supported isolates, not the local angle variable from the preceding paragraph. The notation $E_m$ counts unordered minimum pairs of the indicated types, and $E_{0,m}$ counts all such pairs touching $I_0$ among centers and isolates, once each. In the first line $B_2\le c$ and $A_m+B_2\le j$ are unconditional. We check the transfer:

* For $m\ge\sigma$, the aligned-junction exclusion in 2167 §2 uses (11) and the heights over a core chord: a selected junction of angle at most $\theta$ and an $I_2$ site with the same pair would be closer than $\sigma$. Each consecutive pair admits at most one such $I_2$ site because $4d^2-D^2>D^2$. Thus the $r$ reserved indices give $c\le h-r$. A minimum neighbor of a core vertex among isolates must be unit from both its core mates by $D-m>d$ and hence be its own $X_i$. This also gives $A_m=0$ for $m<\sigma$, and all such $X_i$ have $\theta_i\le\theta$ by monotonicity of $w$.
* The spare diameter used in 2167 §3 is still available: deleting any two centers and their core neighbors removes at most six vertices, leaving more than $\lfloor h/2\rfloor$. Its endpoints see the two centers within one and every $I$ site within $d$. In the cap, projection and inheritance tests there, supports of $B$ and $d$-partners of $I$ are precisely core centers, as proved in §§2–3 above. The needed scales are $D<1.062$, $d>2-D>.938$, (11) and the pairwise lower bound $m$. Thus minimum edges between $B,I$ form a matching, with all $d$-partners inherited as unit supports. Those from $I_2$ use junctions distinct from the $A_m$ ends by the aligned exclusion. Minimum edges within $B$ require equal singleton support sets by the same cap and projection tests. Degree on a circle is at most two and a singleton on its arc has degree zero there, giving $t-w_1$.
* The hull-turn argument of 2167 §4 concerns the hull of $I$ only. Each $Y$ site is strictly exposed by its core $d$-partner since all $I$ sites lie in the partner's $d$-disk. The argument that a minimum $Y,Y$ edge is a hull side needs the base to be **a** minimum when that edge is present, not that such edges exist. It gives the $b+c$ bound. At a deep $I_0$ site, count only neighbors in $B\cup I$ as there are no core minimum neighbors. The same witness directions and (11) give at most three neighbors outside $I_0$. With internal edges counted by halves the charge is at most four except for a minimum hexagon with three consecutive $Y$ vertices. Each such exception costs $1/2$ and uses a distinct exterior turn of $60^\circ$ on that same hull, hence at most six exceptions. This gives $4a+3$. Removing leaves for this count never requires a new rank or a new separation.

There are no minimum pairs between active sites except possibly sibling leaves. Here are the details to cover mixed core-leaf pairs as well. The separation test in [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md) is local: without a common mate, choosing diameter mates gives separation at least $p$ by Ptolemy if those mates are within one, or at least $p/D$ by projection if at diameter. Both exceed $w_*=\sqrt{D^2-1/4}-\sqrt3/2\ge M$. With a common mate and one end not a leaf there is a diameter path of four distinct vertices. Its other two ends are within one since the graph has no four-cycle, and no two mates form a diameter triangle. The same two-angle estimate there gives separation $>w_*$; equivalently here the separation is at least the first spacing of the corresponding list, $>2\sigma/\sqrt3>M$ by (1). These arguments require no global forest condition.

Finally a leaf has at most one isolate neighbor at minimum distance: relative to its ray to the parent, a minimum neighbor has cosine at least $(p+m^2)/(2Dm)>\sqrt3/2$ by $m\le M\le w_*$, as in 2106 §1, so two would violate the minimum separation. Thus **all** minimum edges involving leaves number at most $\ell+R_s$.

## 10. Summation

By (14) and the leaf count,
$$
 \mu(m)-n\le A_m+B_2-j-h+3a+b-w_1+3+R_s .             \tag{15}
$$
Recall $W=E$, $q\ge1$ and $r\ge L+e+E+2a+b+q+1$ from (4).

If $m<\sigma$, use $A_m=0,\ B_2\le c$ and
$$
 3a+b+c\le j-\kappa-\ell-q+r-L-e-E-b-q-1
$$
by (2) and (4). Since $R_s\le\ell$ and $r\le h$, (15) is nonpositive.

If $m\ge\sigma$, use $A_m+B_2\le j$ and $r+c\le h$. Subtracting $a+b=j-\kappa-\ell-q-c$ from the bound on $2a+b$ gives
$$
 a\le \kappa+\ell+c-z-L-e-E-1,\qquad
 3a+b\le r+c+\kappa+\ell-z-2L-2e-2E-q-2 .
$$
Equations (12)–(13) give
$$
             \kappa+\ell+R_s\le w_1+z+2L+e+2E .
$$
Thus (15) is at most $1-e-q\le0$. This includes equality at $m=\sigma$. The minimum is below $d$ by (11), and the diameter occurs on $h+\ell\le n$ pairs. This proves the [theorem](theorem.md). $\square$
