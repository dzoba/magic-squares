#!/usr/bin/env python3
"""Check a magic or semi-magic square of k-th powers.

usage: python3 check.py FILE K magic|semi

FILE has n lines of n positive integers (the bases). The check raises every
base to the K-th power with exact integer arithmetic and confirms that the
bases are distinct and that every row and column, and for "magic" both main
diagonals, have the same sum.
"""
import sys

def check(path, k, kind):
    rows = [[int(x) for x in line.split()] for line in open(path) if line.strip()]
    n = len(rows)
    if n < 3 or any(len(r) != n for r in rows):
        raise ValueError("not an n x n table")
    bases = [x for r in rows for x in r]
    if min(bases) < 1:
        raise ValueError("bases must be positive")
    if len(set(bases)) != n * n:
        raise ValueError("bases are not distinct")
    P = [[x ** k for x in r] for r in rows]
    S = sum(P[0])
    sums = [sum(r) for r in P] + [sum(c) for c in zip(*P)]
    if kind == "magic":
        sums += [sum(P[i][i] for i in range(n)), sum(P[i][n - 1 - i] for i in range(n))]
    bad = [i for i, s in enumerate(sums) if s != S]
    if bad:
        raise ValueError(f"{len(bad)} line sums differ from {S}")
    print(f"PASS {kind} n={n} k={k} lines={len(sums)} bases {min(bases)}..{max(bases)} S={S}")

if __name__ == "__main__":
    if len(sys.argv) != 4 or sys.argv[3] not in ("magic", "semi"):
        sys.exit(__doc__)
    try:
        check(sys.argv[1], int(sys.argv[2]), sys.argv[3])
    except (OSError, ValueError) as e:
        sys.exit(f"FAIL {e}")
