#!/usr/bin/env python3
from functools import lru_cache
from math import comb


def digit(x, power):
    assert x % power == 0, (x, power)
    return x // power % 3


def v3(x):
    assert x
    v=0
    while x%3==0:
        x//=3
        v+=1
    return v


@lru_cache(maxsize=None)
def row(N, K, mod):
    a=[comb(N-1,i)%mod for i in range(min(K+1,N))]
    c=[comb(N+j-1,j)%mod for j in range(K+1)]
    pos=[x*x%mod for x in a]
    alt=[(-1)**(j%2)*x%mod for j,x in enumerate(a)]
    sq=[x*x%mod for x in c]
    r=tuple(sum(pos[j]*c[k-j] for j in range(min(k+1,N)))%mod
            for k in range(K+1))
    assert r==tuple(sum(alt[j]*sq[k-j] for j in range(min(k+1,N)))%mod
                    for k in range(K+1))
    return r


def outer(N,k,mod):
    return (-1)**((N+k)%2)*comb(N,k)*pow(comb(N+k,k),2,mod)%mod


def D(N,k,T,mod):
    return (-1)**(k%2)*comb(N-1,k)*pow(comb(N+k,k),2,mod)*T%mod


def signed_term(N,k,j,mod):
    return (-1)**((k-j)%2)*comb(N-1,k-j)*pow(comb(N+j-1,j),2,mod)%mod


def audit_harmonics(e):
    tests=0
    for s in range(1,e+1):
        m=3**s
        for L in range(8):
            H1=H2=0
            for h in range(L*m+1,(L+1)*m):
                if h%3:
                    inv=pow(h,-1,m*m)
                    H1+=inv
                    H2+=inv*inv
            assert digit(H1,3**(2*s-1))==(L-1)%3
            assert digit(H2,3**(s-1))==2
            tests+=2
    return tests


def audit(e):
    N=3**e
    M=N//3
    mod=3**(3*e)
    place=mod//3
    R=row(N,N,mod)
    S=row(M,M,mod)
    values=[D(N,k,R[k],mod) for k in range(N)]
    for q in range(M):
        assert digit(values[3*q+2]-values[3*q],N*N)==1
    H=0
    scaled=0
    for k in range(1,N):
        if k%3:
            H+=pow(k,-1,mod)
            continue
        f=v3(k)
        t=k//(3**f)
        assert digit(R[k]-(1-N*H)*S[k//3],3**(2*e+f-1))==t%3
        assert digit(outer(N,k,mod)*R[k]-outer(M,k//3,mod)*S[k//3],
                     place)==1
        scaled+=1
    assert R[N]%mod==((1-N*H)*S[M])%mod
    assert (outer(N,N,mod)*R[N]-outer(M,M,mod)*S[M])%mod==0
    endpoint_unit=interior=first=last=0
    for j in range(N+1):
        w=signed_term(N,N,j,mod)
        if j%3:
            endpoint_unit+=w
        else:
            z=w-(1-N*H)*signed_term(M,M,j//3,mod)
            if j==0:
                first=z
            elif j==N:
                last=z
            else:
                assert digit(z,place)==2
                interior+=z
    endpoint_digits=tuple(digit(x,place)
                          for x in (endpoint_unit,interior,first,last))
    assert endpoint_digits==((2,0,0,1) if e==1 else (1,1,0,1))

    moments=[]
    for s in range(1,e+1):
        P=N//3**s
        PP=row(P,P,mod)
        weights=[D(P,l,PP[l],mod) for l in range(P)]
        s1=s2=0
        for k in range(1,N):
            if k%3:
                inv=pow(k,-1,mod)
                s1+=inv*weights[k//3**s]
                s2+=inv**2*weights[k//3**s]
        moments.append((s1%mod,s2%mod))
    for s in range(1,e):
        z=moments[s-1][0]-moments[s][0]
        assert digit(z,3**(2*e-1))==int(s==e-1)
        assert (moments[s-1][1]-moments[s][1])%N==0
    unit=sum(outer(N,k,mod)*R[k] for k in range(1,N) if k%3)
    unit_digit=digit(unit,place)
    assert unit_digit==(1 if e==1 else 2)
    upper=sum(outer(N,k,mod)*R[k] for k in range(N+1))
    lower=sum(outer(M,k,mod)*S[k] for k in range(M+1))
    total=digit(upper-lower,place)
    assert total==1
    return M,scaled,endpoint_digits,unit_digit,total


def main():
    assert audit_harmonics(5)==80
    print("80 exact aligned harmonic digits")
    print("depth | local  interior-scaled  endpoint signed digits  unit  total")
    for e in range(1,6):
        loc,sc,eds,ud,tot=audit(e)
        print(f"{e:5} | {loc:5}  {sc:15}  {str(eds):22}  {ud:4}  {tot:5}")
    print("endpoint digits ordered: unit, interior scaled, j=0, j=N")


if __name__=="__main__":
    main()
