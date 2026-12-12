import json
J=json.load(open('receipt.json'));P=json.load(open('audit-summary.json'))
assert J['polygonCases']==91 and J['polygonSurvivors']==0
assert J['latticeRows']==23205 and J['failures']==0 and J['survivingLatticeRows']==0 and J['maxCandidates']==16
assert P['rows']==23205 and P['survivors']==0 and P['max_candidates']==16
assert P['candidate_counts_sha256']==J['candidateCountsSha256']
assert 'PASS regular14' in open('r14.out').read()
assert 'PASS regular15-minus-one' in open('r15minus.out').read()
print('PASS23205 independently matched candidate rows;91 marked R13-plus-center cases;two other polygon types saturated independently;zero survivors.')
print('independent multiset count',P['multiset_choices'])
print('candidate count SHA256',P['candidate_counts_sha256'])
