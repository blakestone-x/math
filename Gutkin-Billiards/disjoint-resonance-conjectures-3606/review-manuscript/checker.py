"""Exact finite regression for Gutkin disjointness; not a substitute for the proof."""
import functools, sys
p = 1000003
B = int(sys.argv[1]) if len(sys.argv) > 1 else 90
assert all(p % k for k in range(2, int(p**0.5)+1))
assert 3 <= B < p

def trim(a):
    while a and a[-1] == 0: a.pop()
    return a

def remove_linear(a, root):
    b = [0]*(len(a)-1)
    for j in range(len(b)-1, -1, -1):
        b[j] = (a[j+1]+root*(b[j+1] if j+1<len(b) else 0)) % p
    assert (a[0]+root*b[0]) % p == 0
    return trim(b)

@functools.cache
def f(n):
    a = [0]*(n+2)
    for i,v in ((0,1-n),(1,n+1),(n,-n-1),(n+1,n-1)): a[i] = v % p
    for _ in range(3): a = remove_linear(a,1)
    if n%2: a = remove_linear(a,-1)
    assert a[-1] == n-1
    assert len(a)-1 == n-2-(n%2)
    return a

@functools.cache
def inverse(a): return pow(a,-1,p)

def rem(a,b):
    a = a.copy()
    m = len(b)
    iv = inverse(b[-1])
    for shift in range(len(a)-m,-1,-1):
        q = a[shift+m-1]*iv%p
        if q:
            for j,v in enumerate(b):
                a[shift+j]=(a[shift+j]-q*v)%p
    return trim(a[:m-1])

def gcd_degree(a,b):
    while b: a,b=b,rem(a,b)
    return len(a)-1

count=0
for n in range(2,B+1):
    for m in range(2,n):
        assert gcd_degree(f(n),f(m)) == 0, (m,n)
        count+=1
print(f"Verified gcd=1 modulo {p} for {count} pairs with 2 <= m < n <= {B}.")
