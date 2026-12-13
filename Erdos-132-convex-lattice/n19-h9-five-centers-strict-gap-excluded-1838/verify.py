"""Read the 1834 ledger through its own verifier. No graph fixtures."""
from itertools import combinations
from pathlib import Path
from collections import Counter
from subprocess import check_output
from sys import argv, executable

source=Path(__file__).resolve().parents[1]/'n19-h9-five-centers-strict-gap-49-labels-1834'/'verify.py'

def pairs(s):
    return {tuple(map(int,s[i:i+2])) for i in range(0,len(s),2)}

def show(edges):
    return ''.join(str(i)+str(j) for i,j in sorted(edges))

def placements(G,M,V):
    A=set().union(*G)
    for U in combinations(sorted(A),6):
        for a in U:
            for t in (1,-1):
                b,p,k,f,q,o=sorted(U,key=lambda i:(t*(i-a))%9)
                order=[b,p,k,f,q,o]
                def restrict(edges):
                    return {(i,j) for i,j in combinations(range(6),2)
                        if tuple(sorted((order[i],order[j]))) in edges}
                g,m,v=map(restrict,(G,M,V))
                diam={(0,3),(1,4),(2,5)}
                if not diam<=g:continue
                if not {(0,1),(1,2),(3,4)}<=v-m-g:continue
                if not {(0,4),(1,3)}&m:continue
                if g==diam:stage=0
                elif len(g)==4 and {(0,4),(1,3)}<=m:stage=1
                elif g==diam|{(0,4)} and (1,3) in m:stage=2
                else:continue
                yield stage,''.join(map(str,order)),show(g),show(m),show(v)

lines=check_output([executable,'-B',str(source),'--ledger'],text=True).splitlines()
assert len(lines)==50
ct=Counter()
for line in lines[:-1]:
    g,m,c,v=line.split()
    stage,order,gd,md,vd=min(placements(pairs(g),pairs(m),pairs(v)))
    ct[stage]+=1
    if '--ledger' in argv:print(line,stage,order,gd,md,vd)
assert ct==Counter({0:30,1:16,2:3})
print('induced',ct[0],'extra full',ct[1],'reflected fork',ct[2])
