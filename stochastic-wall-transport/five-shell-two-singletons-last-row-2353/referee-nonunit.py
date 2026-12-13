"""Independent batch-2353 nonunit incidence check; Python 3.9+, assertions on.

Use difference-of-squares tables to generate signed shells and form full
convolution lists. Test all 48 signed (p,h) instances, not only a normalized one.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product, permutations, combinations, combinations_with_replacement
from math import isqrt

def sq(p):
    return sum(x*x for x in p)

def dot(p,q):
    return sum(x*y for x,y in zip(p,q))

def add(p,q):
    return tuple(x+y for x,y in zip(p,q))

def neg(p):
    return tuple(-x for x in p)

def sub(p,q):
    return add(p,neg(q))

def twice(p):
    return add(p,p)

R=range(-50,51)
by_square=defaultdict(list)
for i,j in product(R,repeat=2):
    by_square[i*i+j*j].append((i,j))

@lru_cache(None)
def L(t):
    assert 0<t<51*51
    return frozenset((i,j,k) for k in R for i,j in by_square[t-k*k])

P,D,A,Q=[L(n) for n in (32,33,441,2466)]
assert tuple(map(len,(P,D,A,Q)))==(12,48,270,720)

def trans(m,p):
    return {q for q in L(m) if dot(q,p)==0}

coords=list(product(permutations(range(3)),product((-1,1),repeat=3)))
def act(T,z):
    pi,s=T
    return tuple(s[i]*z[pi[i]] for i in range(3))

def locate(p,h):
    return {T for T in coords if act(T,(0,4,4))==p and act(T,(16,33,-33))==h}

decs=defaultdict(set)
for u,v in product(D,Q):
    decs[add(u,v)].add((u,v))

self_d=defaultdict(list)
self_q=defaultdict(list)
for words,store in [(D,self_d),(Q,self_q)]:
    for u,v in combinations_with_replacement(sorted(words),2):
        store[add(u,v)].append((u,v))

signed={(p,h) for p in P for h in trans(2434,p)}
assert len(signed)==48
stats=Counter()
layouts=[Counter(),Counter()]
for p,h in sorted(signed):
    Ts=locate(p,h)
    assert len(Ts)==1
    T=Ts.pop()
    image=lambda S:{act(T,z) for z in S}
    e=act(T,(1,0,0)); r=act(T,(0,4,-4))
    x=add(h,p); y=sub(h,p)
    HH=trans(2434,p)
    LL=trans(409,p)
    EE={e,neg(e)}
    assert HH==image({(a,b,-b) for a in [16,-16] for b in [33,-33]})
    assert LL==image({(a,b,-b) for a in [11,-11] for b in [12,-12]})
    assert EE==trans(1,p)
    assert self_q[twice(h)]==[tuple(sorted([x,y]))]
    assert trans(32,h)=={p,neg(p)}
    assert not (Q & {add(h,r),sub(h,r)})
    l={add(p,z) for z in EE}
    assert self_d[twice(p)]==[tuple(sorted(l))]
    scal=defaultdict(set)
    for b,c in product(EE,HH):
        scal[add(b,c)].add((b,c))
    for eps in EE:
        assert decs[add(h,eps)]=={(sub(eps,p),x),(add(eps,p),y)}
        assert scal[add(h,eps)]=={(eps,h)}
    j=image({(-5,2,2),(-2,5,2)})
    k=image({(2,2,5),(5,2,2)})
    permit={(1,2):l,(1,):j,(2,):k}
    for key,points in list(permit.items()):
        permit[tuple(sorted(t^2 for t in key))]={neg(z) for z in points}
    M=defaultdict(set)
    for z in D:
        row=tuple(i for i,w in enumerate((x,y,neg(x),neg(y)))
                  if len(decs[add(z,w)])>1 or add(z,w) in scal)
        M[row].add(z)
        stats[row]+=1
    assert len(M.pop(()))==36 and M==permit
    assert len({sub(u,v) for u,v in permutations(l|j|k,2)})==30
    assert trans(32,e)=={p,neg(p),r,neg(r)}
    assert all(dot(z,e) not in (6,-6,14,-14,18,-18,38,-38) for z in Q|HH)
    assert not any(add(z,twice(e)) in grp for grp in (LL,HH) for z in grp)
    for w in LL:
        assert trans(32,w)=={p,neg(p)}
        assert not any(add(z,twice(w)) in HH for z in HH)
    for w in HH:
        axis=tuple(a*dot(w,e) for a in e)
        hor=sub(w,axis)
        assert {2466-sq(add(hor,t)) for t in (r,neg(r))}=={-272,784}
        assert abs(dot(w,e))==16 and 28+1!=16+1
    for code,s in enumerate((p,r)):
        shifts=(p,neg(p),s,neg(s))
        idx=LL|{sub(u,v) for u in A for v in shifts}
        assert not any(add(z,twice(e)) in idx for z in idx)
        for z in idx:
            mask=sum(1<<i for i,b in enumerate(shifts) if sq(add(z,b))==441)
            mask+=16*(z in LL)
            layouts[code][mask]+=1
            if code==0:
                assert (mask in (5,10) and z not in LL) or (mask==31 and z in LL)
            elif mask not in (1,2,4,8,5,9,6,10):
                assert (mask==19 and z in LL) or (mask==12 and z in trans(409,r))
                assert abs(dot(z,e))==11
        if code:
            assert trans(409,r)<=idx
            assert all(q in LL or q in trans(409,r) for q in idx
                       if sum(sq(add(q,b))==441 for b in shifts)>=2
                       and ((sq(add(q,p))==441 and sq(sub(q,p))==441)
                            or (sq(add(q,r))==441 and sq(sub(q,r))==441)))
print('signed (p,h); shell 33 + 2466 sums; shell 2466 self-sums',len(signed),len(decs),len(self_q))
print('allowed contacts over full orbit',sorted(stats.items()))
for name,hist in zip(['p,p','p,r'],layouts):
    print(name,'joint test masks over full orbit',sorted(hist.items()))
print('occupied chords, horizontal shifts, vertical exclusions and transverse tests passed')
