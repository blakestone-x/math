"""Cross-check the nine-endpoint path partitions from the diameter census."""
import json,subprocess
from collections import Counter
from pathlib import Path

p=Path(__file__).resolve().parent
types=json.loads(subprocess.check_output(
    ['node',str(p/'independent.cjs'),'--types','6'],text=True))
shapes=Counter()
for U in types:
    G={}
    for a,b in U:
        G.setdefault(a,set()).add(b)
        G.setdefault(b,set()).add(a)
    if len(G)!=9 or max(map(len,G.values()))!=2:
        continue
    unseen=set(G)
    orders=[]
    while unseen:
        todo=[unseen.pop()]
        V=set(todo)
        while todo:
            seen=G[todo.pop()] & unseen
            todo.extend(seen)
            V.update(seen)
            unseen.difference_update(seen)
        assert sum(len(G[x]) for x in V)==2*(len(V)-1)
        orders.append(len(V))
    shapes[tuple(sorted(orders))]+=1
assert shapes=={(2,2,5):399,(2,3,4):1281,(3,3,3):281}
print('PASS',sorted(shapes.items()))
