from fractions import Fraction as Q
from itertools import combinations
for r in range(1,9):
    for trial in range(5):
        xs=[Q((i+1)*(i+trial+2)+1,i+trial+1) for i in range(r)]
        if len(set(xs))!=r: xs=[Q(i+1)+Q(trial,7) for i in range(r)]
        for a in range(r,r+7):
            t=a-r; A=-Q(t,4); B=-Q(1,4); L=Q(0)
            for i,x in enumerate(xs):
                p=sum(Q(1)/(x+y) for j,y in enumerate(xs) if i!=j)
                q=sum(Q(1)/(x+y)**2 for j,y in enumerate(xs) if i!=j)
                f=A/x+B*p; f2=-A/x**2-B*q
                drift=a+sum((x+y)/(x-y) for j,y in enumerate(xs) if i!=j)
                L+=2*x*(f2+f*f)+drift*f
            V=Q(t*(t-2),8)*sum(Q(1)/x for x in xs)
            V+=Q(3,8)*sum(Q(1)/(x+y) for x,y in combinations(xs,2))
            V+=Q(1,2)*sum((x*y+x*z+y*z)/((x+y)*(x+z)*(y+z)) for x,y,z in combinations(xs,3))
            assert -L==V,(r,a,trial,-L,V)
print("PASS exact rational gauge identity: 280 cases, r=1..8, a=r..r+6")
