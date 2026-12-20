# Counting every periodic return

Take the specific mixing attractor of [the three-sample theorem](three.md). Let $P$ denote its return on the section. For the planar model and every sufficiently accurate device continuation, write $a_n$ for the number of points fixed by $P^n$, counting shorter periods. Then
$$
 a_n=(3+2\sqrt2)^n+(3-2\sqrt2)^n,\qquad
 h_{\rm top}(P)=\log(3+2\sqrt2).
$$
In particular $a_1=6$, $a_2=34$, $a_3=198$, $a_4=1154$. The formal Artin–Mazur zeta function is
$$
     \exp\left(\sum_{n\ge1}a_n z^n/n\right)=\frac1{1-6z+z^2}.
$$
These statements count section returns, without assuming that every circuit turn has the same duration. The number of distinct closed flow orbits of least return length $n$ is the number of primitive cycles of $P$ of length $n$.

## 1. The two possible signs

Use the torus, modified map $F$, toral automorphism $A$, factor $H$, attractor $K_0$ and expanding and contracting coordinates $u,v$ of the construction. The involution $x\mapsto-x$ has no fixed point in $K_0$. Thus
$$
 2a_n=\#\{x\in K_0:F^nx=x\}+\#\{x\in K_0:F^nx=-x\}.
$$
Each solution maps under $H$ to a solution of $A^ny=\pm y$ with the same sign. Every such target is periodic under $A$, of period dividing $2n$. The fiber over any target in this list other than a half-lattice center is a singleton. Indeed, the only nontrivial fibers lie over expanding lines through centers, and their target points converge to the corresponding fixed center in backward time. Periodicity then forces the target to equal that center.

For each of the four centers $c$ the fiber over $c$ intersects $K_0$ in exactly two endpoints. The lifted vertical slice of the open deleted region $D_c$ at $u=u(c)$ contains $c$ and is nonempty. Its image under the factor is the single point $c$ since the lift preserves $u$ and gives $v(c)$ on this slice. The fiber description in the construction gives precisely the two endpoints. In the lift compose $\widetilde F$ with translation by $c-Ac$, a lattice vector. This preserves the vertical line and maps the fiber to itself increasingly, so both endpoints are fixed modulo the lattice. Negation about $c$ exchanges them. Thus each center contributes two to the positive-sign count and zero to the negative-sign count.

Let $T_n=\operatorname{tr}(A^n)$. The two toral target counts are $|\det(A^n-I)|=T_n-2$ and $|\det(A^n+I)|=T_n+2$. Removing four centers from each and adding eight positive-sign solutions gives $2a_n=2T_n$. Taking the eigenvalues of $A$ gives the formulas for $a_n$ and the zeta function.

## 2. A direct upper bound for entropy

The lower bound follows from periodic separation in the [construction](three.md). For the upper bound it suffices to work on $K_0$ since the projection onto the planar attractor is uniformly continuous and intertwines the maps.

Fix a small resolution $\gamma>0$. Lift a finite set of points separated by $\gamma$ for the first $n$ iterates into a single bounded fundamental domain. Divide its range of $u$ into strips of width at most $\rho\lambda^{-n}$ with $\lambda=3+2\sqrt2$ and $\rho>0$ small depending on $\gamma$. In each strip move every point horizontally to the central vertical line, preserving its initial $v$. Up to time $n$ the displacement from each original lifted orbit is at most
$$
      C\rho\lambda^{j-n}\quad \text{at step }j,\qquad
        C=1+\sup_N |b|/(\lambda-\mu)
$$
where $b,\mu$ are as in the triangular derivative in the construction. Indeed the horizontal difference is multiplied by $\lambda$. On joining segments contained in the lift of $N$ the vertical difference at the next step is bounded by $\sup_N|b|$ times the horizontal difference plus $\mu$ times the old vertical difference. Summing this geometric progression gives the bound inductively since the original orbit stays in $K_0\subset\operatorname{int}N$ with positive distance from the complement. Choose $C\rho$ smaller than this distance and $\gamma/4$.

Moved points in a given strip remain separated by at least $\gamma/2$ somewhere during the first $n$ iterates in the lift. Their order in $v$ is preserved and their horizontal coordinates remain identical. At each step the total range of $v$ is bounded by a constant $L$ independent of $n$ and the strip. Indeed the lifted recurrence for $v$ has linear part $\mu v$ and a bounded periodic forcing. Summing distances of adjacent moved points first over each time and then over all times gives at most $nL$. A strip can therefore contain at most $1+2nL/\gamma$ points. There are $O_\gamma(\lambda^n)$ strips. This gives the upper entropy bound and proves equality. Both the periodic counts and the entropy transfer to the physical section by conjugacy.
