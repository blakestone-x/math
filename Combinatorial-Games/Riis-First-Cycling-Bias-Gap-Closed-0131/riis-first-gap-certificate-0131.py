from fractions import Fraction
import scipy.sparse as sp
import scipy.sparse.linalg as sl
import numpy as np

def automaton(w):
    n=len(w)
    return [[max(j for j in range(n+1) if (w[:k]+b).endswith(w[:j])) for b in '01'] for k in range(n)]

def mean(w,p):
    n=len(w);q=1-p
    return sum(1/(p**w[:j].count("1")*q**w[:j].count("0")) for j in range(1,n+1) if w[:j]==w[n-j:])

def probability_certificate(U,V,p):
    a,b=p.numerator,p.denominator; freq=[b-a,a]
    u,v=automaton(U),automaton(V);n,m=len(u),len(v);N=n*m
    den=b*b
    row=[]; col=[]; dat=[]; rhs=np.zeros(N)
    terms=[]
    for i in range(n):
        for j in range(m):
            k=i*m+j;row.append(k);col.append(k);dat.append(1)
            tr=[];const=0
            for x in range(2):
                for y in range(2):
                    prob=freq[x]*freq[y]
                    I,J=u[i][x],v[j][y]
                    if I<n and J<m:
                        tr.append((I*m+J,prob))
                        row.append(k);col.append(I*m+J);dat.append(-prob/den)
                    else:
                        const+=prob*(int(I==n)-int(J==m))
            rhs[k]=const/den
            terms.append((tr,const))
    sol=sl.spsolve(sp.csr_matrix((dat,(row,col)),shape=(N,N)),rhs)
    # Any vector of rational entries is a valid proposal; all certification below is exact.
    D=10**12
    z=[int(round(D*float(x))) for x in sol]
    residual=max(abs(den*z[k]-sum(prob*z[l] for l,prob in tr)-D*const) for k,(tr,const) in enumerate(terms))
    # The expected exit at each state is at most min(n/P(U),m/P(V)) (disjoint blocks).
    # At initial state the stronger exact E[min(TU,TV)] <= min(mean(U),mean(V)) applies.
    error=Fraction(residual,den*D)*min(mean(U,p),mean(V,p))
    return Fraction(z[0],D)-error

def certify_triangle(words,lo,hi):
    for U,V in zip(words,words[1:]+words[:1]):
        L,R=probability_certificate(U,V,lo),probability_certificate(U,V,hi)
        # Uniform expected time <= min(μ_U(hi) upper bound, μ_V etc), bound each term
        def ub(w):
            return sum(1/(lo**w[:j].count("1")*(1-hi)**w[:j].count("0")) for j in range(1,len(w)+1) if w[:j]==w[len(w)-j:])
        M=4*min(ub(U),ub(V))/(lo*(1-hi))
        chord=M*(hi-lo)**2/8
        assert min(L,R)>chord
        assert min(L,R)>Fraction("0.0000018")
        assert chord<Fraction("0.000000085")
        print("edge",U,V,"endpoint bounds",float(L),float(R),"chord",float(chord))

if __name__=="__main__":
    w=["111000","1"+"0"*18+"1"+"0"*10,"0"*19+"1"+"0"*34]
    certify_triangle(w,Fraction("0.0905365"),Fraction("0.0905393"))
    w=["0"*22+"1"+"0"*33,"01110000","0"*2+"1"+"0"*17+"1"+"0"*11]
    certify_triangle(w,Fraction("0.0905393"),Fraction("0.0905404"))
