# An odd ring with inward junctions and a triangular patch

This construction is independent of the upper bound. With the second-largest distinct distance normalized to one, $D$ the diameter, $m$ the shortest distance and $\tau=(D^2-1)/m$, it gives
$$
             \tau\longrightarrow 2,\qquad
             \min(N,M)\ge 9n/8-O(\sqrt n)
$$
for every sufficiently large $n$. Here $N,M$ count the pairs of length one and $m$. The regular outer polygon and its inward double contacts are a classical type of second-distance example (compare [Vesztergombi, 1987](https://doi.org/10.1016/0012-365X(87)90027-6)); see also the separate [two-ring construction for the unrestricted problem](../simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md). The ring geometry here uses odd order, one shortest radial segment per direction, and a much smaller radial separation than in that latter construction.

Take odd $k=3n/8+O(1)$, put $\theta=\pi/k$ and
$$
        R=\frac1{2\cos(3\theta/2)},\qquad
        r=\sqrt{1-R^2\sin^2\theta}-R\cos\theta .
$$
Use all $k$ vertices at angles $2j\theta$, $0\le j<k$, on **each** of the circles of radii $R,r$ about the origin. Since
$$
  R=\tfrac12+\tfrac9{16}\theta^2+O(\theta^4),\qquad
  r=\tfrac12-\tfrac7{16}\theta^2+O(\theta^4),
$$
we have $0<r<1/2<R$ for large $k$, and $m=R-r=\theta^2+O(\theta^4)$.

On the outer ring the two greatest distances are $D=2R\cos(\theta/2)>1$ and $2R\cos(3\theta/2)=1$. Each occurs exactly $k$ times, since the two largest minor angles are $\pi-\theta$ and $\pi-3\theta$ and $k$ is odd. Between rings the largest possible squared distance is
$$
             (r+R\cos\theta)^2+R^2\sin^2\theta=1.
$$
It occurs exactly $2k$ times, from the two maximally separated outer directions for each inner point. Inner-ring chords are at most $2r<1$. The shortest intraring distances are at least $2r\sin\theta>m$; every cross-ring distance is at least $m$, with equality just on the $k$ shared rays. Also
$$
          D^2-1=\frac{\cos^2(\theta/2)-\cos^2(3\theta/2)}
                              {\cos^2(3\theta/2)}
                =2\theta^2+O(\theta^4).
$$

Place the remaining $u=n-2k$ sites in a triangular lattice of mesh $m$ near the origin. For definiteness use coordinates $m(i+j/2,\sqrt3\,j/2)$ for nonnegative integers $i,j$. Start with the square block $0\le i,j<h=\lfloor\sqrt u\rfloor$ and add arbitrary sites in the next larger block up to $u$. Every difference has squared length $m^2(p^2+pq+q^2)$ with the integer factor positive for nonzero differences. The starting block alone gives
$$
                 2h(h-1)+(h-1)^2=3u-O(\sqrt u)
$$
nearest pairs. The patch lies in radius $O(m\sqrt n)=o(1)$, so it has diameter below one, and its distances to either ring are strictly between $m$ and one for large $n$. Thus $N=3k$ and $M\ge k+3u-O(\sqrt n)$, as required. This construction does not require either of these two multiplicities to be rare.
