"""Supplementary checks, independent of the sign-cone and volume arguments."""
from count import *
from hashlib import sha256

def signed(w,h,x,m):
    # Charge a coefficient before bounding the smaller terms.
    def rec(i,r,p,n):
        if i==0:
            return -n<=r<=p
        a,b=w[i],w[i-1]
        L=max(-n,-((p*b-r)//a))
        U=min(p,(r+n*b)//a)
        for k in range(L,U+1):
            y=r-a*k
            s,t=p-max(0,k),n-max(0,-k)
            if -t*b<=y<=s*b and rec(i-1,y,s,t):
                return True
        return False
    return rec(8,m*x,h,h-m)

def trial(h):
    # Reconstruct the accepted point by minimizing among all minimum-top slacks.
    j=old.model(h)
    w=old.weights(h)
    rows,U=primary(AS,GS,ES) if j==1 else (CONTACTS,R)
    B=old.basis(h) if j==1 else basis(h)
    modulus=30 if j==1 else 12
    b=rhs(h,B,rows)
    t=-dot(U[8],b)%modulus
    def make(k,t):
        if k==0:
            if not t:
                yield ()
            return
        a=U[8][k-1]
        for i in range(1+t//a):
            for prefix in make(k-1,t-i*a):
                yield prefix+(i,)
    def value(c):
        return dot(w,c if j==1 else undo(c,j,1))
    points=[]
    for a in make(9,t):
        r=tuple(x+y for x,y in zip(a,b))
        y=tuple(dot(row,r)//modulus for row in U)
        check(all(dot(u,y)==s for (_,u),s in zip(rows,r)))
        points.append((value(y),y))
    Y,d=min(points)
    check(Y==old.value(h) and Y>w[-1] and not any(signed(w,h,Y,m) for m in range(1,4)))
    if j==1:
        return
    check(top(h,B)==(d[-1],d[-2]))
    # A rounded interior point of each polytope.
    for n in (9,8):
        V=polytope(n)
        y=tuple(int(sum(row)*h/(G*len(V))) for row in zip(*(v for _,_,_,v in V)))
        if n==8:
            y+=(d[-1],)
        x=value(y)
        check(w[-1]<x<Y and not signed(w,h,x,1) and signed(w,h,x,2))
    # Compare the cone specialization in a second direction and test integrality.
    if h%30 in (0,2,3,13):
        b9,b8=targets(h)
        C=count(h)
        D=part(9,b9,base=5)+part(8,b8,base=7)
        check(C==D and C==constituent(h%P,h))
        print('residue',h%30,'count digits',len(str(C)),'SHA256',sha256(str(C).encode()).hexdigest())

if __name__=='__main__':
    h=H+(-H)%30
    print('first order',h)
    for r in range(30):
        trial(h+r)
    print('accepted 30, direct two-copy skips 50, alternate count evaluations 4')
