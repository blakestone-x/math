#!/usr/bin/env python3
"""Fixed seed 791, all 42,504 marked graphs; run independent raw endpoint audit."""
from collections import deque
from hashlib import sha256
from pathlib import Path
import os,re,resource,subprocess,sys

CAT='fe180ae66e845f4f9068337f330deeb93f0382cd774c0eecf9e4b3fb6f44412a'
CHECK='bb1003da320dde4e12d3d4bc99a276e2afa862ba9cd864d540a8d9bd723fde1d'
AUDIT='687e60038c131a7d5198bcf0fa21d8123e5994f0291c6e46dac3c767a0908ea8'

def sha(x):return sha256(x).hexdigest()

def save(f,x):
    tmp=f.with_name(f.name+f'.{os.getpid()}.partial')
    with tmp.open('xb') as o:
        o.write(x);o.flush();os.fsync(o.fileno())
    os.replace(tmp,f)

def limits():
    resource.setrlimit(resource.RLIMIT_AS,(180*2**20,180*2**20))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))
    resource.setrlimit(resource.RLIMIT_FSIZE,(4*2**20,4*2**20))

def run(z,out,stage):
    try:
        p=subprocess.run(z,cwd=out,capture_output=True,timeout=50,check=False,preexec_fn=limits)
    except subprocess.TimeoutExpired as e:
        save(out/f'FAILED-{stage}.txt',b'wall cap\n'+(e.stdout or b'')+b'\n'+(e.stderr or b''))
        raise
    if p.returncode or p.stderr:
        save(out/f'FAILED-{stage}.txt',f'exit {p.returncode}\n'.encode()+p.stdout+b'\n'+p.stderr)
        raise RuntimeError(f'{stage} incomplete, no theorem claimed')
    save(out/f'{stage}.txt',p.stdout)
    return p.stdout.decode('ascii').strip()

def geometry(row):
    f=row.decode('ascii').split()
    assert f[:3]==['SEED','791','6'] and len(f)==27
    E=[tuple(map(int,s.split('-'))) for s in f[3:]]
    assert E==sorted(set(E)) and all(0<=a<b<16 for a,b in E)
    assert all(sum(a in e for e in E)==3 for a in range(16))
    best=99
    for skip,(a,b) in enumerate(E):
        Q=deque([a]);D={a:0}
        while Q:
            u=Q.popleft()
            for j,(x,y) in enumerate(E):
                if j==skip:continue
                if y==u:x,y=y,x
                if x==u and y not in D:D[y]=D[u]+1;Q.append(y)
        assert len(D)==16
        best=min(best,D[b]+1)
    assert best==6

def main(catalogue,out):
    src=Path(__file__).resolve().parent
    v=src/'verify_o16_rank28.cpp';a=src/'audit_o16_rank28.cpp'
    assert sha(v.read_bytes())==CHECK and sha(a.read_bytes())==AUDIT
    row=catalogue.read_bytes();assert sha(row)==CAT;geometry(row)
    out.mkdir(exist_ok=False)
    inp=(out/'seed.txt').resolve()
    save(inp,row)
    w=(out/'verifier').resolve();j=(out/'auditor').resolve()
    for s,p in [(v,w),(a,j)]:
        subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-pedantic',str(s),'-o',str(p)],check=True)
    text=run([str(w),str(inp),'0','1'],out,'verify')
    sec=run([str(j),'1'],out,'audit')
    k=re.fullmatch(r'n=16 shard=0\.\.1 bridgeless_seeds=1 masks=42504 greedy=(\d+) audited_exact=(\d+) fail=0 exact_nodes=(\d+)',text)
    assert k and int(k[1])+int(k[2])==42504 and int(k[3])<=2000000
    assert sec=='Independent selected-endpoint audit: 42504 forests each with a perfect matching by leaf pairing.'
    columns=(out/'endpoints.bin').read_bytes()
    assert len(columns)==8*42504
    edges=(out/'bridgeless-seeds.txt').read_bytes()
    H=sha(columns)
    msg=(f'rank28 O16 seed 791 exact high-girth 19 marks, 13 matching edges\n'
         f'catalogue SHA {CAT}\nchecker SHA {CHECK}\nauditor SHA {AUDIT}\n'
         f'endpoints SHA {H}\nnormalized seed edges SHA {sha(edges)}\n{text}\n{sec}\n'
         'Exact seed scope only; not a claim about lower girths, other orders or unrestricted rank28.\n').encode('ascii')
    save(out/'aggregate.txt',msg)
    print(text);print(sec);print('aggregate SHA',sha(msg))
if __name__=='__main__':
    assert __debug__ and len(sys.argv)==3
    main(*map(Path,sys.argv[1:]))
