# Audit of the local limit and diagonal lifts

The tilted duplicate penalty is concentrated at absolute scale one after multiplication by the saddle parameter. Convergence in probability alone is not enough for the normalizing weight: the lower tail must be smaller than its polynomial worst-case weight. The truncated S and L estimates in the main proof give precisely this, also for the square of the weight used on the minor arcs.

When the block of allowed zero/one frequencies is unrevealed, adding further ones to an already occupied multiplicity-one class increases the repeated-frequency penalty by exactly their count. If that class is absent outside the block, the discrepancy is at most one and the outside event is exponentially rare. The conditional Bernoulli change of measure leaves the phase coefficient $j+r$; it does not require the conditional weight to be independent of block membership. Cauchy–Schwarz with Jensen bounds that dependence. The re-centered Fourier inversion then genuinely compares the lattice masses at $N+rR=n$ and at $N=n$.

There is a particularly simple diagonal lift check. If $k=n$ and the ones do not supply a new multiplicity, then $S=n=N+R+u$ with $S\le N$. Equality requires $N=S=L=n$ and $R=u=0$, giving the original partition into twos (also the empty case at $n=0$). All other diagonal lifts have $N+R=n$, and they exist exactly when $u=n-S>0$ is absent from the occupied multiplicities. The independent script counts by this criterion, adding part frequencies one at a time with a bitset. It matches Jovovic’s b-file through n=60; pass the official b-file as an optional argument to diagonal.py for the exact comparison. The official sequence, model and constant were checked directly against Jovovic's entry.

## Two-parameter refinements

For $n\ge1$ the stable upper range has a sharp exact boundary:
$$
a(n,2n)=B_1(n)-1,\qquad a(n,k)=B_1(n)\quad(k>2n).
$$
Indeed $k>n$ rules out an old-multiplicity lift, since it would require $k=S\le N\le n$. For an image with $N+R=n$, the new candidate is $u=k-S\ge n$ at $k=2n$, whereas every present multiplicity is at most $L\le N\le n$. The only equality permits $S=N=L=n$ and multiplicity $n$, so the image is the all-ones partition and the newness test rejects it. For $k>2n$ not even this equality can occur.

The proved two-parameter asymptotic also works whenever $\liminf tk/\log(1/t)>6$, not just when that ratio diverges: the normalized discarded count is $O(t^{-1}e^{-tk/2})=o(t^2)$ whereas $B_1(n)/(Ze^{tn})\asymp t^2$ by the weighted local limit. The sufficient threshold 6 is not claimed sharp.
