"""Exact discrete follow-up to the 2577 zero-mask filters."""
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
    logs=defaultdict(Counter); pre=Counter(); cap=Counter(); span=Counter(); span7=Counter(); pass7=[]; B8=[]
    for m in range(1,1<<19):
        n=m.bit_count()
        cat,t=flavor(m)
        logs[n][cat]+=1
        if cat!='not excluded':continue
        pre[n]+=1
        if n>=8:B8.append(m)
        if not stronger(m):continue
        cap[n]+=1
        ss=force_span(m)
        if n==7:
            assert two_by_two(m)
            assert all(x[0]=='I' for x in ss)
            q=sum((m>>IDX[frozenset((('B',1,z),('S',1,z)))]&1) and
                  (m>>IDX[frozenset((('B',-1,z),('S',-1,z)))]&1) for z in (1,-1))
            assert len(ss)==q
            span7[len(ss)]+=1
            if not ss:pass7.append(m)
        if two_by_two(m) and ss:continue
        span[n]+=1
    assert all(sum(logs[n].values())==comb(19,n) for n in range(1,20))
    assert B8==[31110,99960] and all(not stronger(m) for m in B8)
    assert sum(pre.values())==5801 and pre[7]==257 and cap[7]==75 and span[7]==54
    assert span7=={0:54,1:20,2:1}
    print('all',sum(sum(c.values()) for c in logs.values()),'nonempty zero masks checked')
    print('2577 discrete survivors / after lone-BD cap / also length <= 4.24:')
    for n in range(1,20):print(n,pre[n],cap[n],span[n])
    print('seven-zero forced opposite-wall I counts:',sorted(span7.items()))
    print('seven-zero masks not excluded at <= 4.24:',pass7)
    print('both previous eight-zero exceptional masks fail the new adjacent-cap inequality even without a total length bound')
if __name__=='__main__':diagnostic()
