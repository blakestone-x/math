from pathlib import Path
import json,subprocess
ROOT=Path(__file__).resolve().parent

def run(a):
 r=subprocess.run(a,cwd=ROOT,check=True,text=True,capture_output=True)
 print(r.stdout,end='');return r.stdout
run(['python3','masks.py']);run(['python3','independent.py'])
paths=['masks-15-6.json','masks-15-7.json']
s=run(['node','terminal.cjs',*paths])
assert '5923 chambers 10 group visits 1668 unresolved 0' in s
assert '9894 chambers 10 group visits 15586 unresolved 0' in s
rows=json.loads((ROOT/(paths[1]+'.terminal')).read_text())
assert len(rows)==23 and sum(r['nodes'] for r in rows)==1409 and max(r['nodes'] for r in rows)==199
assert len({tuple(r['D']) for r in rows})==7
assert not any(r['cut'] or r['words'] for r in rows)
assert json.loads((ROOT/(paths[0]+'.terminal')).read_text())==[]
for p in paths:assert json.loads((ROOT/(p+'.open')).read_text())==[]
run(['node','audit-rank.cjs',paths[1]])
a=json.loads((ROOT/(paths[1]+'.audit-terminal')).read_text())
assert len(a)==23 and sum(r['nodes'] for r in a)==901
assert not any(r['cut'] or r['words'] for r in a)
assert {(r['c'],tuple(r['D'])) for r in a}=={(r['c'],tuple(r['D'])) for r in rows}
print('PASS h15 nine-distance n18:15817 independently matched masks;17254 grouped visits;23 exact terminal branches exhaust in1409 nodes,max199;alternate branch order901 nodes;zero complete rank words or cutoff exits.')
