"""2859: exact local computations in Q[t]/(t^2-4t+1)."""
from itertools import combinations, product


def add(a,b):
    return a[0]+b[0], a[1]+b[1]


def sub(a,b):
    return a[0]-b[0], a[1]-b[1]


def mul(a,b):
    u = a[1]*b[1]
    return a[0]*b[0]-u, a[0]*b[1]+a[1]*b[0]+4*u


def scale(a,k):
    return a[0]*k, a[1]*k


def bits(arr):
    return ''.join(str(z[1]) for z in arr)


def norm(x,y):
    return add(mul(x,x),mul(y,y))


s,t = (1,0),(0,1)
L = (s,t)


def transversal(i,j,k):
    # Gram matrix [[i,h/2],[h/2,j]].
    h = sub(add(i,j),k)
    T = sub(scale(mul(i,j),4),mul(h,h))
    assert T!=(0,0)

    def Q(p):
        a,b = p
        return sub(add(mul(j,mul(a,a)),mul(i,mul(b,b))),mul(h,mul(a,b)))

    possible = []
    for x,y,z in product(L,repeat=3):
        p = sub(add(i,x),y), sub(add(j,x),z)
        if Q(p)==mul(x,T):
            possible.append((bits((x,y,z)),p))
    assert len(possible)==3
    result = []
    for (_, (a,b)), (_, (c,d)) in combinations(possible,2):
        u = Q((sub(a,c),sub(b,d)))
        mask = [w for w in L if mul(scale(w,2),T)==u]
        assert len(mask)==1
        result.extend(mask)
    print(bits((i,j,k)),*(v for v,_ in possible),bits(result))


def third_double():
    print("four bits / 2x / 2y / squared norm times four")
    count = 0
    for a,b,c,d in product(L,repeat=4):
        # 2y = 1+(c-d)/(t-1); 2x = 2y + b-a
        Y = s if c==d else ((2,0) if c==t else (0,0))
        X = add(Y,sub(b,a))
        if norm(sub(X,(2,0)),Y)!=scale(a,4):
            continue
        if norm(sub(X,s),sub(Y,sub((2,0),t)))!=scale(c,4):
            continue
        assert norm(X,sub(Y,(2,0)))==scale(b,4)
        assert norm(sub(X,s),sub(Y,t))==scale(d,4)
        w = norm(X,Y)
        print(bits((a,b,c,d)),X,Y,w)
        if w not in ((0,0),scale(s,4),scale(t,4)):
            assert w==scale(s,8)
            count += 1
    assert count==1


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    print("anchor bits / feasible assignments / half within-squares in pair order")
    for a in product(L,repeat=3):
        transversal(*a)
    third_double()
