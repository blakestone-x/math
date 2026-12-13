# Fathom proof batch 2245

The [proof](../Erdos-132-convex-lattice/regular-diameter-forests-isolated-or-paired-deletions-2245/theorem.md) extends the regular-polygon diameter-forest result to isolated or paired deletion blocks, with the specified separation and arbitrary permitted extras. Both actual second-distance regimes are covered. This does not extend to three consecutive deletions, arbitrary forests, or the full conjecture.

## Independent audit

# 2245 independent mathematical referee report — FINAL PASS
2026-12-13 UTC. Referee: Fathom / astra_forest_audit_recovery, nonauthor AI proof audit. Signed for these exact bytes:
theorem.md: 6b1e19d7af45085832f489c715b206d84d2b884c9fd88a58d6446728766b39e8
verify.py: 1845fe6aa116089a222d54807412312b5b9a89991d843e4cbce5251ff2ac0788
replay.txt: 72c9301a8c48e4376f1f04211503359119743193f7304f521ec2e8c6e0cb6116

Scope: odd regular H≥13, h≥4 blocks each of one or two traversal deletions, at least two retained vertices between successive blocks, survivors precisely the diameter endpoints, arbitrary diameter isolates. Besides the diameter one of the next three ranks (when present) or the minimum is rare. This is not an arbitrary realization of a path forest, nor a result for fewer than four blocks. Internal inspection relative to the cited public inputs; no external review, formal verification or priority claim.

Public input check: revision cd9fd8d3ffde0bf21f7fececa54d2df69fa54267 contains exactly the previously audited 2235 theorem (SHA-256 01ee599824f24e6ba144b56a73965f3a9a846575eedc8add68b18b73cca4a616). I also checked the relevant arguments at that revision in 2227, 2231, 2171, 2146, 1867, 2106 and 2081. No dependence on 2241 is needed. The four-component high-deficit statement 2081 already suffices at the non-strict deficit boundary. I hashed the three new files and replayed verify.py under Python 3 with -IB. Its output matched replay.txt exactly, including 50,584 words, 189,646 continuations and 195,081 windows.

## Independent reconstruction

1. Two holes at distance two would either require three consecutive deletions or a retained gap of just one. Thus ordinary angular gaps are short or doubled. With k=h+l, one has H≥k+2h≥2k and oddness forces H>2k. Stride-one hole pairs are exactly the l paired blocks; stride-three hole pairs are precisely the e intervals with two survivors. Consequently the two counts are A−h and H−2k+e. Every retained site has a diameter mate; no absent center is used as an active mate. In 2171 the base 3−r₀ per window plus the d-diagonal and separately assigned singles is reduced by a full unit when the new charges fit 2−r₀. This removes the whole window excess without changing single-edge or two-edge components.

2. If M>L, the half-period count has h simultaneous jumps and no active M mark, so q≥i+1. A cut exists and a maximizing pair of the outer disk body consists of corners. Aligned pairs cannot reach M; the other two possibilities give W+r≥M or WD≥M, the latter essential for paired holes. At H=13 the WD test uses the decreasing ratio f_K(M/D)/M², with the lower bound at 1.89 exceeding one. At larger H the L bound suffices. In the selected-seam minimum branch the z reserve is at least A+i+1−q≥h+i+1>2i. The correct witness-radius bound is R₀=max(1,W), not W alone. For W≤1 use M>1.89. For W>1 the monotonicity of W/M and the M=D estimate give M/R₀>1.88. The normal spread, .84 cutoff and mixed projection arguments are strict; for the latter the maximum normal chord <1.37 gives half-angle <asin(.75), complementary to the outgoing bound acos(.75). Thus the entire boundary d=M−3m/4 is included in the minimum argument.

3. In the other M>L branch either the seam is absent or d>rD. For d>L the two slots fit and any tie requires private singles. If d=L, the inward-slot proof of 2171 uses only P₀X=P₀V=L to exclude a later passing position and noncentral endpoints. At G≤L an inward single is on the own-window side of the bisector or exactly at it. In an excess with both slots used, the Q-side single belongs to this window under the earlier-window convention, even at G=L. A two-single inner tie has no bisector and uses a separate U-side single. This does not spend a shared bisector again when it attains two slots. The index of the later pivot uniquely identifies the paying window.

For G>L the nonmate comparison is strictly between L and M throughout the central half away from a seam. Both slots then force a four-vertex component. I checked the polynomial at g=1−2.5t−2t² and the new c−g<1.56t margin, so Mε<.41t and |X+gV|<L still follow. For a selected J′, 2171 gives XJ′<JJ′=rD, and here the selected-seam branch has d=L>rD. Alternatively G>L and the new g lower bound force 2−M<2.56t and r−g>.46t. A selected seam in this remaining branch would imply 2−d<2.56t+.75·2.10t<4.32t<2−L, already impossible at d=L. All other V-positions, including the neighboring cut site N when VN=M, have UY,P₀Y≤L. The strict ray test at V from 2235 applies. One panel suffices per such component; the shared-jump rules are unchanged.

4. For M=L, the new exceptional step WD is between L and G: the upper bound follows from 2W<L, and subtraction gives 4t(1+c)(g+W)−(1−W)(1+3W)−2tW²>0. I checked the signs of (W+r)²−B², B²−R₂², R₂²−E² and T₀²−Z² by the identities in the text. For d<B the strict low-deficit alternative gives d>T₀>Z>J. There are no outer d-pairs, no single on either inward pivot arc (one side short forces a sub-L test at least B) and no double with that d-contact. This leaves at most the one allowed central tie. Equality in the deficit inequality instead uses 2081.

5. For d>B only the same-index mixed pair and paired exceptional pair can have endpoint distance ≥d. At a paired block T,T+1 the endpoint at T+1 is a single of support T+2. Its continuation reaches T+3 on the same support circle, even when T+4 is a hole and T+3 is only a single, not a corner. The opposite continuation through T is supported by T−1 and ends at T−2. The two remaining far ends T−1,T+2 are retained too. The whole continued arc is short by the origin-radius W bound; no endpoint needs to be selected. Thus each actual target may be compared to the actual nearest selected wing point and the virtual far end, not to a possibly absent central site assumed present. A central selection collapses that side to one participant. Three ties require a genuine two-by-two array; four would violate the common-circle separation.

For B<d<G the reflection charge applies only to isolated blocks; 2(h−l)+3l suffices. For d≥G only open lobes of a paired block can contribute three ties, because W+r<G. Reflection in one hole line meets the opposite lobes' span on that axis only at the excluded aligned end. Hence at least one lobe single lacks an outer d-pair. The zero-tilt double outer test at d=G is counted separately: at least k supports border a long gap, since each of k long gaps gives two incidences and each support has at most two. These s₀ charges are disjoint. The final slacks are at least H−2h−l−e+1 and 2k−e+1−2l respectively, both positive.

6. At d=B each paired block supplies at most one Y. Isolated Y sites exclude their aligned doubles, so j≤H−2k+l. An open middle arc can have a B-contact with at most one Y, since its endpoints differ by two traversal steps and cannot both be holes. Richness therefore forces 2x−b≥H−e+2. Without E the aligned selected indices form an independent set and each two-retained gap charges a distinct uncovered edge or aligned single, giving the opposite bound 2x−b≤H−e. This proves a realized E witness, not just a virtual position.

For F in [E,B), the ideal intersection uses all original centers only as a radial comparison curve. A retained support at offset u<a remains the ideal nearest direction, and at u=a the tied nearest ideal supports give exactly radius r. Thus the actual aligned and middle points lie on that curve. In the increasing-radius intervals φ=(2j+1)a+u with 0≤u≤a, one has 2u≤φ. Differentiating the squared Y-distance gives sign from (ρ+W cos φ)ρ′/ρ−W sin φ. It is negative for u>0 by √(L²−sin²a)c>1, and strictly negative also on decreasing-radius open pieces. Continuity gives strict ordering through all endpoints. The backward semicircle is entirely below E, so one exceptional site sees at most two F-positions of both kinds combined, including F=R₂ or E. The residual H−k−y−i is at least 2k−l−h−e+1=k−e+1≥1. This gives the claimed strict conclusion in this case.

## Independent diagnostics
I generated unanchored masks by angular rather than traversal order and computed weighted independent-set optima: 85,310 masks, 148,850 paired blocks, 123,604 continuations terminating at a single, 222,520 middle supports, and 2,057 tight DP instances. The separate 55-decimal stress test included 1,968 M frames (1,476 with W<1), 41 threshold cases G=L by the inverse radius formula, 1,312 slot rows, and 16,609 ideal-curve samples. These numerical comparisons are supplementary, not used to justify strict inequalities.

```python
# Angular-order independent-set recursion, then transfer to traversal order.
def independent(n):
    if n<=0:yield 0;return
    for x in independent(n-1):yield x*2
    for x in independent(n-2):yield x*4+1
def opt(weight):
    def f(w):
        a=b=0
        for x in w:a,b=b,max(b,a+x)
        return b
    return max(f(weight[1:]),weight[0]+f(weight[2:-1]))
tot=pair=continued=middle=contact=tight=0
for H in range(13,24,2):
    delta=(H-1)//2
    for q in independent(H):
        if q&1 and q>>(H-1):continue
        T={j for j in range(H) if q>>((j*delta)%H)&1}
        A=set(range(H))-T
        R=lambda t,k:(t+k)%H
        pair_starts={z for z in T if R(z,1) in T}
        isolated=T-pair_starts-{R(z,1) for z in pair_starts}
        h=len(pair_starts)+len(isolated)
        if h<4:continue
        k=len(T);ell=len(pair_starts)
        assert H>2*k and k==h+ell
        tot+=1;pair+=ell
        support=lambda j:{R(j,1),R(j,-1)}&A
        w=[len(support(j)) for j in range(H)]
        e=sum(R(j,3) in T for j in T)
        assert sum(x==2 for x in w)==H-2*k and min(w)>=1
        best=opt(w)
        assert best<=H-e
        tight+=best==H-e
        for j in isolated:
            assert w[j]==2 and {R(j,k1) for k1 in (-2,-1,1,2)}<=A
        for j in pair_starts:
            for t,sign in ((j,1),(R(j,1),-1)):
                # Wing of Y_t supported by p sweeps through the paired
                # aligned t+sign and ends at the nonhole t+3*sign.
                p=R(t,2*sign);hit=R(t,sign);end=R(t,3*sign)
                assert support(hit)=={p} and p in support(end)
                assert end in A and R(t,-sign) in A
                assert hit in T
                if w[end]==1:continued+=1
        for p in A:
            if R(p,-2) in T and R(p,2) in T:
                middle+=1
                matches=len({R(p,1),R(p,-1)}&T)
                assert matches<=1
                contact+=matches
print("words, paired blocks, continued far-end singles, middles, possible exceptional contacts, tight DP:",tot,pair,continued,middle,contact,tight)
```

```python
import mpmath as m
m.mp.dps=55
pi=m.pi;cos=m.cos;sin=m.sin;sqrt=m.sqrt
u=lambda x:m.exp(m.j*x)
tol=m.mpf('1e-38')
fr=sl=gl=seam=ideal=dr=0
for H in [*range(13,86,2),101,203,1001,10001]:
    a=pi/H;c=cos(a);K=cos(2*a);t=1-c
    D=2*cos(a/2);L=2*cos(3*a/2)
    R=lambda M,v:sqrt(M*M-sin(v)**2)-cos(v)
    wd=(K/D+sqrt((K/D)**2+1-D**-2))/(1-D**-2)
    star=1+R(L,2*a);hi=sqrt((D*D+L*L)/2)
    assert L<wd<star<hi<D
    P=u(2*a);Q=1;U=-u(a);V=-u(-a)
    for left,right in ((wd,star),(star,hi),(hi,D)):
        for j in range(16):
            M=left+(right-left)*j/16
            g=M-1;r=R(M,a);W=R(M,2*a);G=abs(P+g)
            assert W*D>=M-tol and M>m.mpf('1.89')
            assert M/max(1,W)>m.mpf('1.88')
            if W<1:dr+=1
            fr+=1
            if M>=hi:continue
            eps=m.asin(sin(a)+(G*G-L*L)/(4*M*sin(a)))-a
            X=Q-M*u(-eps)
            assert abs(abs(X-P)-L)<tol
            assert eps<a/2
            if abs(M-star)<tol:
                assert abs(eps)<tol;gl+=1
            elif M<star:assert eps<0
            else:
                assert 0<eps and M*eps<m.mpf('.41')*t
                assert abs(X+g*V)<L
                assert L<M-m.mpf('.75')*(1-r)
            if L>M-m.mpf('.75')*(1-r):
                assert r*D<L;seam+=1
            sl+=1
    # Form the ideal disk intersection using direct nearest-center
    # projections. Test strict order across all included cusp values.
    r=R(L,a);W=R(L,2*a);E=r*D
    last=None
    for j in range(0,min(H*4,4096)+1):
        phi=pi*j/(2*min(H*4,4096))
        if H<250:
            # All original centers; no local angular formula assumed.
            b=max(-cos(phi-2*k*a) for k in range(H))
        else:
            z=m.nint((phi+pi)/(2*a))
            b=-cos(phi-2*z*a)
        rho=sqrt(L*L+b*b-1)-b
        val=abs(W+rho*u(phi))
        if last is not None:assert val<last
        last=val;ideal+=1
    assert last<E
print("M frames / W<1 / slots / exact G=L frames / seam-compatible L / ideal samples:",fr,dr,sl,gl,seam,ideal)
```

