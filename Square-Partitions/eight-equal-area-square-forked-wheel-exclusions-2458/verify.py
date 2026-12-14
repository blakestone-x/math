#!/usr/bin/env python3
"""Exact rejection via row bounds and Farkas residuals."""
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


def step(l,u,rows,n,proof):
    l=l[:];u=u[:]
    for i,s,idx in proof:
        assert type(i)==type(s)==int and 0<=i<42 and abs(s)==1
        b=upper(infer(rows,n,i,s,idx))
        if s>0:u[i]=min(u[i],b)
        else:l[i]=max(l[i],-b)
    return l,u
def reject(rows,n,proof):
    acc=[F(0)]*n;rhs=F(0)
    for k,w in proof:
        assert type(k)==type(w)==int and w>=0 and 0<=k<len(rows)
        a,b=rows[k];rhs+=w*b
        for j,v in a.items():acc[j]+=w*v
    return -rhs-4*sum(map(abs,acc))

def data(file):
    return json.loads(Path(__file__).with_name(file+'.json').read_text())

def verify(h):
    obj=Geometry(h)
    l,u=initial(obj)
    print('forks',h,'load in pi/6',*obj.load)
    for k in (0,14,28):
        print('initial low',*[int(x*GRID)for x in l[k:k+14]])
        print('initial high',*[int(x*GRID)for x in u[k:k+14]])
    for k in range(5 if h==2 else 1):
        rows,n=relaxation(obj,l,u)
        assert (len(rows),n)==((555,149) if h==1 else (567,152))
        if h==1 or k==4:
            gap=reject(rows,n,data('farkas-%d'%h))
            assert gap>0
            print('strict contradiction margin at scale 1e-12, rounded down:',gap//1)
            break
        proof=data('bounds-%d'%k)
        l,u=step(l,u,rows,n,proof)
        print('round',k+1,'directions',len(proof),'max widths',
              *[int(GRID*max(u[j]-l[j]for j in range(i,i+14)))for i in (0,14,28)])
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    for h in (1,2):verify(h)
    print('PASS: both pressure-balanced forked sublevels excluded.')
