from model import relaxation
from boxes import F,Geometry,initial,GRID,upper,Path,json
DUAL=10**12
def weights(rows,N,i,s,support):
    # Deterministic integer elimination to propose nonnegative multipliers.
    # No accuracy assumption: infer() below charges the full residual.
    Q=10**20
    n=len(support)
    assert 0<n<=N and all(type(k)==int and 0<=k<len(rows) for k in support)
    A=[[0]*(n+1) for _ in range(N)]
    for col,k in enumerate(support):
        for j,v in rows[k][0].items():A[j][col]=round(v*Q)
    A[i][-1]=s*Q
    for t in range(n):
        k=max(range(t,N),key=lambda j:abs(A[j][t]))
        p=A[k];A[t],A[k]=p,A[t]
        assert p[t]
        nz=[j for j in range(t+1,n+1) if p[j]]
        for a in A[t+1:]:
            if a[t]:
                for j in nz:a[j]-=a[t]*p[j]//p[t]
    w=[0]*n
    for t in reversed(range(n)):
        p=A[t]
        w[t]=(p[-1]*DUAL-sum(p[j]*w[j] for j in range(t+1,n)))//p[t]
    return [(k,max(0,v)) for k,v in zip(support,w)]

def infer(rows,N,i,s,support):
    # Upper bound for s*z_i. Pay for the entire coefficient residual.
    accum=[F(0)]*N;rhs=F(0)
    for k,v in weights(rows,N,i,s,support):
        assert type(k)==type(v)==int and 0<=k<len(rows) and v>=0
        a,b=rows[k];rhs+=v*b
        for j,w in a.items():accum[j]+=v*w
    accum[i]-=s*DUAL
    return (rhs+4*sum(map(abs,accum)))/DUAL



def images(obj,i,s):
    g=obj.edges
    a,b=g[i%16]
    orbit=set()
    for d in (-1,1):
        for r in (0,2,4,6):
            R=lambda j:(r+d*j)%8 if j<8 else 8
            if set(map(R,obj.cut))!=set(obj.cut):continue
            e=(R(a),R(b))
            j=next(j for j,f in enumerate(g)if set(f)==set(e))
            orbit.add((i//16*16+j,s if i<16 or g[j]==e else -s))
    return sorted(orbit)

def step(obj,l,u,rows,n,proof):
    l=l[:];u=u[:]
    for i,s,idx in proof:
        assert type(i)==type(s)==int and 0<=i<48 and abs(s)==1
        b=upper(infer(rows,n,i,s,idx))
        for j,t in images(obj,i,s):
            if t>0:u[j]=min(u[j],b)
            else:l[j]=max(l[j],-b)
    return l,u
def reject(rows,n,proof):
    acc=[F(0)]*n;rhs=F(0)
    for k,w in proof:
        assert type(k)==type(w)==int and w>=0 and 0<=k<len(rows)
        a,b=rows[k];rhs+=w*b
        for j,v in a.items():acc[j]+=w*v
    return -rhs-4*sum(map(abs,acc))
