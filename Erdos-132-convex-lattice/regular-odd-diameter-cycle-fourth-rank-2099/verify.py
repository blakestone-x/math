"""Exact cyclic and integer diagnostics, not a finite substitute for geometry."""
from math import gcd


def offset(j,k,h):
    return min((j-k)%h,(k-j)%h)


def check_offsets(h):
    m = h//2
    assert gcd(h,m) == 1
    for p in range(h):
        left, right = (p+m)%h, (p-m)%h
        assert offset(left,right,h) == 1
        for q in [(p+1)%h,(p-1)%h]:
            assert {offset(left,q,h),offset(right,q,h)} == {m-1,m}
        for x in [left,right]:
            assert offset(p,x,h) == m
    # Nearest active directions for all junctions; m-1 gives B.
    assert sum(offset(0,j,h) == m for j in range(h)) == 2
    assert sum(offset(0,j,h) == m-1 for j in range(h)) == 2


def check_independent(h):
    m, full = h//2, (1 << h)-1
    for selected in range(1 << h):
        successor = ((selected << m) & full) | (selected >> (h-m))
        if 2*selected.bit_count() > h:
            assert selected & successor
        assert (selected & successor).bit_count() <= selected.bit_count()
    return 1 << h


if __name__ == "__main__":
    orders, masks, rows, survivors = 0, 0, 0, 0
    for h in range(7, 502, 2):
        check_offsets(h)
        orders += 1
        if h <= 19:
            masks += check_independent(h)
        if h <= 101:
            for j in range(1,h+1):
                for i in range(j):
                    for s in (0,1,h-1,h,h+1,2*h,3*h+1):
                        assert min(2*s,2*h)+2*i < h+j+i+s
                        rows += 1
                    if 2*j+2*i > h+j+i:
                        assert 2*j > h and j+2*i < h+j+i
                        survivors += 1
    print("PASS: offset orders:", orders)
    print("PASS: junction subset masks:", masks)
    print("PASS: third-rank rows:", rows)
    print("PASS: possible double-rich rows and fourth bound:", survivors)
