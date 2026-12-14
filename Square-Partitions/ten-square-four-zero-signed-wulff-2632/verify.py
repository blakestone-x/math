"""Integer-only verifier for the 2632 four-zero Cox packet."""
from collections import defaultdict, Counter
from itertools import combinations, product
from math import comb

def reflect(v,s,t):
    kind,x,y=v
    return kind,x*s,y*t

def nodes(symbol):
    sign={'-':-1,'+':1,'0':0}
    return tuple((z[0],sign[z[1]],sign[z[2]])for z in symbol.split())

I=nodes('A-0 A+0 B++ D++ D-+ B-+')
J=nodes('A+0 B+- S+- S++ B++')
H=nodes('D++ T++ T-+ D-+')
K=nodes('B++ S++ W++ T++ D++')
rows={}
def polygon(label,base,s,t):
    L=base if s*t>0 else base[::-1]
    rows[label]=tuple(reflect(v,s,t)for v in L)
for t in (1,-1):
    polygon(('I',0,t),I,1,t)
    polygon(('H',0,t),H,1,t)
for s in (1,-1):
    polygon(('J',s,0),J,s,1)
for s,t in product((1,-1),repeat=2):
    polygon(('K',s,t),K,s,t)
assert len(rows)==10

def four_board():
    edges=[(('A',-1,0),('A',1,0))]
    for s,t in product((1,-1),repeat=2):
        aa,bb,dd,ss,tt=('A',s,0),('B',s,t),('D',s,t),('S',s,t),('T',s,t)
        edges += [(aa,bb),(bb,dd),(bb,ss),(dd,tt)]
    edges += [(('D',1,t),('D',-1,t))for t in (1,-1)]
    labels=list(rows)
    W=list(dict.fromkeys(u for e in edges for u in e))
    I0={v:i for i,v in enumerate(W)}
    IDX={frozenset(e):i for i,e in enumerate(edges)}
    V=[(I0[u],I0[v])for u,v in edges]
    dual=[[]for _ in edges]
    relations=[[]for _ in W]
    for j,(l,face)in enumerate(rows.items()):
        for i,v in enumerate(face):
            u,w=face[i-1],face[(i+1)%len(face)]
            if v[0]in'ABD':relations[I0[v]].append((IDX[frozenset((u,v))],IDX[frozenset((v,w))]))
            k=IDX.get(frozenset((v,w)))
            if k is not None:dual[k].append(j)
    assert all(len(B)==2 for B in dual)
    D=[(u,v)for u,v in dual]
    off=[]
    adjacency=[[]for _ in W]
    for j,(x,y)in enumerate(V):
        adjacency[x].append((j,y));adjacency[y].append((j,x))
    for x,rel in enumerate(relations):
        if not rel:
            assert len(adjacency[x])==1
            off.append({adjacency[x][0][0]:0});continue
        assert len(rel)==3
        o={rel[0][0]:0}
        for _ in range(3):
            for a,b in rel:
                if a in o:o[b]=(o[a]-4)%12
        assert len(o)==3==len(set(o.values()))
        off.append(o)
    bridge=[(off[u][i]+6-off[v][i])%12 for i,(u,v)in enumerate(V)]
    def anchor(x):
        k,s,t=W[x]
        if k=='S':return (0,s),6 if s==1 else 0
        if k=='T':return (1,t),(-3*t)%12
        return None
    assert len(W) == 18
    wh={i:anchor(i) for i in range(len(W)) if anchor(i) is not None}
    uv=[(1,0),(1,1),(1,1),(0,1),(-1,1),(-1,1),(-1,0),(-1,-1),(-1,-1),(0,-1),(1,-1),(1,-1)]
    pcuts=[]
    for k in range(1,(1<<10)-1):
        if not k&1:continue
        a=sum(1<<e for e,(i,j) in enumerate(D)if ((k>>i)&1)!=((k>>j)&1))
        if a not in pcuts:pcuts.append(a)
    # Minimal-by-inclusion cuts suffice for exclusion.
    pcuts=sorted(pcuts,key=int.bit_count)
    mini=[]
    for a in pcuts:
        if not any(a&b==b for b in mini):mini.append(a)
    assert min(map(int.bit_count,mini))==3
    need=[3 if i[0]=='I' else 2 if i[0]in'JH'else 1 for i in labels]
    dg=[sum(1<<e for e,ij in enumerate(D)if i in ij)for i in range(10)]
    def flavor(m):
        if any((s & ~m).bit_count()<k for s,k in zip(dg,need)):return 'positive face-area arc floor',False
        lone=[]
        for l,L in rows.items():
            e=[IDX.get(frozenset((v,w)))for v,w in zip(L,L[1:]+L[:1])]
            if l[0]=='J':
                AB=[j for j in e if j is not None and {u[0]for u in edges[j]}==set('AB')]
                assert len(AB)==2
                if all(m>>j&1 for j in AB):return 'coincident same-wall arms of a side cell',False
            elif l[0]=='I':
                assert len(e)==6 and all(j is not None for j in e)
                if (m&sum(1<<j for j in e)).bit_count()==3 and any(
                    all(m>>e[(i+k)%6]&1 for k in range(3))for i in range(6)):
                    return 'I triangle with a four-corner merge',False
            elif l[0]=='K':
                P=[j for j in e if j is not None and not m>>j&1]
                if len(P)==1:
                    if {u[0]for u in edges[P[0]]}!=set('BD'):
                        return 'lone terminal arc at a corner',False
                    lone.append(l)
        if any(a[1]==b[1] or a[2]==b[2]for a,b in combinations(lone,2)):
            return 'adjacent lone-BD corners',False
        if any(m&b==b for b in mini):return 'disconnected pressure support',False
        comp=[-1]*18; angle=[0]*18; clusters=[]
        for u in range(18):
            if comp[u]!=-1:continue
            comp[u]=len(clusters)
            group=[u]
            for v in group:
                for j,w in adjacency[v]:
                    if not m>>j&1:continue
                    a,b=V[j]
                    s=1 if v==a else -1
                    d=(angle[v]+s*bridge[j])%12
                    if comp[w]==-1:
                        comp[w]=len(clusters);angle[w]=d;group.append(w)
                    elif angle[w]!=d:return 'inconsistent turn along zero cycle',False
            clusters.append(group)
        if any(not m>>e&1 and comp[u]==comp[v]for e,(u,v)in enumerate(V)):
            return 'positive edge with zero chord',False
        tangent=False
        for group in clusters:
            if len(group)<=1:continue
            walls={}
            shifts=set()
            for u in group:
                if u in wh:
                    (a,s),b=wh[u]
                    if a in walls and walls[a]!=s:return 'opposite wall tips',False
                    walls[a]=s
                    shifts.add((b-angle[u])%12)
            if len(shifts)>1:return 'incompatible wall-normal phases',False
            z=next(iter(shifts),0)
            rays=[]
            for u in group:
                for j,v in adjacency[u]:
                    if m>>j&1:continue
                    a=(angle[u]+off[u][j]+z)%12
                    if any(uv[a][i]*s>0 for i,s in walls.items()):return 'outward ray at contracted wall vertex',False
                    rays.append(a)
            if len(rays)!=len(set(rays)):tangent=True
        return 'not excluded',tangent
    def stronger(m):
        for l,L in rows.items():
            if l[0]!='K':continue
            j=labels.index(l)
            P=dg[j]&~m
            if P.bit_count()!=1:continue
            a=l[2]
            H=dg[labels.index(('H',0,a))]&~m
            if H.bit_count()!=3:return False
        return True
    def components(m):
        par=list(range(len(W)))
        def r(x):
            while par[x]!=x:
                x=par[x]
            return x
        for j,(u,v) in enumerate(V):
            if m>>j&1:par[r(u)]=r(v)
        return [r(i) for i in range(len(W))]
    def force_span(m):
        C=components(m)
        walls=defaultdict(set)
        for tip,wall in wh.items():walls[C[tip]].add(wall[0])
        f=[]
        for l,L in rows.items():
            if l[0]=='H':continue
            visited=set()
            for v in L:
                if v[0]=='W':visited.update(((0,v[1]),(1,v[2])))
                else:visited.update(walls[C[I0[v]]])
            if any({(i,1),(i,-1)} <= visited for i in (0,1)):
                f.append(l)
        return tuple(f)
    def two_by_two(m):
        return all((dg[labels.index(('H',0,z))]&~m).bit_count()==2 for z in (1,-1))
    counts=Counter(); kept=[]
    for active in combinations(range(19),4):
        m=sum(1<<e for e in active)
        why,_=flavor(m)
        counts[why]+=1
        if why!='not excluded':continue
        counts['discrete']+=1
        if not stronger(m):continue
        counts['cap']+=1
        if two_by_two(m) and force_span(m):continue
        kept.append(m)
    assert sum(v for k,v in counts.items() if k not in ('discrete','cap'))==comb(19,4)
    assert counts['discrete']==1532 and counts['cap']==1274 and len(kept)==1268
    return tuple(kept),counts

from fractions import Fraction
from math import isqrt
from pathlib import Path
import json
import sys

def mask(es):
    return sum(1<<j for j in es)

E=[(('A',-1,0),('A',1,0))]
for s,t in product((1,-1),repeat=2):
    a,b,d,v,w=('A',s,0),('B',s,t),('D',s,t),('S',s,t),('T',s,t)
    E.extend(((a,b),(b,d),(b,v),(d,w)))
E.extend((('D',1,t),('D',-1,t)) for t in (1,-1))
IDX={frozenset(e):i for i,e in enumerate(E)}
assert len(E)==len(IDX)==19
ALL=(1<<19)-1
LAB=list(rows)
LF=(1<<10)-1

def wall_side(a,b):
    if a[0] in 'SW' and b[0] in 'SW' and a[1]==b[1]:
        assert a[1] in (-1,1)
        return int(a[1]>0)
    if a[0] in 'TW' and b[0] in 'TW' and a[2]==b[2]:
        assert a[2] in (-1,1)
        return 2+int(a[2]>0)
    raise AssertionError((a,b))

wall_order=nodes('W-- T-- T+- W+- S+- S++ W++ T++ T-+ W-+ S-+ S--')
wall_expected=Counter(zip(wall_order,wall_order[1:]+wall_order[:1]))
wall_found=Counter()
WALL=[]
EDGE_USE=[[]for _ in E]
for fi,f in enumerate(LAB):
    w=0; face=rows[f]
    for a,b in zip(face,face[1:]+face[:1]):
        e=IDX.get(frozenset((a,b)))
        if e is None:
            wall_found[a,b]+=1
            w|=1<<wall_side(a,b)
        else:
            EDGE_USE[e].append((fi,1 if E[e]==(a,b)else-1))
    WALL.append(w)
assert wall_found==wall_expected and len(wall_found)==12
assert all(len(u)==2 and u[0][0]!=u[1][0] and u[0][1]==-u[1][1]for u in EDGE_USE)
DUAL=[(u[0][0],u[1][0])for u in EDGE_USE]

# Machin's identity + alternating terms. The two sums bound pi below.
def atan_part(q,n):
    return sum((Fraction((-1)**j,(2*j+1)*q**(2*j+1))for j in range(n)),Fraction(0))
PI=Fraction(3141592653589,10**12)
assert 16*atan_part(5,10)-4*atan_part(239,9)>PI
S=10**10
LIMIT=Fraction(106,25)

def fl(x):
    return (x*S).numerator//(x*S).denominator

def iso(k,factor):
    v=PI*factor*k*S*S/10
    return isqrt(v.numerator//v.denominator)

def wall_mask(q):
    w=0
    for j in range(10):
        if q>>j&1:w|=WALL[j]
    return w

def cut_support(q):
    return mask(j for j,(a,b) in enumerate(DUAL) if ((q>>a)^(q>>b))&1)

def components_cut(D):
    incident=defaultdict(list)
    for j in range(19):
        if D>>j&1:
            for a in E[j]:incident[a].append(j)
    assert all(len(es) in (1,2) for es in incident.values())
    assert all(len(es)==2 if a[0] in 'ABD' else len(es)==1 for a,es in incident.items())
    remaining={j for j in range(19)if D>>j&1};out=[]
    while remaining:
        seed=min(remaining);remaining.remove(seed);J=[seed]
        for j in J:
            for a in E[j]:
                for k in incident[a]:
                    if k in remaining:J.append(k);remaining.remove(k)
        out.append(mask(J))
    assert not any(a&b for a,b in combinations(out,2)) and sum(out)==D
    return tuple(out)

ALL_CUTS={}
ONE_CUT={}
for q in range(1,LF):
    if not q&1:continue
    D=cut_support(q);assert D and D not in ALL_CUTS
    parts=components_cut(D)
    n=min(q.bit_count(),10-q.bit_count())
    lower=min(S,iso(n,1))  # public 2599 v3
    for side in (q,LF^q):
        k=side.bit_count();W=wall_mask(side);n=W.bit_count()
        if n==0:lower=max(lower,iso(k,4))
        elif n==1:lower=max(lower,iso(k,2))
        elif n==2 and W&3 and W&12:lower=max(lower,iso(k,1))
    if len(parts)==1:
        deg=Counter(v for j,e in enumerate(E)if D>>j&1 for v in e)
        ends=[u for u,d in deg.items()if d==1]
        assert len(ends)in (0,2)
        if ends:
            a,b=ends
            assert a[0]in 'ST' and b[0]in 'ST'
            if a[0]==b[0] and a[1 if a[0]=='S' else 2]!=b[1 if b[0]=='S' else 2]:
                lower=max(lower,S)  # opposite-wall endpoints
        ONE_CUT[D]=lower
    ALL_CUTS[D]=(lower,parts)
assert len(ALL_CUTS)==511 and len(ONE_CUT)==103
assert all(C in ONE_CUT for _,parts in ALL_CUTS.values()for C in parts)

def requirements(zeros):
    p=ALL^zeros;D={}
    def add(k,l):
        assert k>0 and k&p==k and l>0
        D[k]=max(D.get(k,0),l)
    for k,(lower,parts) in ALL_CUTS.items():
        add(k&p,max(lower,sum(ONE_CUT[C]for C in parts)))
    # Additional sparse-face interior lengths from public 2606, Section 1.
    for f in LAB:
        vs=rows[f]
        original=[(i,j)for i,(a,b)in enumerate(zip(vs,vs[1:]+vs[:1]))
                  if (j:=IDX.get(frozenset((a,b)))) is not None]
        live=[(i,j)for i,j in original if p>>j&1]
        k=mask(j for i,j in live)
        if f[0]=='H' and len(live)==2:
            dd,=[j for i,j in original if E[j][0][0]==E[j][1][0]=='D']
            add(k,S if not (k>>dd&1)else fl(Fraction(5,6)))
        if f[0]=='J' and len(live)==2:
            t=[{u[0]for u in E[j]}for _,j in live]
            if t==[{'A','B'},{'A','B'}]:add(k,fl(Fraction(95,100)))
            elif {'A','B'}in t and {'B','S'}in t:
                ap,bs=[next(j for _,j in live if {u[0]for u in E[j]}==f)for f in ({'A','B'},{'B','S'})]
                B1=next(v for v in E[ap] if v[0]=='B')
                B2=next(v for v in E[bs] if v[0]=='B')
                add(k,fl(Fraction(115,100)if B1==B2 else Fraction(93,100)))
            else:raise AssertionError((zeros,f,live))
        if f[0]=='I' and len(live)==3:
            a=[i for i,_ in live]
            gaps=sorted((a[(i+1)%3]-a[i])%6 for i in range(3))
            assert gaps in ([2,2,2],[1,2,3])
            add(k,fl(Fraction(7,5)if gaps==[2,2,2]else Fraction(153,100)))
    return D

def mirror(m,s,t):
    return mask(IDX[frozenset(reflect(v,s,t)for v in E[j])]for j in range(19)if m>>j&1)


WALL_N=[(-1,0),(1,0),(0,-1),(0,1)]
DIRS={
    4:((1,0),(1,1),(0,1),(-1,1)),
    8:((1,0),(2,1),(1,1),(1,2),(0,1),(-1,2),(-1,1),(-2,1)),
}
POS_GRID=10**7
ROOT_GRID=10**10
assert all(U[i][0]*U[j][1]-U[i][1]*U[j][0]>0
           for U in DIRS.values() for i in range(len(U)) for j in range(i+1,len(U)))
assert ROOT_GRID%POS_GRID==0

def zonotope_check(m,d,x):
    Q=POS_GRID;G=ROOT_GRID;U=DIRS[d]
    assert len(x)==20+10*d and all(type(q)is int for q in x)
    c=[x[2*f:2*f+2]for f in range(10)]
    Y=[x[20+d*f:20+d*(f+1)]for f in range(10)]
    assert all(w>=0 for y in Y for w in y)
    tests=0
    for j,(a,b)in enumerate(DUAL):
        if m>>j&1:continue
        l=[u+v for u,v in zip(Y[a],Y[b])]
        px,py=(c[a][i]-c[b][i]-sum(w*u[i]for w,u in zip(l,U))for i in (0,1))
        first=(px,py)
        # The common direction list traverses every vertex of the exact
        # Minkowski difference, also with zero generator lengths.
        for sg in (1,-1):
            for w,(ux,uy) in zip(l,U):
                assert px*px+py*py<=Q**2,(m,j,px,py)
                px+=2*sg*w*ux;py+=2*sg*w*uy
                tests+=1
        assert (px,py)==first
    ar=0
    for y in Y:
        M=4*sum(y[i]*y[j]*(U[i][0]*U[j][1]-U[i][1]*U[j][0])for i in range(d)for j in range(i+1,d))
        ar+=isqrt((4*M*G*G)//(10*Q*Q))
    wall=0
    for j,n in enumerate(WALL_N):
        wall+=max(sum(a*b for a,b in zip(c[f],n))+
                  sum(w*abs(sum(a*b for a,b in zip(g,n)))for w,g in zip(y,U))
                  for f,y in enumerate(Y)if WALL[f]>>j&1)
    return (ar-wall*(G//Q)),tests

def checks(payload):
    assert set(payload)=={'roster','cuts','zonotopes','positive_control'}
    board,counts=four_board();board=frozenset(board)
    orbits={min(mirror(m,s,t)for s,t in product((1,-1),repeat=2))for m in board}
    assert sorted(orbits)==payload['roster'] and len(orbits)==330
    assert all(mirror(m,s,t)in board for m in orbits for s,t in product((1,-1),repeat=2))
    packs=payload['cuts'];Z=payload['zonotopes']
    ip=[m for m,_,_ in packs];iz=[m for m,_,_ in Z]
    assert ip==sorted(set(ip)) and iz==sorted(set(iz)) and not set(ip)&set(iz)
    assert len(ip)==308 and len(iz)==22 and set(ip+iz)==orbits
    weight_count=0;worst=None
    for m,tau,terms in packs:
        assert type(tau)is int and tau>0 and terms
        assert all(type(w)is int and w>0 and type(q)is int and 0<q<=ALL for q,w in terms)
        assert len(set(q for q,w in terms))==len(terms)
        assert all(q&m==0 for q,w in terms)
        floor=requirements(m)
        assert all(q in floor for q,w in terms)
        load=[sum(w for q,w in terms if q>>j&1)for j in range(19)]
        assert max(load)==tau
        moment=sum(w*floor[q]for q,w in terms)
        assert 25*moment>106*tau*S
        v=Fraction(moment,tau*S)
        if worst is None or v<worst[0]:worst=(v,m)
        weight_count+=len(terms)
    values={};tc=0
    for m,d,x in Z:
        q,k=zonotope_check(m,d,x)
        assert 25*q>106*ROOT_GRID
        values[m]=q;tc+=k
    emph=9284
    assert min(values,key=values.get)==emph and values[emph]==42432468242
    assert values[9282]==42490110147
    assert {m for m,d,x in Z if d==8}=={9282}
    p,q=payload['positive_control'];z,cz=zonotope_check(0,p,q)
    assert z==41595651062<42400000000
    print(f'Four-zero board: {comb(19,4)} candidates, {counts["discrete"]} discrete, {counts["cap"]} cap, {len(board)} retained; {len(orbits)} reflection orbits.')
    print(f'Cut-pack lane: {len(packs)} exact passes, {weight_count} terms; weakest floor {worst[0]} on mask {worst[1]}.')
    print(f'Signed Wulff lane: {len(Z)} exact passes and {tc} cross-distance vertex tests.')
    print(f'Weakest Wulff mask 9284: {values[9284]}/{ROOT_GRID} > 106/25.')
    print(f'Eight-generator mask 9282: {values[9282]}/{ROOT_GRID} > 106/25.')
    print(f'Positive-mask Wulff control: {z}/{ROOT_GRID} < 106/25; {cz} vertex tests.')
    print('All 330 four-zero reflection orbits excluded; public 2618 now gives at least sixteen positive interfaces.')

def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    if sys.argv[1:]==['--stdin']:
        payload=json.load(sys.stdin)
    else:
        assert len(sys.argv)==1
        payload=json.loads(Path(__file__).with_name('certificates.json').read_text(encoding='utf-8'))
    checks(payload)

if __name__=='__main__':
    main()
