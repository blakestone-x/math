from math import factorial, comb

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    return c

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

L=[[2],[0,1]]
C=[None,None]
D=[1,1]
for n in range(2,80):
    L.append(add([0]+L[-1],L[-2]))
    C.append(L[-1].copy())
    C[-1][0]-=(-1)**n
    D.append(sum(v*factorial(i) for i,v in enumerate(L[-1])))

checked=0
best_num,best_den,best_at=0,1,None
for m in range(11,80):
    for k in range(2,m//2+1):
        M=m//k
        e=sum((m//j)*D[m-j] for j in range(k+1,m+1))
        e+=sum((m//l)*D[m-2*l] for l in range(k,m//2+1))
        e+=2*sum(comb(M,q)*comb(q,h)*D[m-k*(q+h)]
                 for q in range(2,M+1)
                 for h in range(min(q,M-q)+1))
        den=factorial(m-k)
        assert e<den, (m,k,e,den)
        if e*best_den>best_num*den:
            best_num,best_den,best_at=e,den,(m,k)
        checked+=1
print(checked,best_num,best_den,best_at)

def parts(n,lo=2):
    if n==0: yield ()
    for j in range(lo,n+1):
        for p in parts(n-j,j): yield (j,)+p

def key(p,n):
    return tuple((-1)**(k+1)*p.count(k) for k in range(2,n+1))

def poly(p):
    z=[1]
    for l in p: z=mul(z,C[l])
    return z

pairs=prefixes=0
for m in range(4,11):
    ps=sorted(parts(m),key=lambda p:key(p,m))
    polys=[poly(p) for p in ps]
    for i in range(1,len(ps)):
        for j in range(i):
            total=0
            active=False
            for t in range(m,-1,-1):
                coeff=polys[i][t]-polys[j][t]
                active=active or coeff!=0
                total+=coeff*factorial(t)
                if active:
                    assert total>0,(m,ps[i],ps[j],t,total)
                    prefixes+=1
                else: assert total==0
            pairs+=1
print(pairs,prefixes)

