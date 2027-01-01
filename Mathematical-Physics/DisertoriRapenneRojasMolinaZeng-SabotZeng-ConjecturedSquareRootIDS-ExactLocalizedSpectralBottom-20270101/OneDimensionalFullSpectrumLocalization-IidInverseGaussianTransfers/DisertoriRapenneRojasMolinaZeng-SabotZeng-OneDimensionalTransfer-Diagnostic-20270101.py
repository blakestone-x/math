from fractions import Fraction as F
from itertools import product

tests=0
for i,j,k,l in product(range(1,8),range(1,6),range(1,5),range(-3,6)):
    a,ap,e,u,up=F(i,j),F(k,i),F(l,3),F(j,k),F(-k,j)
    v=u/ap-up
    nxt=(a+1/ap-e)*u-up
    nxtv=nxt/a-u
    assert (a-e)*u+v==nxt
    assert (v-e*u)/a==nxtv
    tests+=1
print("PASS",tests,"exact rational transfer/gauge/recurrence cases")

n=0
for length in range(1,7):
    for a in product([F(1,2),F(1),F(3,2)],repeat=length+1):
        for e in [F(-1),F(0),F(2,3),F(2),F(5)]:
            diag=[a[i+1]+1/a[i]-e for i in range(length)]
            u=[F(0),F(1)]
            for d in diag:
                u.append(d*u[-1]-u[-2])
            if u[-1]==0:
                continue
            col=[u[i+1]/u[-1] for i in range(length)]
            for i in range(length):
                residual=diag[i]*col[i]-(col[i-1] if i else 0)-(col[i+1] if i+1<length else 0)
                assert residual==int(i==length-1)
            n+=1
print("PASS",n,"exact rational endpoint Green columns")
