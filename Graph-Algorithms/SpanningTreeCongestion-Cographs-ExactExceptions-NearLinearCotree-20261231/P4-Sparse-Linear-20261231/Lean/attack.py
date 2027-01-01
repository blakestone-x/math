"""Refute a possible shortcut to linear time on the compact tree."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from census import shapes,graph
from solve import matching,best_quasi,special
from p4 import optimum
from itertools import combinations

def shortcut():
    for n,row in enumerate(shapes(11)):
        for t in row:
            if 'T' in str(t) or 'F' in str(t) or n<2: continue
            g=graph(t)
            if special(g): continue
            delta=max(map(len,g))
            if delta==n-1: continue
            k=optimum(t)[0]
            D=[i for i in range(n) if len(g[i])==delta]
            if not any(matching(g,i,k) is not None for i in D):
                print('max-degree restriction fails:',t)
                print('degrees',list(map(len,g)),'optimum',k,'max-degree centers',D)
                print('best such center load',next((c for c in range(k+1,2*n+1)
                    if any(matching(g,i,c) is not None for i in D)),None))
                print('winning centers',[i for i in range(n) if matching(g,i,k) is not None])
                print('edges',[(i,j) for i,j in combinations(range(n),2) if j in g[i]])
                return
    print('no refutation through 11')

if __name__=='__main__': shortcut()
