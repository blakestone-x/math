"""Check the full infinite-tail argument and compare all shipped reports."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from contextlib import redirect_stdout

from chambers import census, report, table, rays, enclose
from bridge import HERE,check
from damage import tests
from calculator import parse

def compare(name,blob):
    check(blob==(HERE/name).read_bytes(),'mismatch',name)
    print('verified',name,flush=True)

def main(work):
    exe=work/'cover'
    subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra',
                    str(HERE/'cover.cpp'),'-o',str(exe)],check=True)
    with (work/'report.txt').open('w') as log,redirect_stdout(log):
        with (work/'cover.in').open('w') as stream:
            data,bounds=rays(stream)
        enclose(data,bounds)
        edits=census(data)
        report(data,edits)
    compare('report.txt',(work/'report.txt').read_bytes())
    blob=table(edits).encode('ascii')
    compare('corrections.txt',blob)
    check(parse(blob)=={h:tuple(x) for h,x in edits.items()})
    source=(work/'cover.in').read_bytes()
    p=subprocess.run([str(exe)],input=source,stdout=subprocess.PIPE,check=True)
    compare('coverage.txt',p.stdout)
    stress=subprocess.check_output([sys.executable,'-B',str(HERE/'stress.py')])
    compare('stress.txt',stress)
    with (work/'damage.txt').open('w') as log,redirect_stdout(log):
        tests(blob,source,exe)
    compare('damage.txt',(work/'damage.txt').read_bytes())

if __name__=='__main__':
    with TemporaryDirectory() as tmp:
        main(Path(tmp))
