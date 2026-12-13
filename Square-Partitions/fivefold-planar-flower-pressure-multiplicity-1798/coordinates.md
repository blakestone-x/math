# One closure equation for nearby equilibria

The notation and hypotheses are those of the [theorem](theorem.md). All local assertions can be made uniform along any compact subarc of the reference family.

## 1. Quadratic face potentials

First dilate the plane by the central pressure $p_c>0$, so that normalized pressures are $P_c=1$, $P_j=p_j/p_c=1-\delta_j$ and $P_{\rm ext}=0$. Retain $p_c$ as a separate coordinate to undo this normalization.

Orient an edge with face $i$ on the left and $j$ on the right. For its right unit normal $\nu$ and curvature $\kappa=P_i-P_j$ one has $\nu'=\kappa X'$ along its position $X$. Hence $b_{ij}=\nu-\kappa X$ is constant, and so is $c_{ij}$ defined by
$$
 \tfrac12\kappa |X|^2+b_{ij}\cdot X+c_{ij}=0.
$$
Indeed differentiation in arclength gives $\nu\cdot X'=0$. Then
$$
 |b_{ij}|^2-2\kappa c_{ij}=1. \tag{1}
$$
This includes a straight edge, where $b_{ij}=\nu$. Reversing the edge negates all three coefficients.

At a vertex orient the three edges outward. The pressure jumps sum to zero by telescoping and the normals sum to zero by balance. Thus the $b$ coefficients sum to zero, and evaluating the polynomials at that vertex gives the same conclusion for the constant terms. In this connected embedded topology the dual on the sphere has one triangle at every junction. Every closed dual walk is a sum of these oriented triangle boundaries: split at repeated vertices and fill each simple cycle on one side on the sphere. In particular the checks at the vertices leave no period around the center. Therefore the edge polynomials are uniquely differences $h_i-h_j$ of face potentials
$$
 h_i(X)=\tfrac12P_i |X|^2+b_i\cdot X+c_i,\qquad h_{\rm ext}=0 .
$$
No lower-envelope description of the faces is needed.

Translate the origin to the unique critical point of $h_c$. Then
$$
 h_c(X)=(|X|^2-D)/2,\qquad D=-2\min h_c.
$$
This is the intrinsic $D$ after normalization. At $\mathcal F_x$, $b_j=-e^{ij\pi/3}$ in complex notation, $c_j=0$, and the central inradius is $3x/2$, so $D=3x$. This follows also by equating $h_c$ and the petal potentials along a side of the hexagon.

## 2. Computing the closure

Apply (1) to each outer edge, each central edge and each spoke. Outer edges give $|b_j|^2-2P_j c_j=1$. Subtracting the central-edge equation
$|b_j|^2-2(P_j-1)(c_j+D/2)=1$
yields
$$
 c_j=-D\delta_j/2,\qquad |b_j|^2=1-D\delta_j(1-\delta_j).
$$
The spoke between petals $j,k=j+1$ then gives
$$
 2b_j\cdot b_k=1-D(\delta_j+\delta_k-2\delta_j\delta_k). \tag{2}
$$
In a neighborhood of the reference shapes the successive vectors $b_j$ turn positively by angles close to $\pi/3$; their sum of turns is $2\pi$. Define
$$
 \alpha(D,u,v)=\arccos
 \frac{1-D(u+v-2uv)}
 {2\sqrt{(1-Du(1-u))(1-Dv(1-v))}},
$$
taking the branch in $(0,\pi)$. The closure equation is
$$
 F(D,\delta):=\sqrt3\sum_{j=0}^{5}
 \big(\alpha(D,\delta_j,\delta_{j+1})-\pi/3\big)=0. \tag{3}
$$
All angular expressions are real analytic for small $\delta$ and, for example, $-1\le D\le4$. Only $D$ close to the reference subarc is used to reconstruct shapes.

Conversely, given a solution of (3) near the subarc, choose $b_0$ along the negative horizontal axis and successively construct $b_j$ with the indicated lengths and angles. The last angle agrees by (3). This recovers all face polynomials. At any prescribed vertex two incident difference polynomials vanish transversely at the reference vertex: their gradients are two of the unit normals, linearly independent. They therefore have a unique nearby intersection, and the third difference vanishes there as well. On every corresponding edge locus the gradient of its difference polynomial has norm one by (1), and the nearby arc with the selected endpoints is unique. For instance the segment or short arc of the specified signed curvature depends analytically on its chord endpoints and curvature, including through curvature zero. Its orientation and right normal agree with the gradient by continuity from the reference edge. The three outgoing unit normals at a reconstructed vertex sum to zero, giving exactly $120^\circ$. The chosen edges stay embedded, with the same labels and topology, by transversality at vertices and compact separation away from them.

This construction and its inverse are smooth in the indicated neighborhoods. In particular the pair $(D,p)$, where $p$ denotes all seven unnormalized pressures, determines **one** nearby shape modulo translations and rotations. For uniformity along a compact subarc, one may take parameters $D$ in a slightly larger closed interval inside $(0,3)$, always comparing vertices with the explicit reference vertices at $x=D/3$. The inverse function neighborhoods may be chosen uniformly small by compactness and uniform nonzero intersection determinants. Equivalently, any failure of uniqueness arbitrarily near that subarc would have a subsequence limiting to one $D$ and violate local uniqueness there. Undo the dilation by dividing lengths by $p_c$.

## 3. Stability is open here

By [the preceding stability and chart calculation](../stable-planar-flowers-noninjective-pressure-coordinates-1792/coordinates.md), the reference configurations have positive definite fixed-area second variation on a rigid-motion slice of the finite circular-arc chart. Area rank is seven and remains so nearby. Positivity on the area kernel persists by continuity, and nearby equilibria are smoothly parametrized by areas. Their critical perimeters have pressure as area gradient.

For clarity this openness also applies to the **full compatible normal-field form**, not just the finite chart. On each nearby edge of length $l$ we have $|\kappa|l<\pi$. Given all vertex velocities and all edge integrals, minimize the edge form $\int (u'^2-\kappa^2u^2)$ as in [the preceding interval argument](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md). The unique minimizer solves $-u''-\kappa^2 u=\text{constant}$ with the prescribed endpoint and integral data. It is realized by a chart variation: vary the endpoints, then vary the signed cap parameter for that edge. With endpoints fixed, the normal integral is exactly the signed area derivative from varying the cap, a nonzero functional. A chart variation has constant curvature derivative $-u''-\kappa^2u$ on the original edge. Thus the minimizing fields have precisely the chart form. All remaining fields have zero endpoints and integrals, are orthogonal to these minimizers, and have positive form unless zero by the Dirichlet inequality. Endpoint terms are unchanged. Since the areas depend to first order only on the integrals, this gives full strict stability at the nearby equilibria.
