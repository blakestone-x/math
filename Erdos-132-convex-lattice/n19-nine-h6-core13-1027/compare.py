from pathlib import Path
import json
J=json.loads(Path('receipt.json').read_text());P=json.loads(Path('audit-summary.json').read_text())
assert J['latticeRows']==P['rows']==321 and J['maxCandidates']==P['maxCandidates']==14
assert J['latticeSurvivors']==P['survivors']==0
assert J['countsSha256']==P['countsSha256']=='46491113b863e166baff580f7f1a2556b74faa701e49341e8f654853ce4bbb59'
assert P['multisets']==961828
for j,p in zip(J['six'],P['six']):
 assert all(j[k]==p[k]for k in['k','candidates','anchorCount','survivors']) and j['survivors']==0
assert len(J['six'])==len(P['six'])==3
assert len(J['polys'])==len(P['polys'])==9
for j,p in zip(J['polys'],P['polys']):
 assert all(j[k]==p[k]for k in['n','omit','center','k','candidates','anchorCount','survivors'])
 if j['n']in[14,15]:assert j['actualExtensionCap']==p['actualExtensionCap']<=3
 else:assert j['survivors']==0
print('PASS321 lattice shapes:961828 repeated six-site multisets;zero survivors;count hash agrees.')
print('PASS all3 classified thirteen-point six-distance cores and9 listed polygon cores.')
print('R15-minus-two modular survivors are excluded ONLY by the separately justified unique-lift cap3.')
