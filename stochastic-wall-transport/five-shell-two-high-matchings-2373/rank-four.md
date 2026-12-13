# Rank four: two oblique planes force incompatible signed shifts

Assume the hypotheses of the [six-space theorem](theorem.md) and $\operatorname{rank}P=4$. By the dichotomy there are just two frequency pairs of $P$, with absolute dot product 16. Choosing orientations with positive dot product and permuting and signing the torus axes, take
$$
   p=(4,0,4),\qquad r=(0,4,4),\qquad u=(2,2,4),\qquad v=(2,-2,0),
   \qquad p=u+v,\quad r=u-v .
$$
Indeed two shell-32 lines with this dot product have different zero coordinates and a common nonzero coordinate with the same sign. The two coefficient planes are perpendicular. Identify them and the remaining real two-space with the three complex coordinates so
$$
                 P=(a e_p,b e_r,0),\qquad
                   a,b>0,\quad a^2+b^2=1 .
$$

## 1. The two high projections

We have
$$
 \begin{aligned}
     Q&=(i e_p G,\ i e_r H,\ Z),\\
     B&=(b e_v X,\ -a e_{-v} X,\ Y),
 \end{aligned}                                                \tag{1}
$$
where $G,H$ are real with supports contained respectively in
$$
 \begin{aligned}
      \mathcal G&=S_{2434}\cap p^\perp
                      =\{(i,j,-i):i=\pm33,\ j=\pm16\},\\
      \mathcal H&=S_{2434}\cap r^\perp
                      =\{(j,i,-i):i=\pm33,\ j=\pm16\},
 \end{aligned}
$$
and $X$ is complex on $S_{2459}\cap v^\perp$. The scalar complex coordinates $Z,Y$ are on $2466,2467$ respectively.

To see this, for a high field $R$ on $t$ put $L=e_{-p}R_1$, $K=e_{-r}R_2$. Orthogonality gives
$$
                   a(L+L^*)+b(K+K^*)=0 .
$$
The supports of the four terms are contained respectively in $S_t-p,S_t+p,S_t-r,S_t+r$. The [checker](verify.py) tests the intersections of the four full lists. At 2466 only the first two and last two lists intersect, on $\mathcal G,\mathcal H$ respectively. Thus $L,K$ are purely imaginary. At 2467 only the first and third lists and their conjugates intersect. Their first intersection is $(S_{2459}\cap v^\perp)-u$, so $L=b e_{-u}X$, $K=-a e_{-u}X$. This proves (1).

By the rank hypotheses $X\ne0$ and at least one of $G,H$ is nonzero. Interchanging the first two planes and the first two torus axes if needed, assume $G\ne0$. The norm of $Q$ gives
$$
                    |Z|^2=1-G^2-H^2-c^2 .                    \tag{2}
$$

## 2. Forced frequencies and two exact deletion tests

The next claim is that $H=c=0$. We include the complete finite reduction. Use the deliberately permissive allowed difference set
$$
 \mathcal D=(\mathcal G+\mathcal G)\cup(\mathcal H+\mathcal H)
                  \cup(S_{2433}+S_{2433}),
$$
of size 25,229 including zero. By (2), every nonzero coefficient of $ZZ^*$ is in this set. The actual support $T$ of the complex scalar $Z$ contains no opposite pair: $q,-q$ would give an uncanceled term at $2q$ beyond the radius of $\mathcal D$.

Choose an occupied $g$ of $G$. Its nonzero square at $2g$ cannot be canceled by $H^2$ since $\mathcal G,\mathcal H$ are disjoint on the same sphere, nor by $c^2$ from its smaller shell. Thus $T$ contains a pair $b_0+g,b_0-g$ with integral midpoint $b_0\in S_{32}$ perpendicular to $g$, by the two shell equations. The only choices are $b_0=\pm p$ by the checker. Conjugate the third complex coordinate of all fields if necessary so that
$$
                          p+g,p-g\in T.                      \tag{3}
$$

* If $H\ne0$, an occupied $h$ similarly forces $b_1+h,b_1-h\in T$ for some $b_1=\pm r$.
* If $c\ne0$, choose an occupied $k$ on shell 2433. The squared lengths in $\mathcal G+\mathcal G$ and $\mathcal H+\mathcal H$ are $4$ times $0,256,2178,2434$, never $4\cdot2433$. Thus $2k$ also forces a pair $b_1+k,b_1-k\in T$, now with $b_1\in S_{33}\cap k^\perp$. All such choices are allowed, without any prior condition on the support of $c$.

In either case let $A$ be the union of the two forced pairs, starting with (3). Write
$$
              \mathcal R(d)=\{(q,r)\in S_{2466}^2:q-r=d\}.
$$

**First pass.** Start with all $z\in S_{2466}$. Retain $z$ in $T_1$ only if for every $a_0\in A$:
1. $z\ne-a_0$;
2. either $z-a_0\in\mathcal D$ or $|\mathcal R(z-a_0)|>2$.

If $A\subseteq T$, then $T\subseteq T_1$. Indeed for a forbidden difference $z-a_0$ the pairs $(z,a_0),(-a_0,-z)$ are distinct by the first condition; the second pair is unavailable by the no-opposites property. Thus at least one additional ordered pair is needed to cancel the nonzero product $Z_z\overline{Z_{a_0}}$. Reject $A$ if $A\not\subseteq T_1$.

**Second pass.** For each $x,y\in A$ with $x-y\notin\mathcal D$, require some pair other than $(x,y)$ in $\mathcal R(x-y)$ with both endpoints in $T_1$. Reject $A$ if there is no such pair. This too is necessary since $T\subseteq T_1$.

The test uses every signed $g\in\mathcal G$ with (3), and every signed $h\in\mathcal H$ and both allowed midpoints, or every $k\in S_{2433}$ with every permitted midpoint. The rows count labeled choices, including equivalent orientations.

| Second forced pair | Choices | First-pass rejections | Second-pass rejections |
|---|---:|---:|---:|
| From $H$ | 32 | 32 | 0 |
| From $c$ | 768 | 752 | 16 |

The [checker](verify.py) computes pair counts from all ordered pairs of the 720-point sphere; for a second-pass difference it reconstructs the entire list by testing $z-d\in S_{2466}$ at every $z$ on that sphere. The [replay](replay.txt) shows that no choice survives. This proves $H=c=0$.

## 3. Orthogonality forces the high projection to vanish

Equation (2) now reads $|Z|^2=1-G^2$. All $G$ frequencies are perpendicular to $p$, so the scalar height-width rule places all $Z$ frequencies in one $p$-height. By (3) that height is $32$. Consequently $Z=e_p\gamma$ with $\gamma$ on $S_{2434}\cap p^\perp$, and
$$
                 (\Re\gamma,\Im\gamma,G)
$$
is a unit real three-vector field on this planar circle. It has just one antipodal pair: on a circle every nonzero sum has unique unordered summands, so the norm equation gives isotropic coefficients and perpendicular real planes for different pairs. Two such planes cannot fit. Thus the pair is $\pm g$, and both frequencies occur in $\gamma$ by (3). The polynomials $G,\gamma$ are independent over $\mathbb C$: otherwise $|\gamma|^2+G^2=1$ makes the square of a real nonconstant pure sinusoid a positive constant.

Using (1), orthogonality of the two high fields requires
$$
              \Re\big(i b\, e_u G X^*+e_p\gamma Y^*\big)=0.    \tag{4}
$$
Define the full carrier lists
$$
       \mathcal X=\{u-w:w\in S_{2459}\cap v^\perp\},\qquad
       \mathcal Y=\{p-q:q\in S_{2467}\}.
$$
The checker verifies $\mathcal X\subseteq\mathcal Y$, $\mathcal Y\cap(-\mathcal Y)=\varnothing$, and no two points of $\mathcal Y\cup(-\mathcal Y)$ differ by $2g$ for any $g\in\mathcal G$. These three lists have sizes $4,168,336$ respectively for $\mathcal X,\mathcal Y,\mathcal Y\cup(-\mathcal Y)$.

In (4), after adding the conjugate, each carrier in this signed union is therefore separate from all other carriers at **both** translates by $\pm g$. The terms on the positive list $\mathcal Y$ come only from the displayed product, not its conjugate. At each $l\in\mathcal Y$ we get the two-term identity
$$
                   i b(e_u X^*)_l G+(e_p Y^*)_l\gamma=0 .
$$
Independence forces $(e_u X^*)_l=0$ for all these $l$. This gives $X=0$, a contradiction. The rank-four case and the theorem follow. $\square$
