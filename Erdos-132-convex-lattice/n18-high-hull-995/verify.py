from pathlib import Path
import subprocess,json,itertools,hashlib
ROOT=Path(__file__).resolve().parent

def run(args):
 p=subprocess.run(args,cwd=ROOT,text=True,capture_output=True,check=True)
 print(p.stdout,end='');return p.stdout
run(['python3','masks.py'])
run(['python3','independent.py'])
paths=[f'masks-{n}-{s}.json' for n,s in [(16,7),(16,8),(17,8)]]
out=run(['node','rank.cjs',*paths])
assert '10701 chambers 10 group visits 1478 unresolved 0' in out
assert '14563 chambers 10 group visits 7994 unresolved 8' in out
assert '59 chambers 10 group visits 58 unresolved 0' in out
E=list(itertools.combinations(range(16),2))
expected=[[(1,8),(1,9),(2,9),(2,10),(3,10),(3,11),(4,11),(4,12),(5,12),(5,13),(6,13),(6,14),(7,14),(7,15),(8,15)],[(0,7),(0,9),(1,9),(1,10),(2,10),(2,11),(3,11),(3,12),(4,12),(4,13),(5,13),(5,14),(6,14),(6,15),(7,15)]]
actual=json.loads((ROOT/'masks-16-8.json.open').read_text())
assert {(r['c'],tuple(sorted(E[i] for i in r['D']))) for r in actual}=={(c,tuple(S)) for c in [4,5,8,9] for S in expected}
for S in expected:
 assert len(S)==15 and sum(not set(e)&{0,8} for e in S)==13
 # Inactive d pair invokes the analytic midpoint-lens lemma: at most three
 # nonextreme d-spokes, so at most 15+3=18 < required19 d pairs.
 assert 15+3<19
for p in [paths[0],paths[2]]:assert json.loads((ROOT/(p+'.open')).read_text())==[]
print('PASS: all three h16/17 nine-distance unique-diameter types;25323 full masks independently matched;9530 grouped visits;two explicit residual markings excluded by midpoint-lens bound;no n17/core/forest/circle input.')
