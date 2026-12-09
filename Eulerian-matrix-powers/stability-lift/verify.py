from argparse import ArgumentParser
from fractions import Fraction
from hashlib import sha256
from math import comb, gcd, lcm
import json

def euler(n):
    out = [[], [1]]
    for m in range(1,n):
        a=out[-1]+[0]
        out.append([(k+1)*a[k]+(m+1-k)*(a[k-1] if k else 0)
                    for k in range(m+1)])
    return out

def line(A,n,A2,A3):
    # F_n(t,t+A2,t+A3), ascending coefficients.
    D=n-1
    b2=[[comb(i,j)*A2**(i-j) for j in range(i+1)] for i in range(D+1)]
    b3=[[comb(i,j)*A3**(i-j) for j in range(i+1)] for i in range(D+1)]
    f=[0]*(D+1)
    for k in range(1,n+1):
        for j in range(1,k+1):
            c=A[n][k-1]*A[k][j-1]
            for i,p in enumerate(b2[k-j]):
                for h,q in enumerate(b3[n-k]):
                    f[j-1+i+h]+=c*p*q
    return f

def section(A,n,mode,u):
    return line(A,n,*( (u,1) if mode==0 else (1,u) ))

def fiber(A,n,u):
    # F_n(t,1,u), ascending coefficients.
    return [sum(A[n][k-1]*A[k][j-1]*u**(n-k) for k in range(j,n+1))
            for j in range(1,n+1)]

def determinant(M):
    # Commit only the fraction-free Bareiss identity at each nonzero pivot.
    M=[row[:] for row in M]
    n=len(M)
    sign,prev=1,1
    for k in range(n-1):
        if M[k][k]==0:
            p=next((i for i in range(k+1,n) if M[i][k]),None)
            if p is None:return 0
            M[p],M[k]=M[k],M[p];sign=-sign
        v=M[k][k]
        for i in range(k+1,n):
            c=M[i][k]
            for j in range(k+1,n):
                a,b=divmod(v*M[i][j]-c*M[k][j],prev)
                if b: raise ArithmeticError("inexact Bareiss division")
                M[i][j]=a
            M[i][k]=0
        prev=v
    return sign*M[-1][-1]

def discriminant(f):
    d=len(f)-1
    g=[i*f[i] for i in range(1,d+1)]
    M=[[0]*(2*d-1) for _ in range(2*d-1)]
    for i in range(d-1): M[i][i:i+d+1]=list(reversed(f))
    for i in range(d): M[d-1+i][i:i+d]=list(reversed(g))
    a,b=divmod((-1)**(d*(d-1)//2)*determinant(M),f[-1])
    if b:raise ArithmeticError("inexact discriminant division")
    return a

def int_coeff(values):
    # Interpolate through integer nodes 0,1,... via finite differences
    # and the binomial basis.
    out=[Fraction(0) for _ in values]
    falling=[Fraction(1)]
    j=0
    while values:
        for i,a in enumerate(falling):out[i]+=values[0]*a
        b=[Fraction(0)]*(len(falling)+1)
        for i,a in enumerate(falling):
            b[i]-=j*a/(j+1)
            b[i+1]+=a/(j+1)
        falling=b
        values=[b-a for a,b in zip(values,values[1:])]
        j+=1
    if any(v.denominator!=1 for v in out):raise ArithmeticError("nonintegral discriminant coefficient")
    return list(map(int,out))

def bernstein(c):
    # Coefficients of (1+s)^D c(s/(1+s)).
    D=len(c)-1
    return [sum(c[i]*comb(D-i,j-i) for i in range(j+1)) for j in range(D+1)]

def certify_positive(B,max_depth=12):
    D=len(B)-1
    scales=[comb(D,j) for j in range(D+1)]
    common=lcm(*scales)
    b=[v*(common//a) for v,a in zip(B,scales)]
    todo=[(b,0,0)]
    leaves=best=0
    while todo:
        a,depth,index=todo.pop()
        if a[0]<=0 or a[-1]<=0:
            raise ArithmeticError(("nonpositive endpoint",depth,index,a[0]<=0,a[-1]<=0))
        if min(a)>0:
            leaves+=1;best=max(best,depth)
            continue
        if depth>=max_depth:
            raise ArithmeticError(("subdivision limit",depth,index))
        L=[0]*(D+1);R=[0]*(D+1)
        for j in range(D+1):
            L[j]=a[0] << (D-j)
            R[D-j]=a[-1] << (D-j)
            a=[x+y for x,y in zip(a,a[1:])]
        todo += [(R,depth+1,index*2+1),(L,depth+1,index*2)]
    return leaves,best

def eval_poly(f,u):
    out=0
    for c in reversed(f):out=out*u+c
    return out

def lead_sign(s):
    return 1 if s[-1]>0 else -1

def trim(s):
    while s and not s[-1]:s.pop()
    return s

def rem(a,b):
    a=list(a)
    while len(a)>=len(b):
        r=a[-1]/b[-1]
        k=len(a)-len(b)
        for j,bj in enumerate(b):a[k+j]-=r*bj
        trim(a)
    return a

def sturm_variations(f):
    v=[list(map(Fraction,f)),[Fraction(i*f[i]) for i in range(1,len(f))]]
    while True:
        g=rem(*v[-2:])
        if not g:break
        v.append([-a for a in g])
    if len(v[-1])!=1:raise ArithmeticError("base section not square-free")
    def signs(negative):
        ss=[lead_sign(p)*((-1)**(len(p)-1) if negative else 1) for p in v]
        return sum(a!=b for a,b in zip(ss,ss[1:]))
    return signs(True),signs(False)

def sturm_count(f):
    p,q=sturm_variations(f)
    return p-q

def disc_poly(builder,d):
    D=d*(d-1)
    vals=[discriminant(builder(i)) for i in range(D+1)]
    c=int_coeff(vals)
    if eval_poly(c,D+1)!=discriminant(builder(D+1)):
        raise ArithmeticError("holdout discriminant mismatch")
    return c

def digest(items):
    return sha256(json.dumps(items,separators=(",",":")).encode()).hexdigest()

def main():
    parser=ArgumentParser(description="Certify the polarized Eulerian lift, obstruction, and positive fibers.")
    parser.add_argument("--fiber-rows",type=int,default=20)
    args=parser.parse_args()
    if args.fiber_rows<1:parser.error("fiber rows must be positive")
    A=euler(max(13,args.fiber_rows))
    for n in range(2,13):
        for mode in range(2):
            d=n-1
            b=lambda u:section(A,n,mode,u)
            # Coefficient of t^i has u-degree at most d-i.
            c=disc_poly(b,d)
            B=bernstein(c)
            leaves,depth=certify_positive(B)
            if sturm_count(b(0))!=d:
                raise ArithmeticError((n,mode,"nonreal base section"))
            print("lift",n,mode,d*(d-1),sum(x<=0 for x in B),leaves,depth,digest(B),flush=True)
    bad=line(A,13,3,8)
    g=gcd(*bad)
    bad=[x//g for x in bad]
    truth=[2076545224592171425,53748402345997904784,280616781104067551472,
           627498558883136448530,772251675872031967383,587520644590792891530,
           293249618263556761974,98757915574595153796,22562881849964626407,
           3440178959700930260,334296181757971860,18673513304227866,455131084753393]
    if bad!=truth:raise ArithmeticError("primitive counterexample mismatch")
    p,q=sturm_variations(bad)
    disc=discriminant(bad)
    if len(bad)-1!=12 or p-q!=10 or disc>=0:raise ArithmeticError("counterexample failed")
    print("failure",13,"offsets",3,8,"primitive",json.dumps(bad,separators=(",",":")))
    print("failure Sturm",p,q,"discriminant sign -1","digest",digest([disc]))
    for n in range(2,args.fiber_rows+1):
        d=n-1
        b=lambda v:fiber(A,n,v)
        c=disc_poly(b,d)
        if min(c)<=0 or sturm_count(b(0))!=d:
            raise ArithmeticError((n,"fiber not certified by this criterion"))
        print("fiber",n,d*(d-1),len(c),digest(c),flush=True)

if __name__=="__main__":main()
