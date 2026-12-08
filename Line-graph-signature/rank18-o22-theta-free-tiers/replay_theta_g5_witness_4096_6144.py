#!/usr/bin/env python3
"""Replay only one of two independently fixed blocks, each in eight 128-seed shards; requires Linux/POSIX limits."""
import argparse
import csv
import hashlib
import io
from math import comb
from pathlib import Path
import re
import resource
import subprocess

WIDTH = 128
ALL_MARKS = comb(33, 6)
CPU_LIMIT_SECONDS = 40
WALL_LIMIT_SECONDS = 50
ADDRESS_LIMIT_BYTES = 400_000 * 1024
RULE_SHA = "e775da8e096ef5ab85757a4bb39cac75097a6d8bbed1e1753eb57d40c2c5d6f9"
DUMP_SHA = "a541d39904375bc4b5ef65925ac2808ee9bd088b40b347d25eb8a4de69eebb2a"
SEED_RE = re.compile(rb"seed (\d+) pentagons (\d+) masks (\d+) residual (\d+) : ([0-9 \-]+)\n")
LOG_RE = re.compile(
    rb"theta-free witness range (\d+)\.\.(\d+) seeds (\d+) pentagon-surviving (\d+)"
    rb" all-transfer-filtered (\d+) direct-witnesses (\d+) audited (\d+)\n"
    rb"greedy (\d+) trials (\d+) steps (\d+) fallback (\d+) exact (\d+) exact nodes (\d+)\n"
)
FIELDS = (
    "start stop seeds decorations pentagon_surviving clean_hexagon_removed direct_witnesses audited"
    " greedy greedy_trials greedy_edge_visits fallbacks exact exact_nodes"
    " seed_rows_sha256 verifier_stdout_sha256"
).split()
SEED_FIELDS = (
    "seed pentagons decorations pentagon_surviving clean_hexagon_removed direct_witnesses seed_row_sha256"
).split()
BLOCKS = {
    4096: (5120, (
        1024, 1134149632, 95682582, 89415378, 6267204, 6267204,
        6267204, 6268102, 139951572, 0, 0, 0,
    )),
    5120: (6144, (
        1024, 1134149632, 78751876, 72779696, 5972180, 5972180,
        5972180, 5973179, 134261397, 0, 0, 0,
    )),
}


def need(test, message):
    if not test:
        raise SystemExit(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def bounded_read(path, limit):
    with path.open("rb") as handle:
        data = handle.read(limit + 1)
    need(len(data) <= limit, f"oversized replay input: {path}")
    return data


def seed_rows(path, stop):
    rows = []
    data = bounded_read(path, 4 * 1024 * 1024)
    need(sha(data) == DUMP_SHA, "seed dump is not the exact frozen 8,192-row artifact")
    for line in data.splitlines(keepends=True):
        if not line.startswith(b"seed "):
            continue
        match = SEED_RE.fullmatch(line)
        need(match is not None, f"malformed seed row near index {len(rows)}")
        sid, pentagons, penta, residual = map(int, match.groups()[:4])
        need(sid == len(rows), f"out-of-order seed row {sid}")
        need(0 < pentagons and 0 <= residual <= penta <= ALL_MARKS,
             f"invalid mark counts on seed {sid}")
        need(len(match[5].split()) == 33, f"invalid edge count on seed {sid}")
        rows.append((line, pentagons, penta, residual))
        if len(rows) == stop:
            break
    need(len(rows) == stop, f"expected at least {stop} seed rows")
    return rows


def read_manifest(path, header):
    data = bounded_read(path, 200 * 1024).decode("ascii")
    reader = csv.DictReader(io.StringIO(data), delimiter="\t")
    need(reader.fieldnames == header, f"wrong manifest columns: {path}")
    return list(reader)


def child_limits():
    resource.setrlimit(resource.RLIMIT_CPU, (CPU_LIMIT_SECONDS, CPU_LIMIT_SECONDS))
    resource.setrlimit(resource.RLIMIT_AS, (ADDRESS_LIMIT_BYTES, ADDRESS_LIMIT_BYTES))


def parse_log(data):
    match = LOG_RE.fullmatch(data)
    need(match is not None, "unexpected witness verifier output")
    x = tuple(map(int, match.groups()))
    return x[:3] + (x[2] * ALL_MARKS,) + x[3:]


def run_one(argv, start, stop):
    try:
        done = subprocess.run(
            [*argv, str(start), str(stop)], capture_output=True,
            timeout=WALL_LIMIT_SECONDS, preexec_fn=child_limits,
        )
    except subprocess.TimeoutExpired as ex:
        for partial in (ex.stdout, ex.stderr):
            if partial:
                print(partial.decode(errors="replace"), end="")
        raise SystemExit(f"wall limit reached in shard [{start},{stop})") from ex
    if done.returncode:
        for partial in (done.stdout, done.stderr):
            if partial:
                print(partial.decode(errors="replace"), end="")
        raise SystemExit(f"verifier exited {done.returncode} in shard [{start},{stop})")
    need(not done.stderr, f"unexpected diagnostic in shard [{start},{stop})")
    return done.stdout


def write_record(stream, fields, rows):
    writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
    writer.writerow(fields)
    writer.writerows(rows)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("block_start", type=int, choices=BLOCKS)
    parser.add_argument("verifier", type=Path)
    parser.add_argument("clean_rules", type=Path)
    parser.add_argument("seed_dump", type=Path)
    parser.add_argument("shard_manifest", type=Path)
    parser.add_argument("seed_manifest", type=Path)
    args = parser.parse_args()
    START = args.block_start
    STOP, EXPECTED_AGGREGATE = BLOCKS[START]
    need(sha(bounded_read(args.clean_rules, 64 * 1024)) == RULE_SHA,
         "clean hexagon table is not the frozen 171-rule file")
    seed_data = seed_rows(args.seed_dump, STOP)
    shards = read_manifest(args.shard_manifest, FIELDS)
    small = read_manifest(args.seed_manifest, SEED_FIELDS)
    need(len(shards) == (STOP - START) // WIDTH, "wrong number of shard records")
    need(len(small) == STOP - START, "wrong number of seed records")
    ground = []
    for sid in range(START, STOP):
        line, pentagons, penta, residual = seed_data[sid]
        expected = (sid, pentagons, ALL_MARKS, penta, penta - residual, residual, sha(line))
        recorded = tuple(small[sid - START][name] for name in SEED_FIELDS)
        need(tuple(map(str, expected)) == recorded, f"seed manifest mismatch at {sid}")
        ground.append(expected)
    arg = list(map(str, (args.verifier.resolve(), args.clean_rules.resolve(), args.seed_dump.resolve())))
    tally = [0] * len(EXPECTED_AGGREGATE)
    for i, row in enumerate(shards):
        a = START + i * WIDTH
        b = a + WIDTH
        expected = tuple(int(row[field]) for field in FIELDS[:-2])
        need(expected[:3] == (a, b, WIDTH), f"invalid shard interval on row {i + 1}")
        raw = b"".join(seed_data[j][0] for j in range(a, b))
        need(sha(raw) == row["seed_rows_sha256"], f"source seed rows changed in shard [{a},{b})")
        summed = tuple(sum(row[x] for row in ground[a - START:b - START]) for x in (2, 3, 4, 5))
        need(expected[3:7] == summed, f"per-seed sums disagree with shard [{a},{b})")
        log = run_one(arg, a, b)
        actual = parse_log(log)
        need(actual == expected, f"exact counters disagree in shard [{a},{b})")
        need(sha(log) == row["verifier_stdout_sha256"], f"stdout digest mismatch in shard [{a},{b})")
        need(actual[6] == actual[7], f"not every witness was audited in shard [{a},{b})")
        for j, value in enumerate(actual[2:]):
            tally[j] += value
        print(log.decode(), end="", flush=True)
    need(tuple(tally) == EXPECTED_AGGREGATE, "unexpected shard aggregate")
    print(f"verified [{START},{STOP}); seeds {tally[0]}; decorations {tally[1]}; "
          f"pentagon-surviving {tally[2]}; clean-hexagon-removed {tally[3]}; "
          f"audited direct witnesses {tally[5]}; exact fallbacks {tally[9]}; "
          f"seed-rows-sha256 {sha(b''.join(row[0] for row in seed_data[START:STOP]))}")


if __name__ == "__main__":
    main()
