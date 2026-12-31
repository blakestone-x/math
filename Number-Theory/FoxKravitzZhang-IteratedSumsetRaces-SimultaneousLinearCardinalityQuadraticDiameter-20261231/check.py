from itertools import product
from math import isqrt

def make(m):
    H=len(m)
    m=list(m)+[0,0]
    g=[m[r]-2*m[r+1]+m[r+2] for r in range(H)]
    A={0}; B={0}; a=b=0
    for i,x in enumerate(g,1):
        if x<0:
            for _ in range(-x):
                a+=i+1; A.add(a)
        elif x>0:
            for _ in range(x):
                b+=i+1; B.add(b)
    D=max(a,b)
    if D==0:return {0},{0}
    A.update(range(a,D+1));B.update(range(b,D+1))
    q=isqrt(D)
    if q*q<D:q+=1
    X=set(range(min(D,q)+1))|set(range(0,D+1,q))|set(range(max(0,D-q),D+1))
    L=3*D+H+1
    S=lambda U: X|{D+x for x in U}|{2*D+x for x in X}
    A={0,1}|{L+x for x in S(A)}
    B={0,1}|{L+x for x in S(B)}
    return A,B

def check(m):
    A,B=make(m)
    a=b={0}
    for h in range(1,len(m)+3):
        a={x+y for x in a for y in A}
        b={x+y for x in b for y in B}
        if h<=len(m):assert len(a)-len(b)==m[h-1],(m,h)
        else:assert a==b,(m,h)

def main():
    n=0
    for h in range(1,7):
        for m in product((-1,1),repeat=h):
            check(m);n+=1
    for h in range(1,5):
        for m in product((-2,0,2),repeat=h):
            check(m);n+=1
    print('PASS',n,'exact vectors and two subsequent set equalities')
if __name__=='__main__':main()
