# A linear number of surviving pairs suffices for curvature

**Candidate theorem.** Consider a generic four-dimensional configuration of $N$ landmarks in strict chronological order. In the local differential model below, *any* set of more than $178N$ surviving pairs identifies all twenty curvature components, even with arbitrary unknown position perturbations. Some sets of $4N-10$ pairs convey no curvature information at all. Thus the worst-case number needed is linear in $N$. The constants are not claimed optimal. This is an asymptotic result, vacuous for small $N$, and complements the finite bounds for joint recovery in erasures.md.

## 1. What is measured

Use a fixed background configuration $x_1,\ldots,x_N$ in a tangent space with metric $\eta=\operatorname{diag}(-1,1,1,1)$. The leading coordinates are given, up to a common choice of frame and origin. Unknowns are position perturbations $u_i\in\mathbb R^4$ and one algebraic curvature tensor $R$ at the base event. An observed pair $ij$ returns the linearized reading
$$
     -2\eta(x_i-x_j,u_i-u_j)+K_R(x_i,x_j).                       \tag{1}
$$
For squared elapsed times, $K_R(x,y)=R(x,y,x,y)/3$. For normalized square-root interval volumes, put $C=S\eta+6\,\mathrm{Ric}$ using the Ricci and scalar contractions of $R$ and let
$$
 K_R(x,y)=\tfrac13 R(x,y,x,y)
       -\tfrac1{360}\eta(x-y,x-y)C(x-y,x-y).
$$
These are the first curvature responses in normal coordinates derived in gravity.md. In that expansion the scaled coordinate of vertex $i$ can be $x_i+h^2u_i$ at scale $h$. Formula (1) gives the coefficient at order $h^2$ after subtracting the leading flat readings from the scaled data. We analyze each measurement type separately.

A graph has **curvature identification** when zero readings on all edges force $R=0$, allowing any $u_i$. Thus distinct position perturbations may be indistinguishable. Generic means outside a finite union of zero sets of nonzero polynomials in the coordinates, restricted to the open chamber of strictly timelike ordered configurations. The theorem does not assume that the missing pairs are random. It makes no claim that unknown leading positions can be recovered globally from this many readings.

## 2. Eliminating the position perturbations

Fix an arbitrary graph on $n$ vertices with $m$ edges. Write $A_x$ for the part of (1) multiplying the position perturbations, and $B_x$ for the curvature part. Fix a basis of the twenty-dimensional curvature space, for example the symmetric six-by-six matrix on bivectors with one Bianchi constraint. Let $r$ be the maximum rank of $A_x$ over all placements. For a generic placement $\operatorname{rank} A_x=r$, since its entries are polynomial. In particular $r\le4n$. When $n\ge5$ the generic placement affinely spans, so translations and infinitesimal Lorentz motions actually give $r\le4n-10$.

A stress here means a symmetric $n$-by-$n$ matrix $\Omega$ supported on the diagonal and observed pairs, with
$$
             \Omega{\bf 1}=0,\qquad \Omega X=0,
$$
where $X$ has rows $x_i$. The off-diagonal edge entries range exactly over the left null space of $A_x$. Indeed the coefficient of each $u_i$ in the weighted edge sum vanishes precisely when $\sum_{j\ne i}\Omega_{ij}(x_i-x_j)=0$, by nonsingularity of $\eta$. The diagonal entries enforce the row sums. Thus if $m>r$, a nonzero stress exists at every placement. Its corresponding linear functional on curvature is, up to a factor of two,
$$
                \mathcal L_{x,\Omega}(R)=\sum_{i,j}\Omega_{ij}K_R(x_i,x_j).
$$
The diagonal terms begin at zero. In this sum any polynomial term of degree zero or one in either input disappears by the stress conditions. Only terms of degree two in each input remain. Denote their sum by $Q_R(x,y)$. For the clock it is $R(x,y,x,y)/3$. For volumes it is
$$
 \begin{aligned}
 Q_R(x,y)={}&\tfrac13 R(x,y,x,y)\\
 &-\tfrac1{360}\big[\eta(x,x)C(y,y)+\eta(y,y)C(x,x)
                      +4\eta(x,y)C(x,y)\big].
 \end{aligned}                                                 \tag{2}
$$
One must include the diagonal entries of $\Omega$ when summing (2). In particular $Q_R(x,x)=-\eta(x,x)C(x,x)/60$ in the volume case.

For every nonzero $R$, $Q_R$ is a nonzero polynomial. In the volume case with $C\ne0$ this follows from the diagonal formula. If $C=0$ or for the clock, use the sectional numerators. Indeed if $R(x,y,x,y)$ vanishes identically, polarizing in $x$ gives $R(x,y,z,y)=0$. Polarizing in $y$ then gives $R(x,y,z,w)=-R(x,w,z,y)$. Together with alternation in slots 1 and 2 and slots 3 and 4 this makes the tensor fully alternating. The first Bianchi identity forces it to vanish.

## 3. Moving one stress to detect a prescribed curvature

**Lemma.** Suppose $m>r$. For any fixed nonzero $R$ there exists a placement of maximal position rank and a stress with $\mathcal L_{x,\Omega}(R)\ne0$.

Choose a placement of maximal position rank where all off-diagonal evaluations $Q_R(x_i,x_j)$ are nonzero, and all diagonal evaluations are nonzero if the diagonal polynomial is nonzero. Require also that any three distinct position vectors are linearly independent. The application has $n\ge9$. These are simultaneous nonempty polynomial open conditions, since each condition separately excludes only a proper algebraic set. Take a nonzero stress at this placement.

For $b\in\mathbb R^4$ let $l_i=1+b\cdot x_i$ using the ordinary coordinate pairing, and $D=\operatorname{diag}(l_i)$. Whenever all $l_i\ne0$, set
$$
          X'=D^{-1}X,\qquad \Omega'=D\Omega D .
$$
Then $\Omega'$ is a stress at $X'$ since $D{\bf1}={\bf1}+Xb$. The transformation is invertible by using $-b$ at the new placement, so it preserves stress-space dimension and hence position rank. It need not preserve chronology. It is used only to exhibit a nonzero polynomial minor. By bidegree,
$$
 \mathcal L_{x',\Omega'}(R)=
           \sum_{i,j}\frac{\Omega_{ij}Q_R(x_i,x_j)}{l_i l_j}.       \tag{3}
$$

If any diagonal numerator is nonzero, approach $l_i=0$ for that index with all other denominators bounded away from zero. The double pole cannot cancel. Otherwise choose an off-diagonal edge with $\Omega_{ij}\ne0$, which exists by the zero row sums. Approach $l_i=l_j=0$ with $l_i=l_j=t\to0$ and every other denominator bounded away from zero. The two independent linear constraints at $t=0$ have a solution outside all the other hyperplanes by the independence of triples, and a linear perturbation realizes the common value $t$. The coefficient of $t^{-2}$ is $2\Omega_{ij}Q_R(x_i,x_j)\ne0$. All remaining terms grow at most as $1/|t|$. Thus (3) is nonzero at some finite admissible $b$. This proves the lemma.

## 4. From twenty stresses to a generic guarantee

Suppose the graph has twenty vertex-disjoint subgraphs, each with more edges than its maximum position rank. Discard all other edges. Place the subgraphs successively. At each stage choose a nonzero $R$ annihilated by the previously chosen stress functionals, and use the lemma to place the next subgraph with a functional detecting it. Until twenty functionals have been chosen the common kernel has positive dimension. Each step decreases that dimension by one, and the previously placed subgraphs are unchanged.

On their disjoint union $A_x$ now has its maximum rank $r_*$, the sum of the separate maxima, while $[A_x\ B_x]$ has rank $r_*+20$ by the independent stress functionals. A polynomial minor of this size is therefore nonzero somewhere. Its nonvanishing is generic even in the open strict chronological chamber, since a nonzero real polynomial cannot vanish throughout an open set. This step transfers the result from the unrestricted algebraic placements in the lemma to actual ordered tangent configurations. Restoring edges preserves identification. For fixed $N$ there are finitely many graphs, so a single generic set of configurations works for every allowed deletion pattern and both measurement types.

**Graph bound.** Suppose more than $178N$ pairs survive. Repeatedly remove a vertex of degree at most 178 if there is one. Removing all vertices this way could delete at most $178N$ edges. A nonempty graph therefore remains with minimum degree at least $179=20(8+1)-1$. The degree partition theorem of Stiebitz [1, Corollary 3] states that minimum degree at least $s+t+1$ permits a partition into two nonempty induced parts with respective minimum degrees at least $s,t$. Repeated application with $s=8$ and $t=9(k-1)-1$ at a stage needing $k$ parts gives twenty disjoint parts of minimum degree at least eight. Each has $n_i\ge9$ vertices and at least $4n_i$ edges, strictly exceeding its maximum position rank. The preceding argument proves the upper bound.

**Lower example.** Join four base points by all six edges. Connect every other point to those four and include no further edges. The $4N-10$ position rows are independent at generic placements. For the initial four points this follows by adding them one by one. Each new point has independent difference vectors to all earlier neighbors, so the new rows are independent by looking only at its perturbation columns. The same argument applies to each remaining point with its four earlier neighbors. Thus $A_x$ is surjective and every curvature term can be canceled by position perturbations. This proves sharpness of the linear order of growth for both observables. For the clock, the separate argument in ambient.md strengthens the obstruction to $7N-28$ observed pairs in its stated range.

## 5. Unknown corruptions

Write $M=\binom N2$. If two candidate descriptions with different curvature tensors predict the same readings on more than $178N$ pairs, their difference contradicts the theorem. Thus any $e$ known erasures and $b$ arbitrary corruptions at unknown positions permit unique curvature recovery when
$$
                          M-e-2b>178N.
$$
Indeed any two descriptions fitting all but $b$ of the available readings agree on at least that many. In the exact model one can search all retained subsets of size $M-e-b$ for consistency. For a fixed generic configuration the linear inverse for curvature on each sufficiently large subset is bounded after orthogonally projecting away its position columns. Finitely many subsets give a finite worst constant, with no assurance of useful conditioning or efficient search.

As $N$ grows, any fixed erasure fraction below one or any fixed corruption fraction below one half is admissible separately. The limiting half threshold cannot be improved. For two descriptions with different curvatures, split their differing entries into two sets of sizes at most $\lceil M/2\rceil$ and use one description on each set. The result lies within that many corruptions of either. This is an exact identifiability guarantee about the differential data. The expansion remainder, measurement noise, and obtaining the leading configuration are independent practical issues.

[1] M. Stiebitz, [Decomposing Graphs under Degree Constraints](https://www.lix.polytechnique.fr/~dambrosio/teaching/MPRO/INITREC/Files/CP14.pdf), Journal of Graph Theory 23 (1996), 321–324, Corollary 3.
