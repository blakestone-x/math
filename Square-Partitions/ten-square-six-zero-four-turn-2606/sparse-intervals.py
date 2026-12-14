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


from fractions import Fraction as R
from collections import Counter
def imul(a,n):return (n*a[0],n*a[1]) if n>=0 else (n*a[1],n*a[0])
def inter(a,b):
    z=max(a[0],b[0]),min(a[1],b[1])
    return z if z[0]<=z[1] else None
def isum(a):return (sum(x[0]for x in a),sum(x[1]for x in a))
def tests_per(p,a,threshold):
    return sub(sq(p),mul(const(10*threshold**2),a))
M=const(-1);Z=const(0)
def HH(name,box):
    mode='DD zero' if name=='HDD' else 'one DT zero'
    d,p,a=capped_metrics(mode,box[0]); interior=sub(p,d)
    if mode=='DD zero':
        return [tests_per(p,a,R(4,3)),tests_per(interior,a,R(1)),tests_per(d,a,R(1,4)),
                sub(Q1,mul(const(10*R(11,40)**2),a)),sub(mul(const(10*R(53,100)**2),a),Q1)]
    return [tests_per(p,a,R(137,100)),tests_per(interior,a,R(5,6)),tests_per(d,a,R(8,15))]

def JJ(name,box):
    rules={'JAA':(2,4,R(178,100),R(95,100),R(4,5)),
           'JBS60':(2,2,R(139,100),R(93,100),R(4,9)),
           'JBS120':(4,4,R(198,100),R(115,100),R(4,5))}
    nu,delta,lp,li,lw=rules[name]
    q=mul(PI,box[0]);U=sub(imul(P6,nu),mul(QH,q));L=sub(U,imul(P6,delta));si=sin(imul(P6,delta))
    cU=inter(div(cos(L),si),(0,2*S));cL=inter(div(cos(U),si),(0,2*S))
    if cU is None or cL is None:return None
    a=add(mul(QH,mul(si,mul(cU,cL))),mul(B(q),sub(sq(cL),sq(cU))))
    if a[1]<=0:return None
    L=div(add(cU,cL),sinc(mul(QH,q)));P=add(Q1,L)
    return [tests_per(P,a,lp),tests_per(L,a,li),tests_per(Q1,a,lw)]

def KK(name,box):
    q=mul(PI,box[0]);r=box[1];s=sub(Q1,r)
    w=add(q,P6);phi=mul(QH,q)
    if name=='KBS':phi=add(phi,P3)
    psi=mul(QH,w)
    m=mul(r,cos(phi));n=mul(s,cos(psi))
    u=mul(r,sin(phi));v=mul(s,sin(psi))
    g=add(n,u);h=sub(m,v)
    P=[inter(x,(0,4*S))for x in (m,n,g,h)]
    if any(x is None for x in P):return None
    m,n,g,h=P
    a=add(add(mul(m,n),mul(QH,sub(mul(m,u),mul(n,v)))),sub(mul(sq(r),B(q)),mul(sq(s),B(w))))
    if a[1]<=0:return None
    L=add(div(r,sinc(mul(QH,q))),div(s,sinc(psi)));per=isum([g,h,L])
    return [tests_per(per,a,R(63,50))]

def II(name,box):
    if name=='Ibal':
        X=mul(PI,box[0]);Y=mul(PI,box[1]);W=inter(sub(PI,add(X,Y)),(0,imul(P6,4)[1]))
        if W is None:return None
        t=[imul(sub(u,P3),2)for u in (X,Y,W)]
        ch=[inter(sin(u),(0,S))for u in (X,Y,W)]
        if any(x is None for x in ch):return None
        area=mul(QH,mul(ch[0],mul(ch[1],ch[2])));floor=R(7,5)
    else:
        sep=mul(PI,box[0]);r=box[1];dr=sub(Q1,r)
        U=inter(mul(r,sep),(0,P3[1]));W=inter(mul(dr,sep),(0,imul(P6,4)[1]))
        if U is None or W is None:return None
        t=[imul(U,2),imul(sub(W,P3),2),imul(sub(P3,sep),2)]
        ch=[mul(r,sinc(U)),mul(dr,sinc(W)),sinc(sep)]
        area=mul(mul(QH,sep),mul(ch[0],mul(ch[1],ch[2])));floor=R(153,100)
    t=[inter(x,(-imul(P6,4)[1],imul(P6,4)[1]))for x in t]
    if any(x is None for x in t):return None
    p=isum([div(c,sinc(mul(QH,x)))for c,x in zip(ch,t)])
    area=add(area,isum([mul(sq(c),B(x))for c,x in zip(ch,t)]))
    if area[1]<=0:return None
    return [tests_per(p,area,floor)]

def cover_spans():
    cases=[
      ('HDD',HH,[(0,R(1,2))]),('HDT',HH,[(0,R(1,3))]),
      ('JAA',JJ,[(R(-1,3),R(1,3))]),('JBS60',JJ,[(R(-1,3),R(2,3))]),('JBS120',JJ,[(R(1,3),R(2,3))]),
      ('KBD',KK,[(R(-2,3),R(1,2)),(0,1)]),('KBS',KK,[(R(-2,3),R(1,3)),(0,1)]),
      ('Ibal',II,[(0,R(2,3)),(0,R(2,3))]),('Icusp',II,[(0,R(2,3)),(0,1)])]
    for name,fn,box in cases:
        stack=[(tuple(span(a,b)for a,b in box),0)]
        good=skip=depth=0; margins=None
        while stack:
            X,d=stack.pop();z=fn(name,X);depth=max(depth,d)
            if z is None:skip+=1;continue
            if all(a[0]>0 for a in z):
                good+=1
                v=[a[0]for a in z];margins=v if margins is None else [min(a,b)for a,b in zip(v,margins)]
                continue
            assert d<27,(name,d,X,z)
            i=max(range(len(X)),key=lambda i:X[i][1]-X[i][0])
            a,b=X[i];c=(a+b)//2
            u=list(X);u[i]=(c,b);stack.append((tuple(u),d+1))
            u=list(X);u[i]=(a,c);stack.append((tuple(u),d+1))
        assert margins is not None
        print(name,good,skip,depth,[x//(S//10**8)for x in margins],flush=True)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run with assertions.')
    cover_spans()
