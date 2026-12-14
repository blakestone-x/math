"""Nine-site to ten-site closure. Python 3.10+, assertions required."""
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter
from functools import lru_cache
import json,hashlib
def read(path,sha):
    z=open(path,"rb").read()
    assert hashlib.sha256(z).hexdigest()==sha
    return json.loads(z)
pats=read("L9.json","3a7bb14d49d597d6a7a6824e99582a7acf3008ac24f8557e169463875c65b49d")["patterns"]
sols=read("solutions9.json","0e7088ce81a0f313a44b77cfcf09688c2b7ada618068b8e285f4e265a596feb2")["by_pattern"]
counts=Counter();hist=Counter();nodes=Counter()
edges=list(combinations(range(9),2))
@lru_cache(None)
def root(poly):
    for p in range(100003,150000,4):
        if any(p%i==0 for i in range(3,400,2)):continue
        P=[F(x).numerator*pow(F(x).denominator,-1,p)%p for x in poly]
        if P==[0,1]:return p,0
        for a in range(p):
            t=0
            for b in reversed(P):t=(t*a+b)%p
            if not t:return p,a
    raise ValueError

def functions(sol,p,a):
    # Arithmetic in Q[theta]/f (f monic, ascending coefficients).
    f=list(map(F,sol["f"] or ["0","1"]))
    n=len(f)-1
    assert f[n]==1 and n
    class K(tuple):
        def __new__(cls,co):
            return super().__new__(cls,(co,) + (F(0),)*(n-1) if isinstance(co,(int,F)) else co)
        def __add__(x,y):
            if not isinstance(y,K):y=K(F(y))
            return K(a+b for a,b in zip(x,y))
        __radd__=__add__
        def __neg__(x):return K(-a for a in x)
        def __sub__(x,y):return x+-y
        def __rsub__(x,y):return -x+y
        def __mul__(x,y):
            if not isinstance(y,K):return K(a*y for a in x)
            return mul(x,y)
        __rmul__=__mul__
        def __truediv__(x,y):
            return x*inverse(y) if isinstance(y,K) else x*F(1,y)
    @lru_cache(None)
    def mul(x,y):
        z=[F(0)]*(2*n-1)
        for i,u in enumerate(x):
            if u:
                for j,v in enumerate(y):
                    if v:z[i+j]+=u*v
        for i in range(2*n-2,n-1,-1):
            if z[i]:
                for j,c in enumerate(f[:-1]):z[i+j-n]-=z[i]*c
        return K(z[:n])
    @lru_cache(None)
    def inverse(x):
        M=[list(r) for r in zip(*[x*K(F(i==j) for j in range(n)) for i in range(n)],K(F(1)))]
        for i in range(n):
            j=next(j for j in range(i,n) if M[j][i])
            M[i],M[j]=M[j],M[i]
            M[i]=[t/M[i][i] for t in M[i]]
            for j in range(n):
                if i!=j:M[j]=[t-M[j][i]*r for t,r in zip(M[j],M[i])]
        val=K(row[-1] for row in M)
        assert val*x==K(1)
        return val
    def reduce(x):
        assert len(x)==n
        return sum(t.numerator*pow(t.denominator,-1,p)*pow(a,k,p) for k,t in enumerate(x))%p
    return [K(F(x)) if isinstance(x,str) else K(map(F,x)) for x in sol['lengths']],reduce,K(0)

def lift(sol,p,a,pat,u,v):
    old,reduce,zero=functions(sol,p,a)
    vals={(reduce(x),0):x for x in old+[zero]}
    assert len(vals)==len(old)+1
    D=[[zero]*9 for _ in range(9)]
    for (i,j),h in zip(edges,pat):D[i][j]=D[j][i]=old[h]
    G=[[(D[0][i]+D[0][j]-D[i][j])/2 for j in range(9)] for i in range(9)]
    A,B,C=G[u][u],G[u][v],G[v][v]
    delta=A*C-B*B
    assert reduce(delta)
    T=[((C*x-B*y)/delta,(A*y-B*x)/delta) for x,y in zip(G[u],G[v])]
    def g(x,y):return A*x*x+2*B*x*y+C*y*y
    def d(X,Y):return g(X[0]-Y[0],X[1]-Y[1])
    assert all(d(T[i],T[j])==D[i][j] for i,j in edges)
    # Guard circumcenters/tangencies, all possible triangle side squares old.
    for r,s,L in product(old,repeat=3):
        test=4*L*r-(r-s+L)*(r-s+L)
        if not reduce(test):assert test==zero
    if len(old)<=5:
        for i,j in edges:
            L=D[i][j]
            for k in range(9):
                if k in (i,j):continue
                off=D[k][j]-D[k][i]
                for r in old:
                    test=4*L*r-off*off
                    if not reduce(test):assert test==zero
    if len(old)==4:
        dirs=[(T[j][0]-T[i][0],T[j][1]-T[i][1]) for i,j in edges]
        for (x,y),(a,b) in combinations(dirs,2):
            det=x*b-y*a
            if not reduce(det):assert det==zero
    def check(Y,D0):
        # Lift the contact equations certified by the residue Y.
        cells=sorted({t for t in D0})
        hits=[i for i,t in enumerate(D0) if t in vals]
        rows=[]
        for i,j in edges:
            if D0[i]==D0[j]:diff=zero
            elif i in hits and j in hits:diff=vals[D0[i]]-vals[D0[j]]
            else:continue
            x=T[j][0]-T[i][0];y=T[j][1]-T[i][1]
            rows.append((2*(A*x+B*y),2*(B*x+C*y),diff+D[0][j]-D[0][i]))
        x,y,h=rows[0]
        for U,V,k in rows[1:]:
            det=x*V-y*U
            if not reduce(det): continue
            z=((h*V-k*y)/det,(k*x-h*U)/det)
            assert (reduce(z[0]),reduce(z[1]),0,0)==Y
            rr=[d(z,t) for t in T]
            assert len(set(rr))==len(cells)
            assert all(reduce(e)==t[0] and t[1]==0 for e,t in zip(rr,D0))
            assert all(rr[i]==vals[D0[i]] for i in hits)
            return z
        assert hits
        assert all(x*V==y*U for U,V,k in rows)
        # A rational hit and first tentative row.
        k=hits[0];r=vals[D0[k]]
        a,b=T[k]
        u=(C*x-B*y)/(2*delta)
        v=(A*y-B*x)/(2*delta)
        L=g(u,v)
        t=(h-x*a-y*b)/(2*L)
        z=(a+t*u,b+t*v)
        J=(-B*u-C*v,A*u+B*v)
        h2=(r/L-t*t)/delta
        # P=z+sqrt(h2)J. Express each squared contact as constant & linear term.
        rr=[(d(z,t)+h2*g(*J),zero if h2==zero else 2*delta*(u*(z[1]-t[1])-v*(z[0]-t[0]))) for t in T]
        assert all(rr[i]==(vals[D0[i]],zero) for i in hits)
        assert all(rr[i]==rr[j] for i,j in edges if D0[i]==D0[j])
        assert all(u*(T[k][1]-b)==v*(T[k][0]-a) for k in hits)
        if h2==zero:
            assert (reduce(z[0]),reduce(z[1]),0,0)==Y
            return z
        return None
    return check,T,d

def field(pat,sol):
    p,a=root(tuple(sol['f'] or ('0','1')))
    def el(z):
        if type(z)==str:z=[z]
        return sum(F(x).numerator*pow(F(x).denominator,-1,p)*pow(a,i,p) for i,x in enumerate(z))%p
    O=list(map(el,sol['lengths']))
    assert len(set(O)-{0})==len(O)
    D=[[0]*9 for _ in range(9)]
    for (i,k),h in zip(edges,pat):
        D[i][k]=D[k][i]=O[h]
    r2=(p+1)//2
    G=[[(D[0][i]+D[0][k]-D[i][k])*r2%p for k in range(9)] for i in range(9)]
    u,v=next((i,k) for i,k in edges if (G[i][i]*G[k][k]-G[i][k]**2)%p)
    A,B,C=G[u][u],G[u][v],G[v][v]
    delta=(A*C-B*B)%p
    inv=pow(delta,-1,p)
    T=[((C*x-B*y)*inv%p,(A*y-B*x)*inv%p) for x,y in zip(G[u],G[v])]
    def g(x,y):return (A*x*x+2*B*x*y+C*y*y)%p
    def d(z,w):return g(z[0]-w[0],z[1]-w[1])
    assert all(d(T[i],T[k])==D[i][k] for i,k in edges)
    return p,T,A,B,C,delta,d,set(O),a,u,v
def probe(pat,sol):
    p,T,A,B,C,delta,d,O,a,u,v=field(pat,sol)
    check,T0,d0=lift(sol,p,a,pat,u,v)
    r2=(p+1)//2
    bmax=9-len(O)
    pts=set()
    for a,b,c in combinations(T,3):
        x,y=a;u,v=b;w,z=c
        X=(A*(u-x)+B*(v-y))*2%p;Y=(B*(u-x)+C*(v-y))*2%p
        U=(A*(w-x)+B*(z-y))*2%p;V=(B*(w-x)+C*(z-y))*2%p
        den=(X*V-Y*U)%p
        if den==0:continue
        f=pow(den,-1,p)
        h=d(a,b);k=d(a,c)
        pts.add(((x+(h*V-k*Y)*f)%p,(y+(k*X-h*U)*f)%p,0,0))
    if len(O)==4:
        lines=[]
        for i,j in edges:
            x,y=(b-a for a,b in zip(T[i],T[j]))
            row=[2*(A*x+B*y)%p,2*(B*x+C*y)%p,(d(T[j],T[0])-d(T[i],T[0]))%p]
            v=pow(next(q for q in row[:2] if q),-1,p)
            lines.append(tuple(q*v%p for q in row))
        print('bisector multiplicity max',max(Counter(lines).values()))
        assert max(Counter(lines).values())<4
        for (x,y,z),(e,f,h) in combinations(lines,2):
            den=(x*f-y*e)%p
            if den:
                r=pow(den,-1,p)
                pts.add(((z*f-y*h)*r%p,(x*h-z*e)*r%p,0,0))
    def D2(z,w):
        x,y,a,b=((q-r)%p for q,r in zip(z,w))
        return (A*(x*x-a*a)+2*B*(x*y-a*b)+C*(y*y-b*b))%p,2*(A*x*a+B*(x*b+y*a)+C*y*b)%p
    for a,b in combinations(T,2):
        u,v=(b[0]-a[0])%p,(b[1]-a[1])%p
        L=d(a,b)
        inv=pow(L,-1,p)
        assignments=[(a,r,r-s+L) for r,s in product(O,repeat=2)]
        if len(O)<=5:assignments.extend((c,r,d(c,b)-d(c,a)) for c in T if c!=a and c!=b for r in O)
        for c,r,H in assignments:
            x=H*r2*inv%p
            Z=((c[0]+x*u)%p,(c[1]+x*v)%p)
            h2=(r*inv-x*x)*pow(delta,-1,p)%p
            e=pow(h2,(p+1)//4,p)
            if (e*e-h2)%p:
                for t in (e,-e):
                    pts.add((*Z,-t*(B*u+C*v)%p,t*(A*u+B*v)%p))
            else:
                for t in (e,-e):
                    pts.add(((Z[0]-t*(B*u+C*v))%p,(Z[1]+t*(A*u+B*v))%p,0,0))
    T=[(*a,0,0) for a in T]
    O={(x,0) for x in O}
    counts['positions']+=len(pts)
    E={}
    lifts=dict(zip(T,T0))
    for x in sorted(pts):
        S=set()
        for y in T:
            ds=D2(x,y)
            if ds not in O:S.add(ds)
            if len(S)>bmax:break
        if len(S)>bmax:continue
        q=check(x,[D2(x,y) for y in T])
        counts['checked']+=1
        if x in T:
            counts['anchors']+=1
            assert lifts[x]==q
            continue
        assert (0,0) not in S
        if q is None:counts['binary']+=1
        lifts[x]=q
        if bmax-2<=len(S)<=bmax:E[x]=S
    counts['after_filter']+=len(E)
    I=sorted(E)
    D={(x,y):{D2(x,y)}-O for x,y in combinations(I,2)}
    def rec(V,R,L):
        nodes[len(V)]+=1
        if len(V)==10:
            Q=T+V
            c=Counter(D2(x,y) for x,y in combinations(Q,2))
            assert (0,0) not in c and 8<=len(c)<=9
            if len(c)<9:
                assert all(lifts[x] is not None for x in Q)
                assert len({d0(lifts[x],lifts[y]) for x,y in combinations(Q,2)})==len(c)
            cols={label:[] for label in c}
            for i,k in combinations(range(19),2):
                cols[D2(Q[i],Q[k])].append((1<<i)|(1<<k))
            def cover(es,b):
                if not es:return True
                if b<=0:return False
                x=es[0]
                return any(cover([m for m in es if not m&r],b-1) for r in (x&-x,x&(x-1)))
            h=any(cover(sum(A,[]),9) for A in combinations(sorted(cols.values(),key=len),len(cols)-6))
            assert h
            hist[len(c)]+=1
            return
        for i,x in enumerate(R):
            if len(V)+len(R)-i<10:break
            U=L|E[x]
            if len(U)>bmax:continue
            for y in V:U|=D[y,x]
            if len(U)<=bmax:rec(V+[x],R[i+1:],U)
    rec([],I,set())

def totals(label):
    print(label,sorted(counts.items()))
    print('nodes',sorted(nodes.items()))
    print('all terminals covered by palette',sorted(hist.items()),flush=True)
    counts.clear();nodes.clear();hist.clear()
def rigid():
    assert len(pats)==len(sols)==635
    ct=Counter()
    for i,(pat,row) in enumerate(zip(pats,sols)):
        if row.get('flexible'):
            assert i in (124,520)
            continue
        if i==97:
            q=[0,5,7,1,6,4,2,3,8]
            nxt=dict(zip(q,q[1:]+q[:1]))
            e=dict(zip(edges,pat))
            assert all(e[tuple(sorted([nxt[i],nxt[j]]))]==h for (i,j),h in e.items())
            print('circulant row',i)
            continue
        assert row['solutions']
        for sol in row['solutions']:
            k=len(sol['lengths'])
            assert 4<=k<=6 and len(pat)==36 and set(pat)==set(range(k))
            ct[k]+=1
            probe(pat,sol)
    print('rigid tuples excluding 97',sorted(ct.items()))
    totals('rigid')
def anchors(I,s):
    if I==124:return [(0,0),(3-s,-3-s),(-2*s-6,s+9),(-s-3,3-s),(-2*s,s+3),(-s-3,-s-3),(6,0),(-2*s-6,s+3),(0,6)]
    return [(s+1,1-s),(1-s,1+s),(s+1,0),(0,1-s),(1-s,0),(0,1+s),(0,0),(2,0),(0,2)]
def g(x,y):return x*x+x*y+y*y
def d(a,b):return g(a[0]-b[0],a[1]-b[1])


def flexible():
    for i,R in [(124,[-7,-6,0,1]),(520,[-2,F(-1,2),F(1,2),2])]:
        pat=pats[i]
        for r in R:
            X=anchors(i,r)
            v={h:str(d(X[a],X[b])) for (a,b),h in zip(edges,pat)}
            assert all(str(d(X[a],X[b]))==v[h] for (a,b),h in zip(edges,pat))
            probe(pat,{"lengths":[v[h] for h in range(len(v))],"f":None})
        totals(i)
rigid()
flexible()
