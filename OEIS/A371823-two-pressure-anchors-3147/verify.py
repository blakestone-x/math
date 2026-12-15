"""Finite diagnostics for 3147. Standard library, Python 3.9+, assertions on."""
from itertools import product
from math import isqrt


def anchors():
    # A designation i in an old list need persist only up to i.  In a
    # surviving list it need persist only from i.  These lists stand for
    # arbitrary nonconsecutive selected rows in the respective class.
    labels = (0, 3, 8, 10, 15)
    L = 2
    def far(a,b):
        return min(abs(a-b), 24-abs(a-b)) > 4*L
    histories = rows = both = neck = single = controls = 0
    for n in range(1,6):
        for roots in product(labels, repeat=n):
            for old in (True, False):
                histories += 1
                order = list(range(n))
                if old:
                    order.reverse()
                i = order[0]
                j = next((h for h in order if far(roots[i],roots[h])), None)
                for m in range(n):
                    # No visibility or persistence assumption on expired or
                    # unborn designations. They are never used here.
                    alive = list(range(m,n) if old else range(m+1))
                    assert i in alive
                    need_both = j is not None and (m <= j if old else m >= j)
                    if need_both:
                        assert j in alive
                    else:
                        assert not far(roots[i],roots[m])
                    for bits in range(1<<len(alive)):
                        hidden = [h for bit,h in enumerate(alive) if bits >> bit & 1]
                        if m in hidden or any(far(roots[a],roots[b])
                                              for a in hidden for b in hidden):
                            continue
                        rows += 1
                        if need_both:
                            both += 1
                            assert i not in hidden or j not in hidden
                            if i in hidden:
                                neck += 1
                        else:
                            single += 1
                            assert m not in hidden
                            if i in hidden and j not in alive:
                                controls += 1
    assert neck and controls
    print('anchor histories, admissible row/cut tests, two-active, first-hidden,'
          ' single, first-hidden without active second:',
          histories, rows, both, neck, single, controls)


def bin_capacity():
    # Directed terminal bins carry integer old masses. The marked newcomer
    # can be at either end of its bin, allowing zero-weight paths and ties.
    tests = boundary = small = 0
    for L in (4,5):
        a = isqrt(L-1)+1
        for mass in product([0,a-1,a,a+1,2*a], repeat=5):
            total = sum(mass)
            pref = [sum(mass[:i]) for i in range(5)]
            for side in product((0,1),repeat=5):
                marks = [g+s*w for g,s,w in zip(pref,side,mass)]
                # For mark and intermediate anchors compute the smallest radius catching
                # each prefix of the distance-ordered crowded entries.
                for z in set(marks) | {g+w//2 for g,w in zip(pref,mass)}:
                    ds = sorted(min(abs(z-v),total-abs(z-v))
                                for v,w in zip(marks,mass) if w > a)
                    for count,d in enumerate(ds,1):
                        assert (count-2)*a <= 2*d
                        tests += 1
                        boundary += int(count>=3 and (count-2)*a == 2*d-1)
                        small += int(total <= 2*d)
    assert small and boundary
    print('bin prefix tests, one-unit slack controls, short circumference:',
          tests, boundary, small)


def splits():
    cases = hits = last_step = changes = 0
    for L in (2,3,4):
        H, f, n = 96, 1100, 10000
        clusters = 3
        # All entries through last are in one block of duration < H.
        first_split = f+2*clusters
        last = first_split+(2*L-1)*clusters-1
        assert last-f < H
        for offset in range(0,H,3):
            host = [None]*n
            old = list(range(1,f-2*H))
            inside = set()
            designations = []
            for r in range(clusters):
                x = f+2*r+1
                y = x-1
                # Starting cost 2 plus 2L-1 splits crosses cost 2L.
                left = r*2200+300+offset
                end = left + (2*L)*(H+2)
                host[left],host[end] = y,x
                for j in range(2*L-1):
                    host[left+(j+1)*(H+2)] = first_split+r*(2*L-1)+j
                for j in range(left-50,left):
                    host[j] = old.pop()
                inside.update(range(left+1,end))
                designations.append((x,y))
            for j,v in enumerate(range(f-2*H,f)):
                host[8000+j] = v
            for j in range(n):
                if host[j] is None and j not in inside and old:
                    host[j] = old.pop()
            future = iter(range(last+1,n+1))
            base = [next(future) if z is None else z for z in host]
            assert sorted(base) == list(range(1,n+1))
            for flip in (False, True):
                w = base[::-1] if flip else base
                pos = {v:j for j,v in enumerate(w)}
                def dist(a,b):
                    return min((pos[a]-pos[b])%n,(pos[b]-pos[a])%n)
                def occ(t):
                    j = pos[t]//H*H
                    return sum(v<f for v in w[j:j+H])
                starts = [0]
                for v in w:
                    starts.append(starts[-1]+int(v<f))
                def delta(a,b):
                    assert min(a,b)>=f
                    d = abs(starts[pos[a]]-starts[pos[b]])
                    return min(d,f-1-d)
                assert all(dist(t,v)>H for t in range(f,last+1)
                           for v in range(t-2*H,t))
                assert all(delta(x,u)>4*L for x,_ in designations
                           for u,_ in designations if x!=u)
                charged = set()
                for x,y in designations:
                    i,j = sorted((pos[x],pos[y]))
                    assert not any(v<=x for v in w[i+1:j])
                    crossed = sorted(v for v in w[i+1:j] if x<v<=last)
                    assert 2+len(crossed)>2*L
                    for t in crossed[:L]:
                        assert t not in charged
                        assert occ(t)<=2*L and delta(t,x)<=2*L
                        assert i < (pos[t]//H)*H and (pos[t]//H+1)*H-1 < j
                        charged.add(t)
                        hits += 1
                    last_step += int(2+len(crossed)>2*L)
                assert len(charged)==len(designations)*L
                changes += int(any(pos[t]//H != (pos[t]+offset)//H
                                   for t in charged))
                cases += 1
    assert changes and last_step
    print('split histories, disjoint split entries, genuine threshold deaths,'
          ' offset-sensitive cases:', cases,hits,last_step,changes)


if __name__ == '__main__':
    anchors()
    bin_capacity()
    splits()
