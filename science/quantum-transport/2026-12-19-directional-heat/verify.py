"""Exact local upper and strict matched-heat directional witness. Python standard library."""
import sys
from pathlib import Path
from itertools import combinations
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Run with assertions enabled")
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'2026-12-19-local'))
from certify import (I,S,box,pm,logistic,primitive,endpoint,zeros,matvec,matmul,
                     transpose,eye,approximate_inv,norm,Q0,P0)

def end(a,b,x):
    if x=='-' or x=='+' or x.l!=0 or x.h!=0:
        return endpoint(a,b,x)
    # At x = 0 use the continuous values from the right.
    f=logistic(a)
    A,B=primitive(a)
    R=A/b
    J=(B-a*A)/b**2
    return [R,J,-f/b,R/b,2*J/b,-f*(1-f)/b,-f/b**2,2*R/b**2,6*J/b**2]

def signed(data,i,j):
    return data[i]+[(u,r,-c) for u,r,c in data[j]]

def project(expr,x):
    result=zeros(10)
    for j,k,c in expr:
        result[j]+=c*x**k
    return result

def order(base,slope,x):
    values=[a+b*x for a,b in zip(base,slope)]
    ix=sorted(range(4),key=lambda i:values[i].l)
    assert all(values[i].h < values[j].l for i,j in zip(ix,ix[1:]))
    return ix

def assignment(Y,show=False):
    v,a,b,d,e,A,B,C,D,L=Y
    assert min(v.l,b.l,e.l,L.l)>0
    z=[v,a,d,v]; beta=[box('.5'),b,e,box(1)]
    p=[v*(1-2*L),A,C,box(0)]; s=[-L,B,D,box(0)]
    dz=[[(0,0,1)],[(1,0,1),(2,1,1)],[(3,0,1),(4,1,1)],[(0,0,1)]]
    dp=[[(0,0,1-2*L),(9,0,-2*v),(9,1,-1)],
        [(5,0,1),(6,1,1)],[(7,0,1),(8,1,1)],[]]
    cuts=[]
    for occ,(base,slope) in enumerate(((p,s),(z,beta))):
        for i,j in combinations(range(4),2):
            x=(base[j]-base[i])/(slope[i]-slope[j])
            if occ and (i,j)==(0,3):
                x=box(0) # lead logits have identical intercepts
            cuts.append((x,occ,i,j))
    cuts.sort(key=lambda t:t[0].l)
    t=[c[0] for c in cuts]
    samples=[box(F(t[0].l,S)-1)]
    for x,y in zip(t,t[1:]):
        mid=box(F(x.h+y.l,2*S))
        assert x.h<mid.l<=mid.h<y.l
        samples.append(mid)
    samples.append(box(F(t[-1].h,S)+1))
    t=['-']+t+['+']
    endpoints=[[end(z[i],beta[i],x) for i in range(4)] for x in t]
    value=L*Q0
    G=zeros(10); G[9]=Q0
    H=[zeros(10) for _ in range(10)]
    for r,x in enumerate(samples):
        rows=order(p,s,x)
        cols=order(z,beta,x)
        perm=[cols[rows.index(i)] for i in range(4)]
        if show:
            print(t[r],''.join('HABC'[i] for i in perm))
        # Static interval terms in value, gradient and Hessian.
        for i,h in zip(rows,cols):
            if i==h: continue
            m=[a-b for a,b in zip(endpoints[r+1][h],endpoints[r][h])]
            u,w=p[h]-p[i],s[h]-s[i]
            price=signed(dp,h,i)
            value+=u*m[0]+w*m[1]
            for j,l,c in price:
                G[j]+=c*m[l]
            for j,l,c in dz[h]:
                G[j]-=c*(u*m[2+l]+w*m[3+l])
                for k,n,a in dz[h]:
                    H[j][k]+=a*c*(u*m[5+l+n]+w*m[6+l+n])
                for k,n,a in price:
                    term=a*c*m[2+l+n]
                    H[j][k]-=term
                    H[k][j]-=term
            r09=2*(int(i==0)-int(h==0))*m[0]
            H[0][9]+=r09
            H[9][0]+=r09
        # Motion of right boundary when finite.
        if r<len(cuts):
            xx,occ,i,j=cuts[r]
            if occ:
                w,vv=perm.index(i),perm.index(j)
                f=logistic(z[i]+beta[i]*xx)
                gap=p[w]-p[vv]+(s[w]-s[vv])*xx
                scale=abs(gap)*f*(1-f)/abs(beta[i]-beta[j])
                q=project(signed(dz,i,j),xx)
            else:
                w,vv=perm[i],perm[j]
                gap=logistic(z[w]+beta[w]*xx)-logistic(z[vv]+beta[vv]*xx)
                scale=abs(gap)/abs(s[i]-s[j])
                q=project(signed(dp,i,j),xx)
            assert scale.l>0
            for j in range(10):
                for k in range(10):
                    H[j][k]+=scale*q[j]*q[k]
    return value,G,H

def stationary():
    X=[box(x) for x in (HERE/'stationary.txt').read_text().split()]
    assert len(X)==10 and all(v.l==v.h for v in X)
    rad=box('1e-22')
    B=[v+pm(rad) for v in X]
    _,g,h=assignment(X)
    val,_,H=assignment(B,True)
    M=approximate_inv(h)
    contraction=norm([[z-w for z,w in zip(row,e)] for row,e in zip(matmul(M,H),eye(10))])
    displacement=max(abs(x).h for x in matvec(M,g))
    print('contraction',contraction/S,'displacement',displacement/S)
    assert 100*contraction<S and 100*displacement<rad.l
    print('power (units 10^-38)',val.l,val.h)
    print('gain above direct (%)',100*(val/P0-1))
    val.bracket('.37428424456118044','.37428424456118045')
    negative([[-x for x in r[5:]] for r in H[5:]],'0')
    print('The five price columns have full rank.')
    return B,h


def positive(A):
    for r in range(len(A)):
        assert A[r][r]>0
        for i in range(r+1,len(A)):
            for j in range(r+1,len(A)):
                A[i][j]-=A[i][r]*A[r][j]/A[r][r]

def negative(A,loss):
    from itertools import product
    # Replace each pair of transposed entries by their common hull.
    A=[[I(min(a.l,b.l),max(a.h,b.h))for a,b in zip(r,s)] for r,s in zip(A,transpose(A))]
    for signs in product((-1,1),repeat=len(A)-1):
        g=(1,)+signs
        M=[[F(-a.h if g[i]*g[j]>0 else -a.l,S)-2*F(loss)*int(i==j)
            for j,a in enumerate(row)] for i,row in enumerate(A)]
        positive(M)

def curvature(B,radius='5e-6',loss='.02'):
    K=[[box(v)for v in row.split()]for row in (HERE/'prices.txt').read_text().splitlines()]
    T=eye(5)+K
    assert len(T)==10 and all(len(r)==5 for r in T)
    lengths=[box(1)]*5+[sum(abs(t)for t in r)for r in K]
    Y=[c+pm(box(radius)*w)for c,w in zip(B,lengths)]
    H=assignment(Y)[2]
    A=matmul(transpose(T),matmul(H,T))
    negative(A,loss)
    print('16 orthants up to sign. Certified radius',radius,'loss coefficient',loss)

if __name__=='__main__':
    B,h=stationary()
    curvature(B)
