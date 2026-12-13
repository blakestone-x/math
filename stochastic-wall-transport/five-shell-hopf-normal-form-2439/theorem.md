# A Hopf normal form for unit fields on the twelve tetrahedral differences

Let $\Gamma\subset\mathbb R^N$ be a full lattice, with frequencies $e_p(x)=\exp(i p\cdot x)$ on $\mathbb R^N/(2\pi\Gamma^*)$, where $\Gamma^*$ denotes the dual lattice. Take four affinely independent vertices $p_1,p_2,p_3,p_4\in\Gamma$ of a regular tetrahedron. Its twelve directed differences all lie on one positive shell. For example $0,u+v,u+w,v+w$ give these vertices if $u,v,w$ are mutually perpendicular, nonzero, of equal length, and the three displayed sums belong to $\Gamma$. The differences then form the cuboctahedron $\{\pm u\pm v,\pm u\pm w,\pm v\pm w\}$.

We classify **all** real five-coordinate fields of unit length with exactly this signed Fourier support. The result also applies to rank at most five by using the real span of the field, padded if necessary. Rank means the dimension of this real span, equivalently that of the span of the real and imaginary parts of the Fourier coefficients. This is a result about a single column, not a construction or exclusion of a frame.

## 1. Statement and coordinates

Use $E=\mathbb C^4$ with standard orthonormal basis $b_1,\ldots,b_4$, Hermitian product conjugate-linear first, and antiunitary $J$ specified by
$$
       Jb_1=b_2,\quad Jb_2=-b_1,\quad Jb_3=b_4,\quad Jb_4=-b_3 .
$$
Thus $J^2=-I$. On $\Lambda^2 E$ take the induced Hermitian metric: the product of two simple wedges is the determinant of the two-by-two matrix of products, so $b_{ij}=b_i\wedge b_j$ for $i<j$ form an orthonormal basis. Put
$$
 \Omega=b_{12}+b_{34},\qquad V=\Omega^\perp,\qquad
 \tau(a\wedge b)=Ja\wedge Jb,\qquad V_\mathbb R=\{W\in V:\tau W=W\}.
$$
Extend $\tau$ antilinearly. The real Euclidean space $V_\mathbb R$ is five-dimensional. Fix any real linear isometry from the given five-coordinate space onto it, and write the field in these coordinates. Our quadratic map is
$$
               \mathcal H(z)=z\wedge Jz-\tfrac12\|z\|^2\Omega .
$$

**Normal-form theorem.** A field
$$
               F(x)=\sum_{i\ne j} A_{ij}\, e_{p_i-p_j}(x)
$$
is real, of pointwise norm one, with every $A_{ij}\ne0$, if and only if it is
$$
       F(x)=\epsilon\,\mathcal H\!\left(\sum_{i=1}^4 r_i e_{p_i}(x)s_i\right),
       \qquad \epsilon\in\{1,-1\},                                  \tag{1}
$$
where the $s_i$ are a complex orthonormal basis of $E$, all $r_i>0$, and
$$
           K_{ij}=\langle s_i,Js_j\rangle,\qquad
           R=\sum_{i=1}^4 r_i^2=\sqrt2 .
$$
Up to relabeling the vertices and their associated parameters together the possibilities are exactly these:

1. **Complete graph.** Every off-diagonal entry of $K$ is nonzero and $r_1=r_2=r_3=r_4$.
2. **Four-cycle.** $K_{12}=K_{34}=0$ and $K_{13},K_{14},K_{23},K_{24}$ are all nonzero. Here $r_1=r_2=a>0$, $r_3=r_4=b>0$, $2a^2+2b^2=\sqrt2$, including the possibility $a=b$.

Both cases occur. In each case all six frequency lines occur and the rank is exactly five. For fixed ordered vertices and fixed real coordinates in $V_\mathbb R$, the sign, radii and spinor lines $\mathbb C s_i$ are determined. The unit representatives $s_i$ **in (1)** are determined up to one common phase. This does not identify arbitrary ambient isometries or arbitrary independent phase changes as leaving the given field unchanged. If the ambient real coordinates are free, the sign may of course be absorbed by negating that isometry.

The classical quaternionic Hopf map is background here; compare [Mosseri and Dandoloff, §3.2](https://arxiv.org/pdf/quant-ph/0108137). We prove what is needed, including the normalization, directly. No prior classification of small supports or of multi-column frames is used.

## 2. Real structure and isotropic planes

The antiunitary involution $\tau$ fixes $\Omega$ and preserves $V$. Every $W\in V$ is the sum of its fixed real part $(W+\tau W)/2$ and $i$ times its fixed imaginary part $(W-\tau W)/(2i)$. The fixed space has real dimension $\dim_\mathbb C V=5$, with a real positive definite Hermitian restriction. Its complex-bilinear dot product on $V$ is
$$
           Q(U,W)=\langle\tau U,W\rangle=-[U\wedge W],                \tag{2}
$$
where brackets take the coefficient of $b_1\wedge b_2\wedge b_3\wedge b_4$. Indeed in the basis
$$
             b_{12}-b_{34},\quad b_{13},\quad b_{24},\quad b_{14},\quad b_{23}
$$
$\tau$ fixes the first vector, interchanges the second and third, and interchanges the fourth and fifth with minus signs. The only nonzero entries of either symmetric form are the first square $2$, the second-third pairing $1$ and the fourth-fifth pairing $-1$. In particular the conjugation of Fourier coefficients is exactly $\tau$ and their bilinear pairing is exactly (2).

Directly $\langle\Omega,u\wedge v\rangle=\langle Ju,v\rangle$ and this is skew in $u,v$. Thus $z\perp Jz$, $\tau(z\wedge Jz)=z\wedge Jz$, and $\langle\Omega,z\wedge Jz\rangle=\|z\|^2$. By orthogonal projection,
$$
              \mathcal H(z)\in V_\mathbb R,\qquad
              \|\mathcal H(z)\|^2=\tfrac12\|z\|^4 .                  \tag{3}
$$
On unit spinors $\sqrt2\,\mathcal H$ has unit length, and replacing $z$ by $\alpha z+\beta Jz$, $|\alpha|^2+|\beta|^2=1$, leaves it unchanged. This follows by expanding with $J(\alpha z+\beta Jz)=\bar\alpha Jz-\bar\beta z$.

For any nonzero $s\in E$ define
$$
          L_s=\{s\wedge v:\langle Js,v\rangle=0\}\subset V .
$$
It is a totally isotropic plane for $Q$: the hyperplane of $v$ has dimension three, the kernel of wedging with $s$ is $\mathbb C s$, and products vanish by (2). Also $\tau L_s=L_{Js}$.

Every nonzero isotropic $W\in V$ is decomposable. Indeed $W\wedge W=0$; in a reordered basis write $W=b_1\wedge v+W'$ with $v\ne0$ and both $v,W'$ supported on the last three coordinates. Then $v\wedge W'=0$ implies $W'=v\wedge w$ by completing $v$ to a basis of this three-space. Thus $W=(b_1-w)\wedge v$. A nonzero simple wedge determines its underlying two-space, namely all $s$ with $s\wedge W=0$.

Every nonzero totally isotropic subspace of $V$ has dimension at most two, since it lies in its perpendicular in a nondegenerate five-space. In dimension one, choose any nonzero $s$ from the underlying two-space of a generator; the subspace lies in $L_s$ by primitivity. In dimension two, take independent generators; their underlying two-spaces meet in a line since the wedge product is zero but the generators are not proportional. A vector $s$ spanning this line gives precisely $L_s$.

Finally
$$
         L_s\cap L_{Jt}\ne0
                     \quad\Longleftrightarrow\quad s\perp t .       \tag{4}
$$
If $s$ and $Jt$ are proportional the planes coincide and $s\perp t$ automatically. Otherwise any nonzero intersection consists of multiples of $s\wedge Jt$, which belongs to $V$ exactly when $\langle Js,Jt\rangle=0$, as asserted.

## 3. Outgoing stars and the exceptional matching

Assume $F$ satisfies the hypotheses. Reality gives $A_{ji}=\tau A_{ij}$. Since the four vertices are affinely independent, two formal combinations of the $p_i$ with coefficient sum zero agree exactly when their four coefficients agree. Every ordered difference adds one positive and one negative unit to this bookkeeping.

The squared norm has only a constant Fourier coefficient. At $2p_i-p_j-p_k$ with $i\notin\{j,k\}$ there is just one unordered pair of directed differences, including when $j=k$. Hence the outgoing star $\{A_{ij}:j\ne i\}$ spans a nonzero totally isotropic subspace. Extend each to $L_{s_i}$ as in §2 with $\|s_i\|=1$. Then
$$
              0\ne A_{ij}\in L_{s_i}\cap L_{Js_j}\qquad(i\ne j).
$$
By (4) the four $s_i$ are orthonormal. These spinor lines cannot depend on an extension choice: holding the other three choices fixed, $s_i$ must lie in their one-dimensional Hermitian perpendicular. In particular an outgoing star spanning only a line would permit two different choices in its underlying two-space, which is impossible.

For any four distinct indices $i,j,k,l$, two other equations we need are
$$
\begin{aligned}
 Q(A_{ij},A_{kl})+Q(A_{il},A_{kj})&=0,                             \tag{5}\\
 Q(A_{ij},A_{jk})+Q(A_{il},A_{lk})&=0.                             \tag{6}
\end{aligned}
$$
In (5) the frequency is $p_i+p_k-p_j-p_l$: there are two bijections of sources to targets. In (6) it is $p_i-p_k$: one source must cancel a target at an intermediate index other than $i,k$, so the two paths listed exhaust the possibilities. Both unordered products in each equation have the same multiplicity two.

The matrix $K$ is unitary since the $Js_i$ also form an orthonormal basis, and skew since $\langle Js_i,s_j\rangle$ is skew. Opposite off-diagonal entries in the tetrahedron, e.g. $K_{12}$ and $K_{34}$, have equal modulus: add the squared norms of rows 1 and 2 and subtract those of rows 3 and 4. Thus a magnitude-one entry forces a perfect matching of magnitude-one entries with all remaining entries zero. We must exclude this case separately since (4) would not specify a unique coefficient direction there.

After reordering and rephasing **representatives** of the spinor lines in the matching case, take $s_2=Js_1$, $s_4=Js_3$, and write $E_{ij}=s_i\wedge s_j$. The only nonzero pairings on $E_{13},E_{14},E_{23},E_{24}$ pair $13$ with $24$ by $1$ and $14$ with $23$ by $-1$, because $\tau E_{13}=E_{24}$, $\tau E_{14}=-E_{23}$ and $\tau^2=1$. Intersections give
$$
 \begin{array}{lll}
 A_{13}=aE_{14},& A_{14}=bE_{13},&
 A_{12}=xE_{13}+yE_{14},\\
 A_{23}=cE_{24},& A_{24}=dE_{23},&
 A_{34}=zE_{13}+wE_{23}.
 \end{array}
$$
Here $a,b,c,d$ are all nonzero; no individual nonvanishing of $x,y,z,w$ is assumed. Equation (5) with sources $\{1,3\}$ and $\{1,4\}$ gives $-yw=0$ and $x\bar z=0$, respectively. Equation (6) on paths from 1 to 4 and from 1 to 3 gives $-yd-aw=0$ and $xc+b\bar z=0$. Consequently $y=w=x=z=0$, contradicting the presence of lines $12,34$.

Hence all $|K_{ij}|<1$. If any off-diagonal zero occurs, its opposite also vanishes, and any additional zero would force a magnitude-one entry in some row. This proves the two graph alternatives in §1 independently of the radii.

## 4. The product equations determine the weights

Write $H_{ij}=s_i\wedge Js_j$, also allowing $i=j$ when used in the full exterior square. For $i\ne j$, the absence of a magnitude-one entry and (4) give
$$
        A_{ij}=\alpha_{ij}H_{ij},\qquad
        \alpha_{ij}\ne0,\qquad \alpha_{ji}=\bar\alpha_{ij}
$$
since $\tau H_{ij}=H_{ji}$. For $i\ne j$ and $k\ne l$, the exterior metric gives
$$
          Q(H_{ij},H_{kl})=\langle H_{ji},H_{kl}\rangle
                 =\delta_{jk}\delta_{il}+\overline K_{ik}K_{jl}.      \tag{7}
$$
Use four distinct indices. If $K_{ik}K_{jl}\ne0$, equation (5) and skew symmetry give
$$
                    \alpha_{ij}\alpha_{kl}=\alpha_{il}\alpha_{kj}.
$$
If $K_{ij}K_{jk}\ne0$, equation (6) gives
$$
                    \alpha_{ij}\alpha_{jk}=\alpha_{il}\alpha_{lk}.
$$
Indeed $\bar K_{ij}K_{jk}+\bar K_{il}K_{lk}=0$ by orthogonality of columns $i,k$ and skew symmetry. No division by a zero entry is used.

Replacing the representatives $s_i$ by $\eta_i s_i$, $|\eta_i|=1$, changes $\alpha_{ij}$ to $\bar\eta_i\eta_j\alpha_{ij}$ without changing the field or the zero pattern of $K$. Arrange $\alpha_{12}=x,\alpha_{13}=y,\alpha_{14}=z$ with $x,y,z>0$, and put $(u,v,w)=(\alpha_{23},\alpha_{24},\alpha_{34})$. In **both** graph cases use paths $1\to2$, $3\to4$ and source pairs $\{1,3\}$, $\{1,4\}$, in that order. They give
$$
             y\bar u=z\bar v,\qquad yz=\bar u v,\qquad
             xw=z\bar u,\qquad x\bar w=y\bar v.                     \tag{8}
$$
The first two imply $v=(y/z)u,\ |u|=z,\ |v|=y$. Taking absolute values in the last two now gives $z^2=y^2$, hence $y=z$ and $u=v$. The last two right sides are equal, so $w$ is real, and then $u$ is real. Write $u=v=\epsilon y$, $w=\epsilon y^2/x$ with $\epsilon=\pm1$. In the complete graph the additional path equation $1\to3$ gives $xu=z\bar w$, forcing $x=y$ by positivity.

Change the first spinor representative by the sign $\epsilon$. Then for all $i\ne j$
$$
        \alpha_{ij}=\epsilon r_i r_j,\qquad
        r_1=r_2=\sqrt{x},\qquad r_3=r_4=y/\sqrt{x}.                \tag{9}
$$
This gives exactly the asserted ratios. The four-cycle allows unequal radii; no unchecked product equations need to be presumed sufficient, as the next step constructs the entire field with its norm identity.

## 5. Reconstruction, converse, rank and phases

For any parameters with the two graph and ratio conditions, put $z(x)=\sum_i r_i e_{p_i}(x)s_i$. Orthogonality gives $\|z(x)\|^2=R$. In the exterior basis $s_i\wedge s_j$ for $i<j$, the respective coefficients of $\Omega$ and $\sum_i r_i^2 H_{ii}$ are
$$
                  K_{ji},\qquad (r_i^2+r_j^2)K_{ji}.
$$
The first follows by conjugating $\langle\Omega,s_i\wedge s_j\rangle=\langle Js_i,s_j\rangle$, the second by expanding $Js_i=\sum_j K_{ji}s_j$ and using skew symmetry. On each nonzero edge of $K$, $r_i^2+r_j^2=R/2$ in either case. Thus the constant part of $z\wedge Jz$ is exactly $(R/2)\Omega$, giving
$$
              \mathcal H(z(x))=\sum_{i\ne j} r_i r_j H_{ij}
                                               e_{p_i-p_j}(x).     \tag{10}
$$
For the original field this yields (1) by (9), and (3) forces $R=\sqrt2$. Conversely (10) has no constant and no other frequencies. Each of the twelve distinct coefficients is nonzero since $r_i r_j>0$ and $\|H_{ij}\|^2=1-|K_{ij}|^2>0$ for $i\ne j$. With $R=\sqrt2$ equation (3) gives a real field of unit length, proving sufficiency for every allowed ratio and basis.

To prove rank five, let $W\in V$ be Hermitian perpendicular to all $H_{ij}$ with $i\ne j$. Set $G_{ij}=\langle W,s_i\wedge s_j\rangle$, a skew matrix. Then $D=GK$ is diagonal since $(GK)_{ij}=\langle W,H_{ij}\rangle$. Both $G=DK^\dagger$ and $K^\dagger$ are skew under transpose, so $DK^\dagger=K^\dagger D$. Along every nonzero edge of $K$ the diagonal entries of $D$ therefore agree, and the graph is connected in both cases. But $\operatorname{tr}D=2\langle W,\Omega\rangle=0$ by $\sum_i H_{ii}=2\Omega$, proved above by setting all weights to one. Thus $D=G=0$ and $W=0$. The directed coefficients span $V$ over $\mathbb C$; their fixed real and imaginary parts span $V_\mathbb R$ over $\mathbb R$.

Finally, for the same field in fixed coordinates and with fixed ordered vertices, the spinor lines were forced in §3. For any choice of unit representatives, the positive products $r_i r_j=|\alpha_{ij}|$ are thus fixed, determining each radius, for example by $r_i^2=(r_i r_j)(r_i r_k)/(r_j r_k)$ for distinct $i,j,k$. If two representations (1) use representatives differing by phases $\eta_i$, equality of (10) gives $\eta_i\bar\eta_j=\epsilon/\epsilon'$ for all $i\ne j$. Multiplying around a triangle forces $\epsilon=\epsilon'$, whence all phases are identical. Conversely one common phase cancels in (1). This proves the stated degree of uniqueness.

## 6. Examples and exact checks

The following rows, each divided by $25$, are explicit choices of $s_1,\ldots,s_4$ in standard coordinates for the complete and four-cycle graphs respectively:
$$
 \begin{pmatrix}
 25&0&0&0\\0&15&20&0\\0&-12&9&20\\0&-16&12&-15
 \end{pmatrix},\qquad
 \begin{pmatrix}
 25&0&0&0\\0&0&15&20\\0&15&-16&12\\0&20&12&-9
 \end{pmatrix}.
$$
Direct dot products show orthonormality; the moduli of $K_{12},K_{13},K_{14}$ are $(15,12,16)/25$ and $(0,15,20)/25$, respectively, with the complementary edges of matching modulus. For instance take weights $t=(1,1,1,1)$ and $t=(2,2,3,3)$, respectively, setting $r_i=2^{1/4}t_i/\sqrt{\sum_j t_j^2}$. Both give genuine examples on every such tetrahedron.

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The [checker](verify.py) uses exact Gaussian-integer arithmetic for the coordinate model, exceptional matching signs, formal frequency sums, the paired examples and phase variants. It checks the norm polynomial and real rank via the complex coefficient span after removing common scales. It is a diagnostic, not a finite search over parameters. The classification above is analytic. No formal verification, external review or claim of priority is intended.
