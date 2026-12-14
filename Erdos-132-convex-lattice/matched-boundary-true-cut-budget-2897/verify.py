"""2897. Exact scalar bounds and integer controls, no geometry inferred from samples."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import isqrt

def coslo(z):
    return 1-z*z/2+z**4/24-z**6/720

def sinlo(z):
    return z-z**3/6

def lo(x):
    assert x >= 0
    return Q(isqrt(x.numerator*10**20//x.denominator), 10**10)

def hi(x):
    return lo(x)+Q(1,10**10)

def guards():
    for t,k,tau,psi,gamma,scale,mcap in [
        (5,8,321276,456351,660798,1114,130),
        (6,16,288345,409220,589624,1090,103),
        (7,24,266555,378094,543208,1076,87),
    ]:
        D=Q(scale,1000)
        m=Q(mcap,1000)
        T,P,G=map(lambda z: Q(z,10**6),(tau,psi,gamma))
        assert coslo(T)>(D+1)/(2*D)
        assert coslo(P)>1/D
        assert coslo(G)>(3-D**2)/(2*D)
        assert lo(Q(k))*T+2*P+2*G>Q(22,7)
        assert m*m+Q(1732,1000)*m>D*D-1
        assert m < Q(1, [0,0,0,0,0,7,9,11][t])
        print("turn and separation",t,D,m)
    D=Q(1114,1000)
    m=Q(13,100)
    assert Q(1732,1000)**2<3 and D+3*m<Q(1732,1000)
    assert D-m>Q(98,100)
    assert sinlo(Q(5,8))>D/(2*Q(98,100))
    assert sinlo(Q(77,1000))>m/(2*Q(16,15))
    assert coslo(Q(355,1000))>Q(15,16)
    assert 4*Q(355,1000)>Q(5,4)+2*Q(77,1000)
    assert (Q(1732,1000)-2)/(2*Q(98,100))>-Q(1,6)
    assert 4*D*m < 1 and 6*D*m+3*m*m < 1
    assert Q(98,100)*Q(1414,1000)-m>D and Q(1414,1000)**2<2
    assert 10*Q(103,1000)<Q(16,15)
    assert 12*Q(87,1000)<Q(16,15)
    print("matching and angular pin guards OK")

def projection():
    # L,U bound D; x<2-L. Upper m via q_U(2-L).
    for cap in [Q(1114,1000),Q(109,100)]:
        N=1024
        d0=Q(16,15)
        step=(cap-d0)/N
        mins=[Q(100)]*3
        for j in range(N):
            L=d0+j*step
            U=L+step
            x=2-L
            m=hi(U*U-x*x/4)-lo(1-x*x/4)
            assert 0<m<Q(13,100)
            c=lo((L-1)*(L+3)/(4*L)) # sin(gamma/2)
            v=lo(1-1/(L*L))         # sin(psi)
            z=lo(L*(L-1))
            bounds=[(L+1-2*m)*c/m-x/L,
                    2*(L-2*m)*v/m-2*x/L,
                    (1/m-1/L)*z-x/L]
            mins=[min(a,b) for a,b in zip(mins,bounds)]
        lower=[4,4,1] if cap==Q(1114,1000) else [4,5,2]
        assert all(a>b for a,b in zip(mins,lower))
        print("cap",cap,"bins",N,"lower floors /10000",*[int(a*10000) for a in mins])

def counts():
    for t in [5,6,7]:
        rows=[]
        for b,u,i in product(range(2),range(5),range(1,6)):
            if t+2*b+2*u+i<=9 and b+u+i<=t+b-2:
                rows.append((b,u,i))
        print("necessary pre-minimum rows",t,rows)
    for i in (1,2,3):
        E=list(combinations(range(i),2))
        M=0
        for costs in product(range(4),repeat=i):
            edges=sum(not(costs[l]==costs[r]==3) for l,r in E)
            M=max(M,sum(costs)+edges)
        assert M==[0,3,6,10][i]
        print("pin total bound",i,M)
    for B,k,demand in [(11,5,42),(12,5,36),(11,4,29),(11,5,31)]:
        assert demand>k*(B-k)
        print("far gaps",B,k,"required",demand,"possible",k*(B-k))


def control():
    # A cut, a three-site diameter star and three supported matches.
    # In particular the central partner has only one of the two mates as support.
    D=Q(11,10)
    s,c=Q(16,65),Q(63,65)
    h,g=Q(100,2501),Q(2499,2501)
    assert s*s+c*c==h*h+g*g==1
    W={"U":(-Q(1,2),0),"V":(Q(1,2),0),"T":(0,-D/2)}
    for a,b,sign in [("L","P",-1),("R","Q",1)]:
        W[a]=(sign*D*s,D*c-D/2)
        W[b]=(sign*(s*g-c*h),c*g+s*h-D/2)
    W["Z"]=(-D*s+s*g+c*h,D*c-D/2-c*g+s*h)
    m2=D*D+1-2*D*g
    assert m2>(D-1)**2 and D*D-1-m2>0 and (D*D-1-m2)**2>3*m2
    X,Y,A=[],[],[]
    for a,b in combinations(W,2):
        d=sum((x-y)**2 for x,y in zip(W[a],W[b]))
        assert d>=m2 and (d<=1 or d==D*D)
        if d==D*D: X.append("".join(sorted(a+b)))
        if d==1: Y.append("".join(sorted(a+b)))
        if d==m2: A.append("".join(sorted(a+b)))
    print("cut control",sorted(X),sorted(Y),sorted(A))
    assert sorted(X)==["LT","RT"] and sorted(Y)==["LZ","PT","QT","UV"]
    assert sorted(A)==["LP","QR","TZ"]
    assert W["P"][0]<W["Q"][0] and W["Q"][1]>0>W["Z"][1]

if __name__=="__main__":
    guards()
    projection()
    counts()
    control()
