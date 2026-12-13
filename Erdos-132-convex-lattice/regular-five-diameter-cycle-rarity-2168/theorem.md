# Rare distances for a regular pentagonal diameter cycle

Let $S$ be a set of $n\ge5$ distinct planar points whose diameter graph is precisely a five-cycle on the vertices of a regular pentagon, with any remaining sites isolated. Then $S$ has two distinct distances each occurring on at most $n$ unordered pairs.

## 1. Reductions

Write $A$ for the five active sites, $F=S\setminus A$, and $f=n-5$. Normalize the pentagon circumradius to one. Its side length is $s=2\sin(\pi/5)$ and its diagonals have length $D>s$. Write $q$ for the second-longest distance in $S$, so $q\ge s$.

If the pentagon does not account for all strict convex-hull vertices, [1443](../regular-odd-diameter-cycle-exact-maximum-1443/theorem.md) bounds the multiplicity of $q$ by $n$. Otherwise all $F$ are nonextreme points. No pair in $F$ can realize $q$: strict convexity of squared distance would make one endpoint have a strictly farther neighbor in $A$, which cannot be diametral because that endpoint is inactive. At most five points of $F$ have two $q$-contacts with $A$, and none has three, by the radial farthest-vertex count in [1443](../regular-odd-diameter-cycle-exact-maximum-1443/theorem.md). Thus for $q>s$ there are no $q$-pairs in $A$ and its total multiplicity is at most $f+5=n$. It remains to consider $q=s$.

## 2. The rich side forces a rare cross length

Put $c=\cos(2\pi/5)$ and $C=\cos(\pi/5)$. A point $X\in F$ of radius $r$ about the pentagon center has some vertex making angle at least $4\pi/5$ with its ray. Consequently
$$
 1+r^2+2Cr\le s^2.
$$
The elementary exact values $s^2=(5-\sqrt5)/2$, $C=(1+\sqrt5)/4$, and $c=(\sqrt5-1)/4$ give $0.8<C<0.81$, $0.30<c<0.32$, $1.38<s^2<1.39$. Therefore $r<.22$, since $1+.22^2+2(.8)(.22)>1.39$. All $F$–$F$ distances are less than $.44$, whereas all $A$–$F$ distances exceed $.78$. In particular, every cross label other than $s$ occurs only in cross pairs: the two pentagon labels are $s,D$ and an inactive point has no $D$-contact.

There are five $s$-pairs in $A$, so if $s$ is rich there must be strictly more than $f$ cross pairs at $s$. There are then fewer than $4f$ cross pairs at all other lengths combined. If these comprise at least four distinct realized lengths, one occurs less than $f<n$ times and supplies the second rare distance. Suppose instead there are at most three such lengths. Every $X\in F$ sees five vertices through at most four labels, so it has two equal distances to distinct vertices. Hence $X$ lies on one of the pentagon's five symmetry axes, each of which is the perpendicular bisector of a vertex pair. The center has no $s$-contact.

On an axis directed toward its vertex, a contact at $s$ has one of just two forms:
* **Positive ray.** The farthest vertices are the two at angle $4\pi/5$, so there are two $s$-contacts and $r$ is the unique positive root of $1+r^2+2Cr=s^2$. Its other labels have squares $(1-r)^2$ and $1+r^2-2cr$.
* **Negative ray.** The farthest vertex is the one on the positive ray, so there is one $s$-contact at radius $t=s-1$. Its other labels have squares $1+t^2-2Ct$ and $1+t^2+2ct$.

Each ray yields at most one such point. The positive root obeys $.20<r<.22$ because $1+.20^2+2(.81)(.20)<1.38$; also $.17<t<.18$ from the exact value of $s$. The four non-$s$ squared labels in the two forms lie respectively in the disjoint intervals
$$ (.60,.65),\quad (.89,.94),\quad (.73,.77),\quad (1.13,1.15). $$
For example $1+t^2+2ct>1+.17^2+2(.30)(.17)=1.1309$, and the other bounds follow by replacing each positive or negative term by the corresponding endpoint. If both forms occur there are at least four non-$s$ labels, a contradiction. If only the negative form occurs, each site has at most one $s$-contact, impossible when the number of cross pairs at $s$ exceeds $f$. Thus the positive form occurs, and no negative form occurs. Let $u=1-r_+$ where $r_+$ is the positive-ray contact radius. Then $u<.80$. Among noncentral points on positive rays, the constraint $|X-A_i|\le s$ forces $r\le r_+$, with equality exactly for positive contacts. An off-contact positive-ray point has minimum distance $1-r>u$ to $A$. An off-contact negative-ray point has minimum squared distance at least $1-2(.81)(.22)=.6436>u^2$. Such a noncentral point sees exactly three distinct vertices' distances (three distinct cosine values), none at $s$. But the global list contains at most three non-$s$ labels, one of which is $u$. It would have to realize $u$, a contradiction. So every point of $F$ is a positive contact or the center. Each positive contact contributes exactly one pair of length $u$, and the center contributes none. Hence $u$ is realized on at most five pairs and is a second rare distance.

The diameter and either $q$ or the rare cross length above prove the statement. The argument does not cover a nonregular pentagonal cycle or diameter leaves attached to its vertices. No novelty claim is made before checking prior art and independent verification.
