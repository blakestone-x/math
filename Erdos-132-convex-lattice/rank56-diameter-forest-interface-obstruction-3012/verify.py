# Standard-library Python 3 exact regression over Q[T]/(1+T+...+T**(p-1)).
from fractions import Fraction as F
from itertools import combinations
def rank(rows):
    B={}
    for row in rows:
        v=list(map(F,row))
        for i in sorted(B):
            if v[i]:
                a=v[i]
                v=[x-a*y for x,y in zip(v,B[i])]
        j=next((j for j,x in enumerate(v) if x),None)
        if j is not None:
            B[j]=[x/v[j] for x in v]
    return len(B)
def check(p,h,two,n):
    step=p//2
    js=list(range(h)) + ([h+1,h+2] if two else [])
    A=[j*step%p for j in js]
    b=next(j for j in range(p) if j not in A)
    m=n-len(A)
    cs=[F(i,4*m) for i in range(1,m+1)]
    pts=[(F(1),a) for a in A]+[(c,b) for c in cs]
    def red(a):
        return tuple(x-a[-1] for x in a[:-1])
    def coords(c,j):
        return red([c if i==j%p else F(0) for i in range(p)])
    def dist(x,y):
        c,a=x;d,b=y
        out=[F(0)]*p
        out[0]+=c*c+d*d
        out[(a-b)%p]-=c*d
        out[(b-a)%p]-=c*d
        return red(out)
    J=len({min((a-b)%p,(b-a)%p) for a in A})
    edges=list(combinations(range(len(pts)),2))
    Ds={dist(pts[i],pts[j]) for i,j in edges}
    assert len(Ds)==step+m*J+(m-1)
    assert rank(Ds)==step
    assert rank([coords(F(1),j) for j in A+[b]])==len(A)+1
    assert rank([(1,)+coords(c,j) for c,j in pts])==len(A)+2
    D=dist((F(1),0),(F(1),step))
    assert sum(dist(pts[i],pts[j])==D for i,j in edges)==h-1+int(two)
    row=[coords(F(1),0)]
    for j in range(1,h-1):
        u=coords(F(1,2),j*step)
        v=coords(F(1,2),-j*step)
        row.append(tuple(x+y for x,y in zip(u,v)))
    assert rank(row)==step
    return len(Ds)
for n in (19,21):
    for p in (11,13):
        for h in (7,8):
            for two in (False,True):
                if two and h+2>p-2: continue
                print(n,p,h,int(two),check(p,h,two,n))
