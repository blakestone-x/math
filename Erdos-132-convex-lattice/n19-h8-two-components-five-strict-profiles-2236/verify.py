"""Two-component strict octagon, five profiles (2236). Run python3 -IB verify.py.
All counts are candidate decoration counts, not realizability claims.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
from math import isqrt

assert __debug__

V = tuple(range(8))
E = tuple(combinations(V,2))
stat = Counter()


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
    if len(D)==6:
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
        if parts==2:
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

@lru_cache(None)
def broken_paths(b,k):
    ans=[]
    for breaks in combinations(range(b),k):
        d=[[99]*b for _ in range(b)]
        for x in range(b):
            y=x
            while True:
                d[x][y]=d[y][x]=(y-x)%b
                if y in breaks:
                    break
                y=(y+1)%b
        ans.append((breaks,d))
    return ans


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
def profile(D):
    nb=neighbors(D)
    unseen=set(V);ans=[]
    while unseen:
        todo=[unseen.pop()]
        cc=set()
        while todo:
            v=todo.pop()
            cc.add(v)
            todo.extend(unseen & nb[v])
            unseen.difference_update(nb[v])
        ans.append((len(cc), sum(len(nb[v])>1 for v in cc), ''.join(map(str,sorted((len(nb[v]) for v in cc),reverse=True)))))
    return tuple(sorted(ans,reverse=True))
def in_scope(D):
    a,b=profile(D)
    return a[1]>=3 or b[1]>=2
def compact(D,row):
    M,W,J,i,nb,sibs,L=row
    U=set(W)
    piv={e:next(iter(nb[e[0]] & nb[e[1]])) for e in J
         if nb[e[0]] & nb[e[1]]}
    assert len(piv)==len(set(piv.values()))
    target=9-2*i-(i==3)
    b=11-i
    occupied=set(piv.values())
    nonsib=any(e not in sibs for e in piv)
    earned=tuple(e for e in sibs if not nonsib or e not in piv)
    kmax=min(b,len(earned)+len(occupied)+b-len(J)-target,8+len(earned)-target)
    if kmax<1:return
    req_min=target+1-len(earned)-len(occupied)
    avail=set().union(*(nb[u] for u in U))-occupied
    if req_min>len(avail):return
    free=b-len(J)
    return sorted(U),J,piv,earned,target,b,kmax,free,nonsib


def countwords(data,nb):
    U,J,piv,earned,target,b,kmax,free,nonsib=data
    occupied=set(piv.values())
    M0=target+1-len(earned)-len(occupied)
    edge=[pair(u,v) for u,v in zip(U,U[1:]+U[:1])]
    avail={u:tuple(nb[u]-occupied) for u in U}
    def rec(k,n,word,hot,filled):
        if k==len(U):
            if n==0 and filled>=M0:yield word,hot
            return
        u=U[k]; e=edge[k]
        for x in ([n] if k==len(U)-1 else range(n+1)):
            nslot=x
            fill=filled+min(nslot,len(avail[u]))
            if fill+n-x<M0: continue
            a=word+[(u,)]*nslot
            h=hot+[(l,avail[u],False) for l in range(len(word),len(a)) if avail[u]]
            if e in J:
                if e in piv: h.append((len(a),(piv[e],),True))
                a.append(e)
            yield from rec(k+1,n-x,a,h,fill)
    yield from rec(0,free,[],[],0)

def solve(D,rows,data):
    M,W,J_,i,nb,sibs,L=rows[0]
    U,J,piv,earned,target,b,kmax,free,nonsib=data
    assert i<=3
    for word,hot in countwords(data,nb):
        stat['word']+=1
        hot.sort(key=lambda t:not t[2])
        far={p:[y for y,t in enumerate(word) if p in t] for p in U}
        opp=[(x,y) for u,v in D for x in far.get(u,()) for y in far.get(v,())]
        for k in range(1,kmax+1):
            wanted=target+k
            if len(hot)+len(earned)<wanted: break
            for breaks,d in broken_paths(b,k):
                stat['breaks']+=1
                if any(d[x][y]<=2 for x,y in opp):continue
                possible=[]
                truncate=False
                for h,opts,force in hot:
                    opts=[p for p in opts if all(d[h][y]+1>=L for y in far.get(p,()))]
                    if opts:possible.append((h,opts,force))
                    elif force:
                        truncate=True;break
                if truncate or len(possible)+len(earned)<wanted:continue
                chosen={}
                # chosen maps an active site to its matched B index.
                def assignments(j):
                    if len(chosen)+len(possible)-j+len(earned)<wanted:return
                    if j==len(possible):
                        yield chosen
                        return
                    h,opts,force=possible[j]
                    for p in opts:
                        if p in chosen or any(q in chosen and d[h][chosen[q]]+1<L for q in nb[p]):continue
                        chosen[p]=h
                        yield from assignments(j+1)
                        del chosen[p]
                    if not force:
                        yield from assignments(j+1)
                for H in assignments(0):
                    stat['assigned']+=1
                    for r in range(max(0,wanted-len(H)),len(earned)+1):
                        for earn in combinations(earned,r):
                            both=[e for e in earn if all(p in H for p in e)]
                            if len(set(sum(both,())))<2*len(both):continue
                            if nonsib and any(d[H[x]][H[y]]==1 for x,y in both): continue
                            for row in rows:
                                M=row[0]
                                if any(x in H and y in H and d[H[x]][H[y]]+2<L for x,y in M):continue
                                yield row,word,breaks,d,H,earn,piv,nonsib

E8=tuple(combinations(range(8),2))

@lru_cache(None)
def gap(edges):
    graph=set(edges)
    while True:
        n=len(graph)
        for i,j in E8:
            if (i,j) in graph:continue
            covered=[v for v in range(8) if v not in (i,j) and pair(i,v) in graph and pair(j,v) in graph]
            if any(e in graph for e in combinations(covered,2)):graph.add((i,j))
        if len(graph)==n:break
    return 28-n
@lru_cache(None)
def frame(D,M,s,u):
    V8=sorted(set(sum(D,())))
    activeM=tuple((i,j) for i,j in M if i in V8 and j in V8)
    variants=[]
    for r in (1,-1):
        for k in range(8):
            table={i:(r*j+k)%8 for j,i in enumerate(V8)}
            f=tuple(tuple(sorted(pair(table[a],table[b]) for a,b in E)) for E in (D,activeM,s,u))
            variants.append((f,tuple(sorted(table.items()))))
    return min(variants)
def land(D,row,w,breaks,d,H,earn,piv,nonsib):
    M,W,J,i,nb,sibs,L=row
    f,ft=frame(D,M,tuple(sorted(piv)),earn)
    F=dict(ft); sets=set(sum(f,()))
    if not gap(frozenset(sets)):return f+((),),0
    # One extra arc step suffices when available. gap is a priority only.
    choices=[]
    for k,s in enumerate(w):
        if len(s)!=2:continue
        for P,l in H.items():
            R=set(s)&set(w[l])
            if len(R)!=1:continue
            U,=R
            v,=set(s)-R
            if pair(v,P) not in M or pair(U,P) not in D:continue
            if d[k][l]!=1:continue
            leg=pair(F[U],F[v])
            if leg not in sets:
                choices.append((gap(frozenset(sets|{leg})),leg))
    left,leg=min(choices+[(gap(frozenset(sets)),())])
    return f+(leg,),left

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
def easy(D,row,w,breaks,d,H,earn,piv,nonsib):
    M,W,J,i,nb,sibs,L=row
    if trigger(D,M,tuple(piv)):
        if any(x in H and y in H and d[H[x]][H[y]]==1 and set(w[H[x]])&set(w[H[y]]) for x,y in piv):
            return False
    return True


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
def leg(p,m,z,plus):
    # m is the squared shift (also squared minimum in this call).
    # z is a linear span. d denotes the squared mixed distance.
    h=mul(z,rt(sub(ONE,dv(m,4))))
    t=add(TWO,dv(sub(p,m),2))
    d=mul(m,(add if plus else sub)(t,h))
    k=div(sq(p),sc(d,4))
    b=rt(sub(ONE,dv(d,4)))
    a=rt(add(sq(b),sub(dv(p,2),k)))
    return add(k,sq(div(sub(dv(p,2),k),add(a,b))))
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
        seed[h]='leg'
    rules=[]
    for vertices in combinations(range(8),4):
        x,y,z,w=vertices
        for r in combinations(vertices,2):
            e=tuple(i for i in vertices if i not in r)
            i,j=e; a,b=r
            sides=(pair(i,a),pair(i,b),pair(j,a),pair(j,b))
            rules.append((e,(r,)+sides,r in ((x,z),(y,w))))
    cost={e:{'1':0,'D':6,'z':10,'m':7,'leg':30}[t] for e,t in seed.items()}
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

def one_box(chart,program,extra,plus,p,z):
    D0,M,s,u,h,free=chart
    D=add(ONE,p) # D in this routine is squared diameter
    aux=z
    calibrated=h and trigger(D0,M,s)
    if calibrated:
        z2=div(mul(p,rt(D)),add(ONE,rt(D)))
        z=rt(z2)
    else:z2=sq(z)
    m=sq(div(p,add(rt(sub(D,dv(z2,4))),rt(sub(ONE,dv(z2,4))))))
    low=(Q//16384 if free else max(m[0],Q//16384),Q)
    z2=cut(z2,low)
    m=cut(m,low)
    vals={**{e:D for e in D0},**{e:ONE for e in M},**{e:m for e in u}}
    for e in s:vals[e]=cut(vals.get(e,low),z2)
    if h:vals[h]=cut(sq(aux) if calibrated else leg(p,m,z,plus),low)
    for rules in (program,extra):
        for e,inputs,cross in rules:
            ans=quad(*(vals[f] for f in inputs),cross)
            vals[e]=cut(vals.get(e,low),ans)
        lows=[m]+[vals[e] for e in E8 if e in vals and e not in D0 and e not in M]
        palette(lows)
    a=div(rt(m),rt(sub(D,dv(z2,4))))
    for U,V in s:
        P,=[v for v in range(8) if pair(U,v) in D0 and pair(V,v) in D0]
        for W in range(8):
            if W in (U,V,P) or not all(pair(W,Y) in vals for Y in (P,U,V)):continue
            r=vals[pair(P,W)]
            mid=dv(add(vals[pair(U,W)],vals[pair(V,W)]),2)
            lows.append(cut(low,add(add(r,m),mul(a,sub(mid,add(r,D))))))
    palette(lows)

def certify(chart):
    D,M,s,u,h,free=chart
    assert s and not (set(D+M)&set(s+u))
    assert not free or (len(s)==1 and not u and not h)
    program,extra,known=prepare(D,M,s,u,h)
    limit=255 if any(len(set(sum(t,())))==8 for t in combinations(D,4)) else (441 if free else 346)
    hist=Counter()
    def recurse(plus,p,z,depth):
        hist[depth]+=1
        try:
            one_box(chart,program,extra,plus,p,z)
        except Empty:
            return
        if depth>=19: raise AssertionError(('open box',chart,plus,p,z))
        pm=(p[0]+p[1])//2;zm=(z[0]+z[1])//2
        for p1 in ((p[0],pm),(pm,p[1])):
            for z1 in ((z[0],zm),(zm,z[1])):
                recurse(plus,p1,z1,depth+1)
    for plus in ((False,True) if h and not trigger(D,M,s) else (False,)):
        recurse(plus,(Q//75,Q*limit//1000),(Q//128,Q),0)
    return known,sum(hist.values()),max(hist)



def rows(D):
    nb,sibs,W,G=Ddata(D)
    assert len(W)>=7 and len(sibs)<=1
    for M in marks(D):
        e=len(M)
        stat['mark_lists']+=1
        assert e<=7
        for j in range(9-e,len(G)+1):
            for J in combinations(G,j):
                for i in range(min(e+j-9,11-j)+1):
                    stat['i'+str(i)]+=1
                    assert i<=4
                    yield M,tuple(W),J,i,nb,sibs,8 if any(len(set(sum(t,())))==8 for t in combinations(D,4)) else 6

@lru_cache(None)
def reduce2(f):
    D,M,s,u=f
    assert s
    known=set(D+M+s+u)
    n=gap(frozenset(known))
    h=()
    if n and trigger(D,M,s):
        n,h=min([(n,())]+[(gap(frozenset(known|{e})),e) for e in E if e not in known])
    return f+(h,False)
def census():
    charts=Counter()
    for D in trees():
        if not in_scope(D):continue
        print('diameter',enc(D),profile(D))
        stat['diameters']+=1
        groups={}
        for row in rows(D):
            M,W,J,i,nb,sibs,L=row
            if i==4:
                occ=tuple(sorted(e for e in J if nb[e[0]]&nb[e[1]]))
                f,_=frame(D,M,occ,())
                n,h=min((gap(frozenset(D+M+(e,))),e) for e in occ)
                if sibs or len(J)<7:
                    stat["free_i4"]+=1
                    assert not n
                    g,_=frame(D,M,(h,),())
                    charts[g+((),True)]+=1
                else:
                    stat["coupled_i4"]+=1
                    assert L==8 and not sibs and len(J)==7
                    rr=[(e,f) for e in occ for f in J if nb[e[0]]&nb[e[1]]&set(f)]
                    assert any(len(set(ef+gh))==4 for ef,gh in combinations(rr,2))
                    charts[reduce2(f)]+=1
                continue
            data=compact(D,row)
            if data is not None:
                groups.setdefault((J,i),[data,[]])[1].append(row)
        for data,rr in groups.values():
            for args in solve(D,rr,data):
                row,w,breaks,d,H,earn,piv,nonsib=args
                stat['before_hinge']+=1
                if not easy(D,*args):continue
                stat["after_hinge"]+=1
                f,_=frame(D,row[0],tuple(sorted(piv)),earn)
                assert f[2]
                if trigger(*f[:3]):
                    charts[reduce2(f)]+=1
                else:
                    shape,_=land(D,*args)
                    charts[shape+(False,)]+=1
    return charts


def label(edges):return enc(edges) or '-'
if __name__=='__main__':
    charts=census()
    for key in sorted(stat):print(key,stat[key])
    print('D M S U extra mode records known boxes depth',flush=True)
    total=levels=0
    kinds=Counter()
    for chart,n in sorted(charts.items()):
        D,M,s,u,h,free=chart
        mode=('free' if free else 'base' if not h else 'cal' if trigger(D,M,s) else 'leg')
        assert not h or h not in D+M+s+u
        known,calls,depth=certify(chart)
        print(label(D),label(M),label(s),label(u),label((h,) if h else ()),
              mode,n,known,calls,depth,flush=True)
        total+=calls
        levels=max(levels,depth)
        kinds[mode]+=1
    print('chart types',sorted(kinds.items()))
    print('charts',len(charts),'boxes',total,'max_depth',levels,'open',0)
