"""Finite rational diagnostics for Theorems 2--3, not a proof."""
from fractions import Fraction as F
from math import factorial, prod

def compositions(q, d):
    if d == 1:
        yield (q,)
        return
    for x in range(q+1):
        for a in compositions(q-x,d-1):
            yield (x,)+a

def matrix(indices, a, d):
    b=-a/(d-1); c=(1-a)/(d-1)
    out={}
    for x in indices:
        out[x,x]=a*sum(i*(2*i-1) for i in x)+8*b*sum(
            x[i]*x[j] for i in range(d) for j in range(i+1,d))
        for i in range(d):
            if x[i]==0:
                continue
            for j in range(d):
                if i==j:
                    continue
                y=list(x); y[i]-=1; y[j]+=1
                out[x,tuple(y)]=c*x[i]*(2*x[i]-1)
    return out

def run():
    checks=0; cases=0; matrices=0; curvatures=0
    for d in range(2,8):
        for q in range(1,7):
            cases+=1
            indices=list(compositions(q,d)); a0=F(1,d+2)
            v={x:F(factorial(q),prod(factorial(i) for i in x)) for x in indices}
            G={x:F(prod(factorial(2*i) for i in x),2**q) for x in indices}
            m={x:G[x]*v[x] for x in indices}
            lam=F(q*(2*q+d),d+2); norm=sum(v[x]*m[x] for x in indices)
            for a in [F(0),a0,F(1,2),F(3,13)]:
                matrices+=1
                T=matrix(indices,a,d)
                for (x,y),z in T.items():
                    assert z/G[x]==T.get((y,x),0)/G[y]
                    checks+=1
                left={x:F(0) for x in indices}
                for (x,y),z in T.items():
                    left[y]+=v[x]*z
                assert sum(left[x]*m[x] for x in indices)==lam*norm
                assert (left=={x:lam*v[x] for x in indices})==(q==1 or a==a0)
            if q>=2:
                T0=matrix(indices,F(0),d); T1=matrix(indices,F(1),d)
                DV={x:F(0) for x in indices}
                for x,y in T0:
                    DV[y]+=v[x]*(T1[x,y]-T0[x,y])
                gap=F(2*(d+1),d-1)
                coef=sum(G[x]*DV[x]**2 for x in indices)/norm/gap
                assert coef==F(12*q*(q-1)*(d+2*q)*(d+2*q+2),(d+1)*(d+4)*(d+6))
                curvatures+=1
    print(f"PASS {checks} exact sparse detailed-balance entries; {cases} degree/dimension pairs; {matrices} parameter matrices; {curvatures} curvature coefficients")

if __name__=="__main__":
    run()
