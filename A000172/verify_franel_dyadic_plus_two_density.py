from fractions import Fraction as F
def Q(n):
    ans=0
    while n>=3:
        ans+=1; n//=3
    return ans
def rising(z,j):
    return z**j*(F(j)/(1-z)+z/(1-z)**2)
Epos=F(3,26)
z=F(1,27)
Eneg=sum((F(1,3**(3*r-Q(6*r)+1)) for r in range(1,5)),F(0))+2*rising(z,5)
x=F(1,3**9)
Apos=F(1,3**5)/(1-x)
Aneg=F(1,3)+F(18,3**4)*(4*x/(1-x)+9*x/(1-x)**2)
Bpos=F(1,3**8)/(1-x)
Bneg=F(1,3)+F(54,3**7)*(7*x/(1-x)+9*x/(1-x)**2)
g=1-(Epos+Eneg)
h=1-(Apos+Aneg)
i=1-(Bpos+Bneg)
D=g/2+(h+i)/6
for key,val in [('even',g),('t=3 mod6',h),('t=1 mod6',i),('density lower bound',D)]:
 print(key,str(val), str((val*10**9).__floor__()))
assert D>F(6431,10000)

# Small, independent Newton-minima audit, without constructing any row.
def vf(n):
    a=0
    while n:
        n//=3; a+=n
    return a
def w(n,j):
    return vf(n)-2*vf(j)-2*vf(n-j)+vf(2*n-2*j)-vf(n-2*j)
def vp(n):
    a=0
    while n%3==0:
        n//=3; a+=1
    return a
def pos(n,m0,step):
    B=w(n,0)
    return any((2*n-m)%3**((m+1)//2+1)==0
               for m in range(m0,2*B,step))
def neg(d,m0,step,loss,near):
    B=w(2*d,d)+near
    for m in range(m0,B+1,step):
        if (d+m)%3**(m-Q(2*m)+loss)==0:
            return True
    return False
def good(t):
    d=(1<<(t-1))+1; n=2*d
    if t%2==0:
        return not pos(n,3,6) and not neg(d,3,3,2,0)
    if t%6==3:
        return not pos(n,11,18) and not neg(d,4,9,0,0)
    if t%6==1:
        return d%27!=20 and not pos(n,17,18) and not neg(d,16,9,-1,1)
    return False
def exact_local_check(t):
    d=(1<<(t-1))+1; n=2*d
    a=w(n,0)
    v=[w(n,j) for j in range(a+1)]
    for e in range(1,a+1):
        u=[y+e*j for j,y in enumerate(v)]
        assert u.count(min(u))==1
    a=w(n,d)
    v=[w(n,d-j)-a for j in range(a+2)]
    for e in range(1,a+1):
        u=[y+e*j for j,y in enumerate(v)]
        if u.count(min(u))==1:
            continue
        assert e==1 and t%6 in (1,3)
        assert min(u)==0 and [s for s,z in enumerate(u) if z==0]==[0,1,2]
        if t%6==1:
            assert min(u[3:])>1
        A=(d*d*(2*d+1)*pow((d+1)//3,-1,9))%9
        B=(A*(d-1)**2*(2*d+3)*pow(2*(d+2),-1,9))%9
        if t%6==3:
            assert all((1+A*r+B*r*r)%3 for r in (1,2))
        else:
            assert (A%3,B%3)==(2,1)
            assert all((1+A*r+B*r*r)%9 for r in (2,5,8))
p=[t for t in range(7,121) if good(t)]
for t in p:
    exact_local_check(t)
print('independently checked selected rows t=7..120:',len(p))
print('first selected exponents above existing 2048-row bound:',[t for t in p if t>=11][:12])
