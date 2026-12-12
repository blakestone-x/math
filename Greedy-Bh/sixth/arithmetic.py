"""Finish the standard-library replay after cover.py. Requires Python 3.10+."""
from pathlib import Path
from check import (at_target, check_digits, differences, polynomial_table,
                   proposed, small, verify)


def check():
    prefix = [small(h) for h in range(1, 22)]
    verify(all(x < y for x, y in zip(prefix, prefix[1:])), 'prefix increase')
    bad = [h for h, x in enumerate(prefix, 1) if x != proposed(h)]
    verify(bad == [1, 3, 4, 5, 7, 9, 10], bad)

    coefficients = polynomial_table()
    differences()
    lines = Path(__file__).with_name('verification.txt').read_text().splitlines()
    verify(lines[0] == 'First 21 values ' + str(prefix), 'prefix output')
    for r, row in coefficients.items():
        verify([r, *row] == list(map(int, lines[r+3].split())), ('table', r))
    print('First 21 terms and 30 constituent polynomials match the printed output.')
    print('Least eventual period 30. Strict increase. Exceptions:', bad)
    total = 0
    for H in range(22, 52):
        check_digits(H)
        total += at_target(H)
    verify(total == 303750, total)
    print(total, 'target exclusions across 30 infinite progressions.')


if __name__ == '__main__':
    check()
