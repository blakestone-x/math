#!/usr/bin/env python3
"""Partial independent checks of diamond.md, using only the standard library.

Use python3 verify_diamond.py.  This is neither search through the full
graph's move DAG nor a replacement for the mathematical proof.
"""
from collections import defaultdict
from functools import lru_cache
from math import comb

ADJ = ((2, 3), (2, 3), (0, 1, 3), (0, 1, 2))  # b,c,u,v

@lru_cache(None)
def succeeds(c, clear=True):
    if sum(c) == 1 or (not clear and max(c) == sum(c)):
        return True
    for i, x in enumerate(c):
        if x >= 2:
            for j in ADJ[i]:
                t = list(c)
                t[i] -= 2
                t[j] += 1
                if succeeds(tuple(t), clear):
                    return True
    return False

def check_core():
    for b in range(8):
        for c in range(8-b):
            for u in range(8-b-c):
                assert succeeds((b,c,u,7-b-c-u))
    for b in range(1,7):
        assert succeeds((b,0,0,0)) == (b != 3)
    for t in ((5,0,1,0), (5,0,0,1), (2,0,2,0), (2,0,0,2)):
        assert succeeds(t)
    assert not succeeds((5,1,0,0), False)
    print("direct legal-move checks on the diamond passed")

def F(s):
    return min(2*s-3, (s-3*(s%2))//2)

def path_states(m, cap):
    # Build from the free end. Keep multiplicities for all path
    # configurations, and for those having at most one nonsingleton.
    # A true empty suffix is the only suffix with total zero.
    states = {(0,0,0): [1,1,0]}
    for j in range(m,-1,-1):
        nxt = defaultdict(lambda: [0,0,0])
        for (s,d,w),(cnt,zero,one) in states.items():
            for a in range(cap-s+1):
                y = a+d if j == 0 or s+a == 0 else F(a+d)
                # All weights at or beyond cap exceed either bad value.
                v = nxt[s+a,y,min(cap,w+(a<<(m-j)))]
                v[0] += cnt
                if a <= 1:
                    v[1] += zero
                    v[2] += one
                else:
                    v[2] += zero
        states = nxt
    return states

def check_path(m=4):
    L = 2**m
    cap = 8*L-1
    states = path_states(m, cap)
    total = sum(t[0] for t in states.values())
    assert total == comb(cap+m+1, m+1)
    print("m =", m, "path configurations counted =", total,
          "compressed states =", len(states))
    for M in range(8*L-7,8*L):
        all_bad = ash_bad = 0
        for (s,y,w),(cnt,zero,one) in states.items():
            if s > M:
                continue
            z = M-s
            if z <= 7:
                assert y >= 5
                if z == 1:
                    assert (y == 5) == (w in (8*L-3,8*L-6))
                    if y == 5:  # c singleton, u=v=0
                        all_bad += cnt
                        ash_bad += zero+one
            elif z <= M-2:
                assert 4*y+z >= 7
            elif z == M-1 and y <= 3-2*L:
                assert y == 3-2*L
                assert (z-3)//2 >= 4*L-6
                h = 2*L-4
                for _ in range(m):
                    h = F(h)
                assert h in (0,1)
        print("M =", M, "predicted exceptions =", all_bad,
              "of which almost stacked =", ash_bad)
        if M == 8*L-7:
            assert ash_bad == 0 and all_bad > 0
        if M >= 8*L-4:
            assert all_bad == int(M < 8*L-1)
    print("path transfer and weighted classification checks passed")

if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    check_core()
    check_path()
