"""Independent exact stresses for exceptional arrays 2103."""
from fractions import Fraction as F
from itertools import product
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(t,a):return (t*a[0],t*a[1])
def sub(a,b):return add(a,mul(-1,b))
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def sq(a):return dot(a,a)
def array(X,Y):return [[sq(sub(x,y)) for y in Y] for x in X]
def rot(x):return (-x[1],x[0])
def A(S):
    diffs=[sub(X[j],X[i]) for X in S for j in range(len(X)) for i in range(j)]
    return all(dot(a,b)>0 for a in diffs for b in diffs)
def match(X,Y):
    n=len(X)
    m=array(X,Y)
    return all((m[i][j]==m[r][s])==(abs(i-j)==abs(r-s)) for i,j,r,s in product(range(n),repeat=4))
def mixed(m,i,j):
    return m[i+1][j]+m[i][j+1]-m[i][j]-m[i+1][j+1]
def circle(k):
    U=[(F(1),F(0))]
    for _ in range(k-1):
        x,y=U[-1];U.append(((4*x-3*y)/5,(3*x+4*y)/5))
    return U
def sc(W,x,X):return [add(W,mul(x,z)) for z in X]
cnt=0
for k in (3,4):
    X=circle(k);Y=[rot(x) for x in X]
    i,j=0,1
    assert mixed(array(X,Y),0,0)==0
    base=mixed(array(X,Y),i,j)
    assert base!=0
    for Q in [(0,0),(1,2),(-3,4)]:
        P=(0,0)
        C=sub(P,Q);x=X[i];y=Y[j]
        first=[sc(P,z,X) for z in range(1,8)]
        second=[sc(Q,z,Y) for z in range(1,8)]
        assert A(first) and A(second)
        for S in (first,second):
            assert all(match(U,V) for U,V in product(S,repeat=2))
        for z,w in product(range(1,8),repeat=2):
            M=array(first[z-1],second[w-1])
            c=mixed(M,i,j)/base
            assert c==z*w
            # quartic P(t) from the first of the chosen four entries
            coeff=[sq(x),2*dot(C,x),sq(C)-2*c*dot(x,y)-M[i][j],-2*c*dot(C,y),c*c*sq(y)]
            assert coeff[0]==1
            def poly(t):return sum(a*t**(4-i) for i,a in enumerate(coeff))
            assert poly(z)==0
            for t in range(1,8):
                T=array(sc(P,t,X),sc(Q,c/t,Y))
                assert (poly(t)==0)==(T[i][j]==M[i][j])
            cnt+=1
print('Orthogonal-first-stride circular tests:',cnt)
cnt=0
for k in range(2,10):
    for h,g,x in product(range(1,9),range(1,9),range(-50,51)):
        d=[x+h*i-g*j for i,j in product(range(k),repeat=2)]
        labels={t*t for t in d}
        maxn=sum(t*t==max(labels) for t in d)
        if h!=g:assert len(set(d))>=3*k-2
        if len(labels)<=k and k>=3:
            assert h==g and 2*x in (-h,0,h) and maxn<=2
        if k==2 and h==g and x==0:assert maxn==2 and len(labels)==2
        cnt+=1
print('Parallel AP tests:',cnt)
# Each grouping tested up to k=3, all symbolic tables on < or =k labels.
cnt=0
for k in (2,3):
    groups=[abs(i-j) for i,j in product(range(k),repeat=2)]
    piv=[groups.index(i) for i in range(k)]
    for T in product(range(k),repeat=k*k):
        matchall=all((T[i]==T[j])==(groups[i]==groups[j]) for i in range(k*k) for j in range(i))
        sep=all(T[i]!=T[j] for i in range(k*k) for j in range(i) if groups[i]!=groups[j])
        pivot=all(T[i]!=T[j] for i in range(k*k) for j in piv if groups[i]!=groups[j])
        assert matchall==sep==pivot
        cnt+=1
print('Symbolic separator tests:',cnt)
print('PASS')
