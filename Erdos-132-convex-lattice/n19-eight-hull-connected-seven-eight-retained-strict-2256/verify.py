"""Strict connected octagon: seven or eight retained vertices.
Run python3 -IB verify.py. Masks are necessary tests, not placements.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
from math import isqrt

assert __debug__

V = tuple(range(8))
E = tuple(combinations(V,2))


def pair(x,y):
    return (x,y) if x<y else (y,x)

def meet(e,f):
    x,y = e
    u,v = f
    return x in f or y in f or x<u<y<v or u<x<v<y

def diagonals(e,f):
    x,y,u,v = sorted(e+f)
    return (x,u),(y,v)

def canonical(edges):
    return min(tuple(sorted(pair((k+r*x)%8,(k+r*y)%8) for x,y in edges))
               for k in V for r in (1,-1))

def neighbors(edges):
    return [frozenset(v for v in V if v!=u and pair(v,u) in edges)
            for u in V]

def trees(D=(),remaining=E):
    if len(D)==7:
        if len(set(sum(D,())))!=8 or canonical(D)!=D:
            return
        nb=neighbors(D)
        parts=0
        unseen=set(V)
        while unseen:
            front=[unseen.pop()]
            parts+=1
            while front:
                reach=unseen & nb[front.pop()]
                unseen.difference_update(reach)
                front.extend(reach)
        if parts==1:
            yield D
        return
    for k,e in enumerate(remaining):
        yield from trees(D+(e,),tuple(f for f in remaining[k+1:] if meet(e,f)))

def fan(u,S):
    return sorted(S,key=lambda v:(v-u)%8)

def marks(D):
    pool=[e for e in E if e not in D and all(
        meet(e,d) or all(f in D for f in diagonals(e,d)) for d in D)]
    for k in range(4,len(pool)+1):
        for M in combinations(pool,k):
            if all(meet(x,y) or any(f in D for f in diagonals(x,y))
                   for x,y in combinations(M,2)):
                yield M

def Ddata(D):
    nb=neighbors(D)
    hide=set();siblings=[]
    for u in V:
        z=fan(u,nb[u])
        hide.update(z[1:-1])
        siblings.extend(pair(x,y) for x,y in zip(z,z[1:]) if len(nb[x])==len(nb[y])==1)
    if not any(len(nb[x])>1 and len(nb[y])>1 for x,y in D):return
    W=[v for v in V if v not in hide]
    G=[pair(u,v) for u,v in zip(W,W[1:]+W[:1])]
    return nb,tuple(siblings),W,G
def enc(D):return ''.join(str(i)+str(j) for i,j in D)


@lru_cache(None)
def gap(edges):
    graph=set(edges)
    while True:
        n=len(graph)
        for i,j in E:
            if (i,j) in graph:continue
            covered=[v for v in range(8) if v not in (i,j) and pair(i,v) in graph and pair(j,v) in graph]
            if any(e in graph for e in combinations(covered,2)):graph.add((i,j))
        if len(graph)==n:break
    return 28-n


@lru_cache(None)
def trigger(D,M,s):
    nb=neighbors(D)
    for u,v in D:
        if len(nb[u])==len(nb[v])==2:
            p,=nb[u]-{v}
            q,=nb[v]-{u}
            if pair(p,q) in M and pair(p,v) in s and pair(q,u) in s:
                return True
    return False

Q=1<<36
def const(n):return n*Q,n*Q
ONE=const(1);TWO=const(2)
class Empty(Exception):pass
def cut(a,b):
    x=max(a[0],b[0]);y=min(a[1],b[1])
    if x>y:raise Empty
    return x,y
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def mul(a,b):
    if a[0]>=0 and b[0]>=0:return a[0]*b[0]//Q,-((-a[1]*b[1])//Q)
    c=a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]
    return min(c)//Q,-((-max(c))//Q)
def sc(a,k):return k*a[0],k*a[1]
def dv(a,k):return a[0]//k,-((-a[1])//k)
def div(a,b):
    assert b[0]>0
    return (a[0]*Q)//b[a[0]>=0],-((-a[1]*Q)//b[a[1]<0])
def sq(a):
    x,y=a
    return (0 if x<=0<=y else min(x*x,y*y)//Q),-(-max(x*x,y*y)//Q)
def rt(a):
    if a[1]<0:raise Empty
    return isqrt(max(0,a[0])*Q),1+isqrt(a[1]*Q)
def det(t,x,y):
    a,b=(x,y) if x[1]<y[1] else (y,x)
    return rt(sub(sc(mul(t,a),4),sq(add(t,sub(a,b)))))
def quad(t,x,y,u,v,cross):
    # opposite vertices i, j; supports at a,b of squared distance t
    n=sub(sub(x,y),sub(u,v))
    h=det(t,x,y);g=det(t,u,v)
    return div(add(sq(n),sq((add if cross else sub)(h,g))),sc(t,4))
def palette(vals):
    last=0; cnt=0
    for l,h in sorted(vals,key=lambda x:x[1]):
        if l<=last:continue
        if not last:
            last=h;cnt=1
        else:
            while last<l:
                last*=4;cnt+=1
                if cnt>7: raise Empty
            last=min(last,h)
    if (cnt>7 or last*4**(8-cnt)<Q):raise Empty

# Dynamically choose a fixed straight-line program for a chart.
# No predicted-cost threshold rejects a chart.
def prepare(D,M,s,u,h):
    seed={**{e:'D' for e in D},**{e:'1' for e in M},
          **{e:'m' for e in u},**{e:'z' for e in s}}
    if h:
        assert h not in seed
        seed[h]='seed'
    rules=[]
    for vertices in combinations(range(8),4):
        x,y,z,w=vertices
        for r in combinations(vertices,2):
            e=tuple(i for i in vertices if i not in r)
            i,j=e; a,b=r
            sides=(pair(i,a),pair(i,b),pair(j,a),pair(j,b))
            rules.append((e,(r,)+sides,r in ((x,z),(y,w))))
    cost={e:{'1':0,'D':6,'z':10,'m':7,'seed':30}[t] for e,t in seed.items()}
    def price(rule):
        e,inputs,cross=rule
        return 10+sum(cost[t] for t in inputs)*(1 if seed.get(inputs[0]) in ('D','1') else 4)
    program=[]
    used=set()
    while len(cost)<28:
        choices=[r for r in rules if r[0] not in cost and all(f in cost for f in r[1])]
        if not choices:break
        best=min(choices,key=price)
        program.append(best)
        cost[best[0]]=price(best)
        used.add(tuple(sorted(best[0]+best[1][0])))
    # Up to twelve additional consistency tests.
    quads={}
    for rule in rules:
        e,inputs,cross=rule
        sig=tuple(sorted(e+inputs[0]))
        if sig in used or e not in cost or not all(f in cost for f in inputs):continue
        priority=price(rule)+cost[e]
        if sig not in quads or priority<quads[sig][0]:quads[sig]=priority,rule
    extra=[r for c,r in sorted(quads.values())[:12]]
    return program,extra,len(cost)

def one_box(chart,program,extra,p,z):
    D0,M,s,u,h,free=chart
    D=add(ONE,p) # D in this routine is squared diameter
    aux=z
    calibrated=trigger(D0,M,s)
    if calibrated:
        z2=div(mul(p,rt(D)),add(ONE,rt(D)))
    else:z2=sq(z)
    # m below is the squared seam shift, not a minimum in free mode.
    m=sq(div(p,add(rt(sub(D,dv(z2,4))),rt(sub(ONE,dv(z2,4))))))
    low=(Q//16384 if free else max(m[0],Q//16384),Q)
    z2=cut(z2,low)
    m=cut(m,low)
    vals={**{e:D for e in D0},**{e:ONE for e in M},**{e:m for e in u}}
    for e in s:vals[e]=cut(vals.get(e,low),z2)
    if h:vals[h]=cut(sq(aux),low)
    for rules in (program,extra):
        for e,inputs,cross in rules:
            ans=quad(*(vals[f] for f in inputs),cross)
            vals[e]=cut(vals.get(e,low),ans)
        lows=[m]+([(Q//16384,sq(sub(rt(D),ONE))[1])] if free else [])+[vals[e] for e in E if e in vals and e not in D0 and e not in M]
        palette(lows)
    a=div(rt(m),rt(sub(D,dv(z2,4))))
    for U,V in s:
        P,=[v for v in range(8) if pair(U,v) in D0 and pair(V,v) in D0]
        extra_y={U:ONE,V:ONE,P:m}
        for W in range(8):
            if W in (U,V,P) or not all(pair(W,Y) in vals for Y in (P,U,V)):continue
            r=vals[pair(P,W)]
            mid=dv(add(vals[pair(U,W)],vals[pair(V,W)]),2)
            extra_y[W]=cut(low,add(add(r,m),mul(a,sub(mid,add(r,D)))))
            lows.append(extra_y[W])
        for J,K in s:
            if (J,K)<=(U,V):continue
            R,=[v for v in range(8) if pair(J,v) in D0 and pair(K,v) in D0]
            if all(Y in extra_y for Y in (J,K,R)):
                r=extra_y[R]
                mid=dv(add(extra_y[J],extra_y[K]),2)
                lows.append(cut(low,add(add(r,m),mul(a,sub(mid,add(r,D))))))
    palette(lows)

def certify(chart):
    D,M,s,u,h,free=chart
    assert s and not (set(D+M)&set(s+u))
    assert not free or (len(s)==1 and not u and not h)
    assert not h or (h not in D+M+s+u and trigger(D,M,s))
    program,extra,known=prepare(D,M,s,u,h)
    limit=441
    hist=Counter()
    def recurse(p,z,depth):
        hist[depth]+=1
        try:
            one_box(chart,program,extra,p,z)
        except Empty:
            return
        assert depth<19,('open box',chart,p,z)
        pm=(p[0]+p[1])//2;zm=(z[0]+z[1])//2
        for p1 in ((p[0],pm),(pm,p[1])):
            for z1 in (((z[0],zm),(zm,z[1])) if h or not trigger(D,M,s) else (z,)):
                recurse(p1,z1,depth+1)
    recurse((Q//75,Q*limit//1000),(Q//128,Q),0)
    return known,sum(hist.values()),max(hist)




def charts():
    for D in trees():
        info=Ddata(D)
        if not info: continue
        nb,sibs,W,G=info
        if len(W)<7:continue
        seams=tuple(e for e in G if nb[e[0]] & nb[e[1]])
        assert len(seams)==len(W)-2 and len(sibs)<=8-len(W)
        for M in marks(D):
            if len(M)>=7:
                assert enc(D)=='03041415252637' and enc(M)=='05131624273647'
                continue
            if len(M)==6:
                # all but at most one seam selected in the free case
                for e in seams[:len(W)-6]:
                    yield D,M,(e,),(),(),True
            for u in (((),sibs) if sibs else ((),)):
                if set(u)&set(M):continue
                for s in combinations(seams,8-len(M)-len(u)):
                    assert not (set(s)&set(u))
                    h=()
                    if trigger(D,M,s):
                        H=frozenset(D+M+s+u)
                        if gap(H):
                            n,h=min([(gap(H),())]+[(gap(H|{e}),e) for e in E if e not in H])
                    yield D,M,s,u,h,False

if __name__=='__main__':
    stats={};idx=0
    for chart in charts():
        D,M,s,u,h,free=chart
        known,calls,dep=certify(chart)
        idx+=1
        key=(enc(D),len(M),'free' if free else ('sibling' if u else 'base'))
        data=stats.setdefault(key,[0,0,0,0,0,28])
        data[0]+=1;data[1]+=trigger(D,M,s);data[2]+=bool(h)
        data[3]+=calls;data[4]=max(data[4],dep);data[5]=min(data[5],known)
    print("diameters marks mode charts cal extra boxes depth min_known")
    for key,data in sorted(stats.items()): print(*key,*data)
    print("total charts",idx,"cal",sum(d[1] for d in stats.values()),"extra",sum(d[2] for d in stats.values()))
    print("boxes",sum(d[3] for d in stats.values()),"depth",max(d[4] for d in stats.values()),"open",0)
