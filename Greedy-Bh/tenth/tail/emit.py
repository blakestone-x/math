"""Input for cover.cpp. The matrix is transmitted by columns."""
from tenth import *


def rows(j):
    L,A,T = period(j),slope(j),oldperiod(j)
    C,R = system(j)
    yield [j,L,T,*E[j]]
    yield from (a[:-1] for a in A)
    for z,s,u in C:
        yield z
    roots = prev.rays(j)
    require(sorted(roots)==[r for r in range(T) if model(r)==j])
    yield [len(roots)]
    for r in roots:
        q = max(L*base(h)[-1]-h*E[j][-1] for h in range(r,L,T))
        yield [r,q]
        for a,c in zip(A,basis(r)):
            yield [L*y-r*x for x,y in zip(a[:-1],c[:-1])]


def payload(j):
    return ''.join(' '.join(map(str,row))+'\n' for row in rows(j))


if __name__=='__main__':
    if len(sys.argv)!=2 or int(sys.argv[1]) not in E:
        sys.exit('usage: python3 -B emit.py {0|1|2|3|13}')
    print(payload(int(sys.argv[1])),end='')
