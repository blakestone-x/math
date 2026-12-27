"""Example using the three low-frequency moments in Appendix B.
Rational arithmetic for the page 12 example. This implementation assumes
the two rank-one factorizations admit rational vectors, as happens here.
"""
from fractions import Fraction as F
from math import isqrt
from exact import mul,T

def Id(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]

def add(*args):
    return [[sum(xs) for xs in zip(*rs)] for rs in zip(*args)]

def scale(x,M):
    return [[x*v for v in row] for row in M]

def inv(M):
    n=len(M)
    mat=[list(map(F,row))+eye for row,eye in zip(M,Id(n))]
    for i in range(n):
        pivot=next(j for j in range(i,n) if mat[j][i])
        mat[i],mat[pivot]=mat[pivot],mat[i]
        mat[i]=[a/mat[i][i] for a in mat[i]]
        for j in range(n):
            if j!=i:
                mat[j]=[a-mat[j][i]*b for a,b in zip(mat[j],mat[i])]
    return [r[n:] for r in mat]

def factor(D):
    i=next(j for j,row in enumerate(D) if row[j]>0)
    a=D[i][i]
    root=F(isqrt(a.numerator),isqrt(a.denominator))
    assert root**2==a
    x=[[row[i]/root] for row in D]
    assert mul(x,T(x))==D
    return x,i

def projector(B):
    # For these data 1 is in col(B).
    P=mul(B,mul(inv(mul(T(B),B)),T(B)))
    assert mul(P,[[1]]*len(B))==[[1]]*len(B)
    return P

def moments(B,L):
    C=inv(L)
    P=projector(B)
    x=P
    out=[]
    for j in range(3):
        x=mul(x,C)
        out.append(mul(x,P))
        assert out[-1]==T(out[-1])
    return out

def recover(B,G):
    H,Y,Z=G
    I=Id(len(B))
    v,_=factor(add(I,scale(-1,projector(B))))
    H2=mul(H,H)
    D=add(Y,scale(-1,H2))
    # Here D is nonzero. For D=0 the peaks follow immediately from H.
    g,i=factor(D)
    J=add(Z,scale(-1,add(mul(H2,H),mul(H,D),mul(D,H))))
    d=J[i][i]/D[i][i]
    assert scale(d,D)==J
    cross=mul(g,T(v))
    for sign in (-1,1):
        C=add(H,scale(sign,add(cross,T(cross))),scale(d,mul(v,T(v))))
        L=inv(C)
        if all(a<0 for i,row in enumerate(L) for j,a in enumerate(row) if i!=j):
            if list(map(sum,L))==list(map(sum,B)):
                yield L,list(map(sum,C))

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    B=scale(F(1,4),[[1,5,34],[1,4,35],[1,2,1],[1,1,2]])
    truth=[[13,-1,-1,-1],[-1,30,-9,-10],[-1,-9,21,-10],[-1,-10,-10,22]]
    G=moments(B,truth)
    out=list(recover(B,G))
    assert len(out)==2 and any(L==truth for L,u in out)
    for L,u in out:
        assert moments(B,L)==G
    temperatures=sorted([tuple(x*42578 for x in u) for L,u in out])
    assert temperatures==[(5750,8960,11648,11564),(7397,7313,10001,13211)]
    print('Two admissible devices recovered using B and G1, G2, G3.')
    for Tvec in temperatures:
        print('Site rises times 42578:', *Tvec, 'peak',max(Tvec))
    assert all(a!=b for a,b in zip(*temperatures))
    print('In this example any one site separates them.')

