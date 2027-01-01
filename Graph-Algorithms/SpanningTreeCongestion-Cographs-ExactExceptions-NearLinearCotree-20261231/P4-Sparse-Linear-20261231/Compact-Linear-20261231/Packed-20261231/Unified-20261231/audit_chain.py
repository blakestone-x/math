"""Target later exits, capacity boundaries and deliberately uncompressed suffixes."""
from audit_dyadic import result, code
from verify_packed import graph, oracle
import sys


def main(exe, ref):
    assert __debug__
    print("a d N optimum probes first-only later-success early-failure fallback")
    for a,d in [(4,12),(4,22),(6,32),(4,64),(8,64)]:
        t = ('J', ('U',)+((),)*a, ('U', (), ('J',(),('U',(),('J',)+((),)*d))))
        w = code(t)
        g = graph(t)
        n = len(g)
        deg = list(map(len,g))
        assert oracle(g,deg,n) and not oracle(g,deg,n-1)
        old, = result([ref], ['SHORT '+w])
        assert int(old.split()[2]) == n
        expected = [(j,k,int(z[-1] > 0))
                    for j,k,*z in (list(map(int,s.split(','))) for s in old.split()[5:])]
        caps = [0,1,a-1,a,a+1,a+2,a+3,32]
        out = result([exe], [m+str(b)+' '+w for b in caps for m in ['', 'M']])
        assert len(out)==2*len(caps)
        for i,b in enumerate(caps):
            for z in out[2*i:2*i+2]:
                v = z.split()
                assert int(v[0]) == n and [tuple(map(int,s.split(','))) for s in v[7:]] == expected
            u,f = [list(map(int,z.split()[:7])) for z in out[2*i:2*i+2]]
            assert u[1]==f[1] and u[4]==f[4] and u[3] <= f[3]-f[6]
            if b==32:
                later = f[3]-f[6]-u[3]
                assert later > 0 and f[6]>0
                print(a,d,n,f[0],len(expected),u[3],later,f[6],len(expected)-f[3])
    print("PASS")


if __name__ == '__main__':
    main(*sys.argv[1:])
