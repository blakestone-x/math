from pathlib import Path
from collections import Counter
expected={2:1,3:3,4:29,5:77,6:236,7:255,8:240}
rows={};h=None
for line in Path('h2-h6-output.txt').read_text().splitlines():
    if line.startswith('==h'):
        h=int(line[3:]);rows[h]=[]
    elif 'case ' in line:rows[h].append(line)
rows[7]=Path('h7-output.txt').read_text().splitlines()
raw8=Path('h8-output.txt').read_text().splitlines()
provenance=Counter(line.split()[0] for line in raw8)
assert provenance=={'E8-cases':123,'E8-flat-cases':66,'E8-suffix-cases':51}
rows[8]=[line.split(' ',1)[1] for line in raw8]
allres=set();total=0
for h,V in rows.items():
    assert len(V)==expected[h]
    ids=[int(line.split()[1]) for line in V]
    assert ids==list(range(expected[h]))
    mods=[tuple(map(int,line.split('mods')[1].split())) for line in V]
    assert all(set(x)<={0,12} for x in mods)
    allres.update(z for x in mods for z in x);total+=len(V)
    print(h,len(V),Counter(mods))
assert total==841 and allres=={0,12}
print('h8 provenance',provenance)
print('PASS complete 841 cases, feasible residues',sorted(allres))
