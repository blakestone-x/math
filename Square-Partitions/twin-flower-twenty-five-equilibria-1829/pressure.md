# Matching two pressure vectors and proving simultaneous jet rank

Use the labels in the [statement](theorem.md). For star $i=A,B$ set $\delta_j^i=1-p_{i_j}/p_i$ and take its intrinsic scalar $D_i$. The equation for one star, on parameters near $D=1,\delta=0$, is
$$
 G(D,\delta)=\frac{\sqrt3}{D}\sum_{j=0}^5
 \left(\arccos
  \frac{1-D(\delta_j+\delta_{j+1}-2\delta_j\delta_{j+1})}
   {2\sqrt{(1-D\delta_j(1-\delta_j))(1-D\delta_{j+1}(1-\delta_{j+1}))}}
 -\frac{\pi}{3}\right)=0 .
 \tag{2}
$$
This is the [single-star closure](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md). It is invariant under the dihedral permutations of a ring. We study two such equations $G(D_i,\delta^i)=0$ with the specified identifications, independently of their geometrical realization.

## 1. Confluent data for one star

We apply the [single-star confluent calculation](../quintic-planar-flower-pressure-singularity-1806/theorem.md) at $D=1$, recording its data and the required derivatives. There is a real analytic curve $u(e)$ with
$$
 u(0)=(2,-2,-1,1,-1,1),\qquad
 u'(0)=(a,a,b,c,c,b),\qquad
 (a,b,c)=(5/2,-26/3,-17/6)
$$
such that $G(D,e\,u(e))$ has a zero of order exactly five at $D=1$ for sufficiently small positive $e$. In fact $\partial_D^5G/5!=-7e^6/3+O(e^7)$ there. To recall the rank information, the scaled five rows
$$
 \Psi_k(e,u)=\frac{\partial_D^{k-1}G(1,e\,u)}
 {(k-1)!\,e^k},\qquad 1\le k\le5 ,
$$
are analytic at zero, with $\Psi_k(0,u)=M_k(u)$ homogeneous of degree $k$ by the [angular expansion](../fivefold-planar-flower-pressure-multiplicity-1798/moments.md). At $u(0)$ the five rows vanish and their derivative in $u$ extended by the row for $u_0-u_1$ has determinant $320/3$. These are the [fivefold Jacobian and splitting coefficients](../fivefold-planar-flower-pressure-multiplicity-1798/construction.md) with node sum $5$ in the confluent case. In particular the five-row derivative has rank five and its kernel is exactly the radial line through $u(0)$, by homogeneity.

Let $A(e)_j=u(e)_{-j}$ and $B(e)_j=u(e)_{j-1}$, using the same letters as for the stars when the argument is present. Then
$$
 \begin{array}{c|rrrrrr}
 &0&1&2&3&4&5\\\hline
 A(0)&2&1&-1&1&-1&-2\\
 A'(0)&a&b&c&c&b&a\\
 B(0)&1&2&-2&-1&1&-1\\
 B'(0)&b&a&a&b&c&c .
 \end{array}
$$

## 2. Exact matching and pairwise distinctness

Take $p_A=1$, $p_{A_j}=1-e A(e)_j$. Choose $p_B=\rho$ and $p_{B_j}=\rho(1-f B(f)_j)$ by solving
$$
 \rho(1-f B(f)_4)=1-e A(e)_0,\qquad
 \rho(1-f B(f)_3)=1-e A(e)_1 .
 \tag{3}
$$
At $e=0,\rho=1,f=0$ the derivative on the left in $\rho,f$ has rows $(1,-1),(1,1)$, hence is invertible. The analytic solution satisfies
$$
 \rho=1-\tfrac32 e+O(e^2),\qquad f=e/2+O(e^2).
$$
Thus $f>0$ for small positive $e$. In particular **both** scalar equations have their order-five zeros at 1 for one physical pressure vector.

For distinctness, the leading deficits $(1-p)/e$ at zero are $0$ at $A$, the row $A(0)$ on its ring, and $3/2$ at $B$. For the four remaining labels $B_0,B_1,B_2,B_5$ they are $2,5/2,1/2,1$, respectively. The possible ties among distinct labels are the two $-1$ entries of $A$, the two entries $U,B_0$ with leading deficit 2, and the three entries $V,A_3,B_5$ with leading deficit 1. The first pair separates at second order by $b\ne c$; the second separates in the $B$ row by the same difference since $U=B_4$. For the triple,
$$
 p_{A_3}-p_V=-(c-b)e^2+O(e^3),\qquad
 p_{B_5}-p_V=-(c-b)e^2/4+O(e^3).
$$
All differences are therefore nonzero for sufficiently small positive $e$.

## 3. Independence after coupling

Fix one such small $e>0$ and the resulting physical pressure vector $p^*$. For each star consider the five coefficients of orders $0,\ldots,4$ in the expansion of $G(1+s,\delta^i)$ in $s$, as functions of all the physical pressures. Their joint derivative has rank **ten even keeping $p_U,p_V$ fixed**.

Indeed within either star, vary its center pressure and its four nonshared petal pressures. Keep the amplitude $e$ for $A$, $f$ for $B$, fixed when converting variations of deficits to variations of $u$. The resulting five-dimensional subspace of deficit variations is
$$
 \left\{v:\ \frac{v_U}{p_U}=\frac{v_V}{p_V}\right\}.
$$
The common ratio is the center pressure variation divided by the square of the center pressure, and the other four entries vary independently. Scaling by the reciprocal amplitude leaves this subspace unchanged. Its limit as $e\to0$ is the hyperplane $v_U=v_V$. But neither limiting radial kernel lies there: the shared entries are $(2,1)$ in $A(0)$ and $(1,-1)$ in $B(0)$, in $U,V$ order. By continuity the derivative of the five scaled rows in §1 is invertible on this subspace for small $e>0$. Removing their nonzero scale factors preserves rank. With the shared entries fixed these two five-variable matrices are on disjoint variables, as required.

## 4. The simultaneous analytic normal form

Apply the [one-variable preparation argument](../quintic-planar-flower-pressure-singularity-1806/theorem.md) to each scalar equation with the **same** pressure parameters $p$. At $p^*$ and $s_i=D_i-1$ each is a unit times
$$
 s_i^5+a_{i4}(p)s_i^4+\cdots+a_{i0}(p),\qquad
 a_{ij}(p^*)=0.
$$
The coefficients are real analytic: one may complexify the germ, use the logarithmic derivative on a small circle isolating the five zeros counted with multiplicity, and recover the monic polynomial by Newton identities. The quotient is a unit by analytic removal of those zeros (or its Cauchy integral). At the base parameter, differentiation of the first five Taylor coefficients only sees the derivative of the monic polynomial multiplied by the original unit, since the derivative of the unit multiplies $s_i^5$. This is an invertible triangular change of the five derivative rows in each block. Hence the ten $a$ differentials together with $dp_U,dp_V$ are a basis.

Translate $t_i=s_i+a_{i4}/5$ to remove degree four, with remaining coefficients $b_{ij}$, $0\le j\le3$. At $p^*$, $db_{ij}=da_{ij}$ for these degrees. Thus use the twelve target coordinates
$$
 -b_{A0},-b_{B0},\quad
 y=\left((b_{i1},b_{i2},b_{i3},a_{i4})_{i=A,B},\
               p_U-p_U^*,p_V-p_V^*\right).
$$
They are analytic coordinates by the rank calculation. Together with $t_A,t_B$ they give coordinates in the ambient space of $D_A,D_B,p$. On the common zero set the first two pressure coordinates are the two monic quintics displayed in (1) of the [statement](theorem.md). Thus that set is a smooth real analytic graph on $(t_A,t_B,y)$ and its pressure projection is exactly (1). This argument needs both the rank calculation and the independence of the two scalar variables; preparation alone would not imply a product unfolding.
