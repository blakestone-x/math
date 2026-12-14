"""Exact diagnostics only, not a substitute for the proof or its cited theorems."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product

assert __debug__, "run with assertions enabled"

def rates(eta, use_av):
    a = Q(11,12) - eta
    h = 3*a - 2
    u = Q(3,4) + eta/4
    s = a-h
    assert a > Q(8,9) and h == Q(3,4)-3*eta and h > 3*a/4
    assert s == Q(1,6)+2*eta and s < a/4 and 2*s < h
    assert 2*a+2*s < 2*a+h and 3*a/2 < 2*h
    j = 7*eta/2
    assert u-j == h-eta/4
    k = 72*eta
    assert k > 20*j and h-j-110*k > Q(3,4)-8000*eta
    assert a-u == Q(1,6)-5*eta/4
    low = 2*(a-u)+Q(3,4)-8000*eta
    assert low == Q(13,12)-(8000+Q(5,2))*eta and low > 1
    if use_av:
        over = 5*1024*80*k
        assert over == Q(294912,10**6)
    else:
        over = 24**12*80*k*2  # log 2 > 1/2
        assert over < Q(1,1000)
    assert 4*s+over < 1
    print("AV" if use_av else "ESS", "eta", eta, "list sum exponent >=", low,
          "pair sum exponent <=", 4*s+over)

rates(Q(1,10**8), True)
rates(Q(1,10**25), False)
assert 4*(Q(1,3)-Q(2,400)) > 1
assert Q(16,400) == Q(1,25)
assert 1-16*Q(1,64) == Q(3,4)
assert 4*64**2 == 2**14 and 2*(16+10) == 52

def dot(a,b): return sum(v*b.get(k,0) for k,v in a.items())
def diff(a,b,m=0):
    return Counter((i-j)%m if m else i-j for i in a for j in b)
def energy(a,b,m=0):
    d=diff(a,b,m)
    return dot(d,d)

# Modular versus lifted energy, including repeated angles across two shells.
sets = [tuple(i for i in range(8) if mask>>i&1) for mask in range(1,256)]
e = {x:energy(x,x,8) for x in sets}
for x in sets:
    assert e[x] <= 2*energy(x,x)
for x,y in product(sets,repeat=2):
    r=diff(x,y,8)
    assert dot(r,diff(y,x,8)) <= dot(r,r)
    assert dot(r,r)**2 <= e[x]*e[y]
    assert dot(r,r) == dot(diff(x,x,8),diff(y,y,8))
print("ordered modular shell pairs", len(sets)**2)

def bsg(A):
    n=len(A)
    d=diff(A,A)
    delta=Q(dot(d,d),2*n**3)
    V={a for a,c in d.items() if c>=delta*n}
    nb={x:{y for y in A if x-y in V} for x in A}
    assert sum(map(len,nb.values())) >= delta*n*n
    bad={x:{y for y in A if len(nb[x]&nb[y]) < delta**2*n/64} for x in A}
    def score(F):
        return len(F)**2-16*sum(len(bad[x]&F) for x in F)
    F=max(({x for x in A if y in nb[x]} for y in A), key=score)
    assert score(F)>=3*delta**2*n*n/4
    W={x for x in F if 4*len(bad[x]&F)<=len(F)}
    assert len(W)>=delta*n/4
    for x,y in product(W,repeat=2):
        z=F-bad[x]-bad[y]
        assert 2*len(z)>=len(F)
        assert sum(len(nb[x]&nb[t])*len(nb[y]&nb[t]) for t in z) >= delta**5*n**3/2**14
    assert len(diff(W,W)) <= 2**16*delta**(-10)*len(W)
    assert len({a+b for a,b in product(W,repeat=2)})*len(W) <= len(diff(W,W))**2

for A in sets: bsg(A)
print("BSG extractions",len(sets))

# Rational complex arithmetic, including both angular orientations.
def plus(z,w): return (z[0]+w[0],z[1]+w[1])
def conj(z): return (z[0],-z[1])
def mul(z,w): return (z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0])
def sc(a,z): return (a*z[0],a*z[1])
def norm(z): return z[0]**2+z[1]**2
def dsq(z,w): return norm(plus(z,sc(-1,w)))
def add(terms): return tuple(sum(T) for T in zip(*terms))
def cancels(terms):
    return any(add(I)==(0,0) for k in range(1,len(terms)) for I in combinations(terms,k))

unit={(-1,0)}
for i in range(-6,7):
    for j in range(1,7):
        unit.add((Q(j*j-i*i,j*j+i*i),Q(2*i*j,j*j+i*i)))
for a,b in [(39,52),(25,60)]:
    z=(Q(2*a*b,65**2),Q(a*a-b*b,65**2))
    unit.update([z,conj(z)])
assert all(norm(z)==1 for z in unit)
cnt=0
for q,z,w,rot in product([Q(1),Q(1,2),Q(3,2)],unit,unit,[(0,1),(Q(3,5),Q(4,5))]):
    # source pin radius 1, source anchor radius q; these swap on the target.
    c=(1,-2); cp=(3,4)
    x=plus(c,z); a=plus(c,sc(q,w))
    y=plus(cp,sc(q,mul(rot,z))); b=plus(cp,mul(rot,w))
    assert dsq(a,x)==dsq(b,y)
    assert mul(w,conj(z))==mul(mul(rot,w),conj(mul(rot,z)))
    for u in [(0,0),(2,-1)]:
        assert dsq(plus(c,u),a)-dsq(plus(cp,sc(q,mul(rot,u))),b)==(1-q*q)*(norm(u)-1)
    cnt+=1
print("swapped or preserved frame tests",cnt)

pairs=list(combinations(range(1,15),2))+[(39,52),(25,60)]
lists={}
for a,b in pairs:
    L=defaultdict(list)
    for z in unit: L[a*a+b*b-2*a*b*z[0]].append(z)
    assert all(1<=len(v)<=2 for v in L.values())
    lists[a,b]=L
checked=0
modes=Counter()
for (a,b),(c,d) in combinations(pairs,2):
    lam=Q(c*d,a*b)
    beta=Q(a*a+b*b-c*c-d*d,a*b)
    assert lam!=1 or beta
    deg=set()
    lifts=defaultdict(set)
    for v in lists[a,b].keys() & lists[c,d].keys():
        for z,w in product(lists[a,b][v],lists[c,d][v]):
            orig=[z,conj(z),sc(-lam,w),sc(-lam,conj(w))]
            assert add(orig)==(beta,0)
            if beta:
                terms=[sc(1/beta,T) for T in orig]
                lifts[z,conj(z),w,conj(w)].add((z,w))
            else:
                key=(mul(z,z),mul(z,w),mul(z,conj(w)))
                terms=[sc(-1,key[0]),sc(lam,key[1]),sc(lam,key[2])]
                lifts[key].add((z,w))
            assert add(terms)==(1,0)
            bad=cancels(terms)
            modes[bool(beta),bad]+=1
            if bad: deg.add(v)
            checked+=1
    assert len(deg)<=(6 if beta else 1)
    assert all(len(X)<=(1 if beta else 2) for X in lifts.values())
assert len(modes)==4
print("signed unit-equation witnesses",checked,"(nonzero beta,degenerate)",sorted(modes.items()))
