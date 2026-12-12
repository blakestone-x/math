"""Finite interface audit for the marked crossing in the minimum-shore proof.
All ports a,b,c,d are distinct. Exterior selected vertices induce a forest.
Its restriction to ports is recorded only by connectivity, including singleton
components for selected ports with no path to other selected ports.
Python 3, standard library. No information about the size of the exterior is used.
"""
from itertools import combinations,product
from collections import Counter

def partitions(s):
    if not s:
        yield ()
        return
    v=s[0]
    for P in partitions(s[1:]):
        yield (v,)+P
        for i,block in enumerate(P):
            yield P[:i]+(block+v,)+P[i+1:]

def test(P,S,edges):
    # A discarded port may separate its old exterior component. Keeping all
    # old connections between remaining ports is a conservative cycle test.
    comp={v:v for v in S}
    for block in P:
        for v in block:
            if v in S:comp[v]=block[0]
    for a,b in edges:
        if a in S and b in S:
            r,t=comp[a],comp[b]
            if r==t:return None
            comp={k:(r if v==t else v) for k,v in comp.items()}
    return comp

def run():
    count=Counter()
    for n in range(5):
        for ports in combinations('abcd',n):
            S=set(ports)
            for P in partitions(ports):
                if test(P,S,['ab','cd']) is None:continue
                for ma,mc in product([False,True],repeat=2):
                    if ma and not set('ab')<=S:continue
                    if mc and not set('cd')<=S:continue
                    T=S|set('ux')
                    M=['au','xb'] if ma else ['ux']
                    exterior=S-set('ab' if ma else '')-set('cd' if mc else '')
                    if mc:
                        C=test(P,T,['au','ux','xb'])
                        assert C and C['c']!=C['d']
                        keep='c' if C['c']!=C['x'] else 'd'
                        T=T-({'c','d'}-{keep})|{'y'}
                        M.append('y'+keep)
                    assert len(M)==1+int(ma)+int(mc)
                    assert len(set(''.join(M)))==2*len(M)
                    assert set(''.join(M))==T-exterior
                    assert test(P,T,['au','ux','xb','xy','cy','yd']) is not None
                    count[ma,mc]+=1
    print('States by use of ab and cd:',dict(count))
    print('Total checked:',sum(count.values()))
if __name__=='__main__':run()
