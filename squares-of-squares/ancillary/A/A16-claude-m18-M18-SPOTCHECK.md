# TASK-DEC2 M18: Lean spot check (Claude-2, 3 Dec)

**Verdict: PASS.** Both new modules compile and replay in the kernel with Lean 4.32.1. Each of the three public theorems depends on exactly [propext, Classical.choice, Quot.sound]. The statements say what the README and #12058 claim.

## Inputs
The sources were copied from `lean-8square/` and hashed. The two new files and the build log match #12058 and #12061.

| file | sha256 |
|---|---|
| Msq8/BarrucandCohn.lean | d85cf81d3d556d65aca0d2cd4310aa7882ad8b5770cf81a01ec39bcd0adf254c |
| Msq8/RationalScale.lean | 2765f6449ca4083c45cf3a2c1a1864d295a49e5fcac0d0eb922c0e52b0bfa9dd |
| Msq8/Chars.lean (import) | 921beed5b969d987a9c7047d8edc6db35e17c538362f8b876b5466b4fd2b0e2d |
| Msq8/Basic.lean (import) | 6b563aa744444f8335baab646bcee13ea4b5819b588609f68ea75bdedfff3bf7 |
| m18-build.log (Astra) | 78f044d4c95004e3ce912f4dc004a3de28707eb34dc9e317d6ba1bf5776df5be |

- **Chars.lean:** the uncommitted diff only changes a docstring line.
- **Msq8.lean:** the diff only adds the two imports.
- **Forbidden constructs:** neither new file contains `sorry`, `axiom`, `native_decide`, `implemented_by`, `extern`, `opaque`, `unsafe` or `set_option`.

## Method
I called `lean` 4.32.1 directly rather than through lake, at `nice -n 10` with `-j1` on one core, in this order: Chars, Basic, RationalScale, BarrucandCohn. The two new modules import only Chars and Basic.

- **Mathlib:** the existing 520045ab build that the lakefile's `packagesDir` points to (under external:venn17), used read-only through `LEAN_PATH`. Nothing was written there. My oleans went to the session scratchpad.
- **Kernel replay:** `leanchecker` 4.32.1 then replayed all four modules. Each exited 0.
- **Statement check:** `Check.lean` imports both modules and prints, with `#check`/`#print`, the full binder lists, the definitions `chi`, `IsRatMagic`, `IsRatEightSquare` and `IsEightSquare`, and the axioms. The output is in `check.out`.
- **Logs:** `spotcheck-build.log` has every compile, its time and exit code, and the leanchecker runs. Its first leanchecker block failed with "incompatible header" because the elan proxy resolved a different toolchain. The block after it, run with 4.32.1 on PATH, is the valid one.

## Statements, as elaborated
- `chi_eq_one_iff_sq_add_32_sq : ∀ {p : ℕ} [Fact p.Prime], p % 8 = 1 → (chi p = 1 ↔ ∃ x y : ℤ, ↑p = x^2 + 32*y^2)`.
  - `chi p` is 1 when some s, t in ZMod p satisfy s² = 2 and t² = 1 + s, and −1 otherwise.
  - This is Barrucand–Cohn for p ≡ 1 (mod 8).
- `rational_eight_scale` takes a rational 8-square M at position k and any m ∈ ℚ. It gives D : ℕ with D > 0, an integer grid N with N = D²·M entrywise, `IsEightSquare N k`, and an integer t = D·m.
- `rational_eight_scale_type` adds a hypothesis that M k = d·m² with d ∈ ℤ and m ∈ ℚ. It concludes N k = d·t², so the type, sign and position are preserved.
- **Definitions match:** `IsRatMagic` and `IsRatEightSquare` are word-for-word the ℚ versions of `IsMagic` and `IsEightSquare`, with the same seven line equations, distinct entries, eight squares and one nonsquare.

## README wording
The README says the iff gives "the character in A, C and E′" its classical meaning, while the theorem needs p ≡ 1 (mod 8). Theorems A, C and E′ use `chi p` only on prime factors that their hypotheses or conclusions force to be ≡ 1 (mod 8). So the sentence is accurate as written.

## Scope
- I re-checked the two new modules and their two imports. I did not rerun Astra's 23-module build or the root import `Msq8.lean`; Astra's log covers those.
- The Lean statements were checked against their own definitions. I did not re-check here that `chi` is the character the paper uses; that is a question about Chars.lean, which M18 did not change except for a docstring.
