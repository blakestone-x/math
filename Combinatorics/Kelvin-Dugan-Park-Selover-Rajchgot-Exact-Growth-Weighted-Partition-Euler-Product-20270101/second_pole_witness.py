def defects(p):
    n=len(p)
    L=[1]*n
    for k in range(n-1,-1,-1):
        L[k]=1+max((L[t] for t in range(k+1,n) if p[t]>p[k]), default=0)
    R=sum(n-k-L[k] for k in range(n))
    inv=sum(p[k]>p[t] for k in range(n) for t in range(k+1,n))
    maj=sum(k+1 for k in range(n-1) if p[k]>p[k+1])
    return R-inv,R-maj
def append(p,k):
    return tuple(v+(v>=k) for v in p)+(k,)
checks=0
for i in range(9):
    for j in range(1,7):
        N=i*i+i+j+3
        p=(1,2)
        if i:
            for _ in range(i): p=append(p,2)
        else: p=(2,1)
        assert defects(p)==(i,0)
        while len(p)<N: p=append(p,1)
        H=2*max(i+1,j+1)+i+1
        for schedule in range(4):
            q=p
            for step in range(1,j+1):
                for _ in range(H+(step*schedule)%5): q=append(q,1)
                q=append(q,len(q))
                assert defects(q)==(i,step),(i,j,schedule,step,q)
                checks+=1
print(f"Exact direct Rajchgot/inversion/major-index witness checks: {checks}")
