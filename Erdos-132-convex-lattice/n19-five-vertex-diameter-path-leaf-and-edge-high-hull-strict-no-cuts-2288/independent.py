"""Independent audit 2288. No author imports; regenerated contact triples,
C path embeddings and signed completions in a greedy large-anchor order."""
from itertools import combinations, permutations, product
from collections import Counter
from math import isqrt
from fractions import Fraction

A='01234567'
def edge(*p): return ''.join(sorted(p))
def E(s): return set(s.split())
def ss(S):
    for k in range(len(S)+1):
        yield from map(set,combinations(sorted(S),k))
def crosses(a,b):
    # from a[0], exactly one b end is on open arc to a[1]
    return sum(0<(int(u)-int(a[0]))%8<(int(a[1])-int(a[0]))%8 for u in b)==1
pairs=set(map(''.join,combinations(A,2)))

def sieve(label):
    center=(label=='C')
    D=E('04 14 15 16 26 37' if center else '05 15 25 26 36 47')
    cnt=0
    for seq in permutations('1234567'):
        cyc='0'+''.join(seq)
        ok=True
        for xy,uv in combinations(sorted(D),2):
            if set(xy)&set(uv):continue
            if not crosses(''.join(str(cyc.index(x)) for x in xy),''.join(str(cyc.index(x)) for x in uv)):
                ok=False;break
        cnt+=ok
    assert cnt==(4 if center else 8)
    M=pairs-D
    for x,y in D:
        for uv in list(M):
            if not set(uv)&{x,y} and not crosses(uv,x+y):
                a,b,c,d=sorted(x+y+uv)
                if a+c not in D or b+d not in D:M.remove(uv)
    assert M==E('03 05 25 27 36 47' if center else '04 16 35 37 46 57')
    pivot='1' if center else '5'
    mates=sorted([xy.replace(pivot,'') for xy in D if pivot in xy])
    rem=A.replace(mates[1],'')
    gaps={edge(a,b) for a,b in zip(rem,rem[1:]+rem[:1])}
    assert not gaps&(D|M)
    seams={xy for xy in gaps if any(edge(xy[0],z) in D and edge(xy[1],z) in D for z in A)}
    assert len(seams)==3
    implications=set()
    for seq in combinations(A,6):
        for s in (seq,seq[::-1]):
            for k in range(6):
                U,P,K,F,Q,V=s[k:]+s[:k]
                if not {edge(U,F),edge(P,Q),edge(K,V)}<=D: continue
                J={edge(U,P),edge(F,Q),edge(P,K)}
                R={edge(U,Q),edge(P,F)}&M
                if J<=gaps and R: implications.add((tuple(sorted(J)),tuple(sorted(R))))
    res=Counter()
    for m in ss(M):
        for v in ss(gaps):
            if any(set(J)<=v and set(R)&m for J,R in implications):continue
            for i in range(1,12-len(v)):
                if len(m)+len(v)<9+i:continue
                if center:
                    assert i<=2
                    if i==2:
                        assert m==M and len(v-seams)==2 and seams<=v
                    res[i]+=1
                else:
                    assert i==1 and M-m in (set(),{'35'})
                    res[tuple(sorted(v&seams)),tuple(sorted(M-m))]+=1
    print(label,cnt,len(implications),sorted(res.items()))
    if center:
        cycles=[w for w in ('036140','037250','147261')]
        assert not set.intersection(*map(set,cycles))
        for w in cycles:
            assert len(set(w))==5 and w[0]==w[-1]
            print(w,''.join('D' if edge(a,b) in D else 'M' if edge(a,b) in M else '!' for a,b in zip(w,w[1:])))
            assert all(edge(a,b) in D|M for a,b in zip(w,w[1:]))
        # Directly search assignments of matched centers to paths of B,
        # applying only spacing or support incompatibility when needed.
        for bsz,k in ((10,1),(9,1),(9,2)):
            nodes=0
            for size in ([bsz] if k==1 else range(5,9)):
                path=[0]*size+[1]*(bsz-size)
                for num in range(8 if bsz==10 else 5+k,9):
                    if bsz==10 and num!=8: continue
                    if bsz==9 and num>7: continue
                    for used in combinations(A,num):
                        order=sorted(used,key=lambda x:-sum(x in e and set(e)<=set(used) for e in D))
                        place={}
                        def rec(t):
                            nonlocal nodes
                            nodes+=1
                            if t==num:
                                # If two ordinary double sites required, each must have slots
                                # with support distance at unit not contradicted.
                                if bsz==10:raise AssertionError('ten B')
                                possible=set()
                                for gap in gaps-seams:
                                    for j in range(bsz):
                                        if j in place.values(): continue
                                        if all(x not in place or path[place[x]]!=path[j] or abs(place[x]-j)>=7 for x in gap):
                                            possible.add(gap)
                                assert len(possible)<2
                                return
                            x=order[t]
                            for j in range(bsz):
                                if j in place.values():continue
                                ok=True
                                for y,h in place.items():
                                    if path[h]!=path[j]:continue
                                    if edge(x,y) in D and abs(j-h)<7:ok=False;break
                                    if bsz==9 and edge(x,y) in M and abs(h-j)<6:ok=False;break
                                if ok:
                                    place[x]=j; rec(t+1); del place[x]
                        rec(0)
            print('path slots',bsz,k,nodes)
    return D,M,res

# Outward, independent powers of 2. The discriminant is via
# 2(tx+ty+xy)-t^2-x^2-y^2. Choose available bases greedily
# preferring large known unit and diameter lengths.
H=1<<46
unit=(H,H)
def add(*v):return sum(x for x,y in v),sum(y for x,y in v)
def neg(a):return -a[1],-a[0]
def times(a,n): return n*a[0],n*a[1]
def prod(a,b):
    w=[x*y for x in a for y in b]
    return min(w)//H,-((-max(w))//H)
def square(a):
    low=0 if a[0]<=0<=a[1] else min(abs(x) for x in a)
    return low*low//H,-(-(max(abs(x) for x in a)**2)//H)
class Bad(Exception):pass
def meet(*args):
    a=max(t[0] for t in args);b=min(t[1] for t in args)
    if b<a:raise Bad
    return a,b
def root(a):
    if a[1]<0:raise Bad
    return isqrt(max(a[0],0)*H),isqrt(a[1]*H)+1
def ratio(a,b):
    assert b[0]>0
    return min(H*x//y for x in a for y in b),-min(-H*x//y for x in a for y in b)
def disc(t,x,y):
    return root(add(times(add(prod(t,x),prod(t,y),prod(x,y)),2),neg(square(t)),neg(square(x)),neg(square(y))))
def make_plan(D,M,sel):
    known=D|M|sel
    plan=[]
    while known!=pairs:
        choices=[]
        for p in pairs-known:
            i,j=p
            bs=[]
            for a,b in known:
                if {i,j}&{a,b}:continue
                rule=(a+b,edge(i,a),edge(i,b),edge(j,a),edge(j,b))
                if set(rule)<=known:bs.append((2*((a+b) in D)+((a+b) in M),sum(e in D|M for e in rule),rule))
            if bs:choices.append((max(bs)[:2],len(bs),p,sorted(bs,reverse=True)))
        _,_,p,bs=max(choices)
        plan.append((p,[(r,crosses(p,r[0])) for _,_,r in bs[:1]]))
        known.add(p)
    assert len(known)==28
    return plan

def pal(intervals):
    # decreasing lower endpoints, i.e. opposite greedy orientation
    lim=2*H
    count=0
    for a,b in sorted(intervals,reverse=True):
        if b<lim:
            count+=1; lim=a
            if count>=8: raise Bad
def run(D,M,sel):
    plan=make_plan(D,M,sel)
    lo=H//16384
    def check(p,z):
        z2=square(z)
        t=add(unit,p)
        y=times(t,4)
        h2=root(add(y,neg(z2)))
        m=ratio(times(p,2),add(h2,root(add(times(unit,4),neg(z2)))))
        m2=meet(square(m),(lo,H))
        small=(m2[0],H)
        d=dict.fromkeys(D,t);d.update(dict.fromkeys(M,unit));d.update(dict.fromkeys(sel,meet(z2,small)))
        for pair,choices in plan:
            for rule,cross in choices:
                a,x,y,u,v=(d[z] for z in rule)
                k=add(x,neg(y),neg(u),v)
                g=disc(a,x,y); h=disc(a,u,v)
                d[pair]=meet(d.get(pair,small),ratio(add(square(k),square(add(g,h if cross else neg(h)))),times(a,4)))
        values=[d[k] for k in pairs-D-M]+[m2]
        pal(values)
        for xy in sel:
            P,=[p for p in A if all(edge(p,a) in D for a in xy)]
            for v in A:
                if v==P or v in xy:continue
                w=d[edge(P,v)]
                diff=add(d[edge(xy[0],v)],d[edge(xy[1],v)],neg(times(add(w,t),2)))
                values.append(meet(small,add(w,m2,prod(ratio(m,h2),diff))))
        pal(values)
    def rec(a,b,c,d,k=0):
        try:check((a,b),(c,d))
        except Bad:return 1,k
        assert k<42
        if k%2==0:
            e=(c+d)//2
            x,h=rec(a,b,c,e,k+1);y,g=rec(a,b,e,d,k+1)
        else:
            e=(a+b)//2
            x,h=rec(a,e,c,d,k+1);y,g=rec(e,b,c,d,k+1)
        return x+y+1,max(g,h)
    print(sorted(sel), '35' in M, ' '.join(p+bs[0][0][0] for p,bs in plan),rec(H//75,(H+2)//3,H//128,H))
sieve('C')
D,M,charts=sieve('S')
for sel,missing in sorted(charts):run(D,M-set(missing),set(sel))
