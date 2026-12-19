"""Replay the two interval certificates and optional numerical diagnostics."""
import argparse
from pathlib import Path
import subprocess
import sys


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--numerical', action='store_true',
                        help='also check high-precision numerical output (requires mpmath)')
    args = parser.parse_args()
    home = Path(__file__).resolve().parent
    checks = ['certify', 'independent']
    if args.numerical:
        checks.append('crosscheck')
    for stem in checks:
        out = subprocess.run([sys.executable, '-B', stem+'.py'], cwd=home,
                             stdout=subprocess.PIPE, text=True, check=True).stdout
        expected = (home / (stem+'.log')).read_text()
        if expected != out:
            print(out)
            raise RuntimeError(f'{stem} passed but the diagnostic text differs from its saved log')
        print(f'{stem} reproduced', flush=True)


if __name__ == '__main__':
    main()
