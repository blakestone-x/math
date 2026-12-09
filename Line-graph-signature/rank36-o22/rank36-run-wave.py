"""Bounded literal rank-36 seed-384 replay of only the independently pinned positive shards."""
import hashlib,json,os,resource,signal,subprocess,sys,time
from pathlib import Path
D=Path(__file__).resolve().parent
P=D/'census.txt'
def need(b,m):
 if not b:raise ValueError(m)
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
pins={P:'62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f',
D/'full36-counts.tsv':'b1ed24a4eeba5055c89ad035e2991afbdece03d3af2ef9e0344bd922c7f45aa5',
D/'count36-mitm.tsv':'b9f04fb27f75889f6d2547507006422e8bf03aa1fefcfec924cfddf08cc8632e',
D/'rank36-shard384-bnb.tsv':'6de16b4ecb56424c4d0ed5706605a08a39c60caeee4ca5c1692fd9af9a052adf',
D/'rank36-shard384-mitm.tsv':'6de16b4ecb56424c4d0ed5706605a08a39c60caeee4ca5c1692fd9af9a052adf',
D/'rank36-small-witness.jsonl':'5f492b64ab9ca56ebeadf1428cff8d77b866467cd67222f53cc4aef1dea20eb8',
D/'rank36-small-audit.tsv':'05b8a850377a8a3803716ee7572ac6707ae685df05aa5fb38d5996ef8f3ec4b9',
D/'rank36-wave-produce.cpp':'30ce368ac201a4b9654b63555456397d9a9844256a0ae911148c639fe319e6f1',
D/'rank36-wave-audit.cpp':'d29954767a311331f50acc2acd3d9d674e2c275ffd8ceee2fe6ff9542d2a36cf'}
for p,v in pins.items():need(digest(p)==v,f'bad input digest {p}')
rows=[tuple(map(int,l.split())) for l in (D/'full36-counts.tsv').read_text().splitlines()]
other=[tuple(map(int,l.split()[:4])) for l in (D/'count36-mitm.tsv').read_text().splitlines()]
need(len(rows)==385 and rows==other,'independent full ledger check')
need([(i,n) for i,h,b,n in rows if n]==[(333,1),(363,16),(371,28),(382,16),(384,7168)],'approved full positive seed scope')
shards=[tuple(map(int,l.split())) for l in (D/'rank36-shard384-bnb.tsv').read_text().splitlines()]
need(shards==[tuple(map(int,l.split())) for l in (D/'rank36-shard384-mitm.tsv').read_text().splitlines()] and len(shards)==256,'independent shard ledger check')
need(all((j,lo,hi)==(i,i*512,(i+1)*512) and n>=0 for i,(j,lo,hi,n) in enumerate(shards)) and sum(q[3] for q in shards)==7168,'partition check')
remaining=[(384,lo,hi,4,n) for j,lo,hi,n in shards if n>0]
need(len(remaining)==58 and sum(q[3]==0 for q in shards)==198,'positive shard scope')
waves=[[]]
for r in remaining:
 if sum(q[4] for q in waves[-1])+r[4]>2300:waves.append([])
 waves[-1].append(r)
def deadline(sig,frame): raise TimeoutError('guard deadline')
signal.signal(signal.SIGALRM,deadline)
def bound():
 resource.setrlimit(resource.RLIMIT_CPU,(17,19))
 resource.setrlimit(resource.RLIMIT_AS,(210*1024*1024,210*1024*1024))
def run(r):
 seed,lo,hi,h,k=r
 x=[str(P),str(seed),str(lo),str(hi)]
 sl=D/f'rank36-wave-{seed}-{lo}-producer.log'; al=D/f'rank36-wave-{seed}-{lo}-audit.log'
 receipt={'seed':seed,'lo':lo,'hi':hi,'hex':h,'expected':k,'status':'fail'}
 a=f=None; got=0; last=0; uch=hashlib.sha256(); hcert=hashlib.sha256(); t=time.monotonic()
 with sl.open('xb') as sf,al.open('xb') as af:
  signal.alarm(22)
  try:
   f=subprocess.Popen([str(D/'rank36-wave-produce'),*x,'96',str(k)],stdout=subprocess.PIPE,stderr=sf,preexec_fn=bound)
   a=subprocess.Popen([str(D/'rank36-wave-audit'),*x,str(k)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=af,preexec_fn=bound)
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
   want=f'seed {seed} high17 [{lo},{hi}) hex {h} exact_masks {k} verified_pairs {17*k}'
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
with (D/'rank36-wave-rest.jsonl').open('x') as out:
 for i,wave in enumerate(waves):
  start=time.monotonic()
  for r in wave:
   need(time.monotonic()-start<30,'wave timeout before advancing')
   q=run(r);out.write(json.dumps(q,sort_keys=True)+'\n');out.flush();os.fsync(out.fileno())
   if q['status']!='ok':print(json.dumps(q),file=sys.stderr,flush=True);sys.exit(2)
  print(f'wave {i+1}: {len(wave)} scopes, {sum(r[4] for r in wave)} masks, wall {time.monotonic()-start:.6f}s',file=sys.stderr,flush=True)
