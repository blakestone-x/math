from math import isqrt

p = 1_000_000_007
assert all(p % k for k in range(2, isqrt(p) + 1))

def sequence(w, n):
    # Apply one diagonal-exclusion transfer, summing over allowed predecessor
    # submasks rather than testing all possible predecessor masks.
    m=(1<<w)-1
    weight=[pow(2,t.bit_count(),p) for t in range(m+1)]
    v=weight[:]
    ans=[sum(v)%p]
    for _ in range(n):
        z=v[:]
        for j in range(w):
            for t in range(m+1):
                if t>>j&1:
                    z[t]=(z[t]+z[t^(1<<j)])%p
        v=[weight[t]*z[m&~((t<<1)|(t>>1))]%p for t in range(m+1)]
        ans.append(sum(v)%p)
    return ans

def det(H):
    a=[row[:] for row in H]
    d=1
    for i in range(len(a)):
        j=next((j for j in range(i,len(a)) if a[j][i]),None)
        if j is None:return 0
        if j!=i:
            a[i],a[j]=a[j],a[i];d=-d
        q=a[i][i]; d=d*q%p
        inv=pow(q,-1,p)
        for j in range(i+1,len(a)):
            t=a[j][i]*inv%p
            for k in range(i,len(a)):
                a[j][k]=(a[j][k]-t*a[i][k])%p
    return d

for w,d in [(3,4),(4,6),(5,9),(7,25),(8,36)]:
    a=sequence(w,2*d-1)
    D=det([[a[i+j+1] for i in range(d)] for j in range(d)])
    assert D
    print(f'width {w}, order {d}, Hankel determinant modulo {p}: {D}')
