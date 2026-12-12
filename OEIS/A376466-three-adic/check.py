#!/usr/bin/env python3
from math import comb


def v(n):
    assert n
    e=0
    while n%3==0:
        n//=3
        e+=1
    return e


def row(N,K,mod):
    P=[comb(N-1,j)**2%mod for j in range(min(K+1,N))]
    C=[comb(N+j-1,j)%mod for j in range(K+1)]
    return [sum(P[j]*C[k-j] for j in range(min(k+1,N)))%mod
            for k in range(K+1)]


def W(N,k,T,mod):
    return (-1)**((N+k)%2)*comb(N,k)*pow(comb(N+k,k),2,mod)*T % mod


def main():
    stronger=outside=scaled=0
    tested=[]
    marks={1:[],2:[]}
    for e, ns in ((1,(1,2,4,5,7,11)),(2,(1,2,4,5,7)),
                  (3,(1,2,4,)),(4,(1,2,4,)),(5,(1,2,))):
        for n in ns:
            assert n%3
            N=n*3**e
            M=N//3
            mod=3**(3*e+1)
            K=N+max(7,N//6)
            R=row(N,K,mod)
            S=row(M,K//3,mod)
            H=0
            for k in range(1,K+1):
                if k%3:
                    H=(H+pow(k,-1,mod))%mod
                else:
                    f=min(e,v(k))
                    assert (R[k]-(1-N*H)*S[k//3])%3**(2*e+f-1)==0
                    stronger+=1
                    outside+=k>N
            nu=hi=lo=0
            for k in range(N+1):
                Wk=W(N,k,R[k],mod)
                hi+=Wk
                if k%3:
                    nu+=Wk
                else:
                    Wq=W(M,k//3,S[k//3],mod)
                    assert (Wk-Wq)%3**(3*e-1)==0
                    lo+=Wq
                    scaled+=1
            assert nu%3**(3*e-1)==(hi-lo)%3**(3*e-1)==0
            if n in marks:
                rem=(hi-lo)%mod
                marks[n].append(v(rem) if rem else f">={3*e+1}")
            tested.append((e,n))
    assert marks[1]==[2,5,8,11,14] and marks[2]==[3,6,9,12,15]
    print(f"{len(tested)} tower levels and unit shells; {scaled} scaled terms")
    print(f"{stronger} strengthened scaled rows, including {outside} k>N")
    print("v3 differences, e=1..5, m=1:", marks[1])
    print("v3 differences, e=1..5, m=2:", marks[2])


if __name__=="__main__":
    main()
