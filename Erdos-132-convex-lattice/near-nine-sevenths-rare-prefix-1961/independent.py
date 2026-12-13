"""Exact coordinate censuses, including all interactions between inserted sites.
Two open antipodal arcs, not regular ring masks. Distances sorted as integers.
Coordinates (x,sqrt(W)y)/(2H), W=4q^2-1, m=1/q.
"""
from collections import Counter
from itertools import combinations
def trial(q,b,L):
    W=4*q*q-1
    D=q**4+W
    k=b+4
    H=q*q*(D**(k+1))
    def rot(i,x,y):
        s=1 if i>=0 else -1
        for z in range(abs(i)):
            x,y=(q**4-W)*x-s*2*q*q*W*y,(q**4-W)*y+s*2*q*q*x
        scale=D**(k+1-abs(i))
        return x*scale,y*scale
    X={}
    for h in (-1,1):
        for i in range(-k,k+2):
            X[h,0,i]=rot(i,h*q*q,-h)
        for i in range(-k,k+1):
            X[h,1,i]=rot(i,h*(q*q-1),0)
    mul=8*q*q*(b+1)
    X={key:(mul*x,mul*y) for key,(x,y) in X.items()}
    def census(Y):
        return Counter((x-u)**2+W*(y-v)**2 for (x,y),(u,v) in combinations(Y.values(),2))
    C=census(X)
    N=2*H*mul
    assert min(C)==N*N//(q*q)
    O=sorted(C,reverse=True)
    assert O[0]*q**4==N*N*D and O[1]==N*N
    assert O[2]*q**4==N*N*(q*q-1)**2
    assert O[3]*D==O[2]*q**4
    assert O[4]*D*q*q==N*N*(D*q*q-2*(q*q-1)*W)
    s={5:3,9:4,11:5}[L]
    old=O[s-1]
    new=[]
    for j in range(b):
        i=2*j-b+1
        del X[-1,0,i],X[-1,1,i],X[-1,1,i-1]
        x,y=X[1,0,i]
        a=mul-8*L*(b+1)-j-1
        X[0,2,i]=(-(x//mul)*a,-(y//mul)*a)
        new.append(O[0]*(mul+a)**2//(4*mul*mul))
    assert len(set(new))==b and min(new)>old and max(new)<O[s-2]
    R=census(X)
    assert sorted(R,reverse=True)[:s+b]==O[:s-1]+new+[old]
    assert all(R[d]==1 for d in new)
    assert min(R)==min(C)
    assert all(0<R[d]<=C[d] and C[d]-R[d]<=12*b for d in O[:5]+[min(C)])
    return sum(C.values())+sum(R.values())

if __name__=='__main__':
    if not __debug__:raise RuntimeError
    tests=[trial(q,b,L) for q in (100,1000,10**8) for b in (1,2,3,5,7,10,15) for L in (5,9,11)]
    print('Exact coordinate tests / all pair distances:',len(tests),sum(tests))
