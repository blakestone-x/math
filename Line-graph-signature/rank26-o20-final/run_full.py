from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
import json,re,resource,subprocess,sys
def limits(cpu):
    def setall():
        resource.setrlimit(resource.RLIMIT_CPU,(cpu,cpu+1))
        resource.setrlimit(resource.RLIMIT_AS,(300000*1024,300000*1024))
        resource.setrlimit(resource.RLIMIT_FSIZE,(128*2**20,128*2**20))
        resource.setrlimit(resource.RLIMIT_CORE,(0,0))
    return setall
def run(cmd,out,err,cpu,wall):
    with out.open('xb') as a,err.open('xb') as b:
        p=subprocess.run(cmd,stdout=a,stderr=b,timeout=wall,preexec_fn=limits(cpu))
    if p.returncode:
        raise RuntimeError((cmd,p.returncode,out.read_text(),err.read_text()))
    return out.read_text().strip()
def validate(j,a,b):
    m=re.fullmatch(rf'ordinary=20 girth>=6 seeds={j}\.\.{j+1} active=1 raw=155117520 covered=155117520 cubes=(\d+) word-touches=(\d+) greedy-attempts=(\d+) fallbacks=(\d+)',a)
    assert m and 0<int(m[1])<=1700000 and int(m[2])<=2500000000 and int(m[3])<=13600000
    n=int(m[1])
    assert re.fullmatch(rf'independent reversed-mask union and endpoint forest audit: id={j} cubes={n} masks=155117520 audit-word-touches=\d+',b)
    return n
def work(j,base):
    d=base/f'seed-{j:02}';d.mkdir()
    f=d/'cubes.txt'
    a=run(['./cubes',str(j),str(j+1),str(f)],d/'producer.txt',d/'producer.stderr',75,90)
    n=int(re.search(r'\bcubes=(\d+)',a)[1]);assert 0<n<=1700000
    b=run(['./audit-reverse',str(j),str(f),str(n)],d/'audit.txt',d/'audit.stderr',70,80)
    assert validate(j,a,b)==n
    with f.open('rb') as stream:
        h=sha256()
        for chunk in iter(lambda:stream.read(1024*1024),b''):h.update(chunk)
    record=[j,h.hexdigest(),a,b]
    data=json.dumps(record,separators=(',',':'))+'\n'
    with (d/'receipt.ndjson').open('x') as stream:stream.write(data)
    f.unlink()
    return data
lo,hi=map(int,sys.argv[1:3]);assert 0<=lo<hi<=32
base=Path(sys.argv[3]);base.mkdir()
# Start at most two fresh seeds at once and accept no unverified later range.
with ThreadPoolExecutor(max_workers=2) as pool:
    for i in range(lo,hi,2):
        pair=[pool.submit(work,j,base) for j in range(i,min(i+2,hi))]
        for result in pair:print(result.result(),end='',flush=True)
