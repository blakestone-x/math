from math import comb

# Each type is (order,triangle indicator). For order 1 and 2
# the star is the unique connected component of that size.
types = [(1,0),(2,0),(3,0),(3,1)] + [(v,0) for v in range(4,37)]

def parts(n,start=0):
    if n==0:
        yield ()
    for i in range(start,len(types)):
        v,k=types[i]
        if v>n: break
        for q in parts(n-v,i):
            yield (i,)+q

def val(q,l):
    e=[1]+[0]*l
    for i in q:
        v,k=types[i]
        w=3 if k else (comb(v-1,2) if v>=3 else 0)
        for j in range(l,0,-1):
            e[j]+=w*e[j-1]
    return e[l]

def candidates(n,l):
    d,r=divmod(n,3)
    if r==0: rem=[()]
    elif r==1: rem=[(0,)]
    else: rem=[(0,0),(1,)]
    qs=[tuple(sorted((3,)*d+q)) for q in rem]
    for d in range(n//3+1):
        N=n-3*d
        for m in range(1,N//4+1):
            if d+m<l: continue
            b,r=divmod(N,m)
            # indices >=4 equal the corresponding component order.
            qs.append(tuple(sorted((3,)*d+(b,)*(m-r)+(b+1,)*r)))
    return qs

checks=exts=instances=zero=0
for n in range(1,37):
    ps=list(parts(n))
    for l in range(1,7):
        scores=[val(q,l) for q in ps]
        best=max(scores)
        winners={q for q,v in zip(ps,scores) if v==best}
        checks+=len(ps)
        if n<3*l:
            assert best==0 and len(winners)==len(ps)
            zero+=1
            continue
        cs=candidates(n,l)
        top=max(val(q,l) for q in cs)
        assert best==top
        assert winners=={q for q in cs if val(q,l)==top}
        exts+=len(winners)
        instances+=1
assert 6**9>5**10 and 7**11<6**12
print(f"partition/objective evaluations: {checks}")
print(f"positive-count instances: {instances}; maximizing isomorphism types: {exts}")
print(f"zero-count instances: {zero}")
print("All exact checks including threshold inequalities passed.")

