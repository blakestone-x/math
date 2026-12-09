"""Bounded rank-34 exact stream restricted to the approved count ledger scope."""
import hashlib,json,os,resource,signal,subprocess,sys,time
from pathlib import Path
D=Path(__file__).resolve().parent
P=Path(sys.argv[1])
def need(b,m):
 if not b:raise ValueError(m)
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
pins={P:'62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f',
D/'full34-counts.tsv':'d32ea9350c8757bc4478d8ef372a2b7c3b1456e2c1c2ea2f54cbc84f830cf542',
D/'count34-mitm.tsv':'88e1dabcd483fa2d08eb73c5a2d7786587e99bf9f62c09f43f12738208a4ceac',
D/'rank34-shard384-bnb.tsv':'3a9a09fc26ef51cfc564ea23ab726ba578cbeea586bc030d9ba0b966d34f780c',
D/'rank34-shard384-mitm.tsv':'3a9a09fc26ef51cfc564ea23ab726ba578cbeea586bc030d9ba0b966d34f780c',
D/'rank34-small-witness.jsonl':'31de10210d2522d2b21bad34b867dfd40aef07bfb78005922777ef90404d9787',
D/'rank34-wave-produce.cpp':'a79ddabddf0482061a0c9fea0bb381fd4b12e31dcc28c8bcf7b165e6212bceb7',
D/'rank34-wave-audit.cpp':'c9e7e73ba398a94d6a4256d1f11ee3aaadc86950b80bd16828a14aaedfaece72'}
for p,v in pins.items():need(digest(p)==v,f'bad input digest {p}')
rows=[tuple(map(int,l.split())) for l in (D/'full34-counts.tsv').read_text().splitlines()]
other=[tuple(map(int,l.split()[:4])) for l in (D/'count34-mitm.tsv').read_text().splitlines()]
need(len(rows)==385 and rows[10:]==other and all(r[3]==0 for r in rows[:10]),'independent full ledger check')
non=[(i,0,131072,b,n) for i,b,bad,n in rows if i!=384 and n>64]
need(len(non)==9 and sum(r[4] for r in non)==78492,'non384 approved scope')
shards=[tuple(map(int,l.split())) for l in (D/'rank34-shard384-bnb.tsv').read_text().splitlines()]
need(shards==[tuple(map(int,l.split())) for l in (D/'rank34-shard384-mitm.tsv').read_text().splitlines()] and len(shards)==256,'independent shard ledger check')
need(all((j,lo,hi)==(i,i*512,(i+1)*512) and n>=0 for i,(j,lo,hi,n) in enumerate(shards)) and sum(q[3] for q in shards)==669600,'partition check')
need(shards[128]==(128,65536,66048,43404),'approved shard')
pilot=D/'rank34-wave-pilot.jsonl'
need(digest(pilot)=='35e72bbcdb795dd20f83f55cdf172490dba61977bb3a6e2cb26566315c6f1680','prior pilot receipt')
old=list(map(json.loads,pilot.read_text().splitlines()))
need([(r['seed'],r['lo'],r['hi'],r['hex'],r['count']) for r in old]==[(384,65536,66048,4,43404)]+non and all(r['status']=='ok' for r in old),'prior exact scopes')
remaining=[(384,lo,hi,4,n) for j,lo,hi,n in shards if j!=128 and n>0]
need(len(remaining)==229 and sum(r[4] for r in remaining)==626196 and sum(q[3]==0 for q in shards)==26,'approved final scope')
waves=[[]]
for r in remaining:
 if sum(q[4] for q in waves[-1])+r[4]>170000:waves.append([])
 waves[-1].append(r)
def deadline(sig,frame): raise TimeoutError('guard deadline')
signal.signal(signal.SIGALRM,deadline)
def bound():
 resource.setrlimit(resource.RLIMIT_CPU,(17,19))
 resource.setrlimit(resource.RLIMIT_AS,(210*1024*1024,210*1024*1024))
def run(r):
 seed,lo,hi,h,k=r
 x=[str(P),str(seed),str(lo),str(hi)]
 sl=D/f'rank34-wave-{seed}-{lo}-producer.log'; al=D/f'rank34-wave-{seed}-{lo}-audit.log'
 receipt={'seed':seed,'lo':lo,'hi':hi,'hex':h,'expected':k,'status':'fail'}
 a=f=None; got=0; last=0; uch=hashlib.sha256(); hcert=hashlib.sha256(); t=time.monotonic()
 with sl.open('xb') as sf,al.open('xb') as af:
  signal.alarm(22)
  try:
   f=subprocess.Popen([str(D/'rank34-wave-produce'),*x,'96',str(k)],stdout=subprocess.PIPE,stderr=sf,preexec_fn=bound)
   a=subprocess.Popen([str(D/'rank34-wave-audit'),*x,str(k)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=af,preexec_fn=bound)
   for line in f.stdout:
    need(len(line) in (27,28,29) and line.endswith(b'\n'),'unframed certificate')
    si,mask,ends=line[:-1].split(b' ')
    need(si==str(seed).encode() and len(mask)==9 and len(ends)==14 and all(c in b'0123456789abcdef' for c in mask+ends),'malformed certificate')
    mm=int(mask,16)
    need(mm>last and lo<=mm>>16<hi and got<k,'misordered, out-of-scope or excessive mask')
    a.stdin.write(line);hcert.update(line);uch.update(si+b' '+mask+b'\n');got+=1;last=mm
   a.stdin.close();a.stdin=None
   out=a.communicate()[0].decode().strip()
   cf=f.wait()
   need(cf==a.returncode==0 and got==k,f'bad child status producer {cf} audit {a.returncode}')
   want=f'seed {seed} high17 [{lo},{hi}) hex {h} exact_masks {k} verified_pairs {16*k}'
   need(out==want,'literal receipt mismatch')
   receipt.update(status='ok',count=got,scope_sha256=uch.hexdigest(),certificate_sha256=hcert.hexdigest(),audit=out)
  except Exception as e:
   receipt.update(error=str(e),transmitted=got,last_transmitted=f'{last:09x}')
  finally:
   signal.alarm(0)
   for p in [f,a]:
    if p and p.poll() is None:p.kill();p.wait()
 receipt.update(wall_s=round(time.monotonic()-t,6),producer_log_sha256=digest(sl),audit_log_sha256=digest(al))
 if receipt['status']!='ok':
  receipt.update(producer_log=sl.read_text()[:2048],audit_log=al.read_text()[:2048])
 return receipt
with (D/'rank34-wave-rest.jsonl').open('x') as out:
 for i,wave in enumerate(waves):
  start=time.monotonic()
  for r in wave:
   need(time.monotonic()-start<30,'wave timeout before advancing')
   q=run(r);out.write(json.dumps(q,sort_keys=True)+'\n');out.flush();os.fsync(out.fileno())
   if q['status']!='ok':print(json.dumps(q),file=sys.stderr,flush=True);sys.exit(2)
  print(f'wave {i+1}: {len(wave)} scopes, {sum(r[4] for r in wave)} masks, wall {time.monotonic()-start:.6f}s',file=sys.stderr,flush=True)
