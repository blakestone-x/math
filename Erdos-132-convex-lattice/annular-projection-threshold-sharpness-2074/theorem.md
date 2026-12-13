# The limiting annular width for a rare first or second length

Let $\mu(z)$ count unordered pairs of distinct sites at length $z$, and call a realized length rare if $\mu(z)\le n$ on a set of $n$ sites. Set
$$
             w_*=\sin72^\circ,\qquad \varphi=(1+\sqrt5)/2.
$$
Measure radii from a specified origin $O$, which may or may not be a site.

**Construction theorem.** For every $W>w_*$, every integer $n\ge46$, either prescribed choice of whether $O$ is included, and arbitrarily large $\rho$, there is a set of $n$ distinct planar sites whose positive radii all lie in $[\rho,\rho+W]$ and whose first two distinct positive lengths are $1,\varphi$. Both multiplicities satisfy
$$
                  \min\{\mu(1),\mu(\varphi)\}
                         \ \ge\ \frac65 n-9\ >\ n.             \tag{1}
$$

By [the projection bound, 2069](../annular-projection-bound-2069/theorem.md), for every $W<w_*$ and all sufficiently large $\rho$ the reverse qualitative conclusion holds: normalized to minimum distance one, at least one of the first two lengths is rare. Thus $w_*$ is the sharp limiting constant for this **first-two** guarantee. We do not decide the guarantee at $W=w_*$ itself. The examples are not counterexamples to [Erdős #132](https://www.erdosproblems.com/132), which permits rare lengths at other ranks.

## 1. A two-row ladder

Write $s=\cos72^\circ=(\varphi-1)/2$, $T=1+\varphi=2+2s$. Repeat $k$ blocks, each with four sites:
$$
     (jT,0),\quad(jT+s,w_*),\quad(jT+1+s,w_*),\quad(jT+\varphi,0),
                 \qquad 0\le j<k .
$$
For pairs on different rows the horizontal magnitudes $s,1+s$ give lengths $1,\varphi$, respectively, since $w_*^2=1-s^2$ and $2+2s=\varphi^2$.

In one block the three successive steps are unit and the other three pairs have length $\varphi$. Between consecutive blocks the **only** pairs of length at most $\varphi$ are:

* last lower site to next first lower site, length $T-\varphi=1$;
* last upper site to next first upper site, length $T-1=\varphi$;
* last lower to next first upper, and last upper to next first lower, each of horizontal magnitude $1+s$ and length $\varphi$.

Indeed all other same-row separations are at least $T$, and the other different-row separations have horizontal magnitude greater than $1+s$. Blocks two or more steps apart have horizontal gap at least $2T-\varphi>\varphi$. Hence the ladder has exactly $4k-1$ unit pairs and $6k-3$ pairs at $\varphi$, and none shorter or strictly between.

## 2. Supplementing the shorter length

Take $p$ sites of a triangular lattice strip:
$$
              (kT+3+i/2,\ (i\bmod 2)\sqrt3/2),
                       \qquad 0\le i<p .
$$
Index differences one and two give unit pairs. Difference three gives $\sqrt3>\varphi$, and larger differences have horizontal separation at least two. Thus this strip contributes $2p-3$ unit pairs for $p\ge2$ and no other pairs of length at most $\varphi$. In particular the five-point strip has seven unit pairs. The last ladder site has abscissa $kT-1$, so every pair joining the two strips has length at least four. The total vertical span is still $w_*$.

Let $\epsilon=1$ for an included center and $0$ otherwise. Write
$$
       n-\epsilon=5k+j,\quad 0\le j\le4,\qquad p=k+j .
$$
Then $k\ge9$ and $4k+p=n-\epsilon$. Take $O=(0,-\rho)$ and include it exactly when specified. The other sites have $0\le x\le B=kT+3+p$, $0\le y\le w_*$. Choose any
$$
               \rho>\max\{\varphi,\ B^2/[2(W-w_*)]\}.
$$
All positive radii lie between $\rho$ and
$$
       \sqrt{(\rho+w_*)^2+B^2}
                   \le \rho+w_*+B^2/(2\rho)<\rho+W .
$$
This adds no pair at or below $\varphi$. The exact multiplicities are therefore
$$
        \mu(1)=6k+2j-4,\qquad\mu(\varphi)=6k-3 .
$$
Substituting $n=5k+j+\epsilon$ gives (1), since $j+\epsilon\le5$. This proves the claim.
