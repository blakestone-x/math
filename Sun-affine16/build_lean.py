#!/usr/bin/env python3
"""Build every local Lean module with bounded parallelism, then the default target.

Requires Lean/Lake from lean-toolchain and the dependencies in lake-manifest.json.
Run `lake exe cache get` first to obtain the pinned Mathlib dependency cache.
Use `lake clean` first if a fresh local-proof build is desired.
"""
from pathlib import Path
import argparse
import re
import subprocess


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--jobs', type=int, default=4,
                        help='maximum independent local roots in each Lake group')
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    folder = Path(__file__).resolve().parent
    paths = [p for p in folder.glob('*.lean') if p.name != 'lakefile.lean']
    modules = {p.stem for p in paths}
    roots = set(re.findall(r'`([A-Za-z0-9_.]+)', (folder/'lakefile.lean').read_text()))
    if roots != modules:
        raise RuntimeError('The default roots must list every local proof module.')
    dependencies = {}
    for path in paths:
        imports = set()
        for line in re.findall(r'(?m)^\s*import\s+([^\n]+)', path.read_text()):
            imports.update(line.split())
        dependencies[path.stem] = imports & modules
    pending = set(modules)
    completed = set()
    while pending:
        ready = sorted(m for m in pending if dependencies[m] <= completed)
        if not ready:
            raise RuntimeError('Cycle in local module imports.')
        for start in range(0, len(ready), args.jobs):
            command = ['lake', 'build', *ready[start:start+args.jobs]]
            print(' '.join(command), flush=True)
            subprocess.run(command, cwd=folder, check=True)
        completed.update(ready)
        pending.difference_update(ready)
    print('lake build', flush=True)
    subprocess.run(['lake', 'build'], cwd=folder, check=True)
    print(f'PASS: all {len(modules)} local roots and the complete default target.')


if __name__ == '__main__':
    main()
