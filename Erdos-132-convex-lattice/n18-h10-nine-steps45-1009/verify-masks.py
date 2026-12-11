import json
from pathlib import Path
from independent import generate
for s,expected in [(4,15),(5,20)]:
 actual={tuple(sorted(tuple(e) for e in m)) for m in json.loads(Path(f'masks-10-{s}.json').read_text())['D']}
 raw=generate(10,s);filtered={m for m in raw if sum(set((0,s)).isdisjoint(e) for e in m)>=7}
 assert actual==filtered and len(actual)==expected
 for m in actual:
  assert len(m)==11
  T=[e for e in m if set((0,s)).isdisjoint(e)];assert len(T)==7
  verts=set(sum((list(e) for e in T),[]));assert len(verts)==8
  reached={next(iter(verts))}
  while True:
   grown=reached|{a for e in T if set(e)&reached for a in e}
   if grown==reached:break
   reached=grown
  assert reached==verts
 print('PASS',s,'raw masks',len(raw),'filtered',len(actual),'all inactive trees on eight sites')
