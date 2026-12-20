# The exact power cost of approaching the efficiency ceiling

## 1. Result

Use the [efficiency theorem](efficiency.md) at a fixed $r\in(0,1)$ with one channel, $T_H=1$ and common Landauer prefactor one. A designer chooses any fixed measurable transmission between zero and one, then power is maximized over both potentials, with no heat constraint. Consider the achievable pairs of positive maximum power $P$ and efficiency $\eta$ there. Allow either polarity in finding the maximum. If a device has several maximizing settings, each associated pair counts.

**Theorem.** For all sufficiently small $P>0$, the largest efficiency $\eta_{\rm opt}(P)$ is attained by a single full interval at its own global power maximum. The interval width is uniquely determined by $P$. Equality requires that interval up to translation, reflection and null sets. These conclusions hold even if the competing settings may be arbitrary positive stationary points of arbitrary transmissions.

Let $\eta_*=s/(1+u_*)$ be the sharp single-line efficiency from the efficiency theorem, $s=1-r$. There is a positive explicit constant $K(r)$ given below such that
$$
               \eta_{\rm opt}(P)=\eta_*-K(r)P^2+O(P^4).
$$
The function is analytic in $P^2$ near zero. Conversely, imposing efficiency at the power maximum at least $\eta_*-\epsilon$ gives largest peak power
$$
               \sqrt{\epsilon/K(r)}+O(\epsilon^{3/2}).
$$
For small positive $\epsilon$ this is the same single-interval branch. We prove strict supporting lines in the plane of peak power and heat, so devices far from zero power are included in the converse. The result is local in the efficiency target for each fixed temperature ratio.


## 2. Stationary moments and rigidity

Use $u=x/w-1$ from the efficiency theorem, with $x=w(1+u)$ and $y=w(1+u/r)$. Write $f(u)$ for the transmission in this coordinate at a chosen positive-voltage stationary setting. Set
$$
 \begin{aligned}
     D(w,u)&=s w^2\phi,\qquad  H=H_w(u),\quad C=C_w(u),\\
     M&=s Q-P,\qquad Q=\text{hot heat}.
 \end{aligned}
$$
Thus $\eta=s/(1+M/P)$. The transformed moments are
$$
     P=\int D f\,du,\qquad M=\int uD f\,du,\qquad
     \int(H-1)D f\,du=\int(C-1)D f\,du=0.                      \tag{1}
$$
Use continuous limits at $u=0$ for the products. The efficiency theorem is $M/P\ge u_*$, strictly here.

We first record rigidity for settings where $M/P\to u_*$. They necessarily have $w\to w_0$.

For $w\ge w_0$ use $H$ alone and $\kappa=-\partial_u H(w_0,u_*)>0$. Put
$$
          R=H-1+\kappa(u-u_*).
$$
Then $R D\ge0$ everywhere. On $u>0$, $R$ dominates the strictly supported remainder for $H(w_0,u)$ in the tangent lemma. This latter remainder is strictly positive off $u_*$ and diverges at zero and infinity. On a compact neighborhood of $u_*$, $w\ge w_0+\delta$ with $\delta>0$ increases $H$ by at least a fixed positive amount, by monotonicity. This gives $\inf_{u>0}R>0$ uniformly there. Since $\int_{u>0} D f\,du\ge P$ but $\int R Df\,du=\kappa(M-u_*P)$, such voltages are excluded.

For $0<w\le w_0-\delta$ use the convex combination $T=\theta H+(1-\theta)C$ from (4) of the efficiency theorem and put $R=T-1+\kappa(u-u_*)$. On compact subsets of $u>0$, the kernels and their first $u$ derivatives extend continuously to $w=0$ with
$$
                   H(0,u)=r/u,\qquad C(0,u)=1/u.
$$
These still strictly bracket one at $u_*$ by strict monotonicity in $w$. Hence $\theta,1-\theta,\kappa$ are bounded above and bounded away from zero on the stated range, and the strict supporting property extends to zero. Outside any fixed neighborhood of $u_*$ in $u>0$ we have $R$ uniformly positive. Indeed $H\ge r/u$ controls zero, the linear term controls infinity and the remaining ranges are compact.

If $(M-u_*P)/P\to0$, it follows that $\int Df/P$ on $u>0$ concentrates at $u_*$. For clarity, on $u<0$ both $|D|$ and $|H D|$ are bounded by a common constant times $R D$ since $H,C<0$ and $\theta$ is bounded below. Thus the negative part costs $o(P)$ for both moments. Off any neighborhood of $u_*$ on the positive side, $H\le (R+1+\kappa u_*)/\theta$ gives the same negligible cost for $HD$. On a sufficiently small neighborhood $H$ is uniformly below one by monotonicity in $w$. This contradicts $\int H D f\,du=P$ in (1). This proves rigidity.


## 3. The small interval and its tangent data

From here on subscripts on $H,C$ denote partial derivatives. Unless arguments are indicated, all derivatives in the formula for a constant are taken at $(w_0,u_*)$. There
$$
       H_w>0,\qquad C_w<0,\qquad H_u<0,\qquad C_u<0,\qquad
                         H_{uu},C_{uu}>0
$$
by Section 3 of the efficiency theorem, including the strict derivative formulas in its proof. Define $\beta_*,\gamma_*$ by
$$
     \beta_* H_u+\gamma_* C_u=-1,\qquad
     \beta_* H_w+\gamma_* C_w=0.
$$
The coefficient matrix is nonsingular and both solutions are positive. Put
$$
  D_*=D(w_0,u_*),\quad A_*=\beta_* H_{uu}+\gamma_* C_{uu},\qquad
  K(r)=\frac{s A_*}{24(1+u_*)^2 D_*^2}>0 .                        \tag{2}
$$

Take a full interval $U_d=[m-d/2,m+d/2]$ in the $u$ coordinate for $d>0$ small. Choose $m=m(d)$ and $w=W(d)$ by imposing (1) there. Dividing the two zero moments by $d$ gives analytic equations even in $d$, with central values $(H-1)D,(C-1)D$ at $(w,m)$ when $d=0$. Thus the nonsingular matrix above gives analytic solutions in $d^2$ starting at $u_*,w_0$. In actual energy units the interval has width $W(d)d$. These are true global maxima. Indeed, dividing by the physical width gives the single-line power in the limit with convergence in $C^2$ on compact control sets. The uniform positive-power tail bound in the efficiency proof confines global maxima near the nondegenerate line maxima. Reflection about the interval center ties the two polarities, and the stationary branch is the unique nearby maximum on its side.

Write $P_d,M_d$ for its moments. To support this interval use
$$
       L(w,u;d)=u-b+\beta(H-1)+\gamma(C-1).
$$
First take $b,\beta,\gamma$ independent of $w$. Determine them by
$$
 \begin{aligned}
       L(W,m-d/2;d)=L(W,m+d/2;d)&=0,\\
       d^{-1}\int_{U_d}\partial_w(DL)(W,u;d)\,du&=0 .
 \end{aligned}                                                     \tag{3}
$$
Taking the average of the first two equations and their divided difference gives an analytic linear system in $d^2$. At zero the equations reduce to $b=u_*$ and the two defining relations for $\beta_*,\gamma_*$, the last with a factor $D_*>0$. Thus the solutions $b_d,\beta_d,\gamma_d$ are analytic in $d^2$ there with the displayed limits.

## 4. Varying the dual coefficients away from the candidate

All spectra satisfying (1) obey
$$
          M-b_dP=\int DL f\,du
$$
for *any* choice of $\beta,\gamma$ at the given $w$. Use this freedom by setting
$$
      \beta=\beta_d+B(w-W(d)),\qquad
      \gamma=\gamma_d+G(w-W(d)),\qquad b=b_d .
$$
This change preserves all of (3) by the zero moments in (1). Choose constants $B,G$ so that at $d=0,w=w_0,u=u_*$ the modified $L$ satisfies
$$
           L_{uw}=0,\qquad L_{ww}=1 .
$$
Indeed the added derivatives are $B H_u+G C_u$ and $2(B H_w+G C_w)$, giving the same nonsingular matrix. At this point $L=L_u=L_w=0$, $L_{uu}=A_*>0$. Thus the Hessian in $u,w$ is strictly positive definite.

At $d=0,w=w_0$ the modified function $L$ is strictly positive on $u>0$ except at $u_*$. This follows by adding the two tangent inequalities with weights $\beta_*,\gamma_*$. For $w$ near $w_0$ and small $d$, $L$ stays positive outside any prescribed small neighborhood of $u_*$ on $u>0$. Indeed near zero the two ratios diverge uniformly to positive infinity, at infinity the linear term dominates from below, and the rest is compact. For $u<0$ we have $L<0$ since $b,\beta,\gamma$ are positive and both ratios are negative. Consequently $DL$ can be negative only in the indicated neighborhood of $u_*$, where $D>0$.

Write $c(w,d)$ for the analytic local minimizer of $L$ in this neighborhood and $a(w,d)=-L(w,c(w,d);d)$. By the positive Hessian,
$$
                     a( w_0,0)=a_w(w_0,0)=0,\qquad
                     a_{ww}(w_0,0)=-1 .
$$
Consider the least integral against a transmission between zero and one,
$$
         \Psi(w,d)=\int\min(0,DL)\,du.
$$
It has the local form
$$
             \Psi(w,d)=-[a(w,d)]_+^{3/2} T(w,d),\qquad T>0
$$
with analytic $T$. To see this, change coordinates near $c$ to $v=(u-c)\sqrt{(L+a)/(u-c)^2}$, using the positive analytic square root. This has positive derivative and $L=v^2-a$. When $a>0$, substitute $v=\sqrt a\,z$. The factor after extracting $-a^{3/2}$ is the integral on $[-1,1]$ of $(1-z^2)D(w,u)\,\partial_v u$ in these coordinates. It is positive at the base point and analytic in $a,w,d$ by the uniformly convergent Taylor series in $v$, with odd terms integrating to zero. This gives the desired analytic extension by substitution even when $a\le0$.

The function $a T^{2/3}$ has strictly negative second $w$ derivative at $(w_0,0)$, hence on a common neighborhood. For $d>0$ small at $w=W(d)$ the two distinct roots in (3) enclose precisely the negative interval, by strict local convexity. Thus $a>0$ there and $\Psi_w=0$ by (3), since moving endpoints give zero boundary terms. It follows that $a T^{2/3}$ has its unique maximum at $W(d)$ in this neighborhood. So $\Psi$ has its unique minimum there, and that minimum is negative.

For $w$ outside the fixed neighborhood, rigidity gives $M/P\ge u_*+\delta$ for some $\delta>0$. Since $b_d\to u_*$, we have $M-b_dP>0$ there for small $d$. We have proved globally
$$
              M-b_dP\ \ge\ \Psi(W(d),d)= M_d-b_d P_d<0 .          \tag{4}
$$
Equality forces $w=W(d)$ and $f$ to fill exactly $U_d$ up to null sets.

## 5. Coefficient and inverse law

On $U_d$, expand
$$
       L_*(w,u)=u-u_*+\beta_*(H-1)+\gamma_*(C-1).
$$
Its value and first derivatives vanish at $(w_0,u_*)$, and its second derivative in $u$ there is $A_*$. Since $W(d)-w_0,m(d)-u_*=O(d^2)$, (1) gives
$$
 \begin{aligned}
       P_d&=D_*d+O(d^3),\\
       M_d-u_*P_d&=\int_{U_d} D(W,u)L_*(W,u)\,du
                     =D_* A_*d^3/24+O(d^5).
 \end{aligned}
$$
Only odd powers in $d$ occur by centered integration and analyticity in $d^2$ of the center and voltage. Thus $P_d$ covers a full interval above zero and has an odd analytic local inverse.

By (4), the small interval uniquely minimizes $M$ at $P=P_d$. Inserting the expansions into $s/(1+M_d/P_d)$ proves (2) and the asserted efficiency expansion. Moreover for every $P>P_d$, (4) gives
$$
            M/P\ \ge\ b_d+(M_d-b_dP_d)/P\ >\ M_d/P_d.
$$
Thus no device of greater peak power can match the interval's efficiency. Strict decrease of its efficiency for small positive $P_d$ and inversion of the expansion yield the stated converse.
