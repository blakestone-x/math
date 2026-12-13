"""Execute 35 independent batches and compare the deterministic transcript."""
from concurrent.futures import ThreadPoolExecutor
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
from tempfile import TemporaryDirectory
import difflib
import os
import subprocess
import sys
from orders import emit

HERE = Path(__file__).resolve().parent


def compare(name,text):
    stored = (HERE/name).read_text()
    if text!=stored:
        diff = difflib.unified_diff(stored.splitlines(True),text.splitlines(True))
        sys.exit(''.join(diff))
    print(text,end='')


def run():
    os.chdir(HERE)
    compare('rays.txt',subprocess.check_output([sys.executable,'-B','rays.py'],text=True))
    if sys.argv[1:]==['--quick']:
        report = subprocess.check_output([sys.executable,'-B','check.py'],text=True)
        if not (HERE/'verification.txt').read_text().endswith(report):
            sys.exit('Point audit differs from stored report')
        print(report,end='')
        print('Quick audit only. Coverage was not checked.')
        return
    if sys.argv[1:]:
        sys.exit('usage: python3 -B replay.py [--quick]')
    with TemporaryDirectory() as d:
        exe = Path(d)/'bridge'
        subprocess.run([os.environ.get('CXX','g++'),'-std=c++17','-O3','-Wall','-Wextra',
                        'bridge.cpp','-o',str(exe)],check=True)
        inputs = []
        for a,b in zip(CUTS,CUTS[1:]):
            for A in MODELS:
                s = StringIO()
                with redirect_stdout(s):
                    emit(a,b,A)
                inputs.append(s.getvalue()+'0\n')

        def verify(s):
            return subprocess.run([str(exe)],input=s,text=True,
                                  stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=True)

        raw,counts = Path(d)/'raw',Path(d)/'counts'
        with ThreadPoolExecutor(max_workers=int(os.environ.get('JOBS','4'))) as pool:
            with raw.open('w') as a,counts.open('w') as b:
                for result in pool.map(verify,inputs):
                    a.write(result.stdout)
                    b.write(result.stderr)
        compare('verification.txt',subprocess.check_output(
            [sys.executable,'-B','check.py',raw,counts],text=True))


if __name__=='__main__':
    from orders import CUTS, MODELS
    run()
