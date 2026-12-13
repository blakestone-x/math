"""Exact orbit data, finite cover input and inequalities used in the bijection."""
from pathlib import Path
from functools import cache
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from geometry import (old, S, G, E, T, A, PERM, CONTACTS, FACETS, R, g, M9, M8,
                      B9, B8, dot, mul, inverse, polytope, cost, perm, undo,
                      transition, basis, rhs, slacks, shifts, check)

H = 23324
L = 36000
STEP = 3000
C9 = tuple(x//8 for x in B9)
C8 = tuple(x//8 for x in B8)
ORDINARY = tuple(i for i in range(30) if i not in S)
DELTA = {0:(0,)*8, 2:(0,)*8, 3:(3,)+(0,)*7, 13:(-3,-3,6)+(0,)*5}
SPARE = (-1,0,0,-1,0,0,1,-1)
EXCLUDE = (-1,-1,-1,-1,-1,0,0,-1,0)

def add(a,b,k=1):
    return tuple(x+k*y for x,y in zip(a,b,strict=True))

def err(h,B,A=A,scale=G):
    return tuple(tuple(scale*x-h*y for x,y in zip(b,a)) for b,a in zip(B,A))

def mass(W):
    return sum(abs(x) for col in W for x in col)

def primary():
    """Match all old rows after the translation, including the affine constant."""
    check(old.START==H and G==8*L)
    for i in range(600):
        j=old.model(i)
        check((j==1)==(i%30 in S) and (j==1 or j in PERM))
    for j,delta in DELTA.items():
        U=transition(j)
        check(inverse(U)[0]==1)
        C=old.slope(j)
        check(old.period(j)==L and old.oldperiod(j)==STEP)
        check(all(10*a[i]>=3*L and max(map(abs,a))<=L and
                  not any(a[i+1:]) and a[i]*8==A[i][i] for i,a in enumerate(C)))
        check(add(perm(tuple(8*x for x in old.E[j]),j,0),mul(A,delta))==E)
        rows,_=old.system(j)
        check(len(rows)==len(CONTACTS)==9)
        for (z,u),(z0,s,u0) in zip(CONTACTS,rows):
            check(mul(U,add(z,delta))==z0)
            for i in range(10):
                x=tuple(int(i==k) for k in range(9))
                check(undo(perm(x,j,1),j,1)==x)
                check(dot(u,perm(x,j,1))-u[8]==dot(u0,x)-u0[8])
    check(all(z[-1]<=1 and u[8] in (0,1) for z,u in CONTACTS+FACETS))
    check(all(x%8==0 for x in B9+B8))
    check(all(10*a[i]>=3*G and max(map(abs,a))<=G and not any(a[i+1:])
              for i,a in enumerate(A)))
    d,D=inverse(tuple(zip(*(a[:8] for a in A))))
    check(max(sum(map(abs,r)) for r in D)*G<=10*d)

@cache
def slack8(t):
    return min(dot(R[7],a) for a in slacks(9,t))

def orbit(r):
    """One relation ray, then its twelve finer digit rays in [H,H+L)."""
    j=old.model(r)
    B=basis(r)
    F=err(r,B)
    check(F==err(r+STEP,basis(r+STEP)))
    check(mass(F)<=200*G and mass(F[:3])<=12*G)
    check(mass(err(r,old.basis(r),old.slope(j),L))<=200*L)
    check(all(a[-1]==-int(i==7) for i,a in enumerate(B)))
    check(all(not any(a[4:]) for a in B[:3]))
    v=rhs(r,B,CONTACTS)
    b=rhs(r,B,FACETS)
    dv=tuple(dot(u,E) for z,u in CONTACTS)
    check(all((STEP*x)%G==0 for x in dv+B9[:-1]))
    qerr=-10**10
    block=[]
    for h in range(H+(r-H)%STEP,H+L,STEP):
        v1=tuple(x+(h-r)*y//G for x,y in zip(v,dv))
        t=-dot(g,v1)%12
        q=(dot(g,v1)+t)//12
        p=(dot(R[7],v1)+slack8(t))//12
        d=old.digits(h)
        check((q,p)==(d[8],d[7]))
        for x,w in ((h,d),(L,old.E[j])):
            check(min(w)>=0 and max(w)<=x and 4*w[8]>x and 5*w[7]<=x)
            check(290*x<=1000*w[6]<=295*x)
        qerr=max(qerr,G*q-h*T)
        c=tuple(x+(h-r)*y//G for x,y in zip(b,B9))
        b9=c+(1-q,)
        b8=tuple(x-u[8]*q for x,(_,u) in zip(c,FACETS))+(-p,)
        block.append((h,b9,b8))
    check(len(block)==12 and abs(qerr)<=100*G)
    return F,qerr,block

def rays(stream=None):
    primary()
    if stream:
        print(G,*E,file=stream)
        for a in A:
            print(*a[:8],file=stream)
        for z,u in CONTACTS+FACETS:
            print(*z,*u,file=stream)
    data={}
    bounds=[0]*9
    for r in range(STEP):
        if r%30 in S:
            continue
        F,q,block=orbit(r)
        if stream:
            print(r,q,*(x for col in F for x in col[:8]),file=stream)
        for i,row in enumerate(zip(*F)):
            bounds[i]=max(bounds[i],sum(map(abs,row)))
        for h,b9,b8 in block:
            data[h]=(b9,b8)
    check(sorted(data)==[h for h in range(H,H+L) if h%30 not in S])
    return data,tuple(bounds)

def dual(u):
    """Exhibit a nonnegative linear combination of P9+ rows equal to d*u."""
    for I,d,D,_ in polytope(9):
        a=mul(D,u)
        if min(a)>=0:
            p=[0]*14
            for i,v in zip(I,a):
                p[i]=v
            check(mul(M9,p)==tuple(d*x for x in u))
            return d,tuple(p)
    raise ArithmeticError(u)

def enclose(data,bounds):
    def lower(u):
        d,p=dual(u)
        # P9+ has last right hand side -Q instead of 1-Q.
        start=min(G*(dot(p,b9)-p[-1])//(h*d) for h,(b9,_) in data.items())
        return min(start,dot(p,B9)//d)
    eye=[tuple(int(i==j) for j in range(9)) for i in range(9)]
    a=tuple(lower(r) for r in eye)
    b=tuple(-lower(tuple(-x for x in r)) for r in eye)
    print('rays',len(data),'classes',len(ORDINARY),'lower',*a)
    print('upper',*b)
    check(0<min(a) and max(b)<G and 3*a[8]>G and 10*a[7]>G and 5*b[7]<G)
    check(1000*a[6]>=56*G and 10*b[6]<=G)
    check(max(x-y for x,y in zip(b,a))*20<G)
    for Z in (22,2):
        widen=tuple((y*Z+H-1)//H for y in bounds)
        candidates=set(shifts(add(a,widen,-1),add(b,widen)))
        check(all(max(map(abs,z))<=2 for z in candidates))
        print('Z',Z,'inflation',*widen,'surviving shifts',len(candidates))
    check(candidates=={z for z,u in FACETS}|{SPARE})
    m=lower(EXCLUDE)+dot(EXCLUDE,mul(A,SPARE))-G
    check(m*H>200*G)
    print('spare margin',m)
    z=(-1,1,-1,0,0,0,0,-1)
    p,n=(cost(add(mul(A,z),point,2),s) for point,s in ((b,1),(a,-1)))
    check((G-max(p,n))*H>202*G)
    print('fixed two-copy upper costs',p,n)

if __name__=='__main__':
    if len(sys.argv)==1:
        enclose(*rays())
    elif sys.argv[1:]==['--emit']:
        rays(sys.stdout)
    else:
        raise SystemExit('usage: python3 -B bridge.py [--emit]')
