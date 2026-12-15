# An angular shorter-pair lemma with a near-active center (3165)

## Statement

Let X be a finite planar set whose second largest realized distance is 1 and whose diameter is Δ>1. Write s=Δ²−1. A point of X is active when its farthest distance in X is at least 1; let H be the set of active points. Fix d>0 with d(1−d)≥s.

Suppose x∈X has farthest distance T with T²≥Δ²−d(1−d). Fix any farthest point t of x. On either side of the line xt, order the d-neighbors of x by increasing unsigned angle from the ray xt. Assign the forward ray to only one side. If y,z are two such neighbors on one side, with y closer in angle and y active, then |y−z|<d, even if no activity hypothesis is imposed on z. In fact z belongs to a diametral pair.

**Minimum-distance consequences.** If d is the global shortest length, every such x has at most two active d-neighbors. Any inactive d-neighbor on a side containing an active one is strictly closer in angle to the forward ray. If there is just one inactive point x and it meets the displayed threshold, then d occurs at most n+1 times, with n=|X| and pairs unordered. If equality holds, the d-graph induced by H is 2-regular, x has exactly two active d-neighbors (one on either side for each farthest axis), and for each such neighbor y and each farthest point t of y, |x−t|²≤Δ²−d. In particular x and y have no common farthest point.

The angular proof adapts [Cinna Davis’s shorter-pair argument](sources.md) from active to some inactive centers. No all-orders resolution or one-inactive rarity theorem is claimed.

## Proof

The inequality s≤d(1−d) gives 0<d<1. With x at the origin and t along angle 0, reflect so the two neighbors have angles 0≤α<β≤π. By |t−z|≤Δ and T²≥Δ²−d(1−d), we have
2T cos β ≥ (T²+d²−Δ²)/d ≥ 2d−1.
Also T²≥1−d(1−d)>(1−d)². Thus T>1−d>1−2d and cos β>−1/2 (if 2d−1<0 use T>1−2d; otherwise immediate). In particular β<120° and there is no backward ray.

Choose a farthest point w of y, so |w−y|≥1 and r=|w|≥1−d. Put θ=(α+β)/2. If |w−z|≤|w−y|, then w·(z−y)≥0; an argument γ∈[−π,π] of w therefore has γ≤θ−π or γ≥θ. In the first case 2T cos θ > (T²+d²−Δ²)/d and
|t−w|² > T²+r(r+(T²+d²−Δ²)/d)
 ≥ T²+(1−d)(1+(T²−Δ²)/d)
 = Δ²+1−d+(T²−Δ²)/d ≥ Δ².
For monotonicity, r≥1−d and r+(T²+d²−Δ²)/d≥(1−d)+(2d−1)=d>0. The second case gives w·y/d≥w·t/T. Since 2w·t≥r²+T²−Δ² and T>d (as T²≥1+s−d+d²), we obtain
1≤|w−y|²≤d²+(1−d/T)r²+(d/T)(Δ²−T²)≤d²+Δ²−dT≤1.
The middle inequality is strict if T<Δ because r≤T; when T=Δ>1, the last inequality is strict by s≤d(1−d). For the final inequality it suffices that T≥d+s/d. This follows since 1+s−d(1−d)−(d+s/d)² is concave as a function of s on [0,d(1−d)], with endpoint values 1−d and 0. Both alternatives contradict the diameter or the choice of w. Consequently |w−y|=1 and |w−z|=Δ, as these are the only two realized distances at least 1.

Put e=|y−z| and σ=β−α. Suppose e≥d. Then 60°≤σ<120°. Use coordinates y=(−e/2,0), z=(e/2,0), x=(0,u) with u=d cos(σ/2)>d/2, and w=(−k,v) with k=s/(2e)≤(1−d)/2. The two circle equations give v²=1−(e/2−k)² and v²−u²=1−k²+s/2−d². We have e<√3 d, so 0≤e/2<√3/2 and 0≤k<1/2. Thus |v|>1/2. If v≤0, then
|x−w|²=1+s/2+d² cos σ−2uv>1+s/2−d²/2+d/2≥Δ²,
using s≤d(1−d). Hence v>0; the identity for v²−u² and k≤(1−d)/2 imply v>u (already 1−d²−(1−d)²/4>0 for 0<d<1).

Write t−x=(−q,−η). Let a=d−1/2, c=cos(σ/2), b=sin(σ/2). The angle of t−x with the direction from x to the midpoint of yz is β−σ/2≥0. As cos β≥a/T, monotonicity of cosine on [0,π] yields
η = T cos(β−σ/2) ≥ ac+b√(T²−a²) ≥ ac+(√3/2)b ≥ dc=u.
Here arccos(a/T)−σ/2≥β−σ/2≥0; T²−a²≥(1−d(1−d))−(d−1/2)²=3/4; and b/c≥1/√3. The inequality controls η even when T<1.

Put p=v−u>0 and use q≤T. If T<1, use −2kT≥−2k; hence
|w−t|² = T²−2kq+k²+p²+2pη ≥ T²−2k+k²+v²−u²
 ≥ T²+d(1−d)+s/2 ≥ Δ²+s/2 > Δ².
If T≥1, instead use T²−2kT≥1−2k (since k<1), obtaining the same contradiction with 1 in place of T², by d(1−d)≥s. Thus e<d. For the corollary, all active centers satisfy the threshold since Δ²−d(1−d)≤1. Double count H–H edges to get at most |H|, and add the at most two edges from the unique inactive; equality forces all individual bounds simultaneously.

For the final assertion, at y the angular side containing x has an active d-neighbor z; for x exactly on the forward ray choose the side to which it is assigned. The inner-only rule puts x strictly closer to the forward ray than z. Their angles α<β satisfy β−α≥π/3 by |x−z|≥d, and β<2π/3 by the initial cosine bound at y. Therefore cosα−cosβ≥cos(β−π/3)−cosβ=sin(β−π/6)≥1/2. Subtract the two squared distances from t to get |x−t|²≤|z−t|²−T_y d≤Δ²−d. In particular the farthest sets of x and y are disjoint, since T_x²≥Δ²−d(1−d)>Δ²−d.
