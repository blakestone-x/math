"""Independent combinatorial replay; geometric locality is proved in the text."""
from itertools import combinations, product
from pathlib import Path
replay = Path(__file__).with_name("replay.txt").read_text(encoding="utf-8")

def enum(t,r,k):
    edge=[(i,i+1) for i in range(t)]
    if k: edge.append((k,t+1))
    def induced(E):
        used={u for e in E for u in e}
        return len(used)==2*len(E) and all((u,v) in E for u,v in edge if u in used and v in used)
    if any(induced(E) for E in combinations(edge,r+1)): return
    assert any(induced(E) for E in combinations(edge,r))
    diag=[(t+1 if k==i else i-1,t+1 if k==i+1 else i+2) for i in range(1,t-1)]
    for mask in range(2**(t-1)):
        selected={j for j in range(1,t) if mask&(1<<(j-1))}
        if k in selected or any(u in selected and v in selected for u,v in edge): continue
        free=sum(not selected.intersection(e) for e in diag)
        budget=3+free+len(selected)-sum(u in selected for u in (1,t-1))
        yield ''.join(map(str,sorted(selected))) or '-',budget-(t+1+int(k>0))
profiles=set()
for s,t in product(range(1,4),range(4,7)):
    for k in range(t):
        for (a,m),(b,n) in product(enum(s,1,0),enum(t,2,k)):
            if m+n<1: continue
            if k>t-k:
                b=''.join(str(t-int(v)) for v in reversed(b)) if b!='-' else b
            profiles.add((str(s),str(t)+(f'+{min(k,t-k)}' if k else ''),a,b,str(m+n-1)))
assert profiles=={tuple(x.split()) for x in replay.splitlines()[1:19]}
print(len(profiles), "profile rows confirmed with both leaf orientations")
# Rebuild polygon and mutual flanks, including active candidates with unit selector omitted.
def masks(B):
    for N in range(2*B-1):
        for word in product('01',repeat=N):
            a,b=1+word.count('0'),1+word.count('1')
            if max(a,b)<=B: yield a,b,word
def test(t,left,right):
    D={}; inner=[]
    def join(x,y): D.setdefault(x,set()).add(y); D.setdefault(y,set()).add(x)
    for k in range(t):
        join(k,k+1)
        if k<t-2:join(k,k+3)
    join('A','B')
    g,h=t-t%2,t-1+t%2
    def side(u,v,b,c,Z,T,record):
        z,w,seq=record
        l=[u]+[(Z,i) for i in range(z)]+[v]
        r=[b]+[(T,i) for i in range(w)]+[c]
        X={(p,q) for p in l for q in r}
        inner.append((X,z+w))
        if z==0:
            join(u,c);join(v,b)
            return [],[]
        i=j=1
        join(l[i],r[j])
        for v0 in seq:
            i+=int(v0=='0');j+=int(v0=='1')
            join(l[i],r[j])
        for x,y in [(u,r[1]),(v,r[-2]),(b,l[1]),(c,l[-2])]:join(x,y)
        return l[1:-1],r[1:-1]
    Z,T=side('A',1,'B',0,'Z','T',left)
    Y,X=side(g,'A',h,'B','Y','X',right)
    H=list(range(0,g+1,2))+Y+['A']+Z+list(range(1,h+1,2))+X+['B']+T
    def outside(S):
        r=set()
        for y in S:
            i=H.index(y)
            r.update([H[i-1],H[(i+1)%len(H)]])
        return r-S
    F={x:outside(D[x]) for x in H}
    assert all(len(y)==2 for y in F.values())
    P={frozenset((x,y)) for x in H for y in F[x] if x in F[y] and x!=y}
    for cells,cnt in inner:
        Q={frozenset(e) for e in cells}
        assert len(P&Q)<=(cnt if cnt<=2 else cnt-1)
        P=P-Q
    if Y: R=[(2,Z[-1]),(2,X[0]),(1,Y[0]),(Y[-1],T[0]),(Z[0],X[-1]),(3,T[-1])]
    elif Z: R=[(2,Z[-1]),(g-2,'B'),(g,T[0]),('A',h-2),(Z[0],h),(3,T[-1])]
    else: R=[(0,g),(2,'A'),(g-2,'B'),('A',h-2),(1,h),(3,'B')]
    if t>=5:R.append((0,5))
    if t>=6:R.append((6,1))
    assert P=={frozenset(e) for e in R}
    if Y:
        return
    diameters={frozenset((k,k+1)) for k in range(t)} | {frozenset(('A','B'))}
    for L in ([None] if Z else [('A',1),('B',0)]):
      for U in [(g,'A'),(h,'B')]:
        pins=[U]+([] if L is None else [L])
        # Search all support incidences at d; forbid table entries sharing directed slot.
        options=[(v,w) for pin in pins for v in pin for w in outside(set(pin)) if w in outside({v})]
        assert len(options)==2*len(pins)
        for mask in range(1<<len(options)):
            live=P.copy()
            for j,(v,w) in enumerate(options):
                if mask>>j&1:
                    live={e for e in live if not(w in e and any(a in D[v] and frozenset((a,v)) not in diameters for a in e-{w}))}
            assert len(live)+bin(mask).count('1')<=len(P)+(len(pins)==2)
none=(0,0,())
S=list(masks(5)); N=0
for pair in product(S,S):
    test(4,*pair);N+=1
for t in range(4,7):
    for a in S+[none]:
        test(t,a,none); N+=1
print('independent polygon masks checked',N)
