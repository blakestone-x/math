"""Leading reciprocal power in units of K*. Integer counts throughout."""
from itertools import combinations_with_replacement as multisets, product


def layer(n):
    return n*n//4


def capacity(hot, cold, probes=()):
    """Sharp leading coefficient under the assumptions in README.md."""
    p = tuple(probes)
    counts = (hot,cold)+p
    if not all(type(x) is int and x>0 for x in counts):
        raise ValueError("All channel counts must be positive integers.")
    m,h = sorted((hot,cold))
    if len(p) == 0:
        return m
    if len(p) == 1:
        return min(h,m+p[0])
    if len(p) == 2:
        a,b = sorted(p)
        return max(m+min(h,a)+min(h,b),min(h+a,m+b))
    # Count layers by a sweep over distinct heights, even for very large counts.
    value = prev = 0
    for left, x in zip(range(len(counts),0,-1),sorted(counts)):
        value += (x-prev)*layer(left)
        prev = x
    return value


def best(total, probes):
    """Best coefficient over positive allocations of total terminal modes."""
    if type(total) is not int or type(probes) is not int or probes<0 or total<probes+2:
        raise ValueError("Need at least one channel per terminal.")
    if probes <= 1:
        return total//2
    if probes == 2:
        return 3*total//4
    q,r = divmod(total,probes+2)
    return q*layer(probes+2)+layer(r)


def exhaustive():
    if not __debug__:
        raise RuntimeError("Use Python with assertions enabled.")
    # No sorting across terminal roles. Iterate all ordered compositions.
    cases = 0
    for total in range(2,17):
        for n in range(2,total+1):
            peak = 0
            for gaps in multisets(range(total-n+1),n-1):
                marks = (0,)+gaps+(total-n,)
                c = tuple(1+y-x for x,y in zip(marks,marks[1:]))
                assert sum(c) == total
                val = capacity(c[0],c[1],c[2:])
                if n >= 5:
                    assert val == sum(layer(sum(x>=k for x in c))
                                      for k in range(1,max(c)+1))
                peak = max(peak,val)
                cases += 1
            assert peak == best(total,n-2)
    assert cases == sum(2**(s-1)-1 for s in range(2,17))
    print("PASS",cases,"ordered allocations through 16 total modes")
    cases = 0
    for h,m,P in product(range(1,20),range(1,20),range(2,50)):
        if h<m:
            continue
        got = max(capacity(h,m,[a,P-a]) for a in range(1,P))
        assert got == max(m+min(2*h,P),min((m+h+P)//2,m+P-1))
        cases += 1
    print("PASS",cases,"fixed lead and two-probe allocation problems")


if __name__ == "__main__":
    exhaustive()
