import json
from pathlib import Path
j=json.loads(Path('receipt.json').read_text())
a=json.loads(Path('audit-summary.json').read_text())
assert j['latticeRows']==a['rows']==92820
assert j['polygonCases']==364
assert j['maxCandidates']==a['max_candidates']==16
assert j['failures']==j['polygonSurvivors']==j['survivingLatticeRows']==a['survivors']==0
assert j['candidateCountsSha256']==a['candidate_counts_sha256']
assert a['multiset_choices']==157215684
assert 'PASS regular14' in Path('r14.out').read_text()
assert 'PASS regular15-minus-one' in Path('r15minus.out').read_text()
print('PASS92820 independently matched lattice rows;364 marked R13-plus-center cases;zero survivors')
print('independent multiset coverage',a['multiset_choices'])
print('candidate count SHA256',a['candidate_counts_sha256'])
