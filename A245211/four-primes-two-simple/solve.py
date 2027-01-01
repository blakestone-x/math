from heads import *
from finish import *

def complete(i,x,r,l,j):
 # Known primes x^i and r^l. Missing exponents j and 1.
 C=2*(i+1)*(l+1)*(j+1)+1
 if r<=x or r%2==0 or r%3==0:return
 if (r-1)*(l+1)<(C-1)*l:return
 if C%3 and modulo(l,r,3)==0:return
 u=C*x**i*r**l
 v=H(i,x)*H(l,r)
 gap=u-2*(j+1)*v
 if gap<=0 or 2*(x+1)*gap>=3*u:return
 A,E=ratio(u,v)
 if E<=x or E%2==0 or gcd(E,x*r)>1:return
 if any(E%p==0 for p in P[:20] if p<=x):return
 for t,q in simple(A,E,x) if j==1 else mixed(A,E,j,x):
    assert H(j,t)*(2*q+1)*E==A*t**j*q
    if len({x,r,t,q})==4:raise ArithmeticError('unresolved',x,i,r,l,t,j,q)

def simple_first():
 for a,b in shapes:
    D=4*(a+1)*(b+1)
    C=D+1
    for x in P:
        if x<=D//2:continue
        if x>4*C:break
        r=2*x+1
        if r not in SP:continue
        stats['simple first']+=1
        for i,j in sorted(set([(a,b),(b,a)])):
            # r is repeated
            complete(1,x,r,i,j)
        # r is simple. At least one remaining prime divides (2r+1)/gcd(2r+1,C).
        W=(2*r+1)//gcd(2*r+1,C)
        assert W>1 and gcd(W,r*x)==1
        t=W
        for q in P:
            if q*q>W:break
            if W%q==0:
                t=q
                break
        if t<=x:continue
        for i,j in sorted(set([(a,b),(b,a)])):
            A,E=ratio(C*x*r*t**i,r*(2*r+1)*H(i,t))
            for q in last(A,E,j,x):
                if len({x,r,t,q})==4:raise ArithmeticError('unresolved',x,r,t,i,q,j)

@cache
def divisors(L):
 return [d for d in range(1,L+1)if L%d==0]

def eliminated(i,j,x,C,limit):
 # If W has at least two distinct prime divisors beyond 2U+1, then for
 # the second smallest prime y (exponent k), H_k(y) divides L*x^i.
 L=C//gcd(H(i,x),C)
 p=1
 for e in range(1,i+1):
    p*=x
    for u in divisors(L):
        Z=p*u
        # y simple
        if 2*x+1<Z<=2*limit+1:
            y=(Z-1)//2
            stats['simple exceptional']+=1
            complete(i,x,y,1,j)
        # y repeated
        if H(j,x+1)<=Z<=H(j,limit):
            stats['repeated exceptional']+=1
            # H_j(y) = Z, y>x. For y>j+1 the leading term
            # bounds Z strictly between (j+1)y^j and (j+1)(y+1)^j.
            assert x>j+1
            y=root(Z//(j+1),j)
            if H(j,y)==Z:complete(i,x,y,j,1)

def repeated(rows):
 for i,j,x,U,t in rows:
    C=4*(i+1)*(j+1)+1
    R=H(i,x)//gcd(C,H(i,x))
    assert R>1
    if t:
        stats['known divisor']+=1
        complete(i,x,t,1,j)
        complete(i,x,t,j,1)
    else:
        stats['no small divisor']+=1
        assert R>U
        for r,l in powers(R,j,U):
            if l==1:
                complete(i,x,r,1,j)
            complete(i,x,r,j,1)
        eliminated(i,j,x,C,(U-1)//2)

def solve(rows):
 stats.clear()
 simple_first()
 print('Simple head complete',dict(stats),flush=True)
 repeated(rows)
 print('All complete',dict(stats),flush=True)
