from math import gcd, isqrt

def odd_divisors(n):
    while n % 2 == 0:
        n //= 2
    p=3
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:
                n//=p
        p+=2
    if n>1:
        yield n

tested=0
for n in list(range(4,20001,2))+[4*77**2,2*17**3*19**2,2**12*7**2*11**3]:
    if any(gcd(n,p-1)!=2 for p in odd_divisors(n)):
        continue
    tested+=1
    if n>10**8:
        continue
    for L in range(3,isqrt(n-1)+1,2):
        if (n-1)%L==0:
            assert pow(L,n,n*n)!=1
assert all(gcd(4*77**2,p-1)==2 for p in (7,11))
print(f"Checked the gcd condition at {tested} qualifying examples; replayed their lead obstruction under the stated size cap.")
