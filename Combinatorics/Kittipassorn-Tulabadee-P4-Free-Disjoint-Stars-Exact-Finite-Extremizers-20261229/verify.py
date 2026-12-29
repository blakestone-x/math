from math import comb

def parts(n,lo):
    if n==0: yield ()
    for j in range(lo,n+1):
        for q in parts(n-j,j): yield (j,)+q

def val(q,l,a):
    e=[1]+[0]*l
    for v in q:
        w=comb(v-1,a-1)
        for j in range(l,0,-1): e[j]+=w*e[j-1]
    return e[l]

def form(n,m,l,a):
    b,r=divmod(n,m)
    return sum(comb(r,j)*comb(m-r,l-j)*comb(b,a-1)**j*
               comb(b-1,a-1)**(l-j)
               for j in range(max(0,l-m+r),min(l,r)+1))

checks=exts=0
for a in range(4,7):
    for n in range(a,44):
        ps=list(parts(n,a))
        for l in range(1,min(8,n//a)+1):
            scores=[val(q,l,a) for q in ps]
            best=max(scores)
            winners=[q for q,v in zip(ps,scores) if v==best]
            assert all(q[-1]-q[0]<=1 for q in winners)
            fs={m:form(n,m,l,a) for m in range(l,n//a+1)}
            assert best==max(fs.values())
            assert sorted(len(q) for q in winners)==sorted(m for m,v in fs.items() if v==best)
            checks+=len(ps)
            exts+=len(winners)
assert 18**(3*17-1)>17**(3*17)
assert 19**(3*18-1)<18**(3*18)
assert 52**(4*51-1)>51**(4*51)
assert 53**(4*52-1)<52**(4*52)
print(checks,exts)

