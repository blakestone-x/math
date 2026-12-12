from fractions import Fraction as F
from math import isqrt
S=10**55
lo=39952466709*S//10**11
hi=39952466711*S//10**11
def mul(a,b,u):
    return (a*b+(S-1 if u else 0))//S
def trap(x,upper):
    # H_n,D_(n+1), monotone recurrences rounded upper for trap, lower for escape
    h=x; d=mul(x,x,not upper)
    for n in range(1,2000001):
        if upper and h>S:return n
        if not upper and h<S and 4*d*S<(S-h)**2:return n
        h=h+d;d=mul(h,d,not upper)
    assert False
def orbit(x,N,u):
    # variables H_(j-1),D_j and their first derivatives
    h=dh=0;d=x;dd=S;w=S
    for j in range(1,N+1):
        w+=mul(d,dd,u)
        h+=d;dh+=dd
        d,dd=mul(h,d,u),mul(h,dd,u)+mul(dh,d,u)
    return h,w
def atan_interval(q,n):
    t=sum(F((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(n))
    d=F((-1)**n,(2*n+1)*q**(2*n+1))
    return min(t,t+d),max(t,t+d)
A,B=atan_interval(5,12);C,D=atan_interval(239,5)
pl,ph=16*A-4*D,16*B-4*C
N=50000
hl,wl=orbit(lo,N,False);hu,wu=orbit(hi,N,True)
# tail <= e(1-H_N) <3(1-H_N)
wl,wu=F(wl,S),F(wu+3*(S-hl),S)
cl,cu=F(lo,S)*wl/(2*ph),F(hi,S)*wu/(2*pl)
low=isqrt((cl*10**16).__floor__());high=isqrt((cu*10**16).__floor__())+1
print('Rational trap/escape steps:',trap(lo,False),trap(hi,True))
print('Certified lambda interval: (0.39952466709,0.39952466711)')
print('Certified C bounds (units 1e-8):',low,high)
assert 34040000<low<high<34045000
# Directly use the OEIS alternating addition/multiplication, vs first integral.
N=96
def plus(a,b):return [x+y for x,y in zip(a,b)]
def prod(a,b):
    return [sum(a[i]*b[n-i] for i in range(n+1)) for n in range(N+1)]
z=[0]*(N+1);x=z.copy();x[1]=1
p,q=z[:],x[:];h=z[:];d=x[:];ss=z[:]
for n in range(1,N+1):
    p,q=plus(p,q),q
    h=plus(h,d);ss=plus(ss,prod(d,d));d=prod(h,d)
    assert p==h and d==prod(p,q)
    q=d[:]
    v=[-j for j in h];v[0]+=1
    e=plus(prod(v,v),[-2*j for j in d]); rhs=[-j for j in ss];rhs[0]+=1;rhs[1]-=2
    assert e==rhs
assert h[:15]==[0,1,1,1,2,3,6,12,24,50,107,232,508,1124,2513]
print('Alternating polynomial recurrences and telescoping energy verified at 96 depths, all 97 coefficients/depth.')
