"""An exact negative control for residue histograms of the holes."""
from collections import Counter


def data(m,k,swap):
    assert m>=3 and k>=2*m+2
    T = 10**k
    x,y = (809,800) if swap else (800,809)
    u = T-10**(m+2)+x
    v = T-10**(m+1)+y
    return u,v,T-1


def profile(n):
    w = str(n)
    return (int(w[0]),tuple(r for r in range(1,100) if r%10 and str(r) in w))


def test(m,k,swap,verbose):
    T = 10**k
    B = 8*T
    earlier = data(m,k,swap)
    a,b = B-3,B-2
    free = [*earlier,B-1]
    used = set()
    trace = []
    for j in range(1,51):
        r = 10*(a%10)+int(str(b)[0])
        z = next((x for x in free if str(r) in str(x)),None)
        if z is None:
            z = B
            while z in used or str(r) not in str(z):
                z += 1
            assert z-B <= 1881
            used.add(z)
            name = f'B+{z-B}'
        else:
            free.remove(z)
            name = ('u','v','T-1','B-1')[(*earlier,B-1).index(z)]
        trace.append((j,r,name))
        a,b = b,z
        if b==B:
            break
    assert b==B
    assert free==([T-1,B-1] if swap else [])
    if verbose:
        print('u suffix',earlier[0]%1000,'v suffix',earlier[1]%1000)
        print('step request output')
        for row in trace:
            print(*row)
        print('remaining:', 'T-1 B-1' if swap else 'none')
    return trace


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    for m,k in ((3,8),(6,29),(15,33),(30,64)):
        one,two = [data(m,k,s) for s in (False,True)]
        assert list(map(profile,one))==list(map(profile,two))
        assert profile(one[0])==profile(one[1])==(9,(8,9,99))
        assert profile(one[2])==(9,(9,99))

        def histogram(seq):
            return Counter((profile(n),n%10**m) for n in seq)
        assert histogram(one)==histogram(two)
        runs = [test(m,k,s,m==3) for s in (False,True)]
        if m==3:
            reference = runs
        assert runs==reference
    print('Identical traces at (m,k) = (3,8), (6,29), (15,33), (30,64)')
