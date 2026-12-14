# Projected relations and the final contradiction

Use [the main file](theorem.md), including (4) and (6) there. We have proved two facts:

* [Moment cancellation](moments.md) gives a common plane $R$ with $S_i=U_i\oplus R$ for all six indices.
* [Quintics](quintics.md) gives $S_i\ne S_k$ whenever $U_i\cap U_k=0$ and $i\ne k$.

We show these cannot both hold. Use $U\odot Y$ for the space of quadratics in $\operatorname{Sym}^2Y$ with at least one factor in $U$ in each term, equivalently the kernel of projection to $\operatorname{Sym}^2(Y/U)$. Each $A_i$ belongs to $U_i\odot Y$, has image $S_i$, and adding any multiple of $G_i$ preserves that image. In particular
$$
                            A_i\in U_i\odot (U_i+R).             \tag{1}
$$
This follows by writing the form on its support $S_i$ and projecting to $S_i/U_i$.

## 1. Coefficient comparisons

Identify $X$ with its image in $\bigoplus_{i=1}^6 B_i$. Let $E$ be the annihilator in the sum of the dual blocks, of dimension four. For any index set $I$ put
$$
             \delta(I)=\dim\{e\in E:e_j=0\text{ for }j\notin I\}.
$$
By duality the projection of $X$ to $I$ has dimension $2|I|-\delta(I)$, also the dimension of $\sum_{i\in I}U_i$. The projections of $E$ have common positive rank one or two by transitivity. For distinct $i,k$ subtract the two expressions (4) in the main file. On $\Delta_i\cap\Delta_k$ the following form vanishes as a bilinear restriction:
$$
                  \sum_{j\notin\{i,k\}}(c_{ij}-c_{kj})G_j .    \tag{2}
$$
Indeed both $A_i,A_k$ vanish on that restriction and the terms in $G_i,G_k$ vanish even when just the first argument belongs to the common deletion. Denote by $J'$ the nonzero indices in (2), $h=|J'|$.

If all off-diagonal entries agree in each column, say with common value $c_j$ in column $j$, put $A=A_0+\sum_j c_jG_j$. Then $A_i=A+(c_{ii}-c_i)G_i$. Thus the image of $A$ is $S_i$ for **every** $i$. It cannot contain all six $U_i$, which span dimension eight, since each $S_i$ has dimension four. So complete off-diagonal agreement is impossible.

If $E$ has projection rank one, take the projection line in each $B_j^*$. Its annihilator in $B_j$ is nonisotropic for the block metric: at the physical block it is a real line by conjugation invariance and the metric is definite, and the nonvanishing transfers to all blocks. Every vector supported on such an annihilator in just one block belongs to $X$, by definition of $E$. Testing (2) on each of these vectors for $j\notin\{i,k\}$ forces all the coefficients zero. This gives the impossible complete agreement.

## 2. Two-dimensional projection kernels

Suppose the projection rank of $E$ is two, and let $N_i=\ker(E\to B_i^*)$. These are two-dimensional subspaces of $E$ with total intersection zero. Then
$$
                         \delta(I)=\dim\bigcap_{j\notin I}N_j ,
$$
with empty intersection read as $E$. The equality classes of the $N_i$ have common size $1,2$ or $3$ by transitivity.

For $I=\{i,k\}$, projection from the common deletion to the blocks $J'$ has codimension $\delta(I\cup J')-\delta(I)$, by subtracting the dimensions of the projections onto $I\cup J'$ and $I$. Its image is totally isotropic for the nonsingular form in (2) on the $2h$ block coordinates; hence its dimension is at most $h$. Thus
$$
                       \delta(I\cup J')-\delta(I)\ge h.         \tag{3}
$$
This immediately gives:
* For $h=1$ the three omitted kernels must have a nonzero common intersection.
* For $h=2$ the two omitted kernels must be identical.
* $h=3$ is impossible since the one omitted kernel has dimension two.

For $h=4$ we need an additional test on the **full map** from the common deletion to $Y$. The four nonzero terms in (2) are supported on all four remaining blocks; their sum on the ambient eight block coordinates is nonsingular. The common deletion has dimension at least four in $X$ and projects injectively into these remaining blocks. Pairing with all of $X$, rather than just the common deletion, therefore gives rank at least
$$
                      4-\delta(J')=4-\dim(N_i\cap N_k).        \tag{4}
$$
Indeed a nonsingular pairing maps those projected vectors injectively to ambient covectors, of which at most $\delta(J')$ dimensions vanish on the projection of $X$ to $J'$. On the other hand, for an input in the common deletion (2) gives the same output as $A_i-A_k$, because $G_i,G_k$ kill that input. By (1) the output depends only on the values of the input on the common two-space $R$. So its rank is at most two. Together with (4) this proves that $h=4$ requires $N_i=N_k$.

## 3. All six kernels distinct

View these kernels as six distinct projective lines in projective three-space. No point can lie on four of the lines. Two different points incident to at least four lines each would share at least two lines, impossible. A unique such point would be invariant under the transitive action and so on all six lines, contrary to zero total intersection.

Fix a column $j$. For rows $i,k\ne j$ to differ there, §2 permits only $h=1$. Thus the other three indices among the five not equal to $j$ must give concurrent projective lines. Two distinct triples of concurrent lines cannot share two indices: the two lines would determine the intersection point, which would then lie on at least four lines. As two triples in five indices intersect, distinct such triples meet in exactly one index and their complementary pairs are disjoint. Thus among the five rows only a matching of row pairs can possibly disagree. The complement of a matching on five vertices is connected, forcing all these entries to agree. Applying this to each column gives the contradiction of §1.

## 4. Two classes of three

If each class has size three, the two distinct kernels have zero intersection. For a class $a$ put $V_a=\sum_{i\in a} U_i$. By the projection formula $\dim V_a=6-2=4$ and any two of its constituent planes are independent (the complement of a pair in the class uses both kernels). Thus $Y=V_a\oplus V_b$ for the two classes.

In the mixed block $V_a\otimes V_b$ every $A_i$ has the same component as $A_0$, since the $G_j$ have no mixed terms. For $i\in a$ this component lies in $U_i\otimes V_b$, by $A_i\in U_i\odot Y$. Two disjoint $U_i$ in that class force the component to vanish. For each $i\in a$ we conclude $A_i\in\operatorname{Sym}^2 V_a$, so $S_i=V_a$ by rank four. This is impossible for two independent planes by the quintic argument.

## 5. Three classes of two

Call the classes $a,b,c$, the common kernel of a class $N_a,N_b,N_c$, and set $V_a=\sum_{i\in a}U_i$ and similarly for the others. Compare two rows from different classes, in a column $j$ in the third. They must agree: if this index were in $J'$, $h=1$ would omit one kernel from each class with zero intersection, and $h=2$ would omit two different kernels. The larger $h$ are excluded by §2 for rows in different classes. Thus in any column $j$ all entries **outside its class** have a common value $c_j$, since two rows of one other class can be compared through a row of the remaining class. Write
$$
               A=A_0+\sum_j c_jG_j,\qquad
     A_i=A+\sum_{j\in a}(c_{ij}-c_j)G_j \quad(i\in a),          \tag{5}
$$
and analogously in the other classes. It follows that $A$ belongs to $V_a\odot Y$ for every class, as $A_i$ and the correcting terms do.

The three pairwise kernel intersections have a common dimension $e$ equal to zero or one: transitivity on three classes gives transitivity on pairs by complementation. The projection formula yields
$$
             \dim V_a=4-e,\qquad \dim(V_a+V_b)=6
$$
for all distinct classes. Their total sum is $Y$, of dimension eight.

**Case $e=1$.** The three $V_a,V_b,V_c$ are pairwise disjoint three-spaces. Membership in $V_a\odot Y$ and $V_b\odot Y$ puts $A$ in $V_a\odot V_b$, identified with $V_a\otimes V_b$ using disjointness. Project to $Y/V_c$. Both three-spaces inject, and their images intersect in dimension one because together they span the five-dimensional quotient. The map from $V_a\otimes V_b$ to the symmetric square of that quotient is injective: an element in the kernel would be skew-symmetric as a tensor of the two image spaces. It would therefore have both factors supported in the intersection (apply the tensor flip), and a one-dimensional space supports no nonzero skew-symmetric tensor. Since $A$ projects to zero, $A=0$. Now (5) would put $S_i$ in a three-space, impossible.

**Case $e=0$.** Each $V_a$ has dimension four and each pair meets in dimension two. All these intersections equal a common plane $R_0$: for example $(V_a+V_b)\cap V_c$ has dimension two and contains both intersections with $V_c$. Also $U_i\cap R_0=0$ for $i\in a$, since $U_i+V_b$ has dimension six (the omitted kernels include $N_a,N_c$ with zero intersection).

Choose complements $V_d=R_0\oplus X_d$ for $d=a,b,c$. Then $Y=R_0\oplus X_a\oplus X_b\oplus X_c$ by dimensions. Modulo $R_0$, the quadratic $A$ belongs to the three spaces of quadratics with a factor in each respective $X_d$. No degree-two monomial can have factors in all three independent spaces, so $A\in R_0\odot Y$.

For $i\in a$, consider the mixed component between $V_a$ and $X_b\oplus X_c$. It is identical for $A_i$ and $A$ by (5). From $A$ its first factors must lie in $R_0$, and from $A_i$ they must lie in $U_i$. Their intersection is zero, so this component vanishes. Also $A_i$ has no term entirely in $X_b\oplus X_c$ since $A_i\in U_i\odot Y$. Thus $S_i\subset V_a$, hence $S_i=V_a$ by rank four. The two planes of class $a$ are independent since their sum has dimension four, yet their supports $S_i$ coincide. The quintic argument again gives a contradiction.

This finishes all kernel classes and proves the [main theorem](theorem.md).
