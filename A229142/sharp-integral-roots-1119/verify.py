"""Exact arithmetic checks for generalized Delannoy exponential roots."""
from functools import lru_cache
from math import comb, factorial, gcd, lcm, prod

# Peter Bala, Jan 13, 2016: printed series coefficients (the shifted convention) for r=3,..,10.
DATA = {
    3: ('A081798', [1,1,4,42,639,11571]),
    4: ('A082488', [1,1,13,893,99125,13706093]),
    5: ('A082489', [1,1,61,38101,42394381]),
    6: ('A229049', [1,1,361,2496841,34333162981]),
    7: ('A229674', [1,1,2521,227042761,45630126074821]),
    8: ('A229675', [1,1,20161,27243357121,92350114520267521]),
    9: ('A229676', [1,1,181441,4168213439041,270123052269252349441]),
    10: ('A229677', [1,1,1814401,791960304240001,1096699347338442061435201])
}

@lru_cache(None)
def paths(v):
    # Keep track of coordinate 0 steps; don't use the binomial formula.
    if max(v) == 0:
        return [1]
    a = [0]*(v[0]+1)
    for i in range(len(v)+1):
        w = tuple(t-int(i == j or i == len(v)) for j,t in enumerate(v))
        if min(w) >= 0:
            for k,c in enumerate(paths(w)):
                a[k+int(i==0)] += c
    return a

def exact(u,v):
    a,b=divmod(u,v)
    assert b == 0
    return a

def series(a,h):
    f=[1]
    for n in range(1,len(a)):
        f.append(exact(sum(a[j]*f[n-j] for j in range(1,n+1)),n*h))
        assert f[n]>=0
    return f

def euler(E):
    # Add each geometric factor to a truncation by dynamic programming.
    N=len(E)-1
    f=[1]+[0]*N
    for i in range(1,N+1):
        for j in range(N,i-1,-1):
            f[j] += sum(f[j-i*k]*comb(E[i]+k-1,k) for k in range(1,j//i+1))
    return f

N=36
cases=base=sharp=0
for r in range(2,31):
    H=factorial(r-1)
    W={}
    E=[0]
    S=[0]
    K=factorial(r-2)
    A=[1]
    for n in range(1,N+1):
        row=[1]
        e=es=0
        for k in range(1,n+1):
            m=n+(r-1)*k
            b=prod(comb(n+j*k,k) for j in range(r))
            row.append(b)
            # Recursion subtracts proper powers, independently of mu.
            w=b-sum(W[n//d,k//d] for d in range(2,k+1) if n%d==k%d==0)
            assert w>=0 and w%(H*lcm(m,n))==0
            W[n,k]=w
            e+=w//n
            es+=exact((n-k)*w,n*m*K)*K
            cases+=1
        if r<=5 and n<=5:
            assert row==paths((n,)*r)
            base+=1
        E.append(e)
        S.append(es)
        A.append(sum(row))
    assert gcd(*E)==H and gcd(*S)==K
    for p in range(2,r+1):
        if any(p%d==0 for d in range(2,p)) or (r*(r-1))%p:
            continue
        q=p
        while (r*(r-1))%(q*p)==0:
            q*=p
        if r%p==0:
            assert exact(q*E[q],factorial(r))%p==1
        assert exact(q*S[q],factorial(r))%p==(1 if r%p==0 else -1)%p
        sharp+=1
    f=series(A,1)
    shifted=[0]+A[:-1]
    g=series(shifted,1)
    if r in DATA:
        seq,values=DATA[r]
        assert g[:len(values)]==values and f[1]==factorial(r)+1
        print(seq,'PASS shifted',values,'literal starts',f[:4])
    assert euler([v//K for v in S])==series([v-1 for v in shifted],K)
    assert euler([v+int(j==1) for j,v in enumerate(S)])==g
    assert euler([v//H for v in E])==series([v-1 for v in A],H)
    assert euler([v+int(j==1) for j,v in enumerate(E)])==f
print('PASS',base,'literal step rows;',cases,'refined lcm checks;',sharp,'prime-power witnesses;')
print('PASS four Euler series through degree',N,'for r=2..30; gcds equal (r-1)! and (r-2)! in every case')
