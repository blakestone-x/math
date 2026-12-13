"""Digit formula, local minima and input for cover.cpp. Uses the eighth-term data."""
from fractions import Fraction as F
from functools import cache
from pathlib import Path
import sys
HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent / "eighth/tail"))
import derive as old
from derive import dot, require

START = 23324
DIGITS = old.read(HERE.parent/'eighth/tail/digits.txt', 0, 600, 14)
# Increments for a step of 600*D, in increasing order of the old weights.
E = {
    0:  (1322,2798,1357,35,1133,733,472,929),
    3:  (221,2798,1357,35,1133,733,472,929),
    2:  (2798,1357,1322,35,1133,733,472,929),
    13: (221,2798,1322,35,1133,733,472,929),
    1:  (4696,9818,1930,3486,2193,1576,1981,4123),
}


def basis(h):
    n,r = divmod(h,600)
    row = DIGITS[r]
    a = tuple(x+n*y for x,y in zip(row[:7],row[7:],strict=True))
    return tuple(v+(0,) for v in old.basis(h)) + (a+(-1,),)


def slope(r):
    return tuple(tuple(y-x for x,y in zip(a,b)) for a,b in zip(basis(r),basis(r+600)))


MODELS = {slope(j): j for j in E}
require(len(MODELS) == 5)
LABEL = [MODELS[slope(r)] for r in range(600)]


def denom(label):
    return 18 if label==1 else 5


def weights(h):
    w = [1]
    for v in basis(h):
        w.append(dot(w,v[:len(w)]))
    return w


def contacts(j):
    """A sufficient list. Only ordinary covers and the exclusion need other shifts."""
    A, e, D = slope(j), E[j], denom(j)
    def visit(i,u,p,n,z):
        if i < 0:
            yield u,z
            return
        col = tuple(D*x for x in A[i])
        for k in range(-((n+u[i])//col[i]), (p-u[i])//col[i]+1):
            v = tuple(x+k*y for x,y in zip(u,col))
            yield from visit(i-1,v,p-max(0,v[i]),n-max(0,-v[i]),(k,)+z)
    for m in (1,2):
        for v,z in visit(6,tuple(m*x for x in e),600*D-m*e[-1],600*D,()):
            costs = {s: sum(max(0,s*x) for x in v) for s in (-1,1)}
            require(all(v) and min(costs.values()) < 600*D == max(costs.values()))
            s = max(costs,key=costs.get)
            u = tuple(s if s*x>0 else 0 for x in v)
            require(z[-1]<=m and dot(u,v)==600*D)
            yield m,z,s,u


@cache
def system(j):
    c = tuple(contacts(j))
    M = [row[3] for row in c]
    D = denom(j)
    require(len(c)==8 and sum(m==1 for m,z,s,u in c)==(8 if j==1 else 6))
    B = [[F(t) for t in row] + [F(i==k) for k in range(8)] for i,row in enumerate(M)]
    for i in range(8):
        k = next(k for k in range(i,8) if B[k][i])
        B[i],B[k] = B[k],B[i]
        B[i] = [x/B[i][i] for x in B[i]]
        for k in range(8):
            if i!=k:
                B[k] = [x-B[k][i]*y for x,y in zip(B[k],B[i])]
    R = tuple(tuple(int(D*t) for t in row[8:]) for row in B)
    for i,row in enumerate(M):
        require([dot(row,col) for col in zip(*R)] == [D*(i==k) for k in range(8)])
    g = R[-1]
    require(g == ((6,3,1,5,3,2,7,4) if j==1 else (0,1,1,1,1,2,1,1)))
    return c,R


def rhs(h,c):
    B = basis(h)
    return tuple(-((sum(k*dot(u,col) for k,col in zip(z,B))-h-1+(m if s<0 else 0))//m)
                 for m,z,s,u in c)


@cache
def best_slack(j,t):
    c,R = system(j)
    g = R[-1]
    if g[0]==0:
        require(all(row[0]%5==0 for row in R))
        require(tuple(row[0] for row in R[::-1]) > (0,)*8)
    def generate(i,r):
        if i==8:
            if not r:
                yield ()
            return
        for k in range(1+r//g[i] if g[i] else 1):
            for tail in generate(i+1,r-k*g[i]):
                yield (k,)+tail
    return min(generate(0,t),key=lambda s: tuple(dot(row,s) for row in R[::-1]))


@cache
def base(h):
    j = LABEL[h%600]
    c,R = system(j)
    D = denom(j)
    b = rhs(h,c)
    t = -dot(R[-1],b)%D
    s = best_slack(j,t)
    v = tuple(a+k for a,k in zip(b,s))
    d = tuple(dot(row,v)//D for row in R)
    require(tuple(dot(row[-1],d) for row in c)==v)
    return d


def digits(h):
    j = LABEL[h%600]
    n,r = divmod(h,600*denom(j))
    return tuple(x+n*y for x,y in zip(base(r),E[j]))


def ninth(h):
    return dot(digits(h),weights(h))


def rays(j):
    return [r+600*n for r,k in enumerate(LABEL) if k==j for n in range(denom(j))]


def emit(stream):
    for j,e in E.items():
        A,D = slope(j),denom(j)
        c,R = system(j)
        print(j,D,e[-1],*e[:-1],file=stream)
        for v in A:
            print(*v[:-1],file=stream)
        for m,z,s,u in c:
            print(m,s,*z,file=stream)
        ids = [r for r,k in enumerate(LABEL) if k==j]
        print(len(ids),file=stream)
        for r in ids:
            err = [600*y-r*x for a,b in zip(A,basis(r)) for x,y in zip(a[:-1],b[:-1])]
            q = max(600*D*base(h)[-1]-h*e[-1] for h in range(r,600*D,600))
            print(q,*err,file=stream)
        print('model',j,'base classes',len(ids),'rays',len(rays(j)),'dual',*R[-1],file=sys.stderr)
    print('total rays',sum(len(rays(j)) for j in E),file=sys.stderr)


if __name__=='__main__':
    if len(sys.argv)==1:
        emit(sys.stdout)
    else:
        for h in map(int,sys.argv[1:]):
            if h<START:
                sys.exit(f'order must be at least {START}')
            print(h,ninth(h))
