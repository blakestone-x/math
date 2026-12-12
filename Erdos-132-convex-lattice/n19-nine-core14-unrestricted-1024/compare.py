import json
from pathlib import Path
J=json.loads(Path('receipt.json').read_text());P=json.loads(Path('audit-summary.json').read_text())
assert J['latticeRows']==P['rows']==255
assert J['maxCandidates']==P['max_candidates']==18
assert J['latticeSurvivors']==P['survivors']==0
assert J['polygonCases']==1 and J['polygonCandidates']==J['polygonSurvivors']==0
assert J['candidateCountsSha256']==P['candidate_counts_sha256']=='80a4f74b8fff2bd3c0e3c928a62e470d9b00fb562100076f30bd79bcde154f14'
assert P['multiset_choices']==2522626
assert 'PASS regular14' in Path('r14.out').read_text()
assert 'PASS regular15-minus-one' in Path('r15minus.out').read_text()
print('PASS unrestricted fourteen-core:255 lattice bases,1 R13-plus-center base,zero survivors.')
print('Independent Python lattice multisets:2522626;all255 candidate counts agree.')
print('R14 and R15-minus-one globally saturated below nineteen points.')
