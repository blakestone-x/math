# Effective bounds for ties on quadrics

13 December 2026 · AI-assisted research draft for independent review

[Eight-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Exact checks](check.py) · [Transcript](check.txt) · [Review checklist](AUDIT.md) · [Earlier finiteness theorem](../README.md)

**The second application of Schmidt’s Subspace Theorem in the finiteness proof can be replaced by a numerical height bound.** The first application remains ineffective. Whether the two known ties are the only ones globally is still open.

For $n=2m+e$ with $e$ equal to 0 or 1, compare the arms

$$
B_n=(1,1,\lfloor(n-3)/2\rfloor,\lceil(n-3)/2\rceil),\qquad
T_i=(1,m-1-i,m-1+e+i),\qquad 0\le i\le m-2.
$$

The score sums absolute differences of transmissions over unordered pairs of vertices. Each transmission is the sum of distances from one vertex. A tie means the two trees have equal scores.

Let $w(v)$ round $\sqrt v$ to the nearest member of $\mathbb Z+e/2$, rounding ties up. Write $k=i+e/2$ and take the three integers

$$
K=2k,\quad J=2w(n-1+(1-e)/4),\quad
N=w(n-2+(k-1/2)^2)+w(n-2+(k+1/2)^2).
$$

## The effective theorem

For any nonzero integer polynomial $G$ of total degree at most two with maximum absolute coefficient $H$, every tie satisfying $G(K,J,N)=0$ obeys

$$
K\le 2^{3300}H^{356}.
$$

Together with the [earlier search through order $2^{32768}$](../search.txt), this gives a global classification on the union of **all** such relations of height at most $2^{36}$.

| Order $n$ | Index $i$ | Common score | One qualifying relation |
|---:|---:|---:|---|
| 27 | 4 | 21,246 | $K-9=0$ |
| 86 | 7 | 2,267,292 | $K-14=0$ |

Every further tie would satisfy $H>K^{1/450}$ for **each** nonzero relation of degree at most two. A second theorem bounds the number of widely separated sizes. Among ties beyond the census, any sequence with $K_{j+1}\ge K_j^{400}$ has fewer than $4\cdot10^{31}$ members. The number of ties inside any one of the resulting size intervals is not controlled by this estimate.

## Why a fixed relation helps

Eliminating the bounded shift in the score gives 88 possible cubic surfaces. With a small relation imposed, four points at infinity are simple conjugates on a curve of degree six. If the components through them had degree only four, the remaining two degrees would force a conic or a pair of lines. A resultant calculation rules out exactly the required configurations for every surface. The key conclusion is that the four points lie on components of total degree at least five.

On those components an auxiliary sextic in three variables can vanish through order six at the four points. The fifth point ensures that the sextic is nonzero on the relevant branch. Bézout bounds its first nonzero order by nine. Controlling denominators, conjugates and Taylor tails gives an integer of modulus strictly between zero and one above the stated height cutoff.

Page 7 also proves a limitation. Before imposing a relation, any rational form of degree $m$ vanishing to order greater than $m$ on the cubic surface at one distinguished point must vanish on the entire surface.

## Reproduction

Run from this directory with Python 3.10 or later, SymPy, and Tectonic. Keep assertions enabled.

~~~sh
python3 -B check.py | diff -u check.txt -
tectonic proof.tex
~~~

The exact script checks the cubic, the two parameter ranges, the Jacobian, all 88 line calculations, cofactor weights, and numerical inequalities. It does not rerun the [separate earlier census](../README.md) or verify the analytic proof formally. The external quantitative theorem used on page 8 is [Evertse and Ferretti, Theorem 3.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf), pp. 523–525. The bound on each quadric does not use that theorem.

## Remaining question

Can the first corrected product inequality, together with the exact cubic equation and rounding restrictions, force a nonzero integer relation of degree at most two and height at most $K^{1/450}$ for every tie with $K>2^{16384}$? This would settle the global list. Even an explicit constant bound $H_0$ for a covering family would reduce the remaining search to $n\le\max(1024,2^{6600}H_0^{712})$.

External specialist review, formal verification and priority confirmation remain pending.
