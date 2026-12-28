"""Exact checks for the continuous-information theorem. Python 3, standard library."""
from fractions import Fraction as F
from collections import Counter
from itertools import pairwise
if not __debug__:
    raise RuntimeError("Use Python with assertions enabled.")

half=F(1,2)
signs=(1,-1,-1,1,-1,1,1,-1)


def family(z):
    B=len(z)
    d=F(1,4096*B)
    fast=[]
    centers=[]
    for j in range(B+1):
        x=half+10*j*d
        fast.append((x-d/8,x+d/8))
        if j<B:
            for i,s in enumerate(signs):
                c=x+(i+F(3,2))*d
                w=(3+s*z[j])*d/16
                fast.append((c-w,c+w))
                centers.append(c)
    for i in range(0,16*B,2):
        a=F(3,4)+F(i,64*B)
        fast.append((a,a+F(1,64*B)))
    q=[x for interval in fast for x in interval]
    assert len(q)==34*B+2
    assert min(y-x for x,y,k in layers(q))>=F(1,500*len(q))
    return q,d,centers


def layers(q,first=1):
    for i,(x,y) in enumerate(pairwise([0,*q,1])):
        yield x,y,first if i%2==0 else 3-first


def moment(q,j,first=1):
    bulk=sum(F(y**(j+1)-x**(j+1),k*(j+1)) for x,y,k in layers(q,first))
    return bulk,sum(x**j for x in q)/len(q)


def direct(q,rho,first=1):
    m,_=moment(q,0,first)
    a,b=moment(q,1,first)
    C=(a+rho*b)/(m+rho)
    peak=u=F(0)
    for x,y,k in layers(q,first):
        t=min(y-x,max(0,C-x))
        peak=max(peak,u+((C-x)*t-F(t*t,2))/k)
        u+=(C-(x+y)*half)*(y-x)/k
        if y<1:
            u+=rho*(C-y)/len(q)
    assert u==0
    return C,peak


def blocks():
    for z in [[1],[1,-1],[F(1,3),-1,0,1],[0,1,-1,F(-2,5),-1,1,F(1,8),1]]:
        a,d,c=family(z)
        b=family([-w for w in z])[0]
        base=family([0]*len(z))[0]
        inventory=lambda q:Counter((y-x,k) for x,y,k in layers(q))
        assert inventory(a)==inventory(b) and (a[0],a[-1])==(b[0],b[-1])
        for j in range(3):
            assert moment(a,j)==moment(b,j)
            if j<2:
                assert moment(a,j)==moment(base,j)
        m,_=moment(a,0)
        f,beta=moment(a,1)
        prev=0
        changes=tests=0
        for i,x in enumerate(c):
            w=z[i//8]
            if abs(w)!=1:
                continue
            for s in [-1,0,1]:
                y=x+s*d/8
                rho=(m*y-f)/(beta-y)
                assert prev<rho and F(1,32)<=rho<=F(34,100)
                if s==1:
                    assert rho-start>=d/4
                elif s==-1:
                    start=rho
                prev=rho
                ca,pa=direct(a,rho)
                cb,pb=direct(b,rho)
                assert ca==cb==y and w*signs[i%8]*(pa-pb)>2*d*d/5
                tests+=1
            if i%8 and signs[i%8]!=signs[i%8-1]:
                changes+=1
        assert changes==5*sum(abs(w)==1 for w in z)
        print(len(z),"blocks,",len(a),"joins,",tests,"strict margins,",changes,"within-block alternations")


def probes(q,first,L):
    """Compute end readings from the truncated cumulative heater, then reconstruct J."""
    out=[]
    for rho in [0,1]:
        flux=1/(moment(q,0,first)[0]+rho)
        P=1/flux
        J=[F(0)]
        for a in range(1,L+1):
            y=F(a,L)
            total=F(0)
            for x,b,k in layers(q,first):
                t=max(x,min(b,y))
                total+=((t-x)*(t+x)*half+(b-t)*y)/k
                if b<1:
                    total+=rho*min(y,b)/len(q)
            left=total/P
            J.append(P*(y-left))
        out.append((P,J))
    return out


def decode_sparse(tests,L):
    (_,A),(_,B)=tests
    W=[b-a for a,b in zip(A,B)]
    groups=[]
    for a in range(1,L):
        weight=(W[a+1]-2*W[a]+W[a-1])*L
        assert weight>=0
        if weight:
            if not groups or groups[-1][-1][0]+1!=a:
                groups.append([])
            groups[-1].append((a,weight))
    joins=[sum(a*w for a,w in g)/(L*sum(w for _,w in g)) for g in groups]
    first=1/(2*L**2*A[1])
    assert first in (1,2)
    return joins,int(first)


def interp(tests,L,rho):
    (m,A),(p,B)=tests
    def J(i):
        return A[i]+rho*(B[i]-A[i])
    C=1-J(L)/(m+rho*(p-m))
    i=int(C*L)
    return C,J(i)+(C*L-i)*(J(i+1)-J(i))


def recovery():
    q=[F(1,8),F(5,9),F(6,7)]
    for first in [1,2]:
        L=6016
        assert len(q)<F(L,2000)
        assert decode_sparse(probes(q,first,L),L)==(q,first)
    print("Exact recovery for both starting materials, including a join on a grid point")
    for q in [family([1,-1])[0],[F(1,7),F(2,5),F(4,5)]]:
        for L in [8,32,128]:
            for first in [1,2]:
                tests=probes(q,first,L)
                worst=0
                for a in range(17):
                    rho=F(a,16)
                    C,M=direct(q,rho,first)
                    c,u=interp(tests,L,rho)
                    assert C==c and 0<=u-M<=F(2501,L**2)
                    worst=max(worst,u-M)
                print(len(q),"joins, k0",first,"grid",L,"max error at most",(worst*10**9).__ceil__(),"billionths")


if __name__=="__main__":
    blocks()
    recovery()
    print("All exact checks passed.")

