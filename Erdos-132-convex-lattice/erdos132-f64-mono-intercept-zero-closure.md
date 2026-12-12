# The seven-hue mono-diameter intercept-zero branch is impossible

**Theorem.** There is no hypothetical 17-point Erdős #132 counterexample in the split all-root residue-\(\mathbb F_{64}\) model with seven affinely spanning hues and a mono diameter hue \(d\) outside the unique odd palette relation \(C\). This includes the case of a mixed shorter hue and arbitrary absolute dyadic ramification, whenever the exact split all-root model exists.

Combine this with the pinned [mono-diameter intercept-one theorem at arbitrary ramification](https://github.com/blakestone-x/math/blob/38e567055b2b2f09cfc5f727ef64f053b6427967/Erdos-132-convex-lattice/erdos132-f64-seven-hue-mono-intercept-one-any-ramification.md) to exclude **every mono diameter** in this seven-hue affine-basis branch. This does not exclude a mixed diameter, other numbers of hues, or the general conjecture.

The companion [diameter forest theorem](erdos132-f64-mono-intercept-zero-diameter-forest.md) excludes odd diameter cycles in this exact intercept-zero setting, using the pinned [no diameter vertex cover of size at most three](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/n17-diameter-cover/README.md). The same cover input and König's theorem now give matching number \(\mu\ge4\) in the forest. The pair budget gives at most ten diameter edges. We also use the pinned [mono-intercept-zero diameter-step separation theorem](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-seven-hue-diameter-step-separation.md): distinct actual diameter edges have distinct binary steps; its no-four-collinear and no-seven-concyclic inputs hold in a 17-point counterexample by the pinned classifications cited there.

## The exact possible forest profiles

Let \(m\) be the number of diameter edges, \(k\) the number of nontrivial components, and \(I=17-m-k\) the number of isolates. Each component has matching number at least one, so \(k\le\mu\). Let \(W\) be the binary affine direction span of the digit sites in the 12-dimensional binary space \(E^2\), \(E=\mathbb F_{64}\). Write \(R\) for its radical under the traced polar form \(b((x,y),(x',y'))=\operatorname{Tr}(\lambda(xy'+x'y))\) of the singleton diameter indicator, and \(\delta=\dim R\). Put \(H=\{u\in\mathbb F_2^{17}:\sum_i u_i=0\}\). The map \(u\mapsto\sum_i u_i p_i\) from \(H\) onto \(W\) pulls \(b|_W\) back to the restriction of the binary diameter adjacency matrix \(A_D\) to \(H\). This follows by polarization: the individual \(q(p_i)\) terms vanish on even coefficient vectors, and the singleton indicator has intercept zero. In particular, this restriction has rank at most 12, and if its rank is \(r\) then \(r+2\delta\le12\).

If \(I>0\), the forest proof translates to an isolate and gives \(r=\operatorname{rank}A_D=2\mu\), with all \(I\) isolated digit sites in \(R\). Thus \(I\le2^\delta\le 2^{6-\mu}\). Combining \(4\le\mu\le6,\ m\le10,\ k\le\mu\) and \(I=17-m-k>0\) leaves
\[
(\mu,m,k,I)=(4,9,4,4),\ (4,10,3,4),\ (4,10,4,3),\ (5,10,5,2),\ (6,10,6,1).
\]
For example \(\mu=4\) requires \(m+k\ge13\), while \(\mu=5,6\) require \(m+k\ge15,16\), respectively; the upper bounds give exactly the list.

If \(I=0\), then \(k=17-m\ge7\) and \(7\le\mu\le8\). The binary adjacency rank of a forest is \(2\mu\), by the perfect-matching principal-minor argument in the companion proof. Restricting a bilinear form to a codimension-one subspace drops its rank by at most two (remove its one row and column in a coordinated basis). If \(\mu=8\) this would leave rank at least 14 on \(H\), impossible. Thus the only isolate-free profile is \((7,10,7,0)\); its rank on \(H\) is exactly 12. Wherever \(k=\mu\), every nontrivial component is a star, because each component then has matching number exactly one.

## An injection from twin-leaf pairs into the radical

Call two degree-one diameter vertices a twin-leaf pair if they have the same diameter neighbor. Their rows in \(A_D\) agree. Their two-coordinate indicator is in \(H\) and in the kernel of the full adjacency matrix, so its image, the digit difference \(w\) of the two leaves, lies in \(R\). It is nonzero, and \(q(w)\ne0\) by the all-root assumption.

In fact **different twin-leaf pairs have different \(w\)**. For a given pair with common neighbor \(c\), let \(y\) be the digit step from \(c\) to one leaf. The two diameter steps from the center are \(y,y+w\), and
\[
         q(y)=q(y+w)=d,\qquad \beta(y,w)=q(w),
\]
where \(\beta(s,t)=q(s+t)+q(s)+q(t)\) is the untraced split polar form on \(E^2\). The linear equation in \(y\) gives an \(E\)-affine line parallel to \(Ew\), by the nondegenerate two-dimensional split polar form. On such a line \(y_0+tw\), \(q(y_0+tw)=q(y_0)+t\beta(y_0,w)+t^2q(w)\) is quadratic with nonzero leading coefficient. There are at most two solutions, and any solution comes with its partner obtained by adding \(w\). Thus \(w\) determines the unordered pair of diameter step vectors. By diameter-step separation it determines the actual two diameter edges, hence their common neighbor and leaf pair. The injection follows. In particular the number of twin-leaf pairs is at most \(2^\delta-1\).

## Eliminating the profiles

For \(\mu=6\) with an isolate, and for the isolate-free \(\mu=7\) profile, the rank on \(H\) is 12, so \(\delta=0\). Both profiles are stars with more edges than components, so a star has two leaves. This contradicts the injection.

For \(\mu=5\), \(\delta\le1\), permitting at most one twin-leaf pair. The five stars have ten leaf occurrences in total; to minimize pairs at a single center, distribute them evenly among the stars. This gives at least \(5\binom22=5\) pairs, impossible. For the \(\mu=k=4\) profiles, \(\delta\le2\), permitting at most three. But at least nine leaves across the four centers give at least \(\binom32+3\binom22=6\) pairs, again impossible. These elementary pair lower bounds follow by moving one leaf from a group at least two larger than another, which never increases the sum of their binomial pair counts.

It remains \((\mu,m,k,I)=(4,10,3,4)\). Two components are stars, and the other tree has matching number two. A size-two vertex cover \(\{u,v\}\) of this tree exists by König's theorem. Outside the cover its vertices form an independent set. If \(u,v\) are adjacent, every outside vertex has just one of them as neighbor (two would give a triangle), so the tree has \(m_T-1\) ordinary degree-one leaves attached to the two cover vertices, where \(m_T\) counts its edges. If \(u,v\) are nonadjacent, connectedness and outside independence force a common neighbor joining them on their unique path. There is only one such common neighbor (two would make a cycle), and all other outside vertices are ordinary leaves. Their number is \(m_T-2\). Thus across the four designated centers (the two cover vertices and the two other star centers) there are at least \(m-2=8\) ordinary leaves. They give at least \(4\binom22=4\) twin-leaf pairs. But again \(\delta\le2\) allows at most three. This eliminates the last profile and proves the theorem.
