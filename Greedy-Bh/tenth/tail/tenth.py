"""Tenth-term formula and complete model input, using the prior ninth term."""
from fractions import Fraction as F
from functools import cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent/'ninth'))
import ninth as prev
from ninth import dot, require

START = 23324
PERIOD = 324000
S = {1,5,11,15,21}
E = {
    0:  (75,23805,9607,2420,8462,10975,10540,4959,12719),
    2:  (23805,9607,75,2420,8462,10975,10540,4959,12719),
    3:  (24438,23805,9607,2420,8462,10975,10540,4959,12719),
    13: (24438,23805,75,2420,8462,10975,10540,4959,12719),
    1:  (140577,73871,43134,8059,15893,39659,21260,31759,47611),
}


def model(h):
    return prev.LABEL[h%600]


def period(j):
    return 162000 if j == 1 else 36000


def oldperiod(j):
    return 600*prev.denom(j)


def modulus(j):
    return 30 if j == 1 else 12


def rays(j):
    return (r for r in range(period(j)) if model(r)==j)


@cache
def basis(h):
    return tuple(v+(0,) for v in prev.basis(h))+(prev.digits(h)+(-1,),)


@cache
def slope(j):
    return tuple(tuple(b-a for a,b in zip(v,w)) for v,w in zip(basis(j),basis(j+period(j))))


def shifts(A,e,m,budget):
    """Every integer z with both costs of m*e+A*z at most budget."""
    def visit(i,v,p,n,z):
        if i < 0:
            yield v,z
            return
        a = A[i][i]
        for k in range(-((v[i]+n)//a),(p-v[i])//a+1):
            w = tuple(x+k*y for x,y in zip(v,A[i]))
            yield from visit(i-1,w,p-max(0,w[i]),n-max(0,-w[i]),(k,)+z)
    if budget >= m*e[-1]:
        yield from visit(7,tuple(m*x for x in e),budget-m*e[-1],budget,())


def cost(v,s):
    return sum(max(0,s*x) for x in v)


def inverse(M,D):
    B = [[F(x) for x in row]+[F(i==k) for k in range(9)] for i,row in enumerate(M)]
    for i in range(9):
        k = next(k for k in range(i,9) if B[k][i])
        B[i],B[k] = B[k],B[i]
        B[i] = [x/B[i][i] for x in B[i]]
        for k in range(9):
            if i!=k:
                B[k] = [x-B[k][i]*y for x,y in zip(B[k],B[i])]
    R = tuple(tuple(int(D*x) for x in row[9:]) for row in B)
    require(all(dot(row,col)==D*(i==k) for i,row in enumerate(M)
                for k,col in enumerate(zip(*R))))
    return R


@cache
def system(j):
    A,e,L,D = slope(j),E[j],period(j),modulus(j)
    require(all(a[i]>0 and not any(a[i+1:]) for i,a in enumerate(A)))
    contacts = []
    for v,z in shifts(A,e,1,L):
        p,n = cost(v,1),cost(v,-1)
        require(min(p,n)<L==max(p,n) and all(v) and z[-1]<=1)
        s = 1 if p==L else -1
        u = tuple(s if s*x>0 else 0 for x in v)
        contacts.append((z,s,u))
    require(len(contacts)==9)
    M = [c[-1] for c in contacts]
    R = inverse(M,D)
    require(all(abs(x)<=26 for row in R for x in row))
    require(R[-1]==((1,5,8,5,3,8,12,10,9) if j==1 else (4,2,5,1,3,2,2,3,2)))
    return tuple(contacts),R


@cache
def slack(j,t):
    """Lexicographic minimum of R*s with g*s=t. Last coordinate first."""
    contacts,R = system(j)
    g = R[-1]
    @cache
    def best(i,r):
        if not r:
            return (0,)*9
        if i==9:
            return None
        col = tuple(row[i] for row in R)
        return min((tuple(x+k*y for x,y in zip(tail,col))
                    for k in range(1+r//g[i])
                    if (tail:=best(i+1,r-k*g[i])) is not None),
                   key=lambda a:a[::-1],default=None)
    return best(0,t)


@cache
def base(r):
    j = model(r)
    B,D = basis(r),modulus(j)
    contacts,R = system(j)
    b = tuple(r+1-(s<0)-sum(k*dot(u,a) for k,a in zip(z,B)) for z,s,u in contacts)
    t = -dot(R[-1],b)%D
    v = slack(j,t)
    d = tuple((dot(row,b)+x)//D for row,x in zip(R,v))
    s = tuple(dot(u,d)-k for (_,_,u),k in zip(contacts,b))
    require(min(s)>=0 and dot(R[-1],s)==t and tuple(dot(row,s) for row in R)==v)
    return d


def digits(h):
    j = model(h)
    n,r = divmod(h,period(j))
    return tuple(x+n*y for x,y in zip(base(r),E[j]))


def weights(h):
    return (*prev.weights(h),prev.ninth(h))


def value(h):
    return dot(weights(h),digits(h))


if __name__=='__main__':
    if len(sys.argv)==1:
        sys.exit('usage: python3 -B tenth.py ORDER ...')
    for h in map(int,sys.argv[1:]):
        if h < START:
            sys.exit(f'order must be at least {START}')
        print(h,value(h))
