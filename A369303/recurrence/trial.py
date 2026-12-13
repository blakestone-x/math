"""Exact finite prescription. The proved window is too large to run.

By default compare two searches on artificial short starts. Use of --full
is only a specification of the computation, impractical on ordinary machines.
"""
import argparse


def marker(d):
    d = str(d)
    digits = '123456789'.replace(d, '')
    return int(digits[0]+d+d+''.join(x+d for x in digits[1:]))


def transition(T, q, w, earlier, cap, indexed=True):
    """Run from the stated clean record. Holes are literal values."""
    B = q*T
    R = B-w
    d = q-1 if q > 1 else 9
    assert str(R)[0] == str(d) and R-1 > max(earlier, default=0)
    assert all(str(d) not in str(x) for x in earlier)
    assert sorted(earlier) == earlier and len(set(earlier)) == len(earlier)
    prev, last = R-1, R
    used = set()
    cursor, older_index = {}, {}
    for steps in range(1, cap+1):
        r = str(10*(prev%10)+int(str(last)[0]))
        i = older_index.get(r, 0)
        while i < len(earlier) and (earlier[i] in used or r not in str(earlier[i])):
            i += 1
        if indexed:
            older_index[r] = i
        if i < len(earlier):
            x = earlier[i]
        else:
            x = cursor.get(r, R+1)
            while x in used or r not in str(x):
                x += 1
            if indexed:
                cursor[r] = x+1
        assert x < (q+1)*T and x not in used
        used.add(x)
        prev, last = last, x
        if x >= B and r == str(q):
            holes = [h for h in earlier if h not in used]
            holes.extend(y for y in range(R+1, B) if y not in used)
            assert all(str(q) not in str(h) for h in holes)
            return holes, steps, x-B
    raise RuntimeError('Step cap reached')


def full():
    T, W = 10**52, 10**49
    holes = []
    for q in range(1, 9):
        d = q-1 if q > 1 else 9
        w = W-(marker(d)+1)*10**32+1
        holes, steps, offset = transition(T, q, w, holes, W)
        assert len(holes) < 5*10**31 and offset < 10**36
        print(q, steps, len(holes), offset)
    print('Eventual dense bit:', int(not holes))


def diagnostic():
    print('Artificial starts only. These do not compute the eventual bit.')
    print('w q steps remaining offset')
    for w in (10, 100, 200):
        T = 10**8
        holes = []
        for q in range(1, 10):
            args = (T, q, w, holes, 500*w)
            result = transition(*args)
            assert result == transition(*args, indexed=False)
            holes, steps, offset = result
            print(w, q, steps, len(holes), offset)
        assert not holes


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--full', action='store_true')
    if parser.parse_args().full:
        full()
    else:
        diagnostic()
