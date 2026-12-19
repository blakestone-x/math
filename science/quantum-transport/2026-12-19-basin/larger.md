# A radius of 0.010 across reversed contact gaps

Under exactly the hypotheses of the [fixed-schedule argument](proof.md), with the same stationary state $y_0$ and power $P_0$, the strict local bound extends to
$$
 P\le P_0-0.010\|y-y_0\|_2^2
 \qquad\text{when}\qquad \|y-y_0\|_\infty\le0.010.
$$
All five parameters vary independently. The estimate applies to every measurable reciprocal routing satisfying the two probe balances and the heat cap. As before, it gives no global optimum claim.

This supplement describes the changes to the fixed-schedule proof. The [checker](larger.py) imports its functions from [basin.py](basin.py) and uses [map10.txt](map10.txt). Run `python3 -B larger.py` in the same directory with the sibling local-optimum folder in place. The [output](larger.log) contains rounded diagnostics. The checks use interval endpoints.

## 1. An affine hot price

Use the notation of the fixed-schedule argument, $h=y-y_0$, $\rho=0.010$ and the new rational matrix $K$. Choose the same affine parameters $k=k_0+Kh$ but replace $p_H$ by
$$
 \widehat p_H=v-\lambda(2v+x)+2h_v K_5 h.
$$
This cancels the full quadratic term, making each price affine in $h$. Set $\tau=1+2h_v K_5h/v$, so that $0<\tau<1.001$. The other prices stay unchanged. For balanced scattering the price integral equals $\tau P-\lambda Q$, with $\lambda>0$. Hence
$$
 \tau(P-P_0)\le \lambda Q_*-\tau P_0+\int \widehat G\,dx
$$
where the maximum reward uses the new prices. All gains below use these prices.

With the schedule fixed at the stationary bands, the right hand side equals
$$
 J(h)-P_0+2h_v K_5 h\left(I_{\rm fixed}(h)-P_0/v\right).
$$
Here $J$ is the original fixed-schedule functional with the new matrix, before changing the hot price. The parenthesis vanishes at zero, so the constant and first derivative vanish and the Hessian at zero is still $J''(0)$. The checker computes it with the original bilinear expression for the hot price. To bound the remainder, use the **affine** expression instead. In equation (1) of the fixed-schedule argument, drop the entire last term. The only extra contribution is from $-\tau P_0$. Twice its absolute remainder beyond degree two is at most
$$
 \frac{4P_0\rho}{v_0v}\|K_5\|_1 h_v^2 < 0.007\|K_5\|_1 h_v^2
$$
when $h_v\ne0$, and zero when $h_v=0$. Use the same mesh and $10^{-12}I$ tail allowance. The checker bounds the intercept and slope of each price difference and the one-norms of their gradients by ten.

## 2. Comparing only two pairings

The same tail signs hold. On $x>0$, $f_H>f_B$, $f_A>f_C$, $p_H>p_B$ and $p_A>p_C$ by the negative roots of the two contact gains and the slope signs. The third pairing can be discarded. In fact
$$
 g_{HC}+g_{AB}-g_{HA}-g_{BC}
 =(p_H-p_B)(f_A-f_C)+(p_A-p_C)(f_H-f_B)>0.
$$
If both edges of the third pairing pay, the second pairing thus pays more. If only one pays, each of its two factors is positive in the orientation $HA$ or $BC$, because the occupation crossing precedes the price crossing. Both factors are strictly smaller than those of $HC$ by the inequalities above. When neither pays, reflection is available.

The checker compares the first two pairings on 2,215 cells. The first wins on $[0,0.10]$ and $[20.3,26]$, the second on $[0.33,13.6]$. The $AB$ occupation crossing exceeds $0.33$ and its price crossing lies below $13.6$. The $HC$ price crossing exceeds $20.3$ and lies below $26$. Thus in the remaining transitions it suffices to compare $g_{HB}+g_{AC}$ to $g_{HC}$. Use equation (4) of the fixed-schedule argument on $[0.10,0.33]$ and $[13.6,20.3]$ with the new prices. For $AC,AB$ retain the single-edge bounds (2) and (3). We treat $HB$ separately.

## 3. A weighted bound when the two roots exchange order

Let $c_0,p_0$ be the original occupation and price crossings of $HB$, with $D=c_0-p_0>0$. The displaced roots are $c=c_0+C$ and $p=p_0+H$. Let $\beta<0$ and $\sigma>0$ be the actual slope differences of the logit and price, respectively, oriented from $H$ to $B$. Factor the actual gain as
$$
 g_{HB}(x)=|\beta\sigma|\,k(x)\,P(x),\qquad P(x)=(x-c)(x-p),
$$
where $k$ is the positive divided difference of $-F$ between the two actual logits, continuously extended. In particular $k\le1/4$. The extra reward for changing the contact sign, divided by $|\beta\sigma|$, is bounded by
$$
 I=\int k(x)\left([P(x)]_+-\mathbf1_{x\notin[p_0,c_0]}P(x)\right)dx.
$$
The integrand is nonnegative. We show
$$
 2I\le \tfrac D4(C^2+H^2)+\tfrac M3(C-H)^2.                 \tag{5}
$$

**Ordinary order.** Suppose $c\ge p$. Replace $k$ by $1/4$ everywhere. For the unweighted integral the two exact contributions are
$$
 \int_{p_0}^{c_0}P=-D^3/6+D^2(H-C)/2+DCH,\qquad
 \int_p^c(-P)=(c-p)^3/6.
$$
Together they give $D(C^2+H^2)/2+(C-H)^3/6$. Thus it suffices to take $M\ge(C-H)_+/4$. Use the upper endpoint for $c$ and a bound $Y$ on $|H|$ from the price-root displacement formula in the fixed-schedule argument.

**Reversed order.** Now $t=H-C>D$ and $w=p-c=t-D>0$. Write
$$
 I=\int_{p_0}^{c_0} kP+\int_c^p k(-P).
$$
The first term is at most $\tfrac14\int_{p_0}^{c_0}[P]_+$. Since $[-P]_+\le w^2/4$, the unweighted positive-part integral is bounded by
$$
 -D^3/6+D^2t/2+DCH+Dw^2/4
 = DCH+Dt^2/4+D^3/12 \le D(C^2+H^2)/2 .
$$
The second term is exactly $w^3\bar k/6$, with
$$
 \bar k=\int_0^1 6s(1-s)k((1-s)c+sp)\,ds.
$$
Therefore it suffices to take $M\ge \bar k w^3/(w+D)^2$ in this case. The density decreases at the far negative energies reached by a reversed gap. Retaining this weight avoids the cost of using $1/4$ on that entire gap.

The checker partitions the interval for $c$ up to $p_{\max}=p_0+Y$ in cells of width at most $0.10$. Within each, upper-bound $w$ by the largest possible $p_{\max}-c$. The function $w^3/(w+D)^2$ is increasing for $w\ge0$. For $s$ in each subinterval of length $0.04$ use $x\le (1-s)c+sp_{\max}$ to upper-bound the two logits since their slopes are positive. If the larger upper logit is $u$, the logistic density at $\max(0,-u)$ bounds the divided difference by symmetry and monotonicity. Multiply by the exact mass of $6s(1-s)$ on that subinterval and sum. The resulting reversed-order bound on the required coefficient is below $0.684$ and the ordinary one below $0.747$. The checker takes the larger outward value.

## 4. Two slope ratios suffice

Write $U,V$ for the logit and price difference gradients at $c_0,p_0$, evaluated with respect to the state. Both differences are affine in the state, so $C=-Uh/\beta$ and $H=-Vh/\sigma$. Set $r=|\sigma/\beta|$. Multiplying (5) by $|\beta\sigma|$ bounds twice the contact correction by
$$
 (D/4+M/3)\left(r(Uh)^2+(Vh)^2/r\right)+\tfrac{2M}{3}(Uh)(Vh).
$$
The plus sign in the mixed term uses $\beta\sigma<0$. This expression is convex in $r>0$ for every $h$. Only the two endpoints of the enclosed ratio interval need testing.

At each endpoint the checker adds this matrix to the fixed-schedule Hessian and the other corrections. The sixteen orthant tests of the fixed-schedule argument prove that after the tail allowance the total matrix is strictly below $-0.0201 I$. Consequently $2\tau(P-P_0)\le-0.0201\|h\|_2^2$, which implies the stated result because $0<\tau<1.001$.
