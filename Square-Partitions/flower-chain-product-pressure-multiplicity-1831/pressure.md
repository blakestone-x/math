# The shared pressures leave all $r$ quintics independent

Use the labelling of the [statement](theorem.md). Let $\rho_j$ be the central pressure at fan $j$, and write its six local deficits as $\delta_{j,k}=1-p_{j,k}/\rho_j$. For each center take the scalar equation $G(D_j,\delta_j)=0$ of [the two-fan calculation (2)](../twin-flower-twenty-five-equilibria-1829/pressure.md). Each equation uses only one $D_j$, but the physical pressures are shared.

## 1. Matching along the chain

Use the two reflected curves $A(e),B(e)$ of the [confluent data](../twin-flower-twenty-five-equilibria-1829/pressure.md#1-confluent-data-for-one-star), of type $A$ at even $j$ and type $B$ at odd $j$. Each curve multiplied by its small positive parameter makes the equation vanish to order exactly five in $D$ at $D=1$. For clarity the rows at zero are
$$
 \begin{array}{c|rrrrrr}
 &0&1&2&3&4&5\\\hline
 A(0)&2&1&-1&1&-1&-2\\
 A'(0)&a&b&c&c&b&a\\
 B(0)&1&2&-2&-1&1&-1\\
 B'(0)&b&a&a&b&c&c
 \end{array}
 \quad
 (a,b,c)=(5/2,-26/3,-17/6).
$$
Write $u_j$ for the selected curve and prescribe $p_{j,k}=\rho_j(1-e_j u_j(e_j)_k)$. Give names to the two right labels $H_j,L_j$ in the order of decreasing leading local deficit, and similarly to the left labels $H_{j-1},L_{j-1}$. Thus the right pair is $(0,1)$ for type $A$ and $(1,0)$ for type $B$, while the left pair is $(3,4)$ for type $A$ and $(4,3)$ for type $B$. This agrees with the physical identifications. Call the two remaining labels $M_j,N_j$ in order of local values $-1,-2$. In either type:
$$
 \begin{array}{c|rrrrrr}
 &H_j&L_j&H_{j-1}&L_{j-1}&M_j&N_j\\\hline
 u_j(0)&2&1&1&-1&-1&-2\\
 u'_j(0)&a&b&c&b&c&a .
 \end{array}
$$

Start at $\rho_0=1,e_0=e$. Recursively solve the two **exact** equations for the left pair of fan $j+1$ to have the pressures already prescribed on the right pair of fan $j$. At $(\rho_{j+1},e_{j+1})=(1,0)$ the two rows of the Jacobian on those variables are $(1,-1),(1,1)$. This yields analytic functions of $e$ for any fixed finite chain. At first order, writing $\lambda_j=2^{-j}$,
$$
 e_j=\lambda_j e+O(e^2),\qquad
 \rho_j=1-3(1-\lambda_j)e+O(e^2).
 \tag{2}
$$
Indeed the amplitude halves and the central deficit increases by $3\lambda_j e/2$ per step, from the two equations. Every $e_j$ is positive for small positive $e$.

## 2. No collisions of physical pressures

For a label with pressure $p$, write $d=\lim_{e\to0}(1-p)/e$. From (2) the values of $3-d$ are
$$
 3\lambda_j\ \text{at center }j,\quad
 \lambda_j,\ 2\lambda_j,\ 4\lambda_j,\ 5\lambda_j
 \ \text{at }H_j,L_j,M_j,N_j
$$
and $2,4$ at $H_{-1},L_{-1}$. The odd factors 3 and 5 therefore produce no ties. All possible repetitions among the powers of 2 lie in the lists
$$
 H_{j-1},\ L_j,\ M_{j+1}
$$
with absent labels suppressed (allow $j=-1$ for the initial pair $L_{-1},M_0$). For each defined pair the differences from the middle label are
$$
 \begin{aligned}
 p_{H_{j-1}}-p_{L_j}&=-(c-b)\lambda_j^2 e^2+O(e^3),\\
 p_{M_{j+1}}-p_{L_j}&=-(c-b)\lambda_{j+1}^2 e^2+O(e^3).
 \end{aligned}
$$
The first is within fan $j$ and the second within fan $j+1$, so the unknown higher-order corrections to the central pressures cancel to the order needed. Since $c-b\ne0$ and consecutive $\lambda$'s differ, all entries are distinct. The parameter $e$ may be chosen after the chain length is fixed.

## 3. Simultaneous rank and normal form

At the matched pressures consider, for each fan, the five Taylor coefficients of $G$ in $D_j-1$ at degrees $0,\ldots,4$. Their joint derivative in the $5r$ physical pressure variables **other than** $H_{-1},L_{-1}$ has full rank for small $e>0$. Group the columns in order by center $j$ and its four newly introduced labels $H_j,L_j,M_j,N_j$. The matrix is block lower triangular, because the only previous labels entering the $j$-th equation are the two on its left. Its diagonal blocks are exactly the five-row derivatives with those two labels held fixed. To see they are invertible, divide row $k$ ($1\le k\le5$) by $e_j^k$ and use $u=\delta_j/e_j$ as local variables at fixed amplitude. As shown in [the individual rank calculation](../twin-flower-twenty-five-equilibria-1829/pressure.md#3-independence-after-coupling), the limiting five-row derivative in $u$ has kernel the line through $u_j(0)$. Variations with the two left pressures fixed span the five-plane where the variations of the two left deficits divided by their respective pressures agree. Its limit has the two entries equal, whereas the limiting radial vector has entries $1,-1$ there. The plane restriction is therefore invertible. Removing the scale factors leaves the same rank.

Apply analytic preparation separately to each equation at the common pressure vector, as in [the two-fan argument](../twin-flower-twenty-five-equilibria-1829/pressure.md#4-the-simultaneous-analytic-normal-form). Each equation becomes a unit times a monic quintic in $s_j=D_j-1$ with all five lower coefficients $a_{jk}$ zero at the base point. Differentiating its Taylor coefficients of orders $0,\ldots,4$ changes the five pressure-derivative rows by an invertible triangular matrix per fan. Thus the $5r$ coefficient differentials together with the two initial pressure differentials are independent. With $t_j=s_j+a_{j4}/5$ remove the fourth-degree term, writing $b_{jk}$ for the remaining four coefficients. At the base point $db_{jk}=da_{jk}$, $k=0,\ldots,3$.

Consequently the $r$ coordinates $-b_{j0}$ together with $y$ consisting of the $r$ triples $b_{j1},b_{j2},b_{j3}$, the $r$ coefficients $a_{j4}$ and the two recentered initial pressures are analytic coordinates on target pressure space. Adding the $t_j$ gives coordinates on the ambient set of all $D$ values and pressures. On the common zero set the first $r$ target coordinates are precisely the quintics in (1) of the [statement](theorem.md). This is a graph in the coordinates $((t_j),y)$, yielding the simultaneous normal form.
