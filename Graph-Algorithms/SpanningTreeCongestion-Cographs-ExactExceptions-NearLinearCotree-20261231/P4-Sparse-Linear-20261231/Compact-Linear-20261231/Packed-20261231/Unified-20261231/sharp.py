"""Sharp error and the obstruction to a refinement radius below six."""
import sys
from audit_dyadic import graph, labels, oracle, code, result

def family(g):
    a=() if g==2 else ('U',)+((),)*(g-1)
    c=('J',)+((),)*g
    h=('U',a,c,c)
    return ('J',h,h)

def test(lean,cpp):
    assert __debug__
    for j in range(1,6):
        g=1<<j
        t=family(g)
        G=graph(t)
        w=code(t)
        s=3*g-1
        assert len(G)==2*s
        checks=[];ref=[];wanted=[];costs=[]
        for i,k in sorted(set([(0,8*g-4),(j,4),(j-1,12 if g==2 else 14)])):
            if i==0: D=([s]*(g-1)+[4*g-2]*(2*g))*2
            elif i==j: D=([2]*(g-1)+[3]*g+[2]*g)*2
            else: D=([5]*(g-1)+[7]*(2*g))*2
            assert labels(t,1<<i)==D,(j,i)
            for p in (k-1,k):
                assert oracle(G,D,p)==(p==k)
                checks.append(f'{1<<i} {p} : {w}')
                wanted.append(str(int(p==k)))
                ref.append(f'{i} {p} {w}')
                costs.append(D)
        for flags in ([],['--force']):
            assert result([cpp,'--threshold']+flags,checks)==wanted
        for line,y,D in zip(result([lean],ref),wanted,costs,strict=True):
            row,d=line.split()
            assert list(map(int,d.split(',')))==D
            assert (int(row.split(',')[-1])>0)==(y=='1')
        print(f'g={g} n={len(G)} P={8*g-4} coarse=4 finer={12 if g==2 else 14} error={4*(g-1)}')
    print('PASS costs and both sides of each threshold with graph matching, Lean and both C++ modes')
if __name__=='__main__':
    test(*sys.argv[1:])
