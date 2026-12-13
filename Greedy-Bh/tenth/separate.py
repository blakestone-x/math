"""Slope errors, limiting admissibility on S and effective comparison."""
from fractions import Fraction as F
from math import prod
import sys
from inputs import MODELS, LABEL, increment, denom, formula, rays, require

S = {1,5,11,15,21}
H = 10**10
C0 = F(84539,10546875)
C1 = F(5025937,546750000)
E = (9493,5107,2652,500,928,2410,1698,2084,3264)


def cover_inputs():
    for j in MODELS:
        if j != 1:
            require(600*denom(j) == 3000)
            yield [[j],*increment(j)]


def inverse_norm(A,L):
    columns = []
    for i in range(8):
        r = [0]*8
        for k in reversed(range(8)):
            r[k] = F((i == k)*L-sum(r[j]*A[j][k] for j in range(k+1,8)),A[k][k])
        columns.append(r)
    return max(sum(map(abs,row)) for row in zip(*columns))


def forbidden(A,L,m):
    # Enumerate *every* carry in the closed limiting budget region.
    def search(v,i,p,n):
        if i < 0:
            return 1
        t = A[i][i]
        total = 0
        for k in range(-((n+v[i])//t),(p-v[i])//t+1):
            w = tuple(x+k*y for x,y in zip(v,A[i]))
            total += search(w,i-1,p-max(0,w[i]),n-max(0,-w[i]))
        return total
    return search(tuple(m*x for x in E[:-1]),7,L-m*E[-1],L)


def check():
    require(all((j == 1) == (r%30 in S) for r,j in enumerate(LABEL)))
    for j in MODELS:
        A,L = increment(j),600*denom(j)
        require(all(abs(x)<=L and (k<=i or x==0)
                    for i,a in enumerate(A) for k,x in enumerate(a)))
        require(all(10*a[i]>=3*L for i,a in enumerate(A)))
        c = prod(F(a[i],L) for i,a in enumerate(A))
        require(c == (C1 if j == 1 else C0))
        norm = inverse_norm(A,L)
        require(norm <= 10)
        offsets = []
        for r in rays(j):
            B = formula(r)
            require(len(B)==8 and all(len(b)==9 for b in B))
            offsets.append(sum(abs(y*L-r*x) for a,b in zip(A,B) for x,y in zip(a+(0,),b)))
        err = F(max(offsets),L)
        require(err <= 200)
        print('model',j,'diagonal product',c,'max sum error',err,'inverse norm',norm)
    require(all(0 <= x <= 10800 for x in E) and F(E[-1],10800) == F(68,225))
    for m in range(1,4):
        n = forbidden(increment(1),10800,m)
        require(n == 0)
        print('model 1 closed limiting collisions with',m,'copies',n)
    require(F(4402,H)<F(1,300000))
    require(F(40,1)/(1-F(2000,H))<50 and F(27+200*50,H)<F(1,10800))
    require(F(68,225)-F(1,H)>F(1,4))
    require(F(3,10)-F(230,H)>F(1,4) and 200+7*4*(1+F(200,H))<230)
    lower = C0*F(7,20)
    upper = C1*F(68,225)
    require(lower*(1-F(920,H))**8 > F(2805,10**6))
    require(C1*(F(68,225)+F(32,H))*(1+F(920,H))**8 < F(2779,10**6))
    require(2779*(1+F(1,H))**9 < 2805)
    require([r for r in range(30) if {(r+s)%30 for s in S} == S] == [0])
    print('leading upper on S',upper,'leading lower outside S',lower,'difference',lower-upper)
    print('effective from',H,'decreasing on',*sorted(s-1 for s in S),'increasing on',*sorted(S))


if __name__ == '__main__':
    if sys.argv[1:] == ['--input']:
        for rows in cover_inputs():
            for row in rows:
                print(*row)
    else:
        check()
