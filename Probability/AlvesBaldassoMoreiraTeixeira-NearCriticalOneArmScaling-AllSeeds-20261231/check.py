from fractions import Fraction
from collections import Counter
from itertools import product

def components(n,edges,mask):
    parent=list(range(n))
    def find(x):
        while x!=parent[x]:
            x=parent[x]
        return x
    for i,(u,v) in enumerate(edges):
        if mask>>i & 1: parent[find(u)]=find(v)
    return [find(x) for x in range(n)]

def status(comp,S):
    a=any(comp[v]==comp[0] for v in S)
    b=any(comp[v]==comp[1] for v in S)
    return (2 if a and b else 0 if a else 1 if b else None)

def evaluate(C,p,m): return sum(w*p**j*(1-p)**(m-j) for j,w in C.items())

def expected(n,edges,p):
    m=len(edges); X=[Counter() for _ in range(3)]; cross=Counter()
    for mask in range(1<<m):
        comp=components(n,edges,mask); j=mask.bit_count()
        if comp[0]==comp[1]: cross[j]+=1
        for S in edges:
            k=status(comp,S)
            if k is not None:X[k][j]+=1
    return [evaluate(C,p,m) for C in X],evaluate(cross,p,m)

def matrix(n,edges,p):
    M=[[Fraction(0) for _ in range(3)] for _ in range(3)]
    for i,(u,v) in enumerate(edges):
        ext=edges[:i]+edges[i+1:]; m=len(ext); C=[[Counter() for _ in range(3)] for _ in range(3)]
        for mask in range(1<<m):
            comp=components(n,ext,mask)
            for j,S in enumerate(((u,),(v,),(u,v))):
                k=status(comp,S)
                if k is not None:C[k][j][mask.bit_count()]+=1
        for a,b in product(range(3),repeat=2):M[a][b]+=evaluate(C[a][b],p,m)
    return M

def substitute(n,edges,sn,seed):
    out=[]
    for u,v in edges:
        vertex=[u,v]+list(range(n,n+sn-2));n+=sn-2
        out.extend((vertex[a],vertex[b]) for a,b in seed)
    return n,out

def matvec(M,X):return [sum(a*x for a,x in zip(row,X)) for row in M]

if __name__=='__main__':
    for seed in [[(0,2),(2,1),(0,3),(3,1)],[(2,0),(2,1),(0,3),(1,3)]]:
        p=Fraction(1,3);n=4
        X,f=expected(n,seed,p);M=matrix(n,seed,p)
        assert matvec(M,[0,0,1])==X
        N,E=substitute(n,seed,n,seed);Y,F=expected(N,E,p)
        assert matvec(matrix(n,seed,f),X)==Y
        print('seed',seed,'p',p,'level1',X,'cross',f,'level2',Y,'cross',F)
    print('PASS: both oriented versions, all 2^16 configurations at depth two; recurrence exact.')
