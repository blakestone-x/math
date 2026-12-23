from math import comb, factorial
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 100
# det(I-z K_m) = sum (-1)^j binom(m+j,2j) z^j.
T=[[0]*(2*N+4) for _ in range(N+1)]
for m in range(1,2*N+4):
    e=[(-1)**j*comb(m+j,2*j) for j in range(min(m,N)+1)]
    for n in range(1,N+1):
        T[n][m]=-sum(e[j]*T[n-j][m] for j in range(1,min(n-1,m)+1))-(n*e[n] if n<=m else 0)
def ehr(n):
    d=2*n+2; D=factorial(d)
    y=[];s=z=0
    for m in range(1,d+2):
        s+=T[n][m];z+=s;y.append(z)
    c=[0]*(d+1);f=[1];fac=1
    for j in range(d+1):
        w=y[0]*(D//fac)
        for i,v in enumerate(f):c[i]+=v*w
        y=[b-a for a,b in zip(y,y[1:])]
        f=[-j*f[0]]+[f[i-1]-j*f[i] for i in range(1,len(f))]+[f[-1]]
        fac*=j+1
    return c,D
for n in range(3,N+1):
    c,D=ehr(n)
    actual={i for i,v in enumerate(c) if v<0}
    expect={i for i in range(1,2*n-24) if i%4 in ((2,3) if n%2==0 else (0,1))}
    assert actual==expect and all(c), (n,sorted(actual-expect),sorted(expect-actual))
    if n%10==0:print('PASS through',n,flush=True)
else:print('ALL PASS',N)
# Exact verification of all finite coefficient signs and rational majorants.
from fractions import Fraction as F
B=[F(1)]
for j in range(1,27):
    B.append(-sum(comb(j+1,i)*B[i] for i in range(j))/F(j+1))
def bp(j,x):return sum(comb(j,i)*B[i]*x**(j-i) for i in range(j+1))
q=[]
for h in range(27):
    Q=(F(5,2)*h*bp(h-1,F(5,2)) if h else 0)+(1-h)*bp(h,F(5,2))
    assert Q>0
    q.append(Q*(F(44,7))**h/factorial(h))
U=[0,72,200,1100,4100,12600,30000,53000]
for k in range(1,8):
    assert max(q[max(0,27-2*k):])<U[k]
assert max(q)<66000
for d,cap in [(27,6),(28,3)]:
    a=4*F(22,7)**2*(2*F(22,7)**(d-2)+(3*F(22,7))**(d-2))/factorial(d-2)
    assert a<cap
assert 10*F(157,50)*(1-F(1,2**26))-6>25
assert 2*(1-F(1,2**28))-F(3,27)>F(9,5)
x=F(5,24)
bound=F(101,100)*sum(F(U[k],25)*x**k/factorial(k) for k in range(1,8))+2*F(66000,25)*x**8/factorial(8)/(1-x/9)
assert bound<1
print('Exact small Bernoulli signs, upper majorants and domination bound PASS:',bound,float(bound))
