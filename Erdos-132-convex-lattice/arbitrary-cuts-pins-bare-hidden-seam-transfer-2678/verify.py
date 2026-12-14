#!/usr/bin/env python3
"""Exact finite diagnostics for the cut/bare/pin transfer. See theorem.md."""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random

Dcap = Q(231, 200)
assert Dcap**2 > Q(4, 3)
assert 2*(Dcap+1)/3 < 3-Dcap
assert (Dcap+1)*(1-2*Dcap/3) > Q(49, 100)
assert 35+10*Dcap-34*Dcap**2 > 0
assert 2*(Dcap-1) < (Dcap+1)/3
assert (5*Dcap-1)**2 < 27 and (Q(1)+Q(2, 9))**2 < 3
assert (Q(49, 125)+Q(2, 9)/Q(49, 125))/2 < Q(3, 5)
assert Q(1,4)/Q(7,9) < Q(3,5)**2
assert 4*Q(49, 125)*Q(4, 5)**2 > 1
assert Q(7,3)/(4*(1+Q(433,500))*(Q(433,500)+Q(18,25))) < Q(1,5)
assert Q(2,3) < Q(139,200) < Q(7,9)
assert Q(22,7)/42 < Q(3,40)
assert 3-Q(9,2)*Q(3,40)**2 > Q(29,10)
assert Q(29,10)**2 > 7

# A vacant state (j,activation,mask=-1), or an occupied state with its
# exact missing arm mask. Left group bits 0,1; right group bits 2,3.
states = tuple((j,a,-1) for j,a in product((0,1),(0,1))) + ((2,0,-1),) + \
         tuple((0,0,mask) for mask in range(16))
checked = tight = shared = wraps = weak_one = 0

def charge(bare, conf):
    global checked, tight, shared, wraps, weak_one
    k = len(bare)
    occ = [m != -1 for j, a, m in conf]
    js = [j for j, a, m in conf]
    active = [a for j, a, m in conf]
    wl = [(m & 3).bit_count() if m >= 0 else 2-j for j,a,m in conf]
    wr = [((m >> 2) & 3).bit_count() if m >= 0 else 2-j for j,a,m in conf]
    width = [wl[g]+wr[g] if occ[g] else 0 for g in range(k)]
    pooled = [(occ[g] and width[g] >= 2) or
              (not occ[g] and js[g] == 0 and active[g]) for g in range(k)]
    # Any occupied target needs missing own and opposite arms of its
    # terminal diameter. This cannot give a target at width zero/one.
    for g,(j,a,m) in enumerate(conf):
        if occ[g]:
            targets = sum(1 for b in range(4) if ((m >> b) & 1)
                          and ((m >> (b ^ 1)) & 1))
            assert targets <= width[g]
            assert not targets or pooled[g]
    beta = sum(bare)
    prev = [(i-1) % k for i in range(k)]
    nxt = [(i+1) % k for i in range(k)]
    touched = {i for i in range(k) if bare[i] and (pooled[prev[i]] or pooled[i])}
    purchases = [g for i in touched for g in (prev[i],i) if js[g]]
    bought = set(purchases)
    shared += len(purchases) > len(bought)
    wraps += 0 in touched
    gamma = sum(active)
    v = k-sum(occ)
    f = sum(2-js[g] for g in range(k) if not occ[g])
    C1 = sum(w == 1 for w in width)
    weak_one += C1
    subtotal = 0
    for g in range(k):
        types = bare[g]+bare[nxt[g]]
        j = js[g]
        if pooled[g]:
            subtotal += 4-2*types  # actual path-center allowance; L_g separate
        elif occ[g]:
            # Width zero/one: at most one candidate per failed path arm,
            # no intercomponent single pair and no pin insertion.
            subtotal += wl[g]*(1-bare[g])+wr[g]*(1-bare[nxt[g]])
        elif not types:
            subtotal += (3,2,0)[j]
        elif types == 1:
            subtotal += 2-j
        elif j == 0:
            subtotal += 1  # across components at an unpooled empty bare/bare jump
        subtotal += j if g in bought else max(j-1,0)
        if not occ[g] and j == 1 and active[g] and g not in bought:
            subtotal += 1
    for i in range(k):
        if not bare[i]:
            continue
        g, h = prev[i], i
        m = wr[g]+wl[h]
        if not touched.intersection({i}) and js[g] == js[h] == 0:
            subtotal += min(m,2)  # mate singles only
        else:
            subtotal += m
        subtotal += js[g] > 0 and js[h] > 0
    nominal = v+f+sum(min(2*g,4) for g in width)+beta+gamma-C1
    assert subtotal <= nominal
    tight += subtotal == nominal
    checked += 1

    # Final symbolic identity at varying independent table parameters.
    q = k-v
    i = (beta+gamma) % 4
    b = 2*gamma+beta % 3
    u = (f+beta)%4 if beta<k else 0
    a = (k-beta)//2
    z = u % 2
    hidden_charge = 3*u-z
    L, L_pool = 2,1
    c, ell = 2*q+q%3, q%2
    w = sum(width)
    t, e, seams = 3*k-beta+2, 5, 4
    Z = seams//2
    j = 2*v-f
    n = t+u+c+e+j+i+seams
    unit = (2*v+t-3*k+beta-b)+(c-q-ell)+(4*q-w)+e+2*j+2*seams
    r_ret = unit-n-seams
    assert r_ret == v+beta-f-b-u-i-w-ell
    total = (c-q+w)+(t+e+b-(2*k-a)-L+hidden_charge)
    total += nominal+L_pool+3*i+seams-Z
    diffs = sum(abs(width[g]-2) for g in range(k) if occ[g])
    assert total == n-2*r_ret-(k-a+b)+3*beta+gamma-(L-L_pool)-z-Z-2*ell-diffs-C1

# Full labels at k=3 (all 16 arm choices on every occupied jump).
for bare in product((0,1), repeat=3):
    for conf in product(states, repeat=3):
        charge(bare,conf)
# All three-jump local descriptions recur, with extra long cycles and
# heavily shared double purchases tested independently by fixed seed.
rng = Random(2678)
for k in range(4,11):
    for z in range(9000):
        bare = (1,)*k if z%5 == 0 else tuple(rng.randrange(2) for _ in range(k))
        conf = tuple(rng.choice(states) for _ in range(k))
        charge(bare,conf)
assert shared and wraps and weak_one
print("cut/vacant cyclic charges",checked,"ceiling ties",tight,
      "shared purchases",shared,"touched wrap",wraps,"one-missing slots",weak_one)

def pair(a,b):
    return tuple(sorted((a,b)))

def minor(a,n):
    return min(a%n,-a%n)

def control(lengths, occupied, insertion, selection, seam_count, hidden):
    k = len(lengths)
    gaps = [6 if x==occupied else 3 if x==insertion else 1 for x in range(k)]
    N = sum(lengths)+sum(gaps)
    assert N >= 21 and N%2
    m = (N-1)//2
    starts, mids, runs = [], [], []
    a = 0
    for n, g in zip(lengths,gaps):
        runs.append(list(range(a,a+n)))
        starts.append(a+n)
        mids.append(a+n+g//2)
        a += n+g
    active = set().union(*map(set,runs))
    so = starts[occupied]
    cut = {so+1,so+4}
    outer = active | cut
    assert len(outer)==sum(lengths)+2
    expD = {pair(a,b) for r in runs for a,b in zip(r,r[1:])}
    expUnit = {pair(a,b) for r in runs for a,b in zip(r,r[3:])}
    for g,q in enumerate(mids):
        if g not in (occupied,insertion):
            expUnit.add(pair((q-2)%N,(q+1)%N))
            expUnit.add(pair((q-1)%N,(q+2)%N))
    expUnit.update((pair(so+1,so+4),pair(so+1,so-2),pair(so+4,(so+7)%N)))
    actual = {m:set(),m-1:set()}
    for a,b in combinations(sorted(outer),2):
        d = minor(m*(a-b),N)
        if d in actual:
            actual[d].add((a,b))
    assert (actual[m],actual[m-1])==(expD,expUnit)
    lo,hi = sorted((m*x)%N for x in cut)
    assert all(((lo<(m*a)%N<hi) != (lo<(m*b)%N<hi)) for a,b in expD)
    q = mids[insertion]
    ray_pin = (2*m*q)%(2*N)
    rays = {ray_pin}
    def far(ray):
        D = {x:minor(2*m*x-ray,2*N) for x in outer}
        d = max(D.values())
        return d,{x for x,v in D.items() if d==v}
    def add(ray,d,o):
        ray %= 2*N
        assert ray not in rays
        rays.add(ray)
        assert far(ray)==(N-d,{(o-d)%N,(o+d)%N})
    assert far(ray_pin)==(N-3,{(q-3)%N,(q+3)%N})
    add(ray_pin+N,2,q)
    j = 1
    if selection:
        for g,v in enumerate(mids):
            if g not in (occupied,insertion):
                add(2*m*v,1,v)
                add(2*m*v+N,2,v)
                j+=2
    for p in runs[0][2:2+seam_count]:
        assert p<=lengths[0]-3
        add(2*m*p,1,p)
    if hidden:
        fork = runs[-1]
        assert len(fork)==3
        for leaf in (fork[0],fork[2]):
            assert len([p for p in expD if leaf in p])==1
        add(2*m*fork[1],1,fork[1])
    seams = seam_count+hidden
    assert len(rays)==1+j+seams
    n = len(outer)+j+1+seams+hidden
    unit = len(expUnit)+2*j+2*seams
    retained_surplus = unit-n-seams
    beta = lengths.count(2)
    a3 = lengths.count(3)
    # q=1,c=2,w=2,ell=0,b=2,i=1 and gamma=1.
    f = 2*(k-1)-j
    assert retained_surplus == k-1+beta-f-2-hidden-1-2
    assert unit-n>0
    bound = -2*retained_surplus-(k-a3+2)+3*beta+1-hidden-seam_count
    return n,retained_surplus,bound,len(rays)

mixed = all_bare = rays = 0
for beta in range(18):
    for extra in range(0,12,2):
        T = 2*beta+15+beta%2+extra
        n,r,b,s = control([T]+[2]*beta+[3,3],0,beta+1,False,2*beta+11,True)
        assert r==-7 and b==0
        mixed+=1
        rays+=s
for k in range(8,50,2):
    n,r,b,s = control([2]*k,0,k-1,True,0,False)
    assert n==4*k and r==2*k-7 and b==13-2*k<0
    all_bare+=1
    rays+=s
print("simultaneous cut/pin control incidence",mixed,"hidden mixed",
      all_bare,"all-bare",rays,"rays")
print("all diagnostics passed")
