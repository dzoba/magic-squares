# Scrub log

Every change made to a bundled file, relative to its source in the project repository. Removed text is not reproduced here. Line numbers are the same in the source and the copy (no lines were added or removed). Mathematics, numbers, verdicts and hashes were not altered.

## Rules applied

- **home-path**: absolute paths into the project checkout were made repository-relative (they now start with `boyer-magic-squares/...` or `msq/...`). Paths outside the repository (a local data directory, other local projects, a local clone of an external public repository) were replaced by `external:<name>/...`. Those targets are not part of the bundle.
- **bucket**: a cloud-storage bucket name was replaced by `[archive bucket]`.
- **vm-name**: cloud virtual-machine names were replaced by neutral labels `vm-1` ... `vm-6` (one label per machine, consistent across files). Machine types, regions and costs were kept.
- **correspondence**: a clause describing a private email reply was removed (one place, LEDGER BC84). The published reference it pointed to was kept.
- Email addresses other than chris@dzoba.com, API keys, tokens, notification channels, IP addresses and tailnet host names were searched for; none occurred in the bundled files.

## Hash notice

The following scrubbed copies no longer match a SHA-256 quoted for the source file elsewhere. The hashes were left as they are; the sources in the project repository still match them. The bundle's own SHA256SUMS lists the hashes of the copies as bundled.

- `B/E1-DIFFERENTIALS.md` (from `boyer-magic-squares/claude/E1-DIFFERENTIALS.md`): original SHA-256 `e674de5dadd86e70eb5acd3c1c34306869df3e9ef7468863fc34772247b249b5`; full SHA-256 quoted in B/neon2b-THEOREM-A-REFEREE.md (section 5 manifest) and in msq/minds-20261125/sol/paper-b-v5.1/CERTIFICATE-ARCHIVE.md and SHA256SUMS (not bundled).
- `B/long-crosscheck-dec9-rank3-ref-a-REFEREE-A.md` (from `boyer-magic-squares/claude/msq/minds-20261125/long-crosscheck-dec9/rank3-ref/a/REFEREE-A.md`): original SHA-256 `78898653b6cb3f48c8140981bf32d0e7c9806a0da0dd5f70b749f512c10de1cb`; prefix 78898653 quoted in common/LEDGER.md (BC117) and in astra2/paper-b-v6/v6.1/DELTA.md, paper-ref-dec9/b-math/REFEREE.md, paper-ref-dec9/b-scope/REFEREE.md (not bundled).
- `A/neon-d12-norm-CENSUS-R4.md` (from `boyer-magic-squares/claude/msq/minds-20261125/neon/d12-norm/CENSUS-R4.md`): original SHA-256 `ed584ff0e32a655601069b16c7e5087e48730e21702c1382726e91c4e42482cc`; prefix ed584ff0 quoted in common/LEDGER.md; full hash in neon/d12-norm/CENSUS-R4.sha256 (not bundled).
- `A/claude-m18-M18-SPOTCHECK.md` (from `boyer-magic-squares/claude/msq/minds-20261125/claude/m18/M18-SPOTCHECK.md`): original SHA-256 `2c0764211398ae76a8ea14aa753cb5468acaf2ab6f393e5ecb9a198f5aa2e001`; full hash in claude/m18/SHA256SUMS (not bundled).
- `B/neon2-y1r-Y1R-REFEREE.md` (from `boyer-magic-squares/claude/msq/minds-20261125/neon2/y1r/Y1R-REFEREE.md`): original SHA-256 `b90bf9305464f50a9a7a710f17337b6fc3a0361aed8417e20bfcf71661f77cd2`; full hash in neon2/y1r/Y1R-REFEREE.sha256 and sol/paper-b-v5.1 archive; prefix b90bf930 in claude/paperB-v3/CLAIMS-v3.md (none bundled).
- `A/neon2-ag59b-s1-S1-REFEREE.md` (from `boyer-magic-squares/claude/msq/minds-20261125/neon2/ag59b/s1/S1-REFEREE.md`): original SHA-256 `f3634e5ebae28d0946d760049d92e2bb2e2d7d166c752c0f53425a886009c3b6`; full hash in neon2/ag59b/s1/S1-REFEREE.sha256 (not bundled).
- `A/neon2-ag59b-s4-S4-REFEREE.md` (from `boyer-magic-squares/claude/msq/minds-20261125/neon2/ag59b/s4/S4-REFEREE.md`): original SHA-256 `a8b6733ecca3da0be562c5cb545106d0eb4f1c18ea9f62fabe323489f28e871c`; full hash in neon2/ag59b/s4/S4-REFEREE.sha256 (not bundled).
- `A/neon3-stepback-item3a-ITEM3A-REFEREE.md` (from `boyer-magic-squares/claude/msq/minds-20261125/neon3/stepback-item3a/ITEM3A-REFEREE.md`): original SHA-256 `6f85a16da31fb74ecf63a13cd6873bd8d3a98b972d20aa3050e7eaf5ed96ddd9`; full hash in neon3/stepback-item3a/ITEM3A-REFEREE.sha256 (not bundled).
- `A/AG59B-AFH-XIT.md` (from `boyer-magic-squares/claude/msq/minds-20261125/AG59B-AFH-XIT.md`): original SHA-256 `cb5128c0d6e051de3e5f323b6cb3ce76a32566a047fb770a7cd9d7c77506a7c9`; prefix cb5128c0 quoted in A/neon3-ag59b-F28-RANK1-REFEREE.md; full hash in sol3/ag59b/CTL2-afh/-41496/F28/INPUTS.sha256 (not bundled).

Other scrubbed files: no quoted hash of the source was found in the repository (searched .md, .txt, .json, .tex, .sha256 and SHA256SUMS files for the first 8 hex digits; matches inside numeric certificate files under referee-20261117/d6-repeated-exact/certs/ are digit coincidences).

## Changes by file

### `A/AG59B-AFH-XIT.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/AG59B-AFH-XIT.md`. Original SHA-256 `cb5128c0d6e051de3e5f323b6cb3ce76a32566a047fb770a7cd9d7c77506a7c9`.

| line | category | change | occurrences |
|---|---|---|---|
| 3 | home-path | absolute path outside the repository -> "external:" marker | 1 |

### `A/claude-m18-M18-SPOTCHECK.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/claude/m18/M18-SPOTCHECK.md`. Original SHA-256 `2c0764211398ae76a8ea14aa753cb5468acaf2ab6f393e5ecb9a198f5aa2e001`.

| line | category | change | occurrences |
|---|---|---|---|
| 23 | home-path | home-relative path outside the repository -> "external:" marker | 1 |

### `A/decade-ref-dec10-generator-REFEREE.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/decade-ref-dec10/generator/REFEREE.md`. Original SHA-256 `ddbb4d3b3383428dbbf28a06d551a60890ef48a311052a24a5f41a72e83bbb2a`.

| line | category | change | occurrences |
|---|---|---|---|
| 38 | home-path | absolute main-checkout path -> repo-relative path | 1 |

### `A/decade-ref-dec10-generator-SASS-REVIEW.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/decade-ref-dec10/generator/SASS-REVIEW.md`. Original SHA-256 `3d671ffd75e1a3f090677af0ff0d7b60dc88bb5ce329950628b873175e9dcbac`.

| line | category | change | occurrences |
|---|---|---|---|
| 53 | home-path | home-relative path outside the repository -> "external:" marker | 1 |

### `A/decade-ref-dec10-sass-check-NOTES.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/decade-ref-dec10/sass-check/NOTES.md`. Original SHA-256 `135cb2e47418c3f2d92a3a4faf629082744279289264aea3231d8c6536c52723`.

| line | category | change | occurrences |
|---|---|---|---|
| 68 | home-path | home-relative path outside the repository -> "external:" marker | 1 |
| 100 | home-path | home-relative path outside the repository -> "external:" marker | 1 |

### `A/harness-cloud-sq-REPORT.md`

Source: `boyer-magic-squares/claude/msq/harness/cloud-sq/REPORT.md`. Original SHA-256 `09d484952eb7845e887928ef81a8331fe166ef6e80380da706ad82db14ec6027`.

| line | category | change | occurrences |
|---|---|---|---|
| 3 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 3 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 3 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 74 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 75 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 76 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 77 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 78 | vm-name | cloud VM name replaced by a neutral label | 1 |

### `A/neon-d12-norm-CENSUS-R4.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/neon/d12-norm/CENSUS-R4.md`. Original SHA-256 `ed584ff0e32a655601069b16c7e5087e48730e21702c1382726e91c4e42482cc`.

| line | category | change | occurrences |
|---|---|---|---|
| 188 | home-path | absolute worktree path -> repo-relative path | 1 |

### `A/neon2-ag59b-s1-S1-REFEREE.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/neon2/ag59b/s1/S1-REFEREE.md`. Original SHA-256 `f3634e5ebae28d0946d760049d92e2bb2e2d7d166c752c0f53425a886009c3b6`.

| line | category | change | occurrences |
|---|---|---|---|
| 22 | home-path | absolute worktree path -> repo-relative path | 2 |
| 47 | home-path | absolute worktree path -> repo-relative path | 2 |

### `A/neon2-ag59b-s4-S4-REFEREE.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/neon2/ag59b/s4/S4-REFEREE.md`. Original SHA-256 `a8b6733ecca3da0be562c5cb545106d0eb4f1c18ea9f62fabe323489f28e871c`.

| line | category | change | occurrences |
|---|---|---|---|
| 35 | home-path | absolute worktree path -> repo-relative path | 2 |
| 51 | home-path | absolute worktree path -> repo-relative path | 2 |

### `A/neon3-stepback-item3a-ITEM3A-REFEREE.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/neon3/stepback-item3a/ITEM3A-REFEREE.md`. Original SHA-256 `6f85a16da31fb74ecf63a13cd6873bd8d3a98b972d20aa3050e7eaf5ed96ddd9`.

| line | category | change | occurrences |
|---|---|---|---|
| 6 | home-path | absolute worktree path -> repo-relative path | 2 |
| 23 | home-path | absolute worktree path -> repo-relative path | 1 |

### `A/w2w5-ref-dec10-REFEREE.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/w2w5-ref-dec10/REFEREE.md`. Original SHA-256 `c07c006fb2852f3b86e6e47e1a80924d753f584cf419e1bcd9e23d7b702e63bb`.

| line | category | change | occurrences |
|---|---|---|---|
| 41 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 49 | home-path | absolute path outside the repository -> "external:" marker | 1 |

### `A/writeup-EVERY-SIZE-DRAFT-v2.md`

Source: `boyer-magic-squares/claude/msq/writeup/EVERY-SIZE-DRAFT-v2.md`. Original SHA-256 `2da8e6900f06076e87b5e8267f3d056ab063126f931ac350f4bd59f41eb98fc3`.

| line | category | change | occurrences |
|---|---|---|---|
| 511 | home-path | home-relative path outside the repository -> "external:" marker | 1 |

### `B/E1-DIFFERENTIALS.md`

Source: `boyer-magic-squares/claude/E1-DIFFERENTIALS.md`. Original SHA-256 `e674de5dadd86e70eb5acd3c1c34306869df3e9ef7468863fc34772247b249b5`.

| line | category | change | occurrences |
|---|---|---|---|
| 5697 | home-path | absolute path outside the repository -> "external:" marker | 1 |

### `B/long-crosscheck-dec9-rank3-ref-a-REFEREE-A.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/long-crosscheck-dec9/rank3-ref/a/REFEREE-A.md`. Original SHA-256 `78898653b6cb3f48c8140981bf32d0e7c9806a0da0dd5f70b749f512c10de1cb`.

| line | category | change | occurrences |
|---|---|---|---|
| 21 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 29 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 55 | home-path | absolute path outside the repository -> "external:" marker | 3 |
| 75 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 89 | home-path | absolute path outside the repository -> "external:" marker | 2 |
| 107 | home-path | absolute worktree path -> repo-relative path | 1 |

### `B/neon2-y1r-Y1R-REFEREE.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/neon2/y1r/Y1R-REFEREE.md`. Original SHA-256 `b90bf9305464f50a9a7a710f17337b6fc3a0361aed8417e20bfcf71661f77cd2`.

| line | category | change | occurrences |
|---|---|---|---|
| 10 | home-path | absolute main-checkout path -> repo-relative path | 1 |
| 56 | home-path | absolute main-checkout path -> repo-relative path | 1 |

### `B/referee-20261117-engine-direct-REFEREE.md`

Source: `boyer-magic-squares/claude/msq/referee-20261117/engine-direct/REFEREE.md`. Original SHA-256 `1db0a876927536dc0b97f676ff25ec688c703a3fd2b29c5f87d8363281ebb69c`.

| line | category | change | occurrences |
|---|---|---|---|
| 191 | home-path | absolute main-checkout path -> repo-relative path | 1 |
| 269 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 324 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 359 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 361 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 363 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 388 | vm-name | cloud VM name replaced by a neutral label | 1 |

### `common/LEDGER.md`

Source: `boyer-magic-squares/claude/msq/LEDGER.md`. Original SHA-256 `016ad436af3bd81e36b176b683ed438ba2896a5b3e7bf5165715cd47a21b777a`.

| line | category | change | occurrences |
|---|---|---|---|
| 66 | vm-name | cloud VM name replaced by a neutral label | 1 |
| 88 | vm-name | cloud VM name replaced by a neutral label | 4 |
| 98 | bucket | cloud storage bucket name removed | 1 |
| 100 | home-path | home-relative path outside the repository -> "external:" marker | 1 |
| 131 | home-path | home-relative path outside the repository -> "external:" marker | 1 |
| 353 | correspondence | reworded: clause describing a private email reply removed; the published citation (author, title, Acta Arith. 190 (2019)) is kept | 1 |
| 386 | home-path | home-relative path outside the repository -> "external:" marker | 1 |

### `common/long-crosscheck-dec9-sol3-LONG-CROSSCHECK.md`

Source: `boyer-magic-squares/claude/msq/minds-20261125/long-crosscheck-dec9/sol3/LONG-CROSSCHECK.md`. Original SHA-256 `008017345221bae880272b42f514c68e309067e663a6c84842389ab34e836387`.

| line | category | change | occurrences |
|---|---|---|---|
| 19 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 21 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 25 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 33 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 39 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 47 | home-path | absolute path outside the repository -> "external:" marker | 3 |
| 49 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 55 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 56 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 57 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 58 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 59 | home-path | absolute path outside the repository -> "external:" marker | 2 |
| 65 | home-path | absolute path outside the repository -> "external:" marker | 2 |
| 67 | home-path | absolute path outside the repository -> "external:" marker | 4 |
| 71 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 79 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 81 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 87 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 89 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 91 | home-path | absolute path outside the repository -> "external:" marker | 2 |
| 105 | home-path | absolute path outside the repository -> "external:" marker | 2 |
| 107 | home-path | absolute path outside the repository -> "external:" marker | 2 |
| 121 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 123 | home-path | absolute path outside the repository -> "external:" marker | 1 |
| 129 | home-path | absolute path outside the repository -> "external:" marker | 2 |
| 131 | home-path | absolute path outside the repository -> "external:" marker | 1 |


## Later additions (14 Dec)

- Added the BC114 referee report and its lift data, the BC96 V2 working answer cited by Paper B, the paper-level referee reports and the two scope checks of the released versions. These copies are unedited except for repository-relative paths.
- Removed superseded drafts of the two papers; the claims registers now point to the released versions.
- One link to an unofficial online copy of a textbook was replaced by a plain citation.
- Withheld by the author (marked in MAP.tsv): the project ledger, compute records, the receipts table, the brevity reviews, and reviews of outside work.
- B39: a cloud cost-estimate table was removed (section 5).
- A working-folder name was shortened in link paths (MAP.tsv and four referee reports).
