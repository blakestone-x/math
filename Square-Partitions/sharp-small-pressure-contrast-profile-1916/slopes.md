# Gate II. A uniform slope separation from the four-face branch

Here areas are in the normalized length scale $p_-=1$. We write $B_i$ for area, $b_i=\sqrt3 B_i$, and $R_i=1/p_i$ for reciprocal pressure, so that $r\le R_i\le1$ where $r=(1+\tau)^{-1}$ and $\tau\downarrow0$ is the imposed pressure-ratio excess. An **ear** of the rhombus is a face with two bounded neighbors; a **spine face** has three. These terms concern the four-face topology only.

We establish three local statements, for use after the [structural argument](structure.md).

1. The least area range near the common-pressure rhombus, over $r\le R_i\le1$, is attained only for radii $r$ at both ears and $1$ at both spine faces. Its value $\Phi(\tau)$ satisfies
$$
             \Phi(0)=W_*=\frac\pi6-\frac1{4\sqrt3},\qquad
             \Phi'(0)=-K,\qquad K=\pi+\frac{58}{9\sqrt3}.
$$
2. Every selected $F,J$ contact from case 3 of the structural conclusion satisfies
$$
     \limsup_{\tau\downarrow0}\frac{W_*-(B_F-B_J)}{\tau}
           \le L=\frac1{\sqrt3}
            \left(\frac{2\pi\sqrt3}3+
             \left.\frac{24x^3-72x^2-90x+151}{18}\right|_{x=1/10}\right)
           <K .                                                     \tag{1}
$$
This is a sequential statement for contacts converging as specified there.
3. A double and a triple tending to their common-pressure models have component means separated by at least $W_*-2B_2\tau+O(\tau^2)$, where $B_2=2\pi/3+\sqrt3/4$ and $2B_2<K$.

## 1. Area coordinates for the calculation

These are local formulas, not an assumption of global parametrization. With the sites of [Gate I](structure.md#1-inputs-and-notation) the potential is
$$
              h_i(X)=\frac{|X-O_i|^2}{2R_i}-\frac{R_i D_i}{2}.
$$
An exposed face has $D_i=1$. Across each bounded contact the two values agree and the gradients have difference of norm one. It follows that
$$
      |O_i-O_j|^2=R_iR_j+(R_i-R_j)(R_iD_i-R_jD_j).                  \tag{2}
$$
Indeed at a point of the contact use $O_j-O_i=R_i g_i-R_j g_j$ and $|g_i|^2=D_i+2h_i/R_i$. Conversely (2) implies the unit jump on $h_i=h_j$.

For both patches considered below the site triangles are built successively by adding a site of given distances to two earlier sites. At all $R_i=1$ these are equilateral triangles. For prescribed nearby data they are analytic up to rigid motion on the required orientation branch. Each junction is determined near its limiting position by the two independent equations equating incident potentials, including $h_0=0$ on the outside: two gradients of the differences are linearly independent, by the $120^\circ$ law. The correct orientation at each junction persists. Each short inner edge is the near-straight branch of the equation of equal potentials between its endpoints; it varies analytically, for example as a graph over its model direction by the nonzero normal derivative. Exterior edges vary by their chosen oriented circle intervals, also for arcs that are or approach semicircles. Thus the relevant areas extend to analytic functions of the local data by Green's formula. This only uses the incident sites, not any extension of the physical patch to a full equilibrium for freely varying parameters.

For the **whole rhombus**, these formulas really do give embedded equilibria for every sufficiently small independent variation of its four radii: the triangles share the spine edge and lie on opposite sides. At each vertex the gradient differences have norm one by (2) and the exterior formula, so the openings are $120^\circ$. With the chosen side orientations the jumps are outward unit normals by continuity of their signs. The curvatures are the pressure jumps: differentiate the gradient jump along the contact. All lengths and all transverse angular separations at vertices persist; away from small disjoint vertex neighborhoods the nonincident compact pieces were separated. Within each neighborhood the three outgoing arcs remain in disjoint sectors off the common vertex, by bounded curvature. There are therefore no additional contacts or crossings and the incidences persist. Conversely all nearby equilibria are captured because the local branch choices just described are forced. The base rhombus is the one explicitly constructed in [1904 §4](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md#4-sharpness-at-four-faces-and-on-arbitrarily-long-chains).

Hold the $D_i$ fixed when differentiating at $R_i=1$. Put $\rho_i=\dot R_i,\ V_i=\dot O_i$. The velocity and speed formulas are
$$
 \begin{aligned}
 (O_j-O_i)\cdot(V_j-V_i)
     &=\tfrac12[(1+D_i-D_j)\rho_i+(1+D_j-D_i)\rho_j],\\
 E_i(X)=-\dot h_i(X)
     &=\tfrac12(|X-O_i|^2+D_i)\rho_i+(X-O_i)\cdot V_i,\\
 \dot B_i&=\sum_j\int_{ij}(E_i-E_j)\,ds,\qquad E_0=0 .
 \end{aligned}                                                      \tag{3}
$$
The first equation differentiates (2); the second differentiates at fixed $X$. Since the gradient jump is the outward unit normal, $E_i-E_j$ is exactly the outward normal speed, giving the area derivative by differentiation of the oriented area integral with endpoint terms cancelling.

## 2. Optimizing the rhombus

Use spine sites $(0,0),(1,0)$ and ear sites $(1/2,\pm\sqrt3/2)$. Increase the two ear radii together at speed one, holding the two spine sites and radii fixed. By (2) the upper site moves vertically at speed $1/\sqrt3$ and the lower is its reflection. On the upper outer semicircle (3) integrates to $\pi+2/\sqrt3$. Along the seam from $(-1/2,\sqrt3/2)$ to $(1/2,\sqrt3/6)$, with affine parameter $u\in[0,1]$, the upper ear has
$$
          E=1-4u/3+2u^2/3,\qquad ds=2\,du/\sqrt3 .
$$
The spine speed function is zero. This gives $10/(9\sqrt3)$ of area derivative to the ear and the negative to the spine. By symmetry the derivatives per ear and per spine face are
$$
                  H=\pi+\frac{38}{9\sqrt3},\qquad
                  -\frac{20}{9\sqrt3},
$$
respectively. Their difference is $K$.

Let $\Delta$ be mean ear area minus mean spine area. At the base, $\Delta=W_*$ and the two partial derivatives with respect to the ear radii each equal $K/2>0$. By dilation, all four partials sum to $2W_*$. The two equal spine partials are therefore $W_*-K/2<0$. These strict signs persist throughout a small box of radii. Hence
$$
       \max B_i-\min B_i\ \ge\ \Delta\ \ge\
       \Delta(r,r,1,1)=\Phi(\tau),
$$
listing ears first. The second equality condition forces the exact radii displayed. Conversely, at those radii each pair has equal areas by reflection symmetry, and the ear areas remain larger. Thus both inequalities are equalities. Since $r'(0)=-1$, the stated slope of $\Phi$ follows. The common ear area on this branch is $B_3-H\tau+O(\tau^2)$ with $B_3=\pi/2+1/\sqrt3$ the area per face in the symmetric triple.

## 3. Differentiating a three-to-four boundary step

We have consecutive faces $i=F$ and $j=J$. Their bounded neighbors in order are
$$
                        i:(\ell,a,j),\qquad j:(i,a,b,k)
$$
in the notation of [Gate I, case 3](structure.md). Here $b$ in a list of labels denotes a face. All sites in this patch except $a$ are exposed, and $D_a=1+2x$; **in this calculation** $x$ denotes the actual varying parameter, with limit in $(1/10,1/2)$. The other middle parameter is identically zero, not just tending to zero. After orientation and placement the limiting sites are
$$
 \begin{array}{c|rrrrrr}
       &i&j&a&\ell&b&k\\ \hline
 X &0&1&1/2&-1/2&3/2&2\\
 Y &0&0&\sqrt3/2&\sqrt3/2&\sqrt3/2&0 .
 \end{array}
$$
In fact the successive site triangles attach at $ij,ia,ja,jb$, adding $a,\ell,b,k$ respectively. Their orientation signs follow from the contacts at the successive inner junctions, or from the outward normals increasing by $60^\circ$ in the counterclockwise order on a face. The six sites are distinct. The common-pressure patch at fixed $x$ has
$$
                        B_i-B_j=W_*
$$
identically by (3) of Gate I with $y=0$. This is crucial: one can Taylor expand in the six radii at the **current** $x$ with a bounded quadratic remainder near its subsequential limit. No rate of convergence of $D_a$ is required. We are expanding the two analytic area functions of §1, regardless of any global constraints on the rest of the configuration.

The coefficients of $\rho_q$ in $\sqrt3(\dot B_i-\dot B_j)$ from (3) are
$$
\begin{array}{c|l}
 q & c_q\\\hline
 i &2\pi\sqrt3/3+(4x^3-30x^2-33x+59)/9\\
 j &-\pi\sqrt3/3-(4x^3-30x^2-33x+70)/9\\
 a &0\\
 \ell &-2(x-1)^2(4x+5)/9\\
 b &(2x-1)(8x^2-2x-13)/18\\
 k &10/9 .
\end{array}                                                        \tag{4}
$$

Here are the steps to compute or check the entire table. Fix $V_i=0,\ V_j=((\rho_i+\rho_j)/2,0)$. Determine each subsequent velocity by the first line of (3) with the two named earlier sites; these are two-by-two systems with fixed equilateral coefficient matrices. For a face $u=i,j$ and neighbor $v$ in its displayed list, use $n=O_v-O_u$, the counterclockwise $90^\circ$ rotation $Tn$ of $n$, and
$$
 X=O_u+\tfrac12(1+D_u-D_v)n+\tfrac z{\sqrt3}Tn,\qquad
       -H_{\rm next}\le z\le H_{\rm prev},
 \qquad H_w=(1+D_u+D_v-2D_w)/2 .
$$
Take $H_{\rm ext}=3/2$ for a missing neighbor at the end of a list. These are the signed endpoint heights of [1888 §2](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/local.md#2-lengths-and-areas) multiplied by $\sqrt3$, with the previous neighbor on the positive side in the displayed order. For each straight contact add
$$
                   \int (E_u-E_v-V_u\cdot n)\,dz
$$
over that interval. The subtraction accounts for the moving center on the exterior arc, by the vanishing integral of the outward normal over the full boundary. Finally add $\sqrt3\rho_u$ times the exterior angle, $2\pi/3$ for $i$ and $\pi/3$ for $j$. This yields the scaled derivative of each area; subtract the second from the first. For instance, the term from varying $R_a$ alone is $(2x+1)^2(10x-13)/18$ for each area, so it cancels. The [rational checker](check.py) evaluates these rules for all six basis vectors at four distinct rational $x$ inside $(1/10,1/2)$. This proves the displayed polynomial identities by interpolation: velocities are affine in $x$, the interval endpoints are affine, and the integrated polynomial has degree at most three in $x$ via affine change to a fixed interval. The variable $\pi$ occurs only in the two exterior angles.

On $1/10\le x\le1/2$ the positive part sum in (4) is
$$
 c_i+c_b+c_k=\frac{2\pi\sqrt3}3+\frac{24x^3-72x^2-90x+151}{18}.
$$
Indeed $c_i>0,c_j<0$ by the displayed bounds on $x$, $c_a=0,c_\ell\le0$, $c_b\ge0$ and $c_k>0$. The polynomial is decreasing there since its derivative is $4x^2-8x-5<0$. As $-\tau\le R_q-1\le0$, the Taylor expansion proves (1). For the strict comparison use
$$
 \sqrt3(K-L)
   = 2Z+\frac{58}9-\left.\frac{24x^3-72x^2-90x+151}{18}\right|_{x=1/10}
   >0
$$
by $Z>9/10$. This comparison uses the common pressure scale of the network, not a rescaling by the pressures of the two selected faces.

## 4. Comparing the double and the triple

At the symmetric model the derivative of the component mean area with respect to each radius is $2B_n/n$ by label symmetry and dilation ($n=2,3$). The analytic local formulas are justified in [1901, local §1](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/local.md#1-local-uniqueness-at-the-model-shapes); the inverse assertion there is not needed. In particular the double mean is at least $B_2-2B_2\tau-O(\tau^2)$ and the triple mean at most $B_3+O(\tau^2)$. Their difference is at least $W_*-2B_2\tau-O(\tau^2)$. Since
$$
                   K-2B_2=\frac1{\sqrt3}\left(\frac{58}9-\frac32-2Z\right)>0 ,
$$
this loses less than the rhombus at first order. We will also use that the triple mean is at least $B_3-2B_3\tau-O(\tau^2)$, where $2B_3<H$. In each case the estimate is for the area function of that fixed finite model, with no summation of errors over different components.
