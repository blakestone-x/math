import json,zlib,base64,subprocess,sys,os,hashlib,tempfile
from shutil import copyfile
from pathlib import Path
mode='combined' if '--accelerated' in sys.argv else 'pure'
P=Path(__file__).resolve().parent
r=json.loads((P/'receipt.json').read_text())
receipts='--receipts' in sys.argv
eng=P.parent/'h11-seven-diameters-complete-986'
temp=tempfile.TemporaryDirectory(); os.chdir(temp.name)
for name,h in json.loads((P/'engines-sha256.json').read_text()).items():
 assert hashlib.sha256((eng/name).read_bytes()).hexdigest()==h
 copyfile(eng/name,name)
d=json.loads(subprocess.check_output([sys.executable,'audit-shard-input.py','6'],text=True));expected={j:[0,0] for j in range(4)}
for k,j,n,m in d:
 if k==3:expected[j%4][0]+=n;expected[j%4][1]+=m
assert sum(v[0] for v in expected.values())==160 and sum(v[1] for v in expected.values())==115451
if mode=='combined' and not receipts:subprocess.run(['c++','-std=c++17','-O3','-shared','-fPIC','allfast.cpp','-o','allfast.node'],check=True)
def decode(s):return json.loads(zlib.decompress(base64.b64decode(s[8:]),-15))
assert set(r['raw'])=={f'f3-{j}' for j in range(4)}
for j in range(4):
 key=f'f3-{j}';saved=r['raw'][key].strip().splitlines();a=json.loads(saved[0][7:]);assert a['stats']['f3'][1:3]==expected[j]
 got=saved if receipts else subprocess.check_output(['node',mode+'.cjs','4',str(j),'6'],env={**os.environ,'SECTOR':'f3'},text=True).strip().splitlines()
 assert a['remaining']==len(r['retry'][key]) and a['h']['f3'][0]==a['h']['f3'][1]+a['remaining']
 assert json.loads(got[0][7:])==a and decode(got[1])==decode(saved[1])
 rows=decode(got[1]);assert len(rows)==len(r['retry'][key])
 for row,old in zip(rows,r['retry'][key]):
  assert row==old['row'];new=old if receipts else json.loads(subprocess.check_output(['node','labels-'+mode+'.cjs','6'],input=json.dumps(row).encode()))
  assert new['chambers']==old['chambers'] and len(new['chambers'])==10 and all(c[0] for c in new['chambers']) and new['leafCount']==old['leafCount']==0 and not new['labels'] and not old['labels']
 print(key,'verified',flush=True)
nums=[t for rows in r['retry'].values() for row in rows for c,t in row['chambers']]
assert len(nums)==820 and (sum(nums),max(nums))==(2676198,33285)
print('Entire n17 h11 m6 three-tree sector excluded.')
