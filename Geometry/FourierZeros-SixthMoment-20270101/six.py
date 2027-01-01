"""Outward interval calculation for a possible competitor at the dodecagon.
All comparisons use integer endpoints. Run with Python 3.10+ and assertions.
"""
import sys
from pathlib import Path
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/
    'FourierZeros-GlobalLocalization-20270101'))
from weighted import *
if not __debug__:
    raise SystemExit('Run with assertions enabled.')

# Inputs from the global result, rounded outwards.
X0=(0,72,353,485,618)
Y0=(1082,126250,16000000,30680000,990)
A=[I(0)]+[a(j) for j in range(1,161)]
inv=[0]+[4*j*j-1 for j in range(1,161)]
def nano(x):return I(x)/10**9
def pos(x):
    return Box(max(0,x.a),max(0,x.b))
def meet(x,y):return upper(x if x.b<=y.b else y)
def data():
    h=nano(Y0[3])
    below((3-2*h)/(1-h)**2*nano(Y0[1]),401,10**6)
    u=zero_to(dec(401))
    e=[None]+[envelope(j,u,h)for j in range(1,7)]
    y=1/(1-h)**2
    tails=[I(0)]*7
    for j in (4,5,6):
        below(z*y/((4*j+1)*(4*j+2)),1,2)
        tails[j]=4*y*(z*y)**(2*j)/factorial(4*j)/(2*j+1)
    return e,tails
E,tails=data()

# For the m=6 analogue of weights in weighted.py. Shrinking x is allowed.
strata=[X0[1:],(56,220,325,480),(40,180,260,350),(30,125,180,260),
        (22,90,140,200),(18,75,110,150),(13,60,85,125),(10,50,70,100)]
def descrip(x):
    i=max(i for i,row in enumerate(strata)if
          all(x[j].b*10**6<=row[j-1]*S for j in range(1,5)))
    return i,(units(x[5]*99)+4999)//5000

def pivot(B):
    # Eliminate all but element 0. Return the last pivot interval.
    while len(B)>1:
        t=B[-1][-1]
        above(t,0)
        B=[[B[i][j]-B[i][-1]*B[-1][j]/t for j in range(len(B)-1)]
           for i in range(len(B)-1)]
    return B[0][0]

@lru_cache(None)
def table(i,b):
    x=list(map(dec,[0]+list(strata[i])))+[I(b)/(200*99)]
    assert len(x)==6
    U=[x[j]*inv[j]for j in range(6)]
    d=A[6:12]
    L=(I(1008)*A[7]/1000)**2
    D=[[(I(0) if not i else L)-d[i]**2 if i==j else
        -(L+d[i]*d[j])*U[abs(i-j)] for j in range(6)] for i in range(6)]
    J=upper(-pivot(D))+I(1)/10**30
    D[0][0]+=J
    pd(D)
    above(J-L,0)
    G=upper(gram(x,6))
    def norm(r):
        # A positive comparison vector gives a weighted row-sum bound.
        v=[I(1)]*6
        e=[A[6*r+j]/A[6*r] for j in range(6)]
        B=[[e[i] if i==j else e[i]*U[abs(i-j)] for j in range(6)]for i in range(6)]
        for _ in range(24):
            w=[sum(c*s for c,s in zip(row,v))for row in B]
            f=largest(*(z/s for z,s in zip(w,v)))
            v=list(map(upper,w))
        return meet(f,G)
    f={r:norm(r) if r<=5 else G for r in range(2,21)}
    H=largest(G,I(1008)/1000,J.sqrt()/A[6])
    tail=H**2*A[6]**2/(3*20**3)
    V=2*tail
    C=6*kernel(12)[0]*tail
    terms=[]
    for r,r0 in f.items():
        d=r0*A[6*r]
        V+=2*d*d
        w=A[6*r+6]
        terms.append((upper(12*d*w),upper(A[6*r+8]/w)))
        C+=6*d*sum(g*A[6*s]*a(6*(r+s))for s,g in f.items())
    return J,L,upper(V),upper(C),terms

@lru_cache(None)
def high(i,b,s):
    J,L,V,P,terms=table(i,b)
    sq=Box(s,s)**2
    U,D=J*sq,L*(1-sq)
    V+=2*(U+D)
    P+=6*(U*A[12]+D*A[14])
    P+=sum(c*(U+D*e).sqrt()for c,e in terms)
    return upper(V),upper(P)

@lru_cache(None)
def cp(shift):
    return 2*sum(A[j]*A[j+shift] for j in range(42,151,6))+2*A[6]**2/(3*25**3)

def convolve(x,G,j,start=1):
    v=G*cp(j)
    for r in range(start,7):
        n=6*r
        v+=2*meet(G*A[n]*A[n+j],sum(x[i]*x[i+j]for i in range(n,n+6)))
    return upper(v)

def full(x,G,j):
    t=sum(x[i]*x[j-i]for i in range(1,j))
    return upper(t+2*sum(x[i]*x[i+j] for i in range(1,6))+convolve(x,G,j))

def improved5(x,G,u,v):
    g=gram(x,5)
    p=x[6]*A[11]
    t=x[5]*99
    m=A[7]*A[12]
    c=1-(A[11]*A[16]/m)**2
    above(c,0)
    B=(g*sum((A[6+j]*A[11+j]*x[j]*inv[j])**2 for j in range(1,6))).sqrt()
    return upper(2*(v*(p*t+B)+((p**2/c+g*m*m)*g*(1-u*u)).sqrt())+convolve(x,G,5,2))

def near(x,u,v):
    d=(1-u*u).sqrt()
    q=[x[j]*inv[j]for j in range(6)]
    for j in range(1,6):
        for r in range(1,8):
            n=6*r+j
            b=q[j]+r*d
            if r==1:b=v*q[j]+d
            c=(r+1)*q[j]+r*q[6-j]+r*(r+1)*(1-u)
            x[n]=smallest(x[n],A[n]*b,A[n]*c)

@lru_cache(None)
def rg(m):
    return [(c[0], [upper(absbox(t))*inv[j]for j,t in enumerate(c)]) for c in
            (poly(m,0),poly(m,1))]
def update_range(x,l,h):
    for m in (5,6,7):
        (c0,c),(d0,d)=rg(m)
        h=meet(h,1-c0+sum(c[j]*x[j]for j in range(1,m)))
        l=meet(l,d0-1+sum(d[j]*x[j]for j in range(1,m)))
    return l,h

def attempt(t,u,N=15,floor=I(0),detail=False):
    # t=|mu[5]| and u=|mu[6]| are intervals.
    x=list(map(dec,X0))+A[5:]
    x[5]=upper(A[5]*t)
    x[6]=upper(A[6]*u)
    y5=A[5]*t
    y6=A[6]*u
    T,W,l,h,P=map(nano,Y0)
    a0,b0=lower(u),upper(u)
    for it in range(N):
        near(x,a0,b0)
        l,h=update_range(x,l,h)
        assert h.a>=l.b
        G=upper(gram(x,6))
        W0,P0=high(*descrip(x),b0.b)
        W=meet(W,W0+2*sum(q*q for q in x[1:6]))
        if W.b<(2*(y5*y5+y6*y6)).a:return 'variance'
        V=upper((h-l)*P+l*h*W)
        D=upper((W*V).sqrt())
        R=[None]+[upper(absbox(q)*D+r*V)for c,b,q,r in E[1:]]
        H=lower(2*E[6][0]*pos(y6-E[6][1]*full(x,G,6)-R[6])-tails[6])
        if T.b<(H+floor).a:return 'six'
        s=[None]
        for j in range(1,6):
            K=meet(T-floor,(T-floor+tails[j])/2) if j>=4 else T-floor
            s.append(upper(K/E[j][0]+R[j]))
        z5=(s[5]-y5)/E[5][1]
        q5=meet(convolve(x,G,5),improved5(x,G,a0,b0))
        l5=sum(x[i]*x[5-i]for i in range(1,5))+2*sum(x[i]*x[5+i]for i in range(1,5))
        if (z5+q5+l5+2*x[5]*x[10]).b<0:return 'five'
        p=6*largest(*(sum(x[j+i]*(2 if i+j<=4 else 1)for i in range(1,5))for j in range(1,5)))
        cost=I(0)
        for j in range(1,5):
            w=6/E[j][1]
            above(w-p,0)
            cost+=w*w*s[j]**2/(4*(w-p))
        cross5=6*y5*(meet(q5,z5+l5)+x[5]*x[10])
        P=meet(P,P0+cost+cross5)
        P=pos(P)
        T=meet(T,new_mean(W,l,h,P))
        if T.b<floor.a or T.b<(H+floor).a:return 'mean'
        if detail:print(it,*(units(t*1000) for t in (T,H,P,W,l,h,*x[1:6])))
        x[1:5]=[meet(x[j],s[j]+E[j][1]*full(x,G,j))for j in range(1,5)]
        if t.a>(3*x[1]+(2*(1-a0)).sqrt()).b:return 'moments'
    return x,T,W,l,h,P
