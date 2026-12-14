"""Directed rational interval certificate for the two three-interface H cap branches."""
from fractions import Fraction as Q
from math import factorial

S=10**45
N=30
BINS=2048
ceil=lambda x,y:-(-x//y)
def const(x):
    x=Q(x); n=x.numerator*S; d=x.denominator
    return n//d,ceil(n,d)
def span(a,b): return const(a)[0],const(b)[1]
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    p=[x*y for x in a for y in b]
    return min(p)//S,ceil(max(p),S)
def sq(a):
    lo,hi=a
    return (0 if lo<=0<=hi else min(lo**2,hi**2)//S),ceil(max(lo**2,hi**2),S)
def div(a,b):
    assert b[0]>0,(a,b)
    return min(S*x//y for x in a for y in b),max(ceil(S*x,y) for x in a for y in b)

def atan_bracket(d):
    z=Q(1,d); k=33
    l=sum(((-1)**j*z**(2*j+1)/Q(2*j+1) for j in range(k+1)),Q(0))
    u=l+z**(2*k+3)/Q(2*k+3)
    return l,u
a0,a1=atan_bracket(5)
b0,b1=atan_bracket(239)
PIQ=(16*a0-4*b1,16*a1-4*b0)
assert Q(157,50)<PIQ[0]<PIQ[1]<Q(22,7)
PI=span(*PIQ)

COS=[const(Q((-1)**j,factorial(2*j))) for j in range(N+1)]
SINC=[const(Q((-1)**j,factorial(2*j+1))) for j in range(N+1)]
BG=[const(Q((-1)**(j+1),factorial(2*j+1))) for j in range(1,N+1)]
FG=[const(Q((-1)**(j+1)*4**j,factorial(2*j+1))) for j in range(1,N+1)]
# Uniform on |x|<=3, use twice the first omitted absolute term;
# the ratio of each following absolute term to its predecessor is <1/2.
tail=(Q(2*3**(2*N+2),factorial(2*N+2)),
      Q(2*3**(2*N+2),factorial(2*N+3)),
      Q(2*3**(2*N),factorial(2*N+3)),
      Q(2*4**(N+1)*3**(2*N),factorial(2*N+3)))
assert Q(36,(2*N+2)*(2*N+3))<Q(1,2)
TAIL=[const(t)[1] for t in tail]
assert all(t<=10**11 for t in TAIL)
def pol(x,coefs,error):
    assert -3*S<=x[0]<=x[1]<=3*S
    z=sq(x)
    a=coefs[-1]
    for c in coefs[-2::-1]:a=add(c,mul(z,a))
    return a[0]-error,a[1]+error
def cos(x):return pol(x,COS,TAIL[0])
def sinc(x):return pol(x,SINC,TAIL[1])
def sin(x):return mul(x,sinc(x))
def tan(x):return div(sin(x),cos(x))
def B(x):
    a=mul(x,pol(x,BG,TAIL[2]))
    return div(a,mul(const(2),sq(sinc(mul(const(Q(1,2)),x)))))
def F(x):
    a=mul(x,pol(x,FG,TAIL[3]))
    return div(a,mul(const(2),sq(sinc(x))))

Q1=const(1); QH=const(Q(1,2))
P6=mul(PI,const(Q(1,6)));P3=mul(PI,const(Q(1,3)))
def capped_metrics(mode,box):
    if mode=='DD zero':
        x=mul(PI,box); qr=add(x,P6);ql=sub(x,P6)
        d=sub(tan(mul(QH,qr)),tan(mul(QH,ql)))  # wall width / height
        p=add(d,add(div(Q1,sinc(qr)),div(Q1,sinc(ql)))) # perimeter / height
        a=sub(F(qr),F(ql)) # signed area / height**2
        return d,p,a
    v=mul(PI,box);sv=sin(v);cv=cos(v)
    p=add(add(Q1,v),div(cv,sinc(sub(P6,v)))) # perimeter / wall width
    a=add(mul(QH,mul(sv,cv)),add(mul(sq(cv),B(sub(P3,add(v,v)))),mul(sq(sv),B(add(v,v)))))
    return Q1,p,a

def check():
    assert __debug__
    for mode,k in [('DD zero',2),('one DT zero',3)]:
        low={'perimeter':None,'width lower':None,'width upper':None}
        for i in range(BINS):
            x=span(Q(i,k*BINS),Q(i+1,k*BINS))
            d,p,a=capped_metrics(mode,x)
            wlo=Q(1,4) if mode=='DD zero' else Q(8,15)
            tests={'perimeter':sub(sq(p),mul(const(10*Q(4,3)**2),a)),
                   'width lower':sub(sq(d),mul(const(10*wlo**2),a))}
            if mode=='DD zero':
                tests['width upper']=sub(mul(const(10*Q(7,20)**2),a),sq(d))
            assert d[0]>0 and p[0]>0 and a[0]>0
            for key,z in tests.items():
                assert z[0]>0,(mode,key,i,z[0],z[1])
                low[key]=z[0] if low[key] is None else min(low[key],z[0])
        print(mode, BINS,'directed interval boxes:',{k:str(Q(x//(S//10**6),10**6)) for k,x in low.items() if x is not None})
    assert 2*Q(157,50)+Q(173,100)>8 and Q(173,100)**2<3
    assert Q(97,200)**2<Q(6,25)
    assert Q(3,8)*Q(103,200)**2<Q(1,10)
    assert Q(7,4)**2>3 and Q(22,7)/12+Q(7,4)/16<Q(3,8)
    assert Q(7,4)/8+Q(5,4)*Q(1,10)<Q(3,8)
    assert (2+2*Q(4,3)+7*Q(28,25)-4)/2==Q(319,75)
    assert 4*Q(157,50)/10>Q(28,25)**2
    print('uniform H perimeter > 4/3; DD=0 width strictly between 1/4 and 7/20; DT=0 width > 8/15')
    print('lone-BD and total-perimeter rational comparisons passed')


from math import isqrt
def root_closed(a):
    lo,hi=a; assert 0<=lo<=hi
    r=isqrt(lo*S); t=isqrt(hi*S)
    return r,t+int(t*t<hi*S)
def cap_DT_metrics(v):
    sv,cv=sin(v),cos(v)
    A=add(mul(const(Q(1,2)),mul(sv,cv)),add(mul(sq(cv),B(sub(imul(P6,2),imul(v,2)))),mul(sq(sv),B(imul(v,2)))))
    a=(max(A[0],S//10), min(A[1],3*S//8))
    if a[0]>a[1]: return None
    width=div(Q1,root_closed(imul(a,10)))
    k=mul(width,mul(sv,cv))
    wall_lo=mul(width,sq(sv)); wall_hi=sub(Q1,mul(width,sq(cv)))
    m= max(0,wall_lo[0]), min(S,wall_hi[1])
    if m[0]>m[1]:return None
    w=imul(v,2); q=sub(w,P6)
    c=add(const(Q(1,10)),mul(sq(k),F(w))); f=F(q)
    return width,k,m,q,c,f

def K2_quadratic(v):
    x=cap_DT_metrics(v)
    if x is None:return 'cap-wall'
    d,k,m,q,c,f=x
    z=add(mul(k,m),mul(f,sq(m)))
    if z[0]>c[1] or z[1]<c[0]:return 'K2-area'
    if f[0]<0:return d,k,m,q  # reject none with an unisolated second branch
    disc=add(sq(k),imul(mul(f,c),4))
    den=add(k,root_closed(disc))
    if den[0]<=0:return d,k,m,q
    b=div(imul(c,2),den)
    m=max(m[0],b[0]),min(m[1],b[1])
    if m[0]>m[1]:return 'K2-positive-root'
    sy=add(k,mul(m,tan(mul(q,QH))))
    if sy[0]>S or sy[1]<0:return 'K2-side-tip'
    return d,k,m,q

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run with assertions.')
    from collections import Counter
    M=4096
    kills=Counter();survive=[]
    kel=mell=llel=None
    def imul(p,n):return (n*p[0],n*p[1]) if n>=0 else (n*p[1],n*p[0])
    def hull(x,y): return y if x is None else (min(x[0],y[0]),max(x[1],y[1]))
    for i in range(M):
        v=mul(PI,span(Q(i,3*M),Q(i+1,3*M)))
        x=K2_quadratic(v)
        if isinstance(x,str):kills[x]+=1;continue
        d,k,m,q=x; survive.append(i); assert q[0]>0
        kel=hull(kel,k);mell=hull(mell,m);llel=hull(llel,div(m,sinc(q)))
    assert survive
    z=(Q(min(survive),3*M),Q(max(survive)+1,3*M))
    assert Q(1,8)<z[0]<=z[1]<Q(5,16),z
    for v,lo,hi in [(kel,Q(6,25),Q(3,10)),(mell,Q(37,100),Q(21,50)),(llel,Q(39,100),Q(27,50))]:
        print('range / 10^6:',v[0]//(S//10**6),ceil(v[1],S//10**6),'inside',lo,hi)
        assert const(lo)[1]<v[0]<=v[1]<const(hi)[0],(v,lo,hi)
    print(kills,len(survive),z)

def K2_DTco(q):
    w=add(q,P6)
    gh=sub(imul(P12,3),mul(q,QH)) # phi - pi/2
    g,h=sin(gh),cos(gh)
    b,f=B(w),F(q)
    A=sub(sub(mul(sq(g),f),mul(QH,mul(g,h))),b)
    C=sub(h,imul(mul(g,f),2))
    return g,h,neg(A),C,f,w
if __name__=='__main__':
  P12=mul(PI,const(Q(1,12)))
  for j in range(4096):
    q=mul(PI,span(Q(j,4096)-Q(1,2),Q(j+1,4096)-Q(1,2)))
    g,h,A,C,f,w=K2_DTco(q)
    assert A[0]>const(Q(1,5))[1] and A[1]<const(Q(7,10))[0],(j,A)
    assert C[0]>const(Q(2,3))[1] and C[1]<const(Q(8,5))[0],(j,C)
    k=add(f,div(sq(C),imul(A,4)))
    assert k[1]<const(Q(41,20))[0],(j,k)
  assert Q(41,20)*Q(11,50)**2<Q(1,10)
  print("K2 DT=0 concavity, slope, clearance certified on 4096 boxes.")
