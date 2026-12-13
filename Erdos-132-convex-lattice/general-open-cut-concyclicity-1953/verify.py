"""Auxiliary exact checks. The universal arguments are in theorem.md."""
from fractions import Fraction as F
from itertools import combinations,product

# Independently enumerate monotone partial matches and bad index strides.
tests=0
for u in range(3,10):
    for m in range(u):
        for seq in combinations(range(1,u),m):
            for order in (seq,seq[::-1]):
                steps=[set(range(min(x,y),max(x,y))) for x,y in zip(order,order[1:])]
                assert sum(map(len,steps))<=u-2
                assert 6*sum(len(d)>=6 for d in steps)<=u-2
                for j in range(1,u-1):
                    assert sum(j in d for d in steps)<=1
                tests+=1
print("monotone chord matching tests:",tests)

# All subsets of good 4-window starts for representative short lengths.
tests=0
for v in range(4,17):
    for flags in product((0,1),repeat=v-3):
        if not any(flags): continue
        covered={j for i,f in enumerate(flags) if f for j in range(i,i+3)}
        assert v-1-len(covered)<=flags.count(0)
        tests+=1
print("stride-cover tests:",tests)

# Rational trigonometric identities at both signs of every retained index jump.
def mul(x,y):
    a,b=x
    c,d=y
    return a*c-b*d,a*d+b*c
tests=0
for num in (2,3,5,7,11):
    D=1+num*num
    ct,st=F(num*num-1,D),F(2*num,D)
    for e in (-5,-4,-3,-2,-1,1,2,3,4,5):
        ce,se=1,0
        for _ in range(abs(e)):
            ce,se=mul((ce,se),(ct,st if e>0 else -st))
        assert se and ce*ce+se*se==1 and st
        for b in (F(1,2),F(1),F(7,3)):
            a=(1-b*b)/2
            v1,v2=a,a*(ce-1)/se
            m11,m21,m22=b,b*(ce-ct)/se,b*st/se
            assert m11*m22
            assert ((v1*m11+v2*m21,v2*m22)==(0,0))==(b==1)
            for r in range(-7,8):
                x,y=F(1-r*r,1+r*r),F(2*r,1+r*r)
                cv,sv=v1+m11*x,v2+m21*x+m22*y
                assert cv==a+b*x and cv*ce-sv*se==a+b*(ct*x-st*y)
                tests+=1
print("signed harmonic identity tests:",tests)

for s in range(100):
    for u in range(56*s+94,56*s+98):
        assert u//2-1>22*s+6
        keep=F(u-1)-2-4*s-(6*s+1)-3*(6*s+1)-F(u-2,2)
        assert keep==F(u,2)-28*s-6 and keep>=41
for w in range(2,202):
    for n in range(57*w+301,57*w+305):
        b=n-w
        u=1+(b-1)//2
        assert u==(b+1)//2
        assert (n//2-1)*(n+1)+1<=n*(n-1)//2<(n//2)*(n+1)+1
        s=n//2-u+1
        assert s==(w-(b%2))//2+1
        assert s<=w//2+1 and u>=56*s+94
print("angle-size threshold and cut parity checks: PASS")
