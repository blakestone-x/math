from hashlib import sha256
from fractions import Fraction as Q
from math import factorial
from itertools import combinations, combinations_with_replacement
ORDER=[(0,3),(0,4),(0,5),(1,3),(1,4),(2,3)]
def reflect_mask(m,k):
    return sum(((m>>q)&1)<<(k-1-q) for q in range(k))
def exact_names(u,i):
    shapes=[]
    for omissions in combinations_with_replacement(range(7),u):
        shapes.append(tuple(1+omissions.count(j) for j in range(7)))
    masks=sorted((sum(1<<j for j in S), S)
                 for k in range(1,7) for S in combinations(range(7),k)
                 if all(not all(t in S for t in range(j,j+4)) for j in range(4)))
    out=[]
    for sz in sorted(shapes):
        bounds=[sum(sz[:j]) for j in range(8)]
        adj=[(bounds[j+1]-1,bounds[j+1]) for j in range(6)]
        for o in range(4):
            ro=(o>>1)|((o&1)<<1)
            for _, S in masks:
                if sz[2]>1 and len([k for k in S if k>2])>1: continue
                if sz[4]>1 and len([k for k in S if k<4])>1: continue
                J=len(S)+o.bit_count()
                if 13-u-i<J: continue
                for e in range(256):
                    if e.bit_count()+J<10+u+i: continue
                    name=f"{''.join(map(str,sz))}:{''.join(str(q+1) for q in S)}:{o}:{e}:"
                    re=(e&192)|reflect_mask(e&63,6)
                    refl=f"{''.join(map(str,sz[::-1]))}:{''.join(str(7-q) for q in S[::-1])}:{ro}:{re}:"
                    if name>refl: continue
                    parents=[[(n,0)] for n in range(8+u)]
                    root=7+u
                    def connect(x,y,t):
                        parents[x].append((y,t));parents[y].append((x,t))
                    for j,(a,b) in enumerate(adj):
                        if e>>j&1: connect(a,b,1)
                    for j in S:
                        if sz[j]==1:connect(bounds[j],root,0)
                    components={}
                    signs={}
                    fixed=set()
                    for x in range(8+u):
                        if x in components:continue
                        components[x]=x;signs[x]=0;todo=[x]
                        for y in todo:
                            for z,t in parents[y]:
                                v=signs[y]^t
                                if z in components:
                                    if signs[z]!=v:fixed.add(x)
                                else:
                                    components[z]=x;signs[z]=v;todo.append(z)
                    def implied(a,b):
                        return (components[a]==components[b] and signs[a]!=signs[b] or
                                components[a] in fixed and components[b] in fixed)
                    if any(not(e>>j&1) and implied(a,b) for j,(a,b) in enumerate(adj)):
                        continue
                    out.append(name)
    assert len(out)==len(set(out))
    return out
L,H=Q("1.0673"),Q("1.115")
C=Q("1.732")
assert C*C<3
assert L*L-1 < Q(1,13)**2+C/13
assert H*H-1 < Q(".131")**2+C*Q(".131")
def series(t, parity):
    return sum((-1)**j*t**(2*j+parity)/factorial(2*j+parity) for j in range(4))
assert series(Q(".322"),0)>(H+1)/(2*H)
assert series(Q(".458"),0)>1/H
assert 4*C*Q(".322")+2*Q(".458")>Q(22,7)
assert H+3*Q(".131")<C
assert 1/(26*H)>Q(".032") and series(Q(".49"),1)>1/(2*L)
print("3040: exact original P9 radial, angular and normal-cell guards")
for u,i in ORDER:
    names=exact_names(u,i)
    print(f"{u}:{i}",len(names),sha256(('\n'.join(names)+'\n').encode()).hexdigest())
