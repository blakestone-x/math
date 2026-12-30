from random import Random
from itertools import combinations, product

R = Random(170901670)

def flow(n, es, w):
    N = 2*n+2
    s, t = 2*n, 2*n+1
    C = [[0]*N for _ in range(N)]
    for v in range(n):
        C[s][v] = w[v]
        C[n+v][t] = w[v]
    for a,b in es:
        C[a][n+b] = C[b][n+a] = sum(w)+1
    F = [row[:] for row in C]
    val = 0
    while True:
        pred, Q = {s:s}, [s]
        for v in Q:
            for z in range(N):
                if z not in pred and F[v][z]>0:
                    pred[z] = v
                    Q.append(z)
        if t not in pred:
            break
        x, d = t, sum(w)+1
        while x!=s:
            d = min(d,F[pred[x]][x])
            x = pred[x]
        x=t
        while x!=s:
            v=pred[x]
            F[v][x]-=d
            F[x][v]+=d
            x=v
        val+=d
    Y=[C[a][n+b]-F[a][n+b]+C[b][n+a]-F[b][n+a] for a,b in es]
    r=[2*z for z in w]
    for (a,b),y in zip(es,Y):
        r[a]-=y
        r[b]-=y
    assert sum(Y)==val and min(r,default=0)>=0
    return val,Y,r

checks=0
inst=0
for n in range(1,8):
    for repeat in range(80):
        es=[e for e in combinations(range(n),2) if R.randrange(2)]
        w=[R.choice([0,1,2,3,7,1000,10**30+3]) for _ in range(n)]
        L,Y,r=flow(n,es,w)
        covers=[x for x in product(range(2),repeat=n)
                if all(x[a]+x[b]>=1 for a,b in es)]
        for B in [0,1,2,3,5,13,1000]:
            a=[min(y,B+1) for y in Y]
            b=[min(z,B+1) for z in r]
            wp=b[:]
            for (u,v),y in zip(es,a):
                wp[u]+=y
                wp[v]+=y
            Lp,_,_=flow(n,es,wp)
            assert Lp==2*sum(a)
            for x in covers:
                D=2*sum(z*v for z,v in zip(w,x))-L
                Dp=sum(z*v for z,v in zip(wp,x))-sum(a)
                assert (D<=B)==(Dp<=B)
                if D<=B:
                    assert D==Dp
                checks+=1
        inst+=1
print('weighted instances:',inst)
print('exact gap-window covers:',checks)
print('ALL CHECKS PASS')
