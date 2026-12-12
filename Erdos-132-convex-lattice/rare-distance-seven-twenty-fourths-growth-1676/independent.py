"""Independent rational geometry stress test, not a proof of asymptotic estimates."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Assertions required")


def add(a,b):
    return a[0]+b[0],a[1]+b[1]


def sub(a,b):
    return a[0]-b[0],a[1]-b[1]


def mult(a,b):
    return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]


def sq(a):
    return a[0]*a[0]+a[1]*a[1]


def inverse(a):
    return F(a[0],sq(a)),F(-a[1],sq(a))


def unit(i):
    return F(1-i*i,1+i*i),F(2*i,1+i*i)


def level(a):
    assert a>0
    return 2**(a.bit_length()-1)


# Inverse frame v_i(w)=p_i+beta_i*w. Five different fiber sizes at w=1.
V=[(0,0),(20,0),(0,23),(27,31),(100,7)]
ns=[19,10,5,4,2]
p=[]
beta=[]
for v,count in zip(V,ns):
    for j in range(count):
        beta.append(unit(j))
        p.append(sub(v,beta[-1]))
r=len(p)
owners=range(r)
assert r==len(set(p))==40
assert all(sq(b)==1 for b in beta)
probe=(3,4)
P=p+[probe]+V[:2]+[add(V[1],mult(inverse(b),probe)) for b in beta[:19]]
m=len(P)
assert m==len(set(P))==62
threshold=17
# P is covered by the five unit circles and one radius-five circle plus
# the probe and two centers, so another circle has at most 15 sites. Rich
# circles are the first unit circle and the radius-five circle at V[1].
assert 2*6+3 < threshold and threshold**2>=4*m
assert [sum(sq(sub(x,v))==1 for x in P) for v in V]==ns
exception={V[0]:set(P[:19]),V[1]:set(P[-19:])}
assert {x for x in P if sq(sub(x,V[1]))==25}==exception[V[1]]
assert sum(map(len,exception.values()))<=2*m


def frame(i,x):
    return mult(inverse(beta[i]),sub(x,p[i]))


def pre(i,w):
    return add(p[i],mult(beta[i],w))


# Classify each nontranslation pair once, then recompute all fibers at its center.
center={}
for i,j in product(owners,repeat=2):
    if beta[i]!=beta[j]:
        center[i,j]=mult(sub(p[j],p[i]),inverse(sub(beta[i],beta[j])))
C={}
index={}
trim=[set() for _ in owners]
large_count=0
for w in set(center.values()):
    fibers=defaultdict(set)
    for i in owners:
        fibers[pre(i,w)].add(i)
    C[w]=list(fibers.values())
    for group in C[w]:
        for i in group:
            index[w,i]=group
            for j in group-{i}:
                assert center[i,j]==w
        if len(group)**2>4*r:
            large_count+=len(group)
            for i in group:
                trim[i].update(exception.get(pre(i,w),()))
assert 0<large_count<=2*r
special=(1,0)
assert sorted(map(len,C[special]))==sorted(ns)
D=[{frame(i,x) for x in P if x not in trim[i]} for i in owners]
assert all(len(D[i])==43 for i in range(19))
assert all(len(D[i])==62 for i in range(19,40))
assert all(pre(i,frame(i,x))==x for x in P for i in owners)
U=set.union(*D)
dist={sq(sub(x,y)) for x,y in product(P,repeat=2)}
pairs=Counter((x,y) for S in D for x,y in product(S,repeat=2))
assert all(sq(sub(x,y)) in dist for x,y in pairs)
energy=sum(c*c for c in pairs.values())
assert sum(pairs.values())**2<=energy*len(pairs)
over=[[len(D[i]&D[k]) for i in owners] for k in owners]
assert sum(c*c for row in over for c in row)==energy
print("frames/centers/large-memberships/union/co-occurring-pairs/second-moment:",
      r,len(C),large_count,len(U),len(pairs),energy)

# All dyadic layers of the same overlap matrix, no reselection of D.
# Include one extra all-neighbor graph to stress mixed class sizes even
# when its edges land in different overlap or degree layers.
layers=[]
for s in sorted({level(v) for row in over for v in row if v}):
    Ns=[{i for i in owners if s<=row[i]<2*s} for row in over]
    for d in sorted({level(len(T)) for T in Ns if T}):
        layers.append((s,d,{k:T for k,T in enumerate(Ns) if d<=len(T)<2*d}))
assert sum(over[k][i]**2 for s,d,G in layers for k in G for i in G[k])==energy
layers.append((0,r,{k:set(owners) for k in owners}))
cases=Counter()
total_cycles=mixed=0
for s,d,G in layers:
    b=len(G)
    records=0
    for k,N in G.items():
        for z in P:
            src={i for i in N if frame(i,z) in D[i] and frame(i,z) in D[k]}
            records+=len(src)**2
            for i,j in product(src,repeat=2):
                if (i,j) not in center:
                    cases['translation']+=1
                    continue
                w=center[i,j]
                vi=pre(i,w)
                vk=pre(k,w)
                y=pre(k,frame(i,z))
                x=pre(k,frame(j,z))
                assert x in P and y in P
                A=mult(inverse(beta[i]),beta[j])
                assert y==add(vk,mult(A,sub(x,vk)))
                big_i=len(index[w,i])**2>4*r
                big_k=len(index[w,k])**2>4*r
                if big_i and y in exception.get(vk,set()):
                    assert not big_k
                    cases['rich-large']+=1
                elif big_i:
                    cases['plain-large']+=1
                elif big_k:
                    cases['column-large']+=1
                else:
                    cases['small']+=1
    assert records*m>=b*d*d*s*s
    # Enumerate row pairs by their unique inverse-frame intersection,
    # then independently enumerate ordered pairs of columns first.
    forward=Counter()
    backward=Counter()
    for (i,j),w in center.items():
        u=len(index[w,i])
        if u*u>4*r:
            continue
        cols={k for k in G if i in G[k] and j in G[k] and len(index[w,k])**2<=4*r}
        for k in cols:
            v=len(index[w,k])
            if v>=2:
                forward[level(u),level(v)]+=len(cols&index[w,k])-1
    for k,l in product(G,repeat=2):
        if (k,l) not in center:
            continue
        w=center[k,l]
        v=len(index[w,k])
        if v*v>4*r:
            continue
        rows=G[k]&G[l]
        for T in C[w]:
            if 2<=len(T) and len(T)**2<=4*r:
                h=len(rows&T)
                backward[level(len(T)),level(v)]+=h*(h-1)
    assert forward==backward
    for (u,v),count in forward.items():
        pair_count=sum(v<=len(index[w,k])<2*v and len(index[w,k])**2<=4*r
                       for (k,l),w in center.items())
        assert count<=8*v*b*d*d and count<=4*d*u*pair_count
        total_cycles+=count
        mixed+=count*(u!=v)
assert mixed and cases['rich-large'] and cases['small'] and cases['column-large']
print("dyadic layers (plus one stress graph)/ordered cycles/mixed:",len(layers)-1,total_cycles,mixed)
print("ordered contributions including stress graph:",sorted(cases.items()))

# Independently maximize the log_n exponents of each of the five terms
# after the W7/W8 normalization. At X=n^alpha the remaining rectangular
# parameter region is enlarged to the corners q in [1,X^.2],
# eta in [1,X^.5]. Each monomial's maximum occurs at a corner.
a=F(7,24)
t=F(29,48)
rows=[]
for q,u in product((F(0),a/5),(F(0),a/2)):
    B=a-4*q
    A=F(3,2)*u+q/2
    R=1+u-a
    rows.append((B+2*A-R,t+A-R,F(2,3)+2*A-3*R/2,A-R/2,(B-R)/2+5*A/4))
net=[max(v) for v in zip(*rows)]
assert net==[-F(1,8),-F(1,480),-F(19,160),-F(43,240),-F(1,128)]
assert a-F(1,3)==-F(1,24) and 1-2*t+a/5+a/2==-F(1,240)
assert 1-a/4==F(89,96) and (a/5)*F(5,4)==a/4
assert a+F(1,24)==F(1,3) and a/4<F(1,12)
print("corner maxima:",*(str(x) for x in net))
