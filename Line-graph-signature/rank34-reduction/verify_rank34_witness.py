from fractions import Fraction as Q


def cycle(lo, length):
    return [(lo+i, lo+(i+1)%length) for i in range(length)]


def exact_inertia(A):
    A = [list(map(Q,row)) for row in A]
    p = neg = 0
    while A:
        n = len(A)
        i = next((i for i in range(n) if A[i][i]), None)
        if i is None:
            ij = next(((i,j) for i in range(n) for j in range(i+1,n)
                       if A[i][j]), None)
            if ij is None:
                return p,n,neg
            i,j = ij
            order = [i,j]+[k for k in range(n) if k not in (i,j)]
            A = [[A[k][l] for l in order] for k in order]
            t = A[0][1]
            A = [[A[k][l]-(A[k][0]*A[1][l]+A[k][1]*A[0][l])/t
                  for l in range(2,n)] for k in range(2,n)]
            p += 1
            neg += 1
        else:
            ids = [j for j in range(n) if j!=i]
            t = A[i][i]
            p += t>0
            neg += t<0
            A = [[A[k][l]-A[k][i]*A[i][l]/t for l in ids] for k in ids]
    return p,0,neg


def line_inertia(E):
    Z = list(map(set,E))
    assert all(len(z)==2 for z in Z)
    assert len(set(map(frozenset,Z)))==len(E)
    return exact_inertia([[int(i!=j and bool(u&v)) for j,v in enumerate(Z)]
                          for i,u in enumerate(Z)])


def amplifier(k):
    E=cycle(0,5)
    port=0
    for i in range(k):
        x=5+9*i
        y=x+4
        E += [(port,x)] + cycle(x,4) + [(x+1,y)] + cycle(y,5)
        port=y+1
    return E,port


E,port=amplifier(16)
E += [(port,149)] + cycle(149,4)
assert len(E)==186 and len({v for e in E for v in e})==153
assert 186-153+1==34
ans=line_inertia(E)
assert ans==(101,1,84)
print('vertices=153 edges=186 cyclomatic=34 inertia=',ans,'signature=',ans[0]-ans[2])
