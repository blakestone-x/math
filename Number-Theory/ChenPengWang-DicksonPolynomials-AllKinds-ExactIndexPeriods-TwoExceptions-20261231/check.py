from fieldcheck import field
from math import gcd
from collections import Counter

def prime_divisors(n):
    ans=[];p=2
    while p*p<=n:
        if n%p==0:
            ans.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:ans.append(n)
    return ans

def matmul(X,Y,add,mul):
    a,b,c,d=X;w,x,y,z=Y
    return (add(mul(a,w),mul(b,y)),add(mul(a,x),mul(b,z)),add(mul(c,w),mul(d,y)),add(mul(c,x),mul(d,z)))

def period_matrix(T, q, alpha, k, p, add,mul,neg):
    D0=add(add(1,1),neg(k))
    for x in range(q):
        # (D_1,D_0)=(x,2-k), evolve T steps
        M=(x,neg(alpha),1,0);R=(1,0,0,1);j=T
        while j:
            if j&1:R=matmul(R,M,add,mul)
            j//=2
            if j:M=matmul(M,M,add,mul)
        a,b,c,d=R
        if add(mul(a,x),mul(b,D0))!=x or add(mul(c,x),mul(d,D0))!=D0:return False
    return True

def main():
    cases=Counter();exceptions=[]
    for p,d in [(2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2),(11,1),(13,1),(2,4),(17,1),(19,1),(23,1),(5,2),(3,3),(29,1),(31,1),(2,5),(37,1)]:
        q,ad,mu,ne=field(p,d)
        addtab=[[ad(x,y) for y in range(q)] for x in range(q)]
        multab=[[mu(x,y) for y in range(q)] for x in range(q)]
        negtab=[ne(x) for x in range(q)]
        add=lambda x,y:addtab[x][y]
        mul=lambda x,y:multab[x][y]
        neg=lambda x:negtab[x]
        squares={mul(x,x) for x in range(1,q)}
        for alpha in range(1,q):
            # Actual period from safe universal bound, repeatedly remove prime divisors.
            full=p*(q*q-1)
            for k in range(q):
                T=full
                assert period_matrix(T,q,alpha,k,p,add,mul,neg)
                for r in prime_divisors(T):
                    while T%r==0 and period_matrix(T//r,q,alpha,k,p,add,mul,neg):T//=r
                pi=(q*q-1)//(2 if p!=2 and alpha in squares else 1)
                generic=pi*(p if k and alpha in squares else 1)
                expected=generic//(2 if q in (3,5) and alpha==1 and k==2 else 1)
                if T!=generic:exceptions.append((q,alpha,k,T,generic))
                assert T==expected,(q,alpha,k,T,expected)
                cases[q]+=1
        print(q, cases[q],flush=True)
    print('EXCEPTIONS',exceptions)
    print('PASS',sum(cases.values()),'parameter triples')
if __name__=='__main__':main()
