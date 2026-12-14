"""Extension verifier, Python 3.10+, assertions enabled. See theorem.md for pinned data."""
from fractions import Fraction as F
from itertools import combinations,product
from collections import Counter
from functools import lru_cache
import hashlib,json
raw1=open("L10.json").read()
raw2=open("solutions.json").read()
assert hashlib.sha256(raw1.encode()).hexdigest()=='39a9595682162a7e9e5ec48d65c6a1f42210856668349bd4ced5fadf8cd6cc3f'
assert hashlib.sha256(raw2.encode()).hexdigest()=='0009b7ebf3dce76c4d57d6e4f11688f239736307eed1a6a7b57964b41139b3b6'
patterns=json.loads(raw1)["patterns"]
solutions=json.loads(raw2)
assert len(patterns)==len(solutions)==228
assert all(len(pat)==45 and group and all(set(pat)==set(range(len(s['lengths']))) and len(s['lengths']) in (5,6) for s in group) for pat,group in zip(patterns,solutions))
degs=Counter(len(s['f'])-1 if s['f'] else 1 for group in solutions for s in group)
assert sum(degs.values())==229 and sum(d*n for d,n in degs.items())==282
print('inputs',len(patterns),sorted(degs.items()))
counts=Counter();hist=Counter();nodes=Counter()
edges=list(combinations(range(10),2))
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
    D=[[zero]*10 for _ in range(10)]
    for (i,j),h in zip(edges,pat):D[i][j]=D[j][i]=old[h]
    G=[[(D[0][i]+D[0][j]-D[i][j])/2 for j in range(10)] for i in range(10)]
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
        assert len(hits)>=2
        i,j=hits[:2]
        r,s=vals[D0[i]],vals[D0[j]]
        L=D[i][j]
        a,b=T[i];u=T[j][0]-a;v=T[j][1]-b
        t=(r-s+L)/(2*L)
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

def field(j,pat,sol):
    p,a=root(tuple(sol['f'] or ('0','1')))
    def el(z):
        if type(z)==str:z=[z]
        return sum(F(x).numerator*pow(F(x).denominator,-1,p)*pow(a,i,p) for i,x in enumerate(z))%p
    O=list(map(el,sol['lengths']))
    assert len(set(O)-{0})==len(O)
    D=[[0]*10 for _ in range(10)]
    for (i,k),h in zip(edges,pat):
        D[i][k]=D[k][i]=O[h]
    r2=(p+1)//2
    G=[[(D[0][i]+D[0][k]-D[i][k])*r2%p for k in range(10)] for i in range(10)]
    u,v=next((i,k) for i,k in edges if (G[i][i]*G[k][k]-G[i][k]**2)%p)
    A,B,C=G[u][u],G[u][v],G[v][v]
    delta=(A*C-B*B)%p
    inv=pow(delta,-1,p)
    T=[((C*x-B*y)*inv%p,(A*y-B*x)*inv%p) for x,y in zip(G[u],G[v])]
    def g(x,y):return (A*x*x+2*B*x*y+C*y*y)%p
    def d(z,w):return g(z[0]-w[0],z[1]-w[1])
    assert all(d(T[i],T[k])==D[i][k] for i,k in edges)
    return p,T,A,B,C,delta,d,set(O),a,u,v
def probe(j,pat,sol):
    p,T,A,B,C,delta,d,O,a,u,v=field(j,pat,sol)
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
    def D2(z,w):
        x,y,a,b=((q-r)%p for q,r in zip(z,w))
        return (A*(x*x-a*a)+2*B*(x*y-a*b)+C*(y*y-b*b))%p,2*(A*x*a+B*(x*b+y*a)+C*y*b)%p
    for a,b in combinations(T,2):
        u,v=(b[0]-a[0])%p,(b[1]-a[1])%p
        L=d(a,b)
        inv=pow(L,-1,p)
        for r,s in product(O,repeat=2):
            x=(r-s+L)*r2*inv%p
            Z=((a[0]+x*u)%p,(a[1]+x*v)%p)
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
    out=Counter()
    def rec(V,R,L):
        nodes[len(V)]+=1
        if len(V)==9:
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
            h=any(cover(sum(A,[]),8) for A in combinations(sorted(cols.values(),key=len),len(cols)-6))
            hist[len(c),h]+=1
            if not h:
                assert len(c)==9
                def regular():
                    for x in Q:
                        rim=set(Q)-{x}
                        if len({D2(x,y) for y in rim})!=1: continue
                        for t in c:
                            adj={z:{w for w in rim-{z} if D2(z,w)==t} for z in rim}
                            if not all(len(a)==2 for a in adj.values()): continue
                            seen={min(rim)}
                            for _ in range(18):seen.update(*[adj[z] for z in seen])
                            if seen==rim:return True
                    return False
                assert regular()
            out[('yes' if h else 'none',len(c),tuple(sorted(c.values())))]+=1
            return
        for i,x in enumerate(R):
            if len(V)+len(R)-i<9:break
            U=L|E[x]
            if len(U)>bmax:continue
            for y in V:U|=D[y,x]
            if len(U)<=bmax:rec(V+[x],R[i+1:],U)
    rec([],I,set())
    if out and any(k[0]=='none' for k in out):print(j,len(E),sum(out.values()),out,flush=True)
    return out

out=Counter()
for j,(pat,sols) in enumerate(zip(patterns,solutions)):
    for sol in sols:
        out.update(probe(j,pat,sol))
print('positions and checks',sorted(counts.items()))
print('nodes',sorted(nodes.items()))
print('leaves by distance count and (11,6)-core flag',sorted(hist.items()))
assert sum(hist.values())==676 and hist[9,False]==1
print('Every leaf without an (11,6)-core passes the hub and rim test.')
