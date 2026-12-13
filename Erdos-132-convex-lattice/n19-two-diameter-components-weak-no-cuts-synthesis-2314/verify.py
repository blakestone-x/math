from itertools import combinations_with_replacement
from collections import Counter
f=Counter()
for a,b in combinations_with_replacement(range(2,18),2):
    if a+b>19:continue
    def types(v):
        return ['star']+(['P4'] if v==4 else ['double-star'] if v>=5 else [])+(['long'] if v>=5 else [])
    for u in types(a):
        for v in types(b):
            if u==v=='star': f['2215']+=1
            elif 'star' not in (u,v): f['2302']+=1
            else:
                label=v if u=='star' else u
                f[{'P4':'2244','double-star':'2228','long':'2296'}[label]]+=1
assert set(f)=={'2215','2302','2244','2228','2296'}
print(sorted(f.items()))
