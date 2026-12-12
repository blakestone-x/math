"""Necessary mark candidates for the two three-path patterns."""
from itertools import combinations

pairs=list(combinations(range(9),2))
def allowed(e,f,G):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or diag<=G
for word,target in [('030415162728','020514172638'),
                    ('040516263738','030615273648')]:
    G=set(zip(map(int,word[::2]),map(int,word[1::2])))
    candidates=[e for e in pairs if e not in G and all(allowed(e,f,G) for f in G)]
    marks=''.join(str(i)+str(j) for i,j in candidates)
    assert len(candidates)==6 and marks==target
    print('diameters',word,'candidates',marks)
