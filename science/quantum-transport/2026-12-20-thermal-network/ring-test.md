# A finite pulse bound for opposite temperature deviations

Use the reciprocal two-probe ring of [the pulse theorem](ring-pulse.md), with exact Fermi profile. Both lead temperatures are one. Use scaled time $s=2\pi^2 t$, and equal probe densities $N=1/(4\pi^2)$, so the thermal coefficient $\Lambda/(2\pi^2)$ of [the network proof](network.md) is $I/4$. From now on all derivatives are in $s$. Drive lead zero alone with voltage $\epsilon\sqrt v U(s)$ for $v=\pi^2/3$ and
$$
 0<\epsilon\le0.1,\qquad 0\le U\le1,\qquad
 \operatorname{supp}U\subset[0,0.05],\qquad
                       \int U^2\ge0.04 .
$$
Use smooth pulses. For instance a smooth plateau equal to one on $[0.005,0.045]$ suffices. Both leads have zero voltage before and after.

**Proposed bound.** The confined whole-line response is unique. For $s\le-3$ put $\lambda_1=(1+\sqrt{37})/3$. Then
$$
  T_0(s)-1>0.0006\,\epsilon^2 e^{\lambda_1 s},
       \qquad 1-T_1(s)>0.0006\,\epsilon^2 e^{\lambda_1 s}.          \tag{1}
$$
For $\epsilon=0.1$ and $s=-3$ both margins exceed $4.8\cdot10^{-9}$. This is a small mathematical signal in a whole-line boundary-value problem. Starting from unperturbed equilibrium data instead gives no early signal. No laboratory resolution or physical validity is assumed.

## 1. Source bounds

Use
$$
 K=I-\tfrac12\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
  p'=-4 K p+2(U,0)^T
$$
for the probe potentials divided by $\epsilon\sqrt v$. Take the bounded whole-line solution. Positivity of the matrix exponential and its row sums $e^{-2s}$ for $s\ge0$ give
$$
         0\le p_1\le p_0\le 0.1,\qquad
       \int\max_i p_i^2\le0.01(0.05+1/4)=0.003 .
$$
Indeed the potential difference has nonnegative input and decay rate six. Write
$$
 b_0=\tfrac12[(p_0-p_1)^2+(U-p_0)^2],\qquad
 b_1=\tfrac12[(p_0-p_1)^2+p_1^2],\qquad h=K^{-1}b.
$$
Thus $b_i\le0.505$, $\int(b_0+b_1)\le 0.025+2\cdot0.003=0.031$ by nonnegativity of $U,p_0$.

Set $m_i=\log T_i^{-1/2}$, $r_i=T_i=e^{-2m_i}$. The equation in scaled time is
$$
 m''-K^{-1}m'-4m=\epsilon^2 h+\mathcal R,\qquad
 \mathcal R=1-e^{-4m}-4m-(m')^2+
                    K^{-1}[(e^{-4m}-1)m'] .                       \tag{2}
$$
Functions and products inside vectors are componentwise. Use subscripts $0,1$ on hatted quantities for the symmetric and antisymmetric coefficients $(x_0+x_1)/2$ and $(x_0-x_1)/2$. Then $\widehat h_0=b_0+b_1$ and $\widehat h_1=(b_0-b_1)/3$. In particular
$$
     \int (|\widehat h_0|+|\widehat h_1|)\le(4/3)0.031.
$$
The two pairs of positive and negative exponents of (2) are
$$
 \lambda_0,\eta_0=1\pm\sqrt5,\qquad
 \lambda_1,\eta_1=(1\pm\sqrt{37})/3 .
$$

## 2. Uniform smallness of all confined responses

Existence is given by the network theorem. On any confined solution integrate the Lyapunov inequality (1) of the pulse theorem in scaled time. The only change on its right is the additive vector
$$
                \epsilon^2 K^{-1}\big[b_i(1/r_i-1)\big]_i .
$$
This follows by using $B=1$, $\Lambda=I/4$ and $g=D\mathbf1+\epsilon^2 b$ in that calculation, with reference $f_*=\mathbf1$. At both ends of time the solution tends to equilibrium including the velocities. Indeed the uniform bounds for confined solutions and time shifts give whole-line limiting solutions at constant input, hence the equilibrium by the network theorem.

Writing $\mathcal E=\sum_i\int [(r_i-1)^2+(m_i')^2]$, summing rows and using the column sums of $K^{-1}$ equal to two gives
$$
       \mathcal E
            \le 2\epsilon^2\int\sum_i b_i(1-1/r_i)
            \le 2\epsilon^2 \sqrt{\mathcal E}\sqrt{0.505\cdot0.031}.
$$
The first inequality already gives finiteness since $1-1/r_i\le1$. In the second use $1-1/r_i\le |r_i-1|$. Thus $\mathcal E<0.063\epsilon^4$. Integration of $(r_i+2m_i-1)'$ from the past shows
$$
             0\le r_i+2m_i-1\le\mathcal E .
$$
This implies $|m_i|<0.01$ by convexity, and hence $|m_i|\le0.52|r_i-1|$ by the mean value theorem.

Write $X(s)=\max_i\{|m_i|,|m_i'|\}$. Since each row sum of $K^{-1}$ is two, (2) gives
$$
      \|\mathcal R(s)\|_\infty\le18 X(s)^2,\qquad
      \int X^2\le\mathcal E .
$$
Indeed the three terms cost at most $(8 e^{0.04}+1+8 e^{0.04})X^2$ in total.

Use the mode Green kernels of Section 3 of the pulse theorem. Each kernel and its first time derivative have modulus bounded above by
$$
             \tfrac34
             \begin{cases}
                 e^{\lambda_1(s-u)},&s\le u,\\
                 e^{\eta_0(s-u)},&s>u .
             \end{cases}                                          \tag{3}
$$
Here $u$ denotes the source time. Indeed $\lambda_0/(\lambda_0-\eta_0)<3/4$ and all the other prefactors have smaller modulus. For the thermal coordinate alone $1/4$ in place of $3/4$ suffices. Every bounded solution is given by these integrals, by absence of bounded homogeneous solutions on the line. Using the integral bounds gives
$$
        \sup X\le 0.031\epsilon^2+
                    (3/4)\cdot 2\cdot18\cdot0.063\epsilon^4
                       < 0.05\epsilon^2.
$$
This also gives uniqueness. On the ball just found the supremum-norm Lipschitz constant of $\mathcal R$ in state and velocity together is at most $36\cdot0.05\epsilon^2$ by differentiating (2). The integrated kernel bound including both modes is at most $2\cdot(3/4)(1/\lambda_1+1/|\eta_0|)<2$. Applying these bounds to the difference forces equality.

## 3. Early-time signs

For $J\ge1$ write $w_J(s)=\min(e^{-2\min(s,0)},J)$, $M_J=\sup_s w_J(s)X(s)$. The integral operator of (3) in the weighted supremum norm, including both modes, has norm at most
$$
  2\cdot\tfrac34\left(\frac1{\lambda_1-2}+\frac1{|\eta_0|}\right)<6.
$$
For the future part use $w_J(s)/w_J(u)\le e^{2(u-s)}$ when $u\ge s$. For the linear forcing the sharper bound $0.031\epsilon^2$ still holds, since it vanishes before zero.
Thus
$$
           M_J\le0.031\epsilon^2+6\cdot18\cdot0.05\epsilon^2 M_J .
$$
Sending $J\to\infty$ gives $X(s)\le0.034\epsilon^2 e^{2\min(s,0)}$.

Let $m^{\rm lin}$ be the solution discarding $\mathcal R$. For $s\le0$ the thermal kernel bound gives
$$
 \begin{aligned}
 e^{-\lambda_1 s}|m_i(s)-m_i^{\rm lin}(s)|
 &\le \tfrac24 \cdot 18\cdot(0.034)^2 \epsilon^4
       \left(\frac1{4-\lambda_1}+\frac1{\lambda_1}
                           +\frac1{4-\eta_0}\right)\\
 &<0.014\epsilon^4 .
 \end{aligned}
$$
Split the source integral over $[s,0]$, $[0,\infty)$ and $(-\infty,s)$, respectively. The linear solution has
$$
   m_j^{\rm lin}(s)=-\epsilon^2
        \big[c_0 e^{\lambda_0 s}+(-1)^j c_1 e^{\lambda_1 s}\big],
   \qquad c_i=\frac{\int_0^\infty e^{-\lambda_i u}\widehat h_i(u)\,du}
                         {\lambda_i-\eta_i}.
$$
The earlier estimates give $0\le c_0<0.007$. More importantly
$$
    c_1\ge
       \frac{(1-0.05\lambda_1)0.04-2\cdot0.1\cdot0.05}
                       {6(\lambda_1-\eta_1)}>0.001 ,
$$
using $6\widehat h_1=U^2-2U p_0+p_0^2-p_1^2$ and $p_0\ge p_1\ge0$.
For $s\le-3$ one has $e^{(\lambda_0-\lambda_1)s}<0.075$. Therefore
$$
    \min\{-m_0,m_1\}\ge
       \left(0.001-0.007\cdot0.075-0.014\cdot0.01\right)
                                     \epsilon^2 e^{\lambda_1 s}.
$$
Since $|T_i-1|\ge1.9|m_i|$ here, this proves (1).

The [rational replay](ring_check.py) checks the numerical margins using Python 3 and no external packages. It checks the estimates and does not numerically integrate a selected branch.
