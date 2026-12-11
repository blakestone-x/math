from itertools import combinations,product
from math import isqrt
import sys

def saturate(h,n):
    p=next(1+n*j for j in range(900//n,10000) if all((1+n*j)%d for d in range(2,isqrt(1+n*j)+1)))
    w=next(i for i in range(2,p) if pow(i,n,p)==1 and len({pow(i,k,p)for k in range(n)})==n)
    V=[(pow(w,k,p),pow(w,-k,p))for k in range(n)];Vset=set(V);O=(0,0)
    def d(x,y):return ((x[0]-y[0])*(x[1]-y[1]))%p
    D={d(V[0],x)for x in V[1:]}
    assert len(D)==n//2 and 0 not in D and (1 in D)==(n%6==0)
    b=8-len(D)
    allpairs=list(product(D,repeat=3))
    omitted={min(tuple(sorted((a+s*j)%n for j in L))for a in range(n)for s in (1,-1))
             for L in combinations(range(n),n-h)}
    new=[]
    checks=0
    for L in sorted(omitted):
        W=[V[k]for k in range(n)if k not in L]
        assert {d(x,y)for x,y in combinations(W,2)}==D
        for (a,b0),(c,e),(f,g) in combinations(W[:2*b+3],3):
            A,B,C,E=(b0-e)%p,(a-c)%p,(b0-g)%p,(a-f)%p
            det=(A*E-B*C)%p;assert det
            inv=pow(det,-1,p)
            A=A*inv%p;B=B*inv%p;C=C*inv%p;E=E*inv%p
            for t,u,v in allpairs:
                checks+=1
                q=((E*(u-t)-B*(v-t))%p,(A*(v-t)-C*(u-t))%p)
                if q in Vset or q==O:continue
                if len({d(q,x) for x in W}-D)<=b:
                    new.append((L,q))
    print(h,n,p,len(omitted),checks,'off-circle residues',len(new),new[:8],flush=True)
if __name__=='__main__':
 for h in map(int,sys.argv[1:]):
    for n in range(h,18):saturate(h,n)
