"""Integer diagnostics for labelled join-index patterns; no floating angles."""
from itertools import combinations


def gaps(I, h):
    return [v-u for u, v in zip(I, I[1:]+(I[0]+h,))]


def verify(h):
    m = (h-1)//2
    accepted = triples = 0
    for size in range(1,h):
        for I in combinations(range(h),size):
            pos = tuple(sorted(m*i % h for i in I))
            ok = max(gaps(pos,h))<=m
            odd = [i for i,t in zip(I,gaps(I,h)) if t%2]
            assert len(odd)%2 == 1
            assert ok == (len(odd)>=3)
            if not ok:
                continue
            accepted += 1
            triples += (size==3)
            J = tuple(odd[:3])
            assert all(t%2 for t in gaps(J,h))
            # Positive angular increments of q^j in h-th root steps.
            inc = [m*t % h for t in gaps(J,h)]
            assert all(0<t<=m for t in inc) and sum(inc)==h
    assert accepted == 2**h-h*2**m-2
    assert triples == h*(h*h-1)//24
    print(h,accepted,triples)


if __name__=="__main__":
    print("h proper-nonempty-patterns triples")
    for h in range(5,18,2):
        verify(h)
    print("PASS")
