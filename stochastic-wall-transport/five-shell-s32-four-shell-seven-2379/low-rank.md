# Rank four for the shell-33 field

Assume (1) of the [main theorem](theorem.md) with $\operatorname{rank}D=4$ and $\operatorname{rank}B\ge5$. Fix any interacting edge and use
$$
         D=(L F,z),\qquad F=C_+ e_v+C_- e_{-v}
$$
from (2) there. Put $f=|F|^2=f_0+\beta e_{2v}+\bar\beta e_{-2v}$, with $f_0>2|\beta|$ by independence. We prove that the only remaining possibility for $D$ is the two antipodal pairs represented by $k+v,k-v$ for a center $k\in M_{33}(v)$.

## 1. Full rank of the first projection

If $L,L^*$ are independent then the first four real coordinates have rank four by separation of the two heights. The remaining coordinates are consequently real linear combinations of the first four. For $|v|^2=8,17$ their support is therefore contained in the same four signed points, as desired.

If $|v|^2=1$, normalize $v$ to the first coordinate unit and put $\theta=x_1$. The whole field $D$ is supported on the signed cube $(\pm1,\pm4,\pm4)$. Thus $d=0$ or $d$ uses only $\pm v$, since twice any other coordinate unit is absent from the cube sums. For each fixed $\theta$, the first block is an injective real linear map of $(\Re L,\Im L)$, since $F$ never vanishes. Hence $|D|^2$ is a positive definite quadratic form in that pair, constant in the other coordinates by (1). For one fixed $\theta$ change the two real coordinates invertibly to make the form Euclidean. The resulting complex scalar then has constant positive modulus, so is a monomial. Inverting the change shows $L$ has support contained in one pair $\pm k$ and gives the desired conclusion.

In the remaining cases we may absorb a constant phase so that $L$ is real: dependence of $L,L^*$ gives precisely this. The real span of $F$ is then a plane, since its independent complex coefficients give independent real cosine and sine vectors. Now
$$
                     |z|^2=1-d^2-fL^2 .                        \tag{2}
$$
The residual $z$ is not zero by the rank assumption.

## 2. The unit direction

Again let $v$ be the first coordinate unit. We claim that $z$ has only first-coordinate powers $\pm1$ and that $d$ vanishes or uses only this direction.

The width of $z$ in the first coordinate is at most two, since (2) has no larger power. We must justify that the possible heights are $-1,1$: shell 33 also allows pairs of heights $2,4$ or $-4,-2$.

If $\beta\ne0$, take any occupied $k$ of $L$. At both $2(k+v)$ and $2(k-v)$ the right side of (2) is nonzero by the unique doubled frequency of $L$, with no possible contribution from $d^2$. The only difference on $S_{33}$ giving $2(k\pm v)$ uses the two opposite points. Thus $z$ has heights $-1,1$ and no others by width and the absence of zero. If $\beta=0$ but $d$ uses $\pm v$, the nonzero mode at $2v$ requires two points of $z$ differing by $2v$. Their midpoint is transverse to $v$, so again the heights are $-1,1$.

In the remaining case $\beta=0$ and $d$ has no first-coordinate dependence. Then $z$ has only one first-coordinate height. At $2k$ for any occupied $k$ of $L$, the right side is nonzero. A pair in the scalar support differing by $2k$ has integral midpoint of squared length $33-32=1$ perpendicular to $k=(0,\pm4,\pm4)$, hence equal to $\pm v$. This proves the height assertion in every case. The resulting signed cube support for $D$ forces $d$ to vanish or use only $\pm v$ as before.

Write $\tau=(\cos\theta,\sin\theta)^{\mathsf T}$ and express $F$ in its fixed real plane as $C\tau$ with $C$ invertible. Write $d=\xi^{\mathsf T}\tau$ and $(\Re z,\Im z)^{\mathsf T}=R\tau$, where the real matrix $R$ depends only on the transverse coordinates and each entry is supported in $M_{33}(v)$. The norm gives an equality of quadratic forms, since it holds for every unit $\tau$:
$$
                    R^{\mathsf T}R=I-\xi\xi^{\mathsf T}
                                           - L^2 C^{\mathsf T}C .
$$
The constant matrix $I-\xi\xi^{\mathsf T}$ is positive definite, by evaluating where $L\ne0$. By a constant invertible congruence make it the identity and $C^{\mathsf T}C$ diagonal with entries $\lambda,\mu>0$; write $R'$ for $R$ times the change-of-basis matrix. Then
$$
                 (\det R')^2=(1-\lambda L^2)(1-\mu L^2).
$$
If $\lambda\ne\mu$, with $c=(\lambda+\mu)/(2\lambda\mu)$ the two real Laurent polynomials
$$
                L^2-c\ \pm\ (\det R')/\sqrt{\lambda\mu}
$$
have product $(\lambda-\mu)^2/(4\lambda^2\mu^2)>0$. Both would have to be constant, contrary to the nonconstant square of the nonzero real positive-shell scalar $L$. Thus $\lambda=\mu$. For each column of $R'$, its two entries together with $\sqrt\lambda L$ form a real unit triple on the transverse circle. Each triple has just one pair by the circle observation, necessarily the same pair $\pm k$ since $L\ne0$. Reversing the constant change gives just the two claimed pairs for $D$.

## 3. The other two directions

Now $|v|^2=8$ or 17 and $L$ has both signs on the only available pair $\pm k$. Put $K=\{\pm k\pm v\}$.

If $\beta\ne0$, every $2q$ for $q\in K$ occurs in $|z|^2$ by (2). The diameter argument gives $K\subseteq\operatorname{supp}z$. No additional mode $b$ is possible: for each $n\in\{-1,0,1\}^3$ the width rule implies
$$
       n\cdot(b-q)\le
       \max\{2|n\cdot k|+2|n\cdot v|,\ 2\max_i|n_i|\}
                      \quad(q\in K).
$$
Indeed the first bound comes from $fL^2$ and the second from $d^2$. Testing the 48 points of $S_{33}$ gives exactly $K$ for each row. This proves the desired support conclusion for nonconstant $f$.

If $f$ is constant normalize it to one by rescaling $L$. We first show $d=0$. Otherwise let its support be $\pm u$ for a unit direction. The nonconstant modes on the right of (2) are exactly $\pm2k,\pm2u$; the lengths are distinct. If parallel, the width rule puts $z$ on a line where a sphere has at most two points, inconsistent with two different nonzero lengths. If not parallel, the support hull $T$ of $z$ in its affine plane has
$$
                T-T=\operatorname{conv}\{\pm2k,\pm2u\}
$$
by addition of extreme heights in every direction. This is a parallelogram. Each edge direction of $T$ is an edge direction of $T-T$, by looking at the face with the same normal. Hence the two-dimensional polygon $T$ has only two edge directions and is itself a parallelogram. Its vertices lie on one circle, so it is a rectangle. Then $T-T$ is a rectangle, impossible for the two different diagonal lengths. This proves $d=0$.

Now the only nonconstant modes of $|z|^2$ are $\pm2k$. Thus $z$ is supported on a line parallel to $k$ and consists of a pair $r\pm k$, where $r\perp k$, $|r|^2=|v|^2$. The unit sinusoid $F$ in its real plane can be represented by $e_v$. In two complex coordinates on the fixed span of $D$ this gives
$$
             D=(e_v L,e_r\gamma),\qquad L^2+|\gamma|^2=1,     \tag{3}
$$
where $L$ is real and $\gamma$ complex, both using the two frequencies $\pm k$. Neither $\gamma$ nor $\gamma^*$ is a multiple of $L$, by the norm identity. If $r=\pm v$ we have the desired two pairs.

## 4. Excluding the twisted alternative $r\ne\pm v$

Suppose (3) holds with $r\ne\pm v$. For any interacting high edge, the two functions $B_q\cdot D,B_{q'}\cdot D$ are nonzero scalar Laurent polynomials differing, up to sign, by translation of their frequencies by $q-q'$, since
$$
                  e_q(B_q\cdot D)+e_{q'}(B_{q'}\cdot D)=0 .
$$
Each is a combination of the four disjoint blocks in (3) and their conjugate coordinates: explicitly the four blocks are $e_{\pm v}L,e_r\gamma,e_{-r}\gamma^*$. Each occupied block uses both $k$-heights $\pm |k|^2$. Thus translation preserves these two heights and carries each occupied block to another entire block. It cannot match a block of the first plane with one of the second since the transverse two-term profiles are not proportional. Consequently the orthogonality with $B$ holds separately for the two real coordinate planes, including the noninteracting terms since the blocks are disjoint.

The projection of $B$ onto each plane is nonzero, since otherwise it would have rank at most four. Thus matching must occur within the second plane as well, so $\gamma,\gamma^*$ are proportional. After a constant change of phase this makes $\gamma$ real. Cancelling $L,\gamma$ separately in the Laurent domain, the two pointwise perpendicularities give
$$
                     B=(i e_v H,i e_r G,Z),
                     \qquad H^2+G^2+|Z|^2=1
$$
with $H,G$ nonzero real scalars on $\mathcal H=M_{2467}(v)$ and $\mathcal G=M_{2467}(r)$, respectively. The support restrictions follow by using both signs of each scalar frequency. The remaining complex coordinate $Z$ is on $2467$.

The checker confirms $\mathcal H,\mathcal G$ are disjoint subsets of one sphere. Each $h\in\mathcal H$ is perpendicular to exactly $\pm v$ on shell $|v|^2$, and likewise $g\in\mathcal G$ to exactly $\pm r$. At an occupied frequency $h$ of $H$ its doubled square cannot cancel with $G^2$. Hence $Z$ must have a pair differing by $2h$, necessarily centered at $\pm v$ by the equal-shell equations. Conjugate the last complex coordinate if needed to have $v+h,v-h$ in its support. Similarly an occupied $g$ of $G$ forces $b+g,b-g$ for $b=r$ or $-r$.

Here is the complete finite rejection rule. Put
$$
       \mathcal D=(\mathcal H+\mathcal H)\cup(\mathcal G+\mathcal G).
$$
This contains the support of $|Z|^2$ and omits every $2q$, $q\in S_{2467}$. Thus $Z$ cannot use an opposite pair, since such a difference would be unique. Start with the whole signed sphere as possible support. For each candidate point $x$ and each of the four mandatory points $y$ just found, remove $x$ if $x=-y$, or if $x-y\notin\mathcal D$ and there is no other ordered pair of still-possible points giving $x-y$, apart from $(x,y)$ and $(-y,-x)$. In the latter test $(-y,-x)$ is unavailable because $y$ is mandatory. Every actual nonzero forbidden product would need another product for cancellation, so the deletions are necessary. Repeat until stable or a mandatory point is lost.

For the two normalized $(k,v)$ rows, take all $r\in S_{|v|^2}\cap k^\perp$ except $\pm v$ up to sign (conjugate its complex coordinate), every signed $h,g$ and both choices of $b$. Every case loses a mandatory point. This excludes (3) with distinct directions and finishes the reduction. Proceed to the [two-pair proof](two-pair.md).
