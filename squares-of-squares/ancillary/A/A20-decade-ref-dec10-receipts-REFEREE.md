# Sol-R blind referee report · 10 December 2026

**Verdict — PASS WITH CORRECTIONS.** The closed archive covers every shard in the proposed row. All 47 duplicate pairs agree on all 16 counters. The event logs, candidate files and shard counters agree on zero candidates. The qualification concerns engine provenance on restarted sessions and the extent of the SIX record.

## Wording for the ledger

> Colab Gamma-inversion production sweep of reduced proper 3×3 grids with non-square centre \(10^{19} \le e < 10^{20}\), in the scope of N12, with \(P_{\rm cut}=2000\). A blind receipt audit found all 65,521 residue shards, with zero missing, malformed or conflicting receipts. The production run reported zero GRID7, GRID8 or NEG events. Its shard counters sum to 17,106,206 raw SIX occurrences after counting each shard once. Sidecar line counts reconcile for all 65,191 shards from v17 onward. The 330 earlier shards contribute 459,190 counts-only occurrences. Engine attribution on restarts relies on the deployment history. This audit checked the archived output. Independent full-interval replay and arithmetic verification of the SIX events are outside this result.

## Archive and shard receipts

The archive SHA-256 is `fc918360f3f6db58d86e34171ee94971f36d92d46598cdc0201ccbef4bdb26c4`, matching the supplied digest. I also matched every one of its 668 regular files against the extracted tree by path and SHA-256, including the file inventory in both directions.

I derived coverage from physical lines in `out/`. Of its 333 files, 3 are early `c` receipt files, 291 are `p` receipt files, and 39 are event logs. All 65,568 receipts have the expected complete field structure, trailing newline, interval, modulus and prime cut. Each ID from 0 through 65,520 occurs. Exactly 65,474 IDs occur once and 47 occur twice. The file, physical line, session, counters and engine attribution of **every receipt**, sorted by shard, are in [receipts.tsv](receipts.tsv).

I wrote down the [counter agreement rule](AGREEMENT.md) from the producer before testing it. Equal numeric `sw` requires all 16 counters to agree. Unequal `sw` requires agreement on `ns_six`, `seven`, `eight` and `neg`. Every actual pair had the same switch and passed the stronger test. The checker found zero malformed lines, torn lines, out-of-range IDs, wrong run parameters or duplicate conflicts. An independent reconstruction of the early linear order and later bit-reversal order placed every receipt in its session slice and its named chunk.

All 39 event logs together contain **0 GRID7, 0 GRID8 and 0 NEG**. The other 294 output files contain no such lines either. Both `CANDIDATES.txt` and the Drive conflict copy `CANDIDATES (1).txt` are zero bytes. On every receipt, including every duplicate, the three nonnegative counters `seven`, `eight` and `neg` are each zero.

Two session JSON progress counts differ from the archived receipts. Session `26d35f4d6fa7-20261205195114-2503` says 83 and has 28 receipts. Session `711753f2ba1e-20261206205121-951` says 82 and has 88. Both lack a final status. The producer rewrites progress JSON periodically, and the 10 December chronology documents delayed Drive visibility for open chunk files. The snapshot does not establish the cause of either discrepancy. The all-shard result comes from enumerating persisted receipts after closeout.

## Engine identity and gate evidence

All 65,568 receipts say `GHGPU12`. This is the shared output-format tag. None contains a source hash, binary hash or gate result. All 39 contributing sessions have matching session JSON, among 42 JSON files total. Those files record the slice and progress but omit the engine hash, flags and gate transcript. The manifest records the **first** session to register each source/flags/switch tuple. I hashed the normalized CUDA source embedded in each corresponding production notebook and checked the compile flags against the manifest. Full hashes, flags and first-session IDs are in [audit.json](audit.json). The receipt index labels each inferred hash as such.

| Registered build | Source SHA-256 prefix | sw | Receipts attributed | Basis |
|---|---|---:|---:|---|
| v12 | 8c0be8a1ee3a | 0.65 | 70 | Only registered build with this switch. Two Q sessions agree with the v12 chronology and manifest backup. |
| v15 | 597ea1f987c2 | 0.45 | 150 | Manifest first session |
| v16d1 | 0a9951a18a96 | 0.45 | 110 | Manifest first session |
| v17g1pg0 | 8c94a7ffe439 | 0.45 | 1,600 | Manifest first session |
| v19ds | 28aba590fd6c | 0.45 | 933 | Manifest first session |
| v19n, enlarged hit buffer | 2d5a79a0bb3e | 0.45 | 62,705 | 2,133 in the manifest first session and 60,572 attributed by chronology |

In the normal notebook sequence, the pinned source is built in cell 5. Cell 6 checks eight reference gates and the production-setting benchmark G9 using that binary, raising on failure. Manifest registration in cell 7 and production in cell 8 follow. The contemporary notes record the v12 checks and production gate passes for v15, v16d1, v17g1pg0 and v19ds. The enlarged-buffer v19n has its own source hash and post-gate manifest registration. The 10 December rebalance also explicitly records a fresh session gate pass. I used these notes for deployment and gate history only. All coverage counts above came from the archive.

**First point I could not reproduce:** an independent session-to-build or session-to-gate link for every shard. On the documented notebook workflow, every attributed engine is a gate-checked version. A session-specific attestation for every restart cannot be recovered from the snapshot. In ascending shard order the first residual case is **62**, receipt line 256 in `p00123__9b14291f9bc0-20261209235904-36583.txt`. It says `GHGPU12`, `sw=0.45`. Five registered builds share that tag and switch.

- 4,926 distinct shard IDs have a receipt from a manifest-named first session. Another 70 are tied to v12 by the unique switch and Q-session history. This leaves **60,525 IDs** whose exact build attribution uses chronology. They are listed with the final flag set in [shard-exceptions.tsv](shard-exceptions.tsv).
- Within those 60,525, the December rebalance note gives a session-specific gate pass for 325 IDs. The archive contains exactly one session with its distinctive slice \([65195,65521)\). That evidence ties those receipts to a gate pass even though the session JSON still omits the source hash.
- The remaining **60,200 shard IDs** have only routine restart evidence for both the specific build and the gate pass. [gate-link-exceptions.txt](gate-link-exceptions.txt) lists each ID. Every one has a valid receipt. I found no receipt identifying a failed-gate or unregistered build. [sessions.tsv](sessions.tsv) gives the attribution and receipt count for each session.

## SIX reconciliation

I streamed all 288 sidecars and required complete SIX syntax, the expected modulus, an in-range centre and a valid shard ID. I joined by receipt filename (including chunk and session) **and** shard, so a duplicate session could not make up a short sidecar elsewhere. No two receipts for a shard shared a sidecar key. I also checked the reverse join for orphaned SIX records.

| Population | Distinct shards | SIX occurrences |
|---|---:|---:|
| Pre-v17, counts only | 330 | 459,190 |
| v17 onward, one receipt per shard | 65,191 | 16,647,016 |
| Whole sweep, one receipt per shard | 65,521 | 17,106,206 |
| Physical sidecar lines, including duplicate receipts | 65,191 | 16,656,866 |

The 47 extra receipts account for 9,850 extra SIX lines. Every post-v17 receipt reconciles individually. Missing or short post-v17 sidecars, surplus records, malformed SIX lines and orphaned shard/sidecar pairs are all zero. The pre-v17 IDs carry the `pre_v17_receipt` flag in [shard-exceptions.tsv](shard-exceptions.tsv). The sidecar check establishes count agreement and line structure. It does not certify the SIX equations or uniqueness of the event tuples.

## Planted defects and reproduction

A clean three-ID subset passed with an agreeing duplicate. In a separate scratch copy I deleted shard 6's receipt, incremented `hits` by one in a duplicate for shard 0, and truncated the final eight bytes of shard 7's line. The unchanged parser reported missing IDs 6 and 7, a `hits` conflict for shard 0, and a torn line for shard 7 at physical line 2. The fixtures are under [control](control/) and the diagnostics are in [audit.json](audit.json).

Run these commands from this folder. Each uses one low-priority process. The second and third commands rebuild the indexes and exception lists.

```sh
nice -n 10 python3 -I verify_archive.py
nice -n 10 python3 -I audit.py
nice -n 10 python3 -I check_sessions.py
```
