"""Reproduce each saved result with the same interpreter and no network."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess
import sys
import os
import difflib

HERE=Path(__file__).resolve().parent
TARGETS = [
  ('closure_test','closure_results'),
  ('prefix_test','prefix_results'),
  ('seed_test','seed_results'),
  ('witness_test','witness_results'),
  ('boundaries','boundaries'),
  ('referee_check','referee_check'),
  ('selfcheck','selfcheck'),
  ('miniature','miniature'),
  ('overlap_check','overlap_check'),
  ('tuple_check','tuple_check'),
  ('atom_check','atom_check'),
  ('fast_decode_sanity','fast_decode_sanity'),
  ('linked_activation','linked_activation'),
  ('uniform_check','uniform_check'),
]

def run(task):
    script, expected=task
    env={**os.environ, 'PYTHONHASHSEED':'0', 'PYTHONIOENCODING':'utf-8', 'PYTHONDONTWRITEBYTECODE':'1'}
    env.pop('PYTHONOPTIMIZE',None)
    proc=subprocess.run([sys.executable,script+'.py'],cwd=HERE,capture_output=True,
                        text=True,env=env,encoding='utf-8')
    if proc.returncode:
        raise RuntimeError(script+'\n'+proc.stderr)
    baseline=(HERE/(expected+'.txt')).read_text(encoding='utf-8')
    if baseline != proc.stdout:
        delta=''.join(difflib.unified_diff(baseline.splitlines(True),proc.stdout.splitlines(True)))
        raise AssertionError(script+' output changed\n'+delta[:3000])
    return 'PASS  '+script+'.py'

if __name__=='__main__':
    if not __debug__ or sys.version_info < (3,10):
        raise SystemExit("Use Python 3.10 or newer with assertions enabled.")
    with ThreadPoolExecutor(max_workers=3) as pool:
        for line in pool.map(run,TARGETS):
            print(line,flush=True)
    print(f'All {len(TARGETS)} saved outputs reproduced.')

