"""Independent interval checks for the directional 7/2 certificate.

Run python3 recheck.py with assertions enabled. This auxiliary script
uses the analytic reductions of seven.md. The linear chord bound is
still valid at 1/5000 because 298/5000 < 1/9. Compact chord boxes use
parameters reduced by 1e-6 to make the slack explicit. The integration
uses the original parameters and an alternate 1/900 partition.

All box endpoints and parameters have scale S. For z = 1/(1+E),
0 < z0 <= z <= 1, put f=A+(1-A)z and g=C+(1-C)z. The quadratic
aa*f*g + cc*f - bb*g must be positive. With z=(z0+t)/(1+t) and
denominators cleared its coefficients are left, mixed, right up to
fixed powers of S. Check endpoints and the interior minimum when
mixed < 0. This avoids interval differentiation or floating-point
stationary points.

The lower gamma bound uses gamma(s,p,x) =
s(p-x)+(1-s) max(0,p-x-x/s) before rounding. The analytic estimates
on noncompact tails and all physical and asymptotic arguments are
outside this script.
"""
from functools import lru_cache
from math import isqrt
from fractions import Fraction as F
if not __debug__: raise RuntimeError("Enable assertions")
S=10**20
Z=S*S
EPS=S//10**6
def ceil(a,b):return -(-a//b)
@lru_cache(250000)
def expneg(u):
    assert 0<=u<=448*Z
    # Argument <=448/1024. The Taylor remainder costs <1 unit.
    term=total=S
    for i in range(1,23):
        term=(term*u)//(1024*i*Z)
        total+=term if i%2==0 else -term
    # each term err at most 2 units, Taylor residual below one unit
    a,b=total-50,min(S,total+50)
    for i in range(10):a,b=a*a//S,ceil(b*b,S)
    return a,b
def parameters(n):
    v=n*S//100
    a=2*S//5+v//25
    b=max(5001*S//10000,a-S//25) if n<=415 else a
    e=expneg(v*S)[0]
    return a,b,e*S//(S+e)
def gamma(a,p,x):return (a*(p-x)+(S-a)*max(0,p-x-ceil(x*S,a)))//S
def check(a,b,z,p,q,x,y,m,n):
    r=a if Z>q*(535*S//1000) and Z<p*(845*S//1000) else b
    s=a if (p-y)*S>p*(535*S//1000) and (q-x)*S<q*(845*S//1000) else b
    al=r+(S-r)*max(0,S+r-q)//r
    ga=gamma(s,p,y)
    be=q-gamma(s,q,y)
    A=expneg(x*m)[1]
    C=expneg(p*m)[1]
    B=expneg(n*S)[0]
    f=A*S+(S-A)*z
    g=C*S+(S-C)*z
    aa=al*(S-B)
    bb=be*(A-B)
    cc=ga*max(0,B-C)
    left=aa*f*g+Z*(cc*f-bb*g)
    right=aa-bb+cc
    mixed=aa*(f+g)+cc*(f+Z)-bb*(g+Z)
    return left>0 and right>0 and (mixed>=0 or 4*left*right>mixed*mixed)
def run(n):
    a,b,z=parameters(n)
    stack=[(S,7*S,S//4,S,S//5000,64*S)]
    leaves=0
    while stack:
        box=stack.pop()
        p,q,x,y,m,n=box
        if check(a-EPS,b-EPS,z,*box):
            leaves+=1
            continue
        gaps=[(q-p)*m,(y-x)*m,(n-m)*S]
        i=2*gaps.index(max(gaps))
        l,h=box[i:i+2]
        u=isqrt(l*h) if i==4 and h>2*l else (l+h)//2
        assert l<u<h,box
        stack+=[box[:i]+(l,u)+box[i+2:],box[:i]+(u,h)+box[i+2:]]
    return leaves
def weight(n,idx):
    a,b=expneg(n*Z//100)
    v=F(n,100)
    e=F([a,b][idx],S)
    return v**3*e/(1+e)**2
def integrate(n):
    a,b,_=parameters(n)
    a,b=F(a,S),F(b,S)
    k=2*(1+a*a)/(1-a*a)
    if a==b:return k
    L,H=F('0.534'),F('0.846')
    R=1/(1-a)
    N=R-1
    e=1/(N*R)
    assert e==(1-a)**2/a
    def w(j,t):
        M=1+(1/j-1)*t
        if t<j/(1+j):return j*max(0,M)**2/4
        return t*(1-t)
    # reflection W(1-t)=W(t) enables one-sided calculation
    grid=900
    points=0
    for i in range(-grid,34*grid//100):
        t=F(i,grid)
        u=F(i+1,grid)
        hot=w(a,t)
        base=w(b,u)
        D=u*(1-u)/2
        B0=1+e*t*(1-t)
        B1=1+2*e*D
        for right in (True,False):
            if not right and i<-7*grid//10:continue
            p0,p1=(t,u) if right else (1-u,1-t)
            Z0=1+e*p0
            fixed=(B1*((1-L) if right else H))**2/(4*Z0)
            path=D+max(abs(c*B-p) for c in (1-H,1-L) for B in (B0,B1) for p in (p0,p1))**2/(4*Z0)
            if right:
                m=max(0,(1-L)*(1-t)-L*N)
                M0=t+a*(1-t)
                M1=u+a*(1-u)
                first=M1**2/(4*a)-a*max(0,M0/(2*a)-m)**2
                second=D+a*(1-t)**2/4-a*max(0,(1-u)/2-m)**2
            else:
                M=1+(1/a-1)*u
                first=a*M**2/4-max(0,H*t+(1-H)*R-a*M/2)**2/a
                second=D+a*(1-t)**2/4-max(0,(1-H)*(R-u)-a*(1-t)/2)**2/a
            points+=max(0,(hot-max(base,fixed,path,first,second))*10**15//1)
    return k-F(12*points,grid*10**15)
if __name__=='__main__':
    reference=weight(325,0)
    assert F(38,3)*weight(700,1)/reference<F(7,2)
    assert 298*9<5000
    grid=[0,*range(340,421,5),430,440,460,480,500,600,700]
    total=0
    for n,m in zip(grid[1:],grid):
        leaves=run(n)
        total+=leaves
        b=integrate(n)*(weight(m,1)/reference if m else 1)
        assert b<F(7,2), n
        print(n,'leaves',leaves,'weighted',float(b),flush=True)
    print('total terminal chord boxes',total)
