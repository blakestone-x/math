#!/usr/bin/env python3
"""Verify exactly catalogue ID 450 at 18 marks; all other rows are metadata only."""
from hashlib import sha256
from pathlib import Path
import os,re,resource,subprocess,sys

CAT='3992909842a771309c3c43a35357a6f05eeb684cc4f8cedfa199ede688826ea0'
ROW='6c4077b029466a1c8acbbff13d07b88671c0f50c6873cf09be20935f3ed5842d'
CHECK='55c40d6f2fcf05d92aa2d2c286ef52fd2dc7a2b65d85fd4fe2452340dff2b51f'
AUDIT='55e206794c6f63da78ff05d7ad859a02cd9effd565acc3f0a2b0f1fbdb837753'

def sha(z):return sha256(z).hexdigest()

def atomic(p,data):
    tmp=p.with_name(p.name+f'.tmp-{os.getpid()}')
    with tmp.open('xb') as f:
        f.write(data);f.flush();os.fsync(f.fileno())
    os.replace(tmp,p)

def caps():
    resource.setrlimit(resource.RLIMIT_AS,(180*1024*1024,180*1024*1024))
    resource.setrlimit(resource.RLIMIT_CPU,(40,40))
    resource.setrlimit(resource.RLIMIT_FSIZE,(64*1024*1024,64*1024*1024))
    resource.setrlimit(resource.RLIMIT_CORE,(0,0))

def run(args,stage,out):
    try:
        z=subprocess.run(list(map(str,args)),capture_output=True,preexec_fn=caps,timeout=50,check=False)
    except subprocess.TimeoutExpired as err:
        atomic(out/f'FAILED-{stage}.txt',b'50-second wall cap\n'+(err.stdout or b'')+b'\n'+(err.stderr or b''))
        raise
    if z.returncode or z.stderr:
        atomic(out/f'FAILED-{stage}.txt',f'exit {z.returncode}\n'.encode()+z.stdout+b'\n'+z.stderr)
        raise RuntimeError(f'{stage} incomplete')
    atomic(out/f'{stage}.txt',z.stdout)
    return z.stdout.decode('ascii').strip()

def main(catalogue,out,storage):
    assert storage.resolve().is_relative_to(Path("/workspace/scratch/01fd41cb57a8"))
    src=Path(__file__).resolve().parent
    verifier=src/'verify_rank28_o18_high_cubes.cpp'
    auditor=src/'audit_rank28_o18_high_cubes.cpp'
    assert sha(verifier.read_bytes())==CHECK and sha(auditor.read_bytes())==AUDIT
    b=catalogue.read_bytes();assert sha(b)==CAT
    rows=b.splitlines(keepends=True)
    assert len(rows)==5 and [int(x.split()[1]) for x in rows]==list(range(450,455))
    row=rows[0];assert sha(row)==ROW
    assert not storage.exists()
    out.mkdir(exist_ok=False)
    storage.mkdir(exist_ok=False)
    inp=out/'seed-450.txt'
    atomic(inp,row)
    c,a=out/'compressor',out/'auditor'
    for f,exe in ((verifier,c),(auditor,a)):
        subprocess.run(['g++','-std=c++20','-O3','-Wall','-Wextra','-pedantic',str(f),'-o',str(exe)],check=True)
    archive=storage/'cubes-450.partial.txt'
    v=run([c.resolve(),inp,archive],'verify',out)
    x=re.fullmatch(r'O18 girth6 pilot id=450 marks=18 target=13 raw=4686825 covered=4686825 cubes=(\d+) word-touches=(\d+) greedy-attempts=(\d+) fallbacks=(\d+) exact-nodes=(\d+)',v)
    assert x
    count,words,tries,fallback,nodes=map(int,x.groups())
    assert 0<count<=260000 and words<=350000000 and tries<=12*count and fallback<=count and nodes<=2000000
    u=run([a.resolve(),inp,archive,count],'audit',out)
    y=re.fullmatch(r'independent reversed-mask union and endpoint forest audit: id=450 cubes=(\d+) masks=4686825 audit-word-touches=(\d+)',u)
    assert y and int(y[1])==count and int(y[2])<=350000000
    canonical=storage/'cubes-450.txt';assert not canonical.exists()
    os.replace(archive,canonical)
    h=sha(canonical.read_bytes())
    aggregate=(f'rank28 O18 girth6 deterministic single-seed pilot, catalogue ordinal0 / ID450\n'
               f'catalogue SHA {CAT}\nselected seed row SHA {ROW}\nchecker SHA {CHECK}\nauditor SHA {AUDIT}\n'
               f'cube receipt SHA {h}\n{v}\n{u}\n'
               'No other seed, girth or order has been tested by this run.\n').encode('ascii')
    atomic(out/'aggregate.txt',aggregate)
    print(v);print(u);print('aggregate SHA',sha(aggregate))
if __name__=='__main__':
    assert __debug__ and len(sys.argv)==4
    main(*map(Path,sys.argv[1:]))
