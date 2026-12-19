"""Numerical checks of the group selector and its expansion by tree splits.

Run with NumPy. These finite checks concern matrix identities, the forced
zero pattern before sparse final relabelings, and all binary leaf routes.
"""
from itertools import combinations
import numpy as np
from tree import split, eye, rng


def selector(g, h, target=None):
    random = target is None
    if random:
        a = rng.standard_normal(g)
        a /= np.linalg.norm(a)
        theta = rng.uniform(0, np.pi/4, g)
    else:
        a = eye(g)[target[0]]
        theta = np.zeros(g)
        if target[0] >= 0:
            theta[target[0]] = np.pi/4
    hubs = list(combinations(range(g), 2))
    B = np.column_stack([a]+[a[j]*eye(g)[i]-a[i]*eye(g)[j] for i,j in hubs])
    assert np.max(abs(B@B.T-eye(g))) < 1e-13
    T, C = np.diag(np.sin(theta)), np.diag(np.cos(theta))
    D = T@T
    P = np.block([[D,T@C@B],[B.T@C@T,eye(len(hubs)+1)-B.T@D@B]])
    assert np.max(abs(P@P-P)) < 1e-13
    L = 2**h
    slots = []
    leaves = []
    phase = list(range(g,g+1+len(hubs)))
    for i in range(g):
        nodes = [(i,T[i,i])]
        private = []
        for level in range(h):
            nxt = []
            for index,t in nodes:
                bit = rng.random() if random else ((target[1]>>(h-level-1))&1)
                P,children,aux = split(P,index,t,bit)
                nxt.extend(children)
                private.extend(aux)
                phase.append(aux[0])
            nodes = nxt
        leaves.append([index for index,t in nodes])
        slots.append(leaves[-1]+private)
    S = (eye(len(P))-2*P).astype(complex)
    S[phase,:] *= 1j
    S[:,phase] *= 1j
    return S, hubs, slots, leaves


def check(g,h):
    S,hubs,slots,_ = selector(g,h)
    err = np.max(abs(S@S.conj().T-eye(len(S))))
    assert err < 1e-12
    assert np.max(abs(S.T-S)) < 1e-12
    for i,j in hubs:
        assert np.max(abs(S[np.ix_(slots[i],slots[j])])) < 1e-14
    for j,pair in enumerate(hubs, g+1):
        for i in range(g):
            if i not in pair:
                assert np.max(abs(S[j,slots[i]])) < 1e-14
        for k,other in enumerate(hubs, g+1):
            if set(pair).isdisjoint(other):
                assert abs(S[j,k]) < 1e-14
    S,_,_,_ = selector(g,h,(-1,0))
    worst = np.max(abs(S-eye(len(S))))
    for i in range(g):
        for j in range(2**h):
            S,_,_,leaves = selector(g,h,(i,j))
            idx = leaves[i][j]
            goal = eye(len(S))
            goal[[idx,g]] = goal[[g,idx]]
            worst = max(worst, np.max(abs(abs(S)-goal)))
    assert worst < 1e-12
    print("groups",g,"leaves/group",2**h,"probes",len(S)-1,
          "unitarity error %.1e"%err,"route error %.1e"%worst)


if __name__=="__main__":
    for params in [(1,0),(2,1),(3,2),(4,2),(5,3)]:
        check(*params)
