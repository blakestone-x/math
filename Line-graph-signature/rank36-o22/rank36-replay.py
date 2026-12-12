#!/usr/bin/env python3
"""Replay any bounded contiguous range of the 58 stream receipt rows using the two independently written C++ binaries.

Usage: python rank36-replay.py census.txt rank36-full-manifest.tsv rank36-wave-produce rank36-wave-audit first end
Indices are zero-based and end-exclusive. Emit only successful rows. The explicit 61-small-mask replay and the independent counters are separate.
"""
import csv,hashlib,resource,signal,subprocess,sys,tempfile,time
from pathlib import Path
def require(flag,message):
 if not flag: raise ValueError(message)
def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
require(len(sys.argv)==7,'six arguments are required')
p,m,gen,v,first,end=sys.argv[1:]
require(sha(p)=='62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f','census digest')
require(sha(m)=='972e6c322145c9585c922fb064a3f97145f36f705150c599ba830f7642dc1f53','stream manifest digest')
gen,v=str(Path(gen).resolve()),str(Path(v).resolve())
with open(m) as inp: rows=list(csv.DictReader(inp,delimiter='\t'))
first,end=int(first),int(end)
require(len(rows)==58 and 0<=first<end<=58,'replay bounds')
def guard(_signal,_frame): raise TimeoutError('per-row wall limit')
signal.signal(signal.SIGALRM,guard)
def child_guard():
 resource.setrlimit(resource.RLIMIT_CPU,(17,19))
 resource.setrlimit(resource.RLIMIT_AS,(210*1024*1024,210*1024*1024))
t=time.monotonic()
for row in rows[first:end]:
 require(time.monotonic()-t<100,'total replay wall limit: choose smaller slices')
 seed,lo,hi,h,n=[row[k] for k in ('seed','lo','hi','hex','count')]
 f=a=None; count=0; previous=-1; hc=hashlib.sha256();hs=hashlib.sha256()
 signal.alarm(22)
 with tempfile.TemporaryFile() as glog,tempfile.TemporaryFile() as vlog:
  try:
   f=subprocess.Popen([gen,p,seed,lo,hi,'96',n],stdout=subprocess.PIPE,stderr=glog,preexec_fn=child_guard)
   a=subprocess.Popen([v,p,seed,lo,hi,n],stdin=subprocess.PIPE,stdout=subprocess.PIPE,stderr=vlog,preexec_fn=child_guard)
   for line in f.stdout:
    require(len(line) in (27,28,29) and line.endswith(b'\n'),'bad framing')
    i,um,ep=line[:-1].split(b' ');m=int(um,16)
    require(i==seed.encode() and len(um)==9 and len(ep)==14 and previous<m and int(lo)<=m>>16<int(hi) and count<int(n),'order, framing or scope error')
    previous=m;a.stdin.write(line);count+=1;hc.update(line);hs.update(i+b' '+um+b'\n')
   a.stdin.close();a.stdin=None
   report=a.communicate()[0].decode().strip()
   status=f.wait()
   require(status==a.returncode==0 and count==int(n),'pipeline status or count mismatch')
   require(report==f'seed {seed} high17 [{lo},{hi}) hex {h} exact_masks {n} verified_pairs {17*int(n)}','verifier receipt')
   require((hs.hexdigest(),hc.hexdigest())==(row['scope_sha256'],row['certificate_sha256']),'nonreproducible digests')
   print(report,flush=True)
  except BaseException:
   print('failed scope',seed,lo,hi,'at transmitted mask index',count,'last address',hex(previous),file=sys.stderr,flush=True)
   for f2 in [glog,vlog]:
    f2.seek(0);print(f2.read(2048).decode(errors='replace'),file=sys.stderr,flush=True)
   raise
  finally:
   signal.alarm(0)
   for c in (f,a):
    if c and c.poll() is None: c.kill();c.wait()
