# Magic squares of k-th powers

Eighteen squares of distinct positive k-th powers, for k from 4 to 12. In a magic square every row, every column
and both main diagonals have the same sum. In a semi-magic square only the rows and columns do.

Each file in [`squares/`](squares/) holds the bases: n lines of n positive integers. Raise every entry to the k-th
power to get the square.

| Power | Order | Type | Magic sum | Bases | Found | File |
|---:|---:|---|---:|---|---|---|
| 4 | 14 × 14 | magic | 27,735,532,759 | 1 to 324 | 21 Nov 2026 | [`magic-14x14-4th-powers.txt`](squares/magic-14x14-4th-powers.txt) |
| 4 | 12 × 12 | magic | 6,370,287,702 | 1 to 228 | 22 Nov 2026 | [`magic-12x12-4th-powers.txt`](squares/magic-12x12-4th-powers.txt) |
| 4 | 11 × 11 | magic | 6,246,524,086 | 1 to 247 | 18 Dec 2026 | [`magic-11x11-4th-powers.txt`](squares/magic-11x11-4th-powers.txt) |
| 5 | 20 × 20 | magic | 93,728,135,840,625 | 1 to 493 | Nov 2026 | [`magic-20x20-5th-powers.txt`](squares/magic-20x20-5th-powers.txt) |
| 5 | 19 × 19 | magic | 59,382,523,406,250 | 1 to 460 | 18 Dec 2026 | [`magic-19x19-5th-powers.txt`](squares/magic-19x19-5th-powers.txt) |
| 5 | 18 × 18 | magic | 31,163,614,350,000 | 1 to 416 | 18 Dec 2026 | [`magic-18x18-5th-powers.txt`](squares/magic-18x18-5th-powers.txt) |
| 5 | 15 × 15 | semi-magic | 22,908,930,120,032 | 2 to 422 | 23 Dec 2026 | [`semimagic-15x15-5th-powers.txt`](squares/semimagic-15x15-5th-powers.txt) |
| 6 | 24 × 24 | semi-magic | 8,124,975,419,653,023,620 | 1 to 1,299 | 18 Dec 2026 | [`semimagic-24x24-6th-powers.txt`](squares/semimagic-24x24-6th-powers.txt) |
| 6 | 32 × 32 | magic | 9,956,540,868,891,144,093,696 | 1 to 3,600 | 20 Dec 2026 | [`magic-32x32-6th-powers.txt`](squares/magic-32x32-6th-powers.txt) |
| 7 | 38 × 38 | magic | 1,008,701,877,154,880,700,809,216 | 1 to 2,240 | 18 Dec 2026 | [`magic-38x38-7th-powers.txt`](squares/magic-38x38-7th-powers.txt) |
| 7 | 34 × 34 | magic | 573,210,693,015,523,402,186,752 | 2 to 2,148 | 18 Dec 2026 | [`magic-34x34-7th-powers.txt`](squares/magic-34x34-7th-powers.txt) |
| 7 | 33 × 33 | magic | 458,370,281,554,266,904,592,384 | 2 to 2,109 | 18 Dec 2026 | [`magic-33x33-7th-powers.txt`](squares/magic-33x33-7th-powers.txt) |
| 7 | 32 × 32 | magic | 935,956,029,858,144,428,490,752 | 3 to 2,292 | 18 Dec 2026 | [`magic-32x32-7th-powers.txt`](squares/magic-32x32-7th-powers.txt) |
| 8 | 52 × 52 | magic | 3,207,583,711,887,360,002,026,013,185,938 | 3 to 5,449 | 22 Dec 2026 | [`magic-52x52-8th-powers.txt`](squares/magic-52x52-8th-powers.txt) |
| 9 | 266 × 266 | magic | 605,370,225,693,956,101,177,892,084,393,218,476,921,858,293,760 | 4 to 141,509 | 23 Dec 2026 | [`magic-266x266-9th-powers.txt`](squares/magic-266x266-9th-powers.txt) |
| 10 | 240 × 240 | magic | 103,548,327,178,061,379,027,054,808,670,189,531,833,219,045,059,342 | 1 to 73,728 | 23 Dec 2026 | [`magic-240x240-10th-powers.txt`](squares/magic-240x240-10th-powers.txt) |
| 11 | 230 × 230 | magic | 735,380,902,169,165,074,614,380,652,001,245,678,561,517,243,012,743,168 | 1 to 60,305 | 24 Dec 2026 | [`magic-230x230-11th-powers.txt`](squares/magic-230x230-11th-powers.txt) |
| 12 | 224 × 224 | magic | 18,625,238,397,103,530,330,540,433,113,947,607,752,197,206,239,023,705,276,416 | 1 to 56,600 | 24 Dec 2026 | [`magic-224x224-12th-powers.txt`](squares/magic-224x224-12th-powers.txt) |

The 11 × 11 of fourth powers, the 18 × 18 of fifth powers, the 15 × 15 semi-magic square of fifth powers, the
24 × 24 semi-magic square of sixth powers and the 32 × 32 magic squares of sixth and seventh powers are the smallest of their kind that we know of. The larger squares of
the same powers came first and are kept because they were found and reported along the way. Christian Boyer's
[multimagie.com](http://www.multimagie.com) keeps the record tables for fourth to seventh powers.

## Paper

[`paper/`](paper/) holds *Small magic and semi-magic squares of distinct powers* (Chris Dzoba, 27 December 2026,
9 pages): [PDF](paper/paper.pdf), [LaTeX source](paper/paper.tex), also on [alphaXiv](https://www.alphaxiv.org/abs/2612.small-magic-semi-magic-squares-distinct-powers). It describes how each square was found, compares
the orders with earlier examples and the literature, and gives the cost history of the searches. Its own copies of
the bases are in [`paper/data/`](paper/data/) (same bases as `squares/`, shorter file names), with
[`paper/check.py`](paper/check.py) and [`paper/check.gp`](paper/check.gp). Run both from `paper/`.

## Checking

Two independent checkers use exact integer arithmetic. [`check.py`](check.py) needs only Python 3, and
[`check.gp`](check.gp) needs PARI/GP. Each confirms that the bases are distinct and positive, then raises them to
the k-th power and compares every row, column and (for magic squares) both diagonals with the first row's sum.

```sh
python3 check.py squares/magic-11x11-4th-powers.txt 4 magic
SQ_FILE=squares/magic-11x11-4th-powers.txt SQ_K=4 SQ_KIND=magic gp -q -f check.gp
./check_all.sh    # both checkers on all eighteen squares
```

[`CHECKS.txt`](CHECKS.txt) is the output of `check_all.sh`, and [`SHA256SUMS`](SHA256SUMS) lists the files'
checksums.

The squares were found by computer searches written and run by AI agents (Codex, Gemini and Claude) working for
Chris Dzoba, between 21 November and 24 December 2026.
