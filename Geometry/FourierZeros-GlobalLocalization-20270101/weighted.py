"""Five-term blocks with a bound on the first coefficient."""
from refine import *
from harmonics import polynomial,lam

def pd(A):
    # Schur complements without pivoting, for real symmetric matrices.
    while A:
        t=A[0][0]
        above(t,0)
        A=[[A[i][j]-A[i][0]*A[0][j]/t for j in range(1,len(A))]
            for i in range(1,len(A))]

def weights(m,x,f0,f1,others):
    U=[I(0)]+[x[j]/a(j)for j in range(1,m)]
    d=[a(m+j)for j in range(m)]
    L=(d[1]*f1)**2
    J=(d[0]*f0)**2
    above(J-L,0)
    pd([[(J if i==0 else L)-d[i]**2 if i==j else
         -(L+d[i]*d[j])*U[abs(i-j)] for j in range(m)] for i in range(m)])
    for r,f in enumerate(others,2):
        pd([[f*a(m*r)/a(m*r+i)-1 if i==j else -U[abs(i-j)]
             for j in range(m)] for i in range(m)])
    return J,L

def weighted(m,x,t,f0,f1,others):
    J,L=weights(m,x,f0,f1,others)
    G=largest(f0,f1,gram(x,m),*others)
    assert 0<=t.a and t.b<=S
    U=J*t*t
    D=L*(1-t*t)
    V=2*(U+D)
    P=6*(U*a(2*m)+D*a(2*m+2))
    last=len(others)+1
    tail=G**2*a(m)**2/(3*last**3)
    V+=2*tail
    P+=6*kernel(2*m)[0]*tail
    for r,f in enumerate(others,2):
        d=f*a(m*r)
        V+=2*d*d
        w=a(m*r+m)
        P+=12*d*w*(U+D*a(m*r+m+2)/w).sqrt()
        P+=6*d*sum(g*a(m*s)*a(m*(r+s)) for s,g in enumerate(others,2))
    return upper(V),upper(P)

def mean_bounds():
    h=dec(39000)
    u=zero_to(dec(1000))
    R=I(2)/5
    cost=sum(absbox(mean_cf(l,u))*h**(l-4)for l in range(4,19))
    cost+=2000*h**15/R**19/(1-h/R)
    below(cost,76,10)
    co=polynomial(0,2)[:]
    co[0]-=3*lam
    co[1]+=3*lam
    v=I(0)
    for x in reversed(co[1:]):v=x+v*u
    below(co[0]+Box(-1,1),1,10**5)
    below(v,-295,100)
    above(I(295)/100*(3+I(4)/100)/(I(102)/100)**2/(I(1001)/1000),85,10)
    below((3-2*h)/(1-h)**2*dec(249),1,1000)

def new_mean(W,l,h,P):
    dep=I(1)/10**5+I(76)/10*l*h
    penalty=dep**2/34
    if (17*W).b<=dep.a:penalty=W*dep-I(85)/10*W**2
    return -I(1318)/10**9+penalty+(I(1972)/1000+I(76)/10*(h-l))*P

def initial():
    x=[I(0)]+[dec(t)for t in [126,476,680,1200]]+[a(j)for j in range(5,16)]
    return x,dec(6),dec(249),dec(20000),dec(39000),I(2711)/10**9

def use_weights(x,m):
    assert m==5
    u=smallest(I(1),x[5]*99)
    return weighted(m,x,u,dec(1008000),dec(1012000),
              [dec(1022000)]*4+[dec(1110000)]*15)

def tighten():
    mean_bounds()
    v=initial()
    for j in range(16):
        v=contract(v,5,use_weights,new_mean)
        summary(v)
    return v

if __name__=="__main__":
    tighten()
    print("PASS")

