"""Exact, standard-library mask and rational checks for the contraction theorem."""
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

def main():
    if not __debug__:raise RuntimeError('Run without -O')
    is_tri='ABD';is_tip='ST'; is_sq='W'
    expected={'I':(6,0,0),'J':(3,2,0),'H':(2,2,0),'K':(2,2,1)}
    edges=defaultdict(list); inc=defaultdict(set); defects={}
    for lbl,L in rows.items():
        assert len(set(L))==len(L)
        counts=[sum(v[0] in field for v in L)for field in (is_tri,is_tip,is_sq)]
        assert tuple(counts)==expected[lbl[0]]
        tri,tip,sq=counts
        defects[lbl]=12-2*tri-3*tip-3*sq  # units of π/6
        for a,b in zip(L,L[1:]+L[:1]):
            assert a!=b
            edges[frozenset((a,b))].append((lbl,a,b))
            inc[a].add(lbl)
    assert Counter(k[0]for k in inc)==dict(A=2,B=4,D=4,S=4,T=4,W=4)
    for v in inc:assert len(inc[v])==(3 if v[0] in is_tri else 2 if v[0] in is_tip else 1)
    assert Counter(map(len,edges.values()))=={1:12,2:19}
    dual=[]
    for leaf in edges.values():
        if len(leaf)==1:
            _,u,v=leaf[0]
            assert u[0] in is_tip+is_sq and v[0] in is_tip+is_sq
            continue
        (i,u,v),(j,a,b)=leaf
        assert u==b and v==a
        tri=next(w for w in (u,v) if w[0] in is_tri)
        k,=inc[tri]-{i,j}
        others=[{x[0]for x in L}for W,L in edges.items() if tri in W and len(L)==2]
        assert {i,k}in others and {j,k}in others
        dual.append((i,j))
    labels=list(rows)
    assert sum(defects.values())==0 and sum(max(0,u)for u in defects.values())==4
    cuts=[{i for j,i in enumerate(labels) if b>>j&1}for b in range(1,(1<<len(labels))-1)]
    num=min(sum((i in S)!=(j in S) for i,j in dual)for S in cuts)
    mx=max(sum(defects[i]for i in S)for S in cuts)
    assert num==3 and mx==4
    print('10 disk cycles, 10 triples, 8 wall tips, 4 square corners, 19 inside edges')
    print('1022 nontrivial pressure cuts: at least 3 edges; defect at most 4 units of pi/6')
    print('every interface has a trivalent endpoint with a distinct third label')

from fractions import Fraction as F
N=19
def K(c):return (F(c),)+(F(0),)*N
def basis(k):return tuple(F(int(i==k+1))for i in range(N+1))
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def minus(a,b):return tuple(x-y for x,y in zip(a,b))
def take_rref(R):
    R=[list(map(F,row)) for row in R]
    p=[]
    for c in range(1,1+N):
        k=next((j for j in range(len(p),len(R))if R[j][c]),None)
        if k is None:continue
        i=len(p);p.append(c);R[k],R[i]=R[i],R[k]
        a=R[i][c]
        R[i]=[x/a for x in R[i]]
        for j,r in enumerate(R):
            if j!=i and r[c]:
                R[j]=[x-r[c]*y for x,y in zip(r,R[i])]
    assert all(not any(r) for r in R[len(p):])
    return R[:len(p)],p

def angles_and_bounds():
    links=[(('A',-1,0),('A',1,0))]
    for sx,sy in product((1,-1),repeat=2):
        aa,bb,dd,ss,tt=('A',sx,0),('B',sx,sy),('D',sx,sy),('S',sx,sy),('T',sx,sy)
        links += [(aa,bb),(bb,dd),(bb,ss),(dd,tt)]
    links += [(('D',1,sy),('D',-1,sy))for sy in (1,-1)]
    assert len(links)==N==len(set(links))
    idx={q:k for k,q in enumerate(links)}
    turns={q:basis(k)for q,k in idx.items()}
    ini={}
    for sx,sy in product((1,-1),repeat=2):
        aa,bb,dd,ss,tt=('A',sx,0),('B',sx,sy),('D',sx,sy),('S',sx,sy),('T',sx,sy)
        inn=minus(K(0 if sx==1 else 6),turns[bb,ss])
        ini[bb,ss]=inn
        ini[dd,tt]=minus(K(3*sy),turns[dd,tt])
        r=sx*sy
        ini[bb,dd]=plus(inn,K(4*r))
        ini[aa,bb]=minus(plus(inn,K(2*r)),turns[aa,bb])
    for sy in (1,-1):
        dd=('D',1,sy)
        ini[dd,('D',-1,sy)]=plus(ini[dd,('T',1,sy)],K(4*sy))
    ini[links[0]]=minus(ini[('A',-1,0),('B',-1,1)],K(4))
    assert len(ini)==N
    rowsM=[]
    edges=defaultdict(list)
    for lbl,face in rows.items():
        b=12-2*sum(x[0]in 'ABD' for x in face)-3*sum(x[0]in'STW' for x in face)
        r=K(-b)
        for U,V in zip(face,face[1:]+face[:1]):
            edges[frozenset([U,V])].append(lbl)
            if (U,V) in turns:r=plus(r,turns[U,V])
            elif (V,U)in turns:r=minus(r,turns[V,U])
        rowsM.append(r)
    R,p=take_rref(rowsM)
    assert len(p)==9
    def reduce(t):
        for c,r in zip(p,R):
            if t[c]:t=tuple(x-t[c]*y for x,y in zip(t,r))
        assert not any(t[1:])
        return t[0]
    def direction(U,V):
        if (U,V)in ini:return ini[U,V]
        return plus(plus(ini[V,U],turns[V,U]),K(6))
    sections=0
    for lbl,face in rows.items():
        for l,V in enumerate(face):
            if V[0] in'ABD':
                U,W=face[l-1],face[(l+1)%len(face)]
                t=plus(minus(direction(V,W),direction(V,U)),K(4))
                assert reduce(t)%12==0,(lbl,V,t)
                sections+=1
    assert sections==30
    for U,V in links:
        if V[0]in'ST':
            f=K(0 if V[1]==1 else 6)if V[0]=='S' else K(3*V[2])
            assert (reduce(minus(plus(ini[U,V],turns[U,V]),f)))%12==0
    assert len(edges)==31 and len(rows)==10
    print('affine angle checks: 30 triple sectors and 8 wall arrivals, exactly modulo 2*pi')
    print('incidence and angle checks passed (no numerical solver)')

def diagnostic():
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
    logs=defaultdict(Counter);dup=Counter();large=[]
    for m in range(1,1<<19):
        n=m.bit_count()
        cat,t=flavor(m);logs[n][cat]+=1
        if t:dup[n]+=1
        if n>=8 and cat=='not excluded':large.append(m)
    assert large == [31110,99960]
    reflection = [IDX[frozenset(reflect(v,1,-1) for v in E)] for E in edges]
    assert all(reflection[reflection[j]] == j for j in range(19))
    for a,b in (large,large[::-1]):
        assert sum(1<<reflection[j] for j in range(19) if a>>j&1) == b
    assert [(edges[j][0][0],edges[j][1][0]) for j in range(19) if large[0]>>j&1] == list(map(tuple, ('AB','BD','BS','DT','BS','DT','AB','BD')))
    mask = large[0]
    expected_positive = [
        'A-0 A+0', 'B++ S++', 'D++ T++', 'A+0 B+-', 'B+- D+-',
        'A-0 B-+', 'B-+ D-+', 'B-- S--', 'D-- T--', 'D++ D-+', 'D+- D--',
    ]
    assert [edges[j] for j in range(19) if not mask>>j&1] == list(map(nodes,expected_positive))
    def signed_support(face):
        P=rows[face]
        ans={}
        for a,b in zip(P,P[1:]+P[:1]):
            j=IDX.get(frozenset((a,b)))
            if j is not None and not mask>>j&1:
                ans[edges[j]]=1 if edges[j]==(a,b) else -1
        return ans
    assert signed_support(('H',0,1)) == {nodes('D++ T++'):1,nodes('D++ D-+'):-1}
    assert signed_support(('K',1,1)) == {nodes('B++ S++'):1,nodes('D++ T++'):-1}
    assert signed_support(('J',1,0)) == {nodes('A+0 B+-'):1,nodes('B++ S++'):-1}
    print('the representative support and its three signed face balances checked')
    assert logs[8]['not excluded'] == 2 and not any(logs[n]['not excluded'] for n in range(9,20))
    print('no discrete survivors with nine or more zeros; two 8-zero masks:',large)
    print('horizontal reflection switches the two survivors')
    for n in sorted(logs):
        print(n,sorted(logs[n].items()),'surviving tangent coincidences',dup[n],flush=True)
    allL=sum(logs.values(),Counter())
    assert logs[1]=={'not excluded':19}
    assert allL['not excluded'] == 5801
    assert sum(allL.values()) == (1<<19)-1
    assert all(sum(logs[n].values()) == comb(19,n) for n in range(1,20))
    print('remaining two 8-zero masks are excluded by the analytic final argument in README.md')
    print('all searched',sum(allL.values()),'not excluded',allL['not excluded'],'total survived with tangent coincidence',sum(dup.values()))

def rational_checks():
    # Use pi < 22/7, sqrt(2) > 7/5, sqrt(3) > 12/7.
    pi_hi, r2_lo, r3_lo = F(22,7), F(7,5), F(12,7)
    assert r2_lo**2 < 2 and r3_lo**2 < 3
    assert (pi_hi/3-r3_lo/2)/2 < F(1,10)  # one-arc H capacity
    assert 2*pi_hi/9-r3_lo/6 < F(1,2)     # F(pi/3) < 1/2
    assert 1-(pi_hi/3)**2/6 > F(1,2)     # sinc lower bound
    assert 2*pi_hi/3 < 3                   # cap area < chord squared
    assert F(2,5)**2 < F(1,5)             # lone-corner height
    assert (F(1,2)+2)*F(1,5)**2 == F(1,10)
    assert F(3,5)**2*(3-2*r2_lo)/2 == F(36,1000)
    assert F(3,10)**2/2 == F(45,1000)
    assert F(36+45,1000) < F(1,10)
    print('rational area and cap estimates passed')

if __name__ == '__main__':
    main()
    angles_and_bounds()
    rational_checks()
    diagnostic()
