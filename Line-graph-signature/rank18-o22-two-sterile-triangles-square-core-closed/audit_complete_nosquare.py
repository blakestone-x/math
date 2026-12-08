from hashlib import sha256
from pathlib import Path
from sys import argv
import json,re
assert __debug__ and len(argv)==9, 'ROWS PLAN literal-inputs-pilot literal-inputs-1_76 literal-inputs-78_154 literal-inputs-156_232 literal-inputs-234_310 legacy63-receipts'
Q=Path(argv[1]).read_bytes();P=Path(argv[2]).read_bytes()
H=lambda b:sha256(b).hexdigest()
assert H(Q)=='429a0e5f1429a51367c729bf549fdaea7a7d6ab11534e6dc5721d506f427d6b6'
assert H(P)=='4974d84c57e9272d9046a094d81c889fbfb0ec8307ce210e3c0c777ec5db9c87'
lines=Q.splitlines(keepends=True)
plan=json.loads(P)
spans=[{0,77,155,233},set(range(1,77)),set(range(78,155)),set(range(156,233)),set(range(234,311))]
pins=[
(1156,6472698,'e15c11e75e42906d67cb76d05887a99bfbaee2172c9ef14a40ff639472a40ec0'),
(23812,122301986,'e3fd74e8ddf48387fd504d03cee7031e5e615d4fda7cb73a41a447c99fef8891'),
(23023,137145301,'f428e49902c4fcc57366613bc1a3b0a1d0c3cb04143c9c4d057f636b565dd807'),
(23346,140846708,'d0ce7f483cb18dc5801b2b1fdb7f98b09d16956e7f64605f5c2da5bd87bee4f2'),
(22743,135301273,'7ce452774e1d20a4119b71ab462e2a95cd58d48d412a0a9417676f50a277c403')]
known=set()
for d,pp,(n,count,h) in zip(map(Path,argv[3:]),spans,pins):
 selected={j for p in pp for j in range(plan['packs'][p][1],plan['packs'][p][2])}
 files={int(re.fullmatch(r'block(\d+)-rows\.txt',f.name)[1]):f for f in d.glob('block*-rows.txt')}
 assert set(files)==selected
 sum_mask=0;ids=[];parts=[]
 for j,f in sorted(files.items()):
  lo,hi=plan['blocks'][j][1:3]; raw=f.read_bytes();parts.append(raw)
  for l in raw.splitlines(keepends=True):
   k,_,_,_,_,m=map(int,l.split()[1:])
   assert lo<=k<hi and lines[k]==l and k not in known
   known.add(k);ids.append(k);sum_mask+=m
 assert ids==sorted(set(ids)) and len(ids)==n and sum_mask==count
 g=H(b''.join(parts));assert not h or g==h
 print(len(selected),n,sum_mask,g)
left=sorted(set(range(len(lines)))-known)
print('fresh',len(known),'omitted',len(left),'row digest',H(b''.join(lines[i] for i in left)))
if len(argv)==9:
 assert len(known)==94080 and len(left)==69
 d=Path(argv[1]).resolve().parent
 six=(d/'legacy-6-witnessed.txt').read_bytes()
 sixty_three=(d/'legacy-63-countonly.txt').read_bytes()
 assert H(six)=='80b83b42b56bcd05191ba27da12dee0e0ebe75e5549122e87e1fd576ae4250ca'
 assert H(sixty_three)=='fecd77f14df590db5138a1d31ffb362e5d6076edeb787a57d7de6ca16336eeda'
 a={int(x.split()[0]) for x in six.splitlines()}
 b={int(x.split()[0]) for x in sixty_three.splitlines()}
 assert len(a)==6 and len(b)==63 and not a&b and sorted(a|b)==left
 print('Exact complement matches six prior witnessed and 63 count-only rows, with no overlap.')

 expected={}
 for l in sixty_three.splitlines():
  row,glob,post,old,pure,direct,already=l.split()
  assert already==b'False'
  expected[int(row)]=tuple(map(int,(glob,post,old,pure,direct)))
 observed={}
 folder=Path(argv[8])
 receipt_pins=['01c2f658a54ff3e4d8b4057f3043a58156df592a802e0b77a9aab258fb5758c2','29b4d1a9c12d26d10b4df9d3df5adfa7a26fd8c5b8ff1cd8ef5f6325f94ff242','cd3b12c0f54554a30754d23ba121f3a3c21303dd8f59ccb89493c267bb4ddbe6']
 for j,pin in enumerate(receipt_pins):
  data=(folder/f'literal-{j}-fresh.txt').read_bytes()
  assert H(data)==pin
  for l in data.splitlines():
   if not l.startswith(b'fresh-row '): continue
   row,glob,core,centers,clean,post,old,pure,direct=map(int,l.split()[1:10])
   assert row not in observed and lines[row].split()[1:]==list(map(lambda x:str(x).encode(),(row,glob,core,centers,clean,post)))
   assert post==old+pure+direct
   observed[row]=(glob,post,old,pure,direct)
 assert expected==observed
 tally=[sum(v[k] for v in observed.values()) for k in range(1,5)]
 assert tally==[378342,362221,3039,13082]
 old_witnesses=[tuple(map(int,l.split())) for l in six.splitlines()]
 assert sum(x[-1] for x in old_witnesses)==1107
 assert sum(x[2] for x in old_witnesses)==47253
 assert len(known|a|b)==94149 and sum(int(l.split()[-1]) for l in lines)==542493561
 print('63 exact fresh legacy receipts:',len(observed),*tally)
 print('No-square scope fully covered:',len(known|a|b),'representatives; 542493561 post-pentagon masks.')
