from math import gcd
from itertools import product
from fractions import Fraction
from sympy import factorint, divisors, nextprime
cnt=good=0
for h in range(2,301):
    ps=list(factorint(h))
    for a in range(1,h):
        if gcd(a,h)>1: continue
        b=pow(a,-1,h)
        act=all(any(gcd(n+x,h)==1 for x in (a,-a,b,-b)) for n in range(h))
        typ=[0 if a*a%p not in (1,p-1) else (1 if a*a%p==1 else -1) for p in ps]
        pred=(2 not in ps and (len(ps)==1 or len(ps)==2 and not(typ[0]==typ[1]!=0) or len(ps)==3 and all(x==0 for x in typ)))
        assert act==pred
        cnt+=1; good+=act
print('CRT:',cnt,good)
def mul(a,b):
    return (a[0]*b[0]+a[1]*b[2],a[0]*b[1]+a[1]*b[3],a[2]*b[0]+a[3]*b[2],a[2]*b[1]+a[3]*b[3])
def det(a): return a[0]*a[3]-a[1]*a[2]
def adj(a): return a[3],-a[1],-a[2],a[0]
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sc(k,a): return tuple(k*x for x in a)
def place(r,p):
    for e in divisors(r):
        for sig in [-1,1]:
            yield sig*e,-sig*(r//e)*p
            yield sig*e*p,-sig*(r//e)
cases=tests=integral=boundaries=0
for M in product(range(1,5),repeat=4):
    r=det(M)
    if r<=0: continue
    for P in product(range(1,5),repeat=4):
        h=det(P)
        if h<=0 or gcd(P[0],P[2])!=1 or gcd(P[1],P[3])!=1: continue
        D=(1,0,0,0)
        K=sc(r,mul(mul(mul(P,D),adj(P)),M)); m=r*h
        F=sc(Fraction(1,m),K)
        if not all(0<f<x for f,x in zip(F,M)): continue
        d=1
        for f in F: d=d*f.denominator//gcd(d,f.denominator)
        assert h%d==0
        p=int(nextprime(100*m+r))
        cases+=1
        for k,l in place(r,p):
            C=(0,l,k,0)
            B=mul(mul(mul(P,C),adj(P)),M)
            # Compare exact rational nF+C against integrality congruence and determinant.
            for i in range(d):
                n=i+10*d
                X=sc(Fraction(1,m),add(sc(n,K),B))
                Y=add(sc(n,M),sc(-1,X))
                assert det(X)==p and det(Y)==p
                hit=all((i*K[j]+B[j])%m==0 for j in range(4))
                assert hit==all(x.denominator==1 for x in X)
                assert hit==all(x.denominator==1 for x in Y)
                integral+=hit; tests+=1
            for T in range(3,15):
                if not all(x<=T*f<=(T-1)*x for f,x in zip(F,M)): continue
                eq=[(j,1 if T*f==x else -1) for j,(f,x) in enumerate(zip(F,M)) if T*f in (x,(T-1)*x)]
                if not eq: continue
                n=1+max((T*abs(B[j])//m+1)*(T*f-x).denominator for j,(f,x) in enumerate(zip(F,M)))+max((T*abs(B[j])//m+1)*((T-1)*x-T*f).denominator for j,(f,x) in enumerate(zip(F,M)))
                X=sc(Fraction(1,m),add(sc(n,K),B)); Y=add(sc(n,M),sc(-1,X))
                assert all(T*x>n*mv and T*y>n*mv for x,y,mv in zip(X,Y,M)) == all(sign*B[j]>0 for j,sign in eq)
                boundaries+=1
print('General:',cases,tests,integral,boundaries)
