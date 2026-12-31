"""Exact integer corroboration of capacity criterion and sharp threshold."""
from math import comb, gcd, isqrt

def divisors(m):
    for h in range(1,isqrt(m)+1):
        if m%h==0:
            yield h
            if h*h!=m:
                yield m//h

def cap(n,d,h):
    # dp[u][k]: maximum capacity at degree u and absolute factor count
    # k, truncated at 2. None means infeasible.
    dp=[[None]*3 for _ in range(d+1)]
    dp[0][0]=0
    for u in range(d):
        for k in range(3):
            if dp[u][k] is None:
                continue
            for t in range(1,d-u+1):
                for j in range(1,(d-u)//t+1):
                    v=u+t*j
                    z=min(2,k+t)
                    val=dp[u][k]+(comb(n+j,j)-1)*gcd(h,t)//h
                    if dp[v][z] is None or val>dp[v][z]:
                        dp[v][z]=val
    return dp[d][2]

def main():
    total=bad=good=base_bad_profiles=0
    for n in range(2,13):
        for d in range(2,17):
            m=comb(n+d-1,d-1)
            base_bad=(d==2 and n%2==1) or (n==2 and d in (3,4))
            assert (cap(n,d,m)>=1)==base_bad, (n,d)
            for h in divisors(m):
                got=cap(n,d,h)>=m//h
                assert got==(base_bad or h<=n), (n,d,m,h)
                total+=1
                bad+=got
                good+=not got
                base_bad_profiles+=base_bad
    print(f"PASS {total} divisor profiles; {bad} reducible; {good} stable; "
          f"{base_bad_profiles} base-bad profiles")
    # For the all-field adjusted odd degree quadratic construction,
    # the unconditional rational-factor capacity yields all g>1 cases.
    count=0
    for n in range(2,1001):
        m=n+1 if (n+1)%2 else n+2
        for h in divisors(m):
            g=m//h
            assert (cap(n,2,h)>=g)==(g>1), (n,m,h)
            count+=1
    print(f"PASS {count} adjusted-odd-degree quadratic profiles")

if __name__=="__main__":
    main()
