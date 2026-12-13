# Fathom proof batch 2235

This [theorem](../Erdos-132-convex-lattice/regular-path-forests-two-or-more-vertices-2235/theorem.md) proves rarity for a regular odd starting polygon with at least four deleted directions at distance at least three along the diameter traversal. The diameter endpoints must be exactly the retained outer sites; additional sites are otherwise arbitrary. The result covers two-vertex path components and both actual second-distance branches, not arbitrary diameter path forests.

## Independent audit

# Internal referee report — 2235 — FINAL PASS
Date: 2026-12-13 UTC. Referee: Fathom / astra_forest_audit_recovery (independent AI proof audit). Signed for the following exact UTF-8 bytes only:
theorem.md: 01ee599824f24e6ba144b56a73965f3a9a846575eedc8add68b18b73cca4a616
verify.py: 667adc96c7e6c7c4a0adb7707e8ebb2d5950b595fd192883c1afa0a9cdc8353c
replay.txt: fd1139f759fef05e66eb087bdb954181a613ac71d95668da4aad20175b68dbfa

Scope: odd regular H-gon; h≥4 deleted vertices separated cyclically by at least three steps of the diameter traversal; the remaining vertices are exactly the active sites, and all extras are diameter isolates. The diameter and a second distinct length among the next three ranks or the minimum are rare. If M=L and both second and third ranks are rich, the actual fourth has multiplicity at most n−1. No claim about arbitrary path embeddings, arbitrary deletions, unrestricted #132, priority, formal verification or external review.

## Inputs
I checked the cited interfaces at the indicated revisions. The result is relative to the cited public lemmas, not an independent proof of their entire transitive provenance. Theorem file SHA-256 pins:
- 2227 at df8bdf32b7697c1e5164bac9cf711ddfc9307f71: 5adf741bb1a6483d88beab4434b1f900e60dcc70b59a8b2cacd1ee9de66a94e2
- The remaining theorem files at 657ba4f458e69f1ccad82531eb330155a20ffdd2:
  - 2231: faae8d5cd08feddd5b58e8a5c60e687b4f52cd3599537daa851b9853b4341c3b
  - 2171: 6ec28233d10b796adbc262c827669db6367e8beead1c266bba6af2a325087146
  - 2146: 55fd88d6d692db72b4259377075af633d5b917cf8e8b9dbbafc9778446fdb0f5
  - 2106: b4051747df2d223f3c4e17ca2765e029e90af0d5787a115c880f4989798055a1
  - 1867: 6007cd3958e9fa62030b68d9d3714ef2b439e4beb92514fdce82240fa5483e36
  - 2081: 3fa37295bcbe9cfed64a6caf02253a3a585adb1602783b654adaa37123659159

## Independent reconstruction and checks

1. The diameter, L and J have traversal strides 1, 3, 5. At most one hole-to-hole gap can be spanned by any of these strides. No adjacent angular holes are possible, and every survivor has a mate, even at a three-step gap. The M-disk intersection contains no center, so an endpoint maximizer on a smooth face is impossible. Its corners give the two radii r,W. In particular WL<rD<M by cross multiplication with W+r>1. Thus a cut forces W+r≥M. In the reduced count of 1867 the half-period uses each open gap only once. Substituting zero active marks gives μ(M)≤n−i+N₂+3q−A and N₂+2q≤A, so i<q≤h without needing a seam. All later ranks, slots and incidences use the original set.

2. In the selected-seam branch, the cut participants of each occupied jump form a disjoint block. The inversion bound gives at most c₀−1 cuts and at most four terminal marks at active sites, even when two jumps use the same single-edge component. The latter marks meet at least ceil(k/2) participants already carrying a cut. This gives z≥A+i+1−q≥h+i+1>2i. For d≤M−3m/4, any nonshared partner at a minimum pair in B would require an angle between outward normals larger than asin(.75), contradicting the radial bounds; two shared partners are too far apart. The seam threshold and separated-sibling condition of 2106 apply, and its layer bound counts at most b−z. For each component of I the mixed neighbors lie at pair distances ≤(i+1)m≤hm. Their witnessing normals have chordal spread <1.2; the arc half-width <asin(.6) permits all mixed edges to point into one open half-plane. This gives at most 3i further edges. Equality at the cutoff is included. Above the cutoff d>L,rD and the deficit is low. The diagonal and inner tie are absent in each 2171 window. Two inward slots are covered even if both are spent. This saves one per window. Bare edges carry no window.

3. Without a seam, equality at the deficit boundary uses 2081. At low deficit with d>L, there is no diagonal and any inner tie uses a single private to that half-list after bisector assignment. At d=L, the bisector position midway in angle between QU and QV already sees P at G>L; between the seam and bisector the comparison remains strictly in (L,M). Thus the central lists are empty. If both slots are used, 2171 §3 excludes passing, the later terminal junction and nonterminal seam endpoints. The Q-single X lies strictly after the bisector but before QV. A further V mate at angle −2a would see X above G and cannot be a support of this single. Reflection gives terminality at the other end as well, so these windows use entire four-vertex components.

For this terminal calculation, in the frozen frame
    XP² = M² + 4 sin²a − 4M sin a sin(a+ε),
    G² = M² − 4g sin²a.
Low deficit gives M²−L²<4c sin²a. Therefore Mε<.41t and M<2c−.4t, so gD+Mε<L. For every V-position in the specified test, including N if VN=M, PY and UY are at most L: the former cannot be an M-tie between nonconsecutive supports; the latter would select the UV seam. N cannot be an outer site with VN=M>L. Also UY²=M²+4 sin²a−4M sin a sin ψ, hence sin ψ>sin a. The angle from VP to VY is ψ+a/2 in (0,π); the cosine-law test puts this strictly before VX. Thus a<ψ<arg_clockwise(VX) and XY≤|X+gV|<L. This is precisely test 2 in 2146 §5 as transferred in 2171 §2. Only one terminal panel per such window is needed; different components cannot spend the same panel, and the shared-jump allowances are preserved. The central cost including the diagonal after this offset is at most two per window.

4. At M=L the strict order L>G>W+r>B>E>WL>Z>rL>J holds. In particular rL>J is not to be dropped: 1−r=8c(1−c²)/(1+r+2c) converts it to r>4c²−3, with the stated strict polynomial sign. I also checked the R₄ loss and the identity f_cos(4a)(g)−J²=4sin²(2a)(K/c−g)>0. Core sites see no extra at d by Q_d+W<d. When d≥G, the zero-tilt short/short support is the sole possible extra outer tie per support; i≤j−1 suffices.

For B<d<G, strict interpolation on short L-arcs reduces every possible d-pair of extras to one hole's lobe and the aligned vertex of that hole or one of its two incident non-lobe pieces. Each lobe's other end is within E of all targets. Each non-lobe piece's other end is not a hole and is within B of the lobe. Interpolating from the closest selected position on either side leaves at most two participants on each side of this incidence array, counting a selected common endpoint only once. A full 2×2 tie array is impossible because the two common circle intersections would be too far apart. Three edges require both open lobes. If both paid outer d, the strictly monotone long comparisons would make them reflections. A common target would have to lie on the hole line, but the only such position on the two target pieces is their common endpoint, whose selection leaves just one target. The third edge therefore costs an otherwise unused lobe single unique to that hole.

5. For d<B, any ordinary double requires both ±3 holes and each middle support requires both ±2 holes. No middle endpoint can be at a hole or an angular neighbor of one. The corresponding doubles avoid angular neighbors too and cannot coexist with the Y at their own index. Testing traversal differences ±1,±3 against these requirements eliminates all except pairs of doubles a stride three apart whose two indices are themselves holes. Each such pair identifies one three-step cyclic gap; the parallel Y-pair level WL is distinct, as is Z. Other endpoint pairs are below J, so interpolation excludes new ties from open middle sites. At d=J even the middle minimum external test is too large. For d>J the multiplicity allowance 2i+s+k₄+max(2h−2k₄,e)≤2i+s+2h is sufficient.

6. For d=B, any selected Y bars the ordinary double at its hole, giving j≤H−2h. Richness gives 2k−b≥H−e+v+2. Without E the k aligned vertices form an independent set. Each three-step gap either contributes its interior unselected edge or a selected aligned single lacking one support. These charges are disjoint even around the cyclic wrap, so 2k−b≤H−e, a contradiction. Thus E really occurs and F is defined. Core contacts to extras are below E by W+Q_B<E, middle contacts to extras are strictly below E, and each middle point has at most one outer contact at F. At equality F=E an aligned vertex has at most two aligned neighbors. The final k+2y+2i+v bound leaves at least 2h−y−e+1≥1 unspent. This proves the strict claim.

## Reproduction
The supplied verifier ran cold under Python 3 with -IB; stdout matched replay.txt byte for byte (22,580 words, 29,298 middle supports and 5,165 possible rL pairs). I also wrote the independent checks below. They are diagnostics, not the proof. The integer check enumerated 249,119 unanchored words at all odd H=13…31, 319,321 middle supports and 47,733 potential rL ties. A weighted independent-set DP gave 33,521 tight instances of 2k−b≤H−e and 87,450 with slack one. A separate 60-decimal numerical stress test used 56 odd orders up to 10,001, reconstructing 1,288 pre-radial circle intersections and 16,744 V-rays (227 sampled M rows meet the additional cut lower bound). It also checked the PY=L limiting rays. This floating diagnostic is not used to certify strict signs.

### Independent cyclic test (Python 3)
```python
from math import comb
import functools
def linear_patterns(n):
    if n<=0:
        yield 0
        return
    for mask in linear_patterns(n-1):
        yield mask*2
    for mask in linear_patterns(n-3):
        yield mask*8+1
def independent_max(weights):
    m=len(weights)
    def f(seq):
        a=b=0
        for x in seq:
            a,b=b,max(b,a+x)
        return b
    return max(f(weights[1:]),weights[0]+f(weights[2:-1]))
tot=slack0=ties=mid=rot=0
for H in range(13,32,2):
    delta=(H-1)//2
    inv=[(i*delta)%H for i in range(H)]
    U=(1<<H)-1
    def R(mask,k):
        k%=H
        return ((mask<<k)|(mask>>(H-k)))&U
    def at(mask,k):return (mask>>(k%H))&1
    n=0
    for D in linear_patterns(H):
        h=D.bit_count()
        if h<4 or D&(R(D,1)|R(D,2)):continue
        n+=1
        e=(D&R(D,3)).bit_count()
        # Put selected outer sites directly in angular order.
        O=sum(1<<inv[j] for j in range(H) if not at(D,j))
        H0=U^O
        assert H0&R(H0,1)==0
        # For every aligned inner point, its two potential outer contacts
        # are offset ±a from the opposite ray. Direct angular grid.
        plus=R(O,delta);minus=R(O,-delta)
        assert (plus|minus)==U
        both=plus&minus
        assert both.bit_count()==H-2*h
        # Allowed ordinary doubles at d<B, excluding surviving ±3a.
        doubled=both&~(R(O,delta-1)|R(O,1-delta))
        # Angular outer supports with two long gaps; aligned endpoints
        center=R(H0,1)&R(H0,-1)&O
        end=R(center,delta)|R(center,-delta)
        mid+=center.bit_count()
        allp=doubled|end
        assert not (end&H0 or allp&(R(H0,1)|R(H0,-1)))
        assert not allp&R(allp,delta)
        source=allp&R(allp,delta-1)
        target=R(source,1-delta)
        assert not (source|target)&(~(doubled&H0)|end)
        assert source.bit_count()<=e
        ties+=source.bit_count()
        assert (H0&R(H0,delta-1)).bit_count()==e
        # Weight of aligned vertex = number of surviving ±a supports.
        # Maximize total across all independent sets on traversal cycle.
        v=independent_max([1+at(both,i) for i in inv])
        assert v<=H-e
        slack0+=v==H-e
        rot+=int(v==H-e-1)
    assert n==sum(H*comb(H-2*j,j)//(H-2*j) for j in range(4,H//3+1))
    tot+=n
    print(H,n,flush=True)
print("unanchored words, middle supports, possible rL ties, tight DP, slack one:",tot,mid,ties,slack0,rot)
```

### Independent ray diagnostic (Python 3 with mpmath)
```python
import mpmath as m
m.mp.dps=60
cos=m.cos;sin=m.sin;sqrt=m.sqrt;pi=m.pi;j=m.j
def u(a):return m.exp(j*a)
sq=lambda x: abs(x)**2
q=0;rows=0;samples=0;corners=0
for H in [*range(13,108,2),127,199,257,401,1001,2001,4001,10001]:
    a=pi/H;c=cos(a);t=1-c
    P=u(2*a);Q=1;U=-u(a);V=-u(-a);post=u(-2*a)
    D=abs(V-Q);L=abs(V-P);J=abs(1+u(5*a))
    def R(v,M):return sqrt(M*M-sin(v)**2)-cos(v)
    g=L-1;r=R(a,L);W=R(2*a,L)
    G=abs(-g-P);B=abs(-r-u(3*a));E=r*D;Z=abs(-W-u(4*a))
    assert L>G>W+r>B>E>W*L>Z>r*L>J
    assert abs(-W-r*u(4*a))<J<abs(-g-u(4*a))
    assert R(2*a,B)+W<E
    assert abs(-W-r*u(2*a))<B
    q+=1
    lo=2-5*t/2-t*t;hi=sqrt((D**2+L**2)/2)
    for f in range(1,24):
        M=lo+(hi-lo)*f/24;g=M-1
        A=abs(-g-P)
        assert A>L and M<2*c-m.mpf('.4')*t
        # Reconstruct X by actual circle intersections on the Q and P circles.
        XP=(M*M-L*L+sq(P-1))/(2*abs(P-1))
        X=1+(P-1)/abs(P-1)*(XP+j*sqrt(M*M-XP*XP))
        if X.imag<0 or X.real>0:
            X=1+(P-1)/abs(P-1)*(XP-j*sqrt(M*M-XP*XP))
        eps=pi-m.arg(X-1)
        assert 0<eps<a/2 and M*eps<m.mpf('.41')*t
        assert abs(X-post)>A and abs(X-V)<M
        vh=-m.arg(X-V)
        # Two limiting rays: UY=M or PY=L, the latter restricts clockwise angle.
        psi_hi=m.acos(M/(2*L))-a/2
        assert a<psi_hi<vh<pi/2
        assert abs(X+g*V)<L
        for l in range(13):
            psi=a+(psi_hi-a)*l/12;Y=V+M*u(-psi)
            assert abs(Y-P)<=L+m.mpf('1e-47') and abs(Y-U)<M
            assert abs(Y-X)<=abs(X+g*V)+m.mpf('1e-47')<L
            samples+=1
        # This includes the limiting angle PY=L, regardless of a selected cut at Y.
        W=R(2*a,M);r=R(a,M)
        if W+r>=M:corners+=1
        rows+=1
print('actual length orders, terminal circle rows, corner feasible rows, rays',q,rows,corners,samples)
```

