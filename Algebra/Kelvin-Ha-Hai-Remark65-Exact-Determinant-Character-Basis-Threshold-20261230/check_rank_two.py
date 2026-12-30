# Exact n=m=2 rank checks; independent of analytic monomial proof.
from math import comb
def rank(A,p,n):
    r=0
    for c in range(n):
        i=next((i for i in range(r,len(A)) if A[i][c]%p),None)
        if i is None: continue
        A[r],A[i]=A[i],A[r]
        z=pow(A[r][c]%p,-1,p)
        A[r]=[x*z%p for x in A[r]]
        for i in range(r+1,len(A)):
            z=A[i][c]
            A[i]=[(a-z*b)%p for a,b in zip(A[i],A[r])]
        r+=1
    return r
for q,p,m in [(3,3,2),(4,2,2),(8,2,2),(9,3,2),(16,2,2)]:
    N=q**m
    for h in range(1,q-1):
        H=[]
        for d in range(2*h,2*N-1,q-1):
            mons=[(a,d-a) for a in range(h,N,q-1) if 0<=d-a<N and (d-a-h)%(q-1)==0]
            if not mons:continue
            rows={}
            for j,(a,b) in enumerate(mons):
                for s in range(1,min(a,N-1-b)+1):
                    k=(a-s,b+s)
                    rows.setdefault(k,[0]*len(mons))[j]=comb(a,s)%p
                k=(b,a)
                rows.setdefault(('swap',k),[0]*len(mons))[j]+=1
                rows.setdefault(('swap',(a,b)),[0]*len(mons))[j]-=(-1)**h
            dim=len(mons)-rank(list(rows.values()),p,len(mons))
            if dim:H.append((d,dim))
        print(q,h,H)

