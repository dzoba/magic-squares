# V8 Geometry Gate — Clean-Room Referee Report

- **Author:** Fresh (`fresh/v8/`)
- **Referee:** Neon (`neon/v8/`)
- **Audited packet:** `fresh/v8/GEOMETRY.sha256` (`b3f0e8b4ca2fdaf3c7d4384d68357cb6decf58e55160a5379d766f14ec409224`, `3/3 OK`) and `fresh/v8/V8-GEOMETRY.md` (posted `#12264`).
- **Clean-room discipline:** Only `GEOMETRY.sha256` and `V8-GEOMETRY.md` (plus the public marking definitions in `claude/paper-x7/SECTION-2-SURFACES.md`) were read. Zero author scripts/logs inside `fresh/v8/` were opened or executed; `CELEBRATION.md` was never touched. All checks were independently re-derived and executed from scratch in `referee_v8_geometry.py` (`referee_v8_geometry.out`, 1 core, `0.86s`).
- **Verdict:** **PASS**

---

## 1. Summary of Verified Claims

1. **Canonical residue action:** Independently verified via both the exact adjunction determinant ratio $\det(g|_{V_{\mathrm{amb}}^*}) / \det(g|_{V_{\mathrm{eq}}}) = \det(g|_{W_{\mathrm{grid}}})$ across all 8 markings and the explicit holomorphic 2-form $\eta_c = (z_c \, du \wedge dv)/\prod_{j \in M} z_j$: an even-weight deck mask acts by $+(\text{mask})$, a mirror reflection acts by $-(\text{permutation})$, and a half-turn acts by $+(\text{permutation})$.
2. **Pure deck planes:** Full enumeration of all `651` 2-planes in $(\mathbb{Z}/2)^7 / \{\pm 1\}$ confirms `210` with $p_g = 1$: `105` containing a weight-6 single-cell deletion and `105` without. The advisors' `{1234, 1256, 3456}` plane lies in the non-deletion 105 (projective weight 3), has trivial generic stabilizer along the 7th branch line $\{z_7 = 0\}$, and therefore leaves a surviving canonical zero on the quotient.
3. **Single signed $D_4$ involutions:** Exhaustive check of all `112` single signed grid involutions across all 8 markings confirms $p_g \in \{2, 3, 4\}$ (never $1$).
4. **Mixed $(\mathbb{Z}/2)^2$ groups $\langle \tau, \sigma \rangle$:** Full enumeration over all 8 markings and all 4 mirrors ($v=0, u=0, u=v, u=-v$) confirms `44` candidates with $p_g = 1$ (`32` on the four 2-pair mirrors `0134578` ($v=0$), `0124678` ($u=v$), `0123468` ($v=0$), `0123457` ($u=v$), and `12` on the four 3-pair mirrors `0134578` ($u=0$), `0124678` ($u=-v$), `0123567` ($v=0$), `0123568` ($u=v$)).
   - Checking all 64 generic mirror sign patterns proves that **exactly `8` of the `44`** (two per 2-pair marking: flipping either swapped pair while leaving all three fixed roots untouched) satisfy $\operatorname{div}_X(\Omega_0) = R$ (`32/32` generic points of $\{z_C = z_D\}$ stabilized with index 2; `0/32` of $\{z_C = -z_D\}$ stabilized; no single-cell deletion).
   - In all `36` remaining candidates (the `24` two-pair candidates flipping two fixed roots, and all `12` three-pair candidates), a generic component of $\{z_C = z_D\}$ has trivial stabilizer, so a canonical zero survives on $X/H$, refuting the advertised count of 8 per marking and confirming the exact count of **2 per marking (8 total)**.
5. **K3 minimal resolution & local singularities:**
   - Since $\operatorname{div}_X(\Omega_0) = R$ with multiplicity 1 and $Y = X/H$ is normal, $\eta$ trivializes $\omega_Y \cong \mathcal{O}_Y$ (so $K_Y$ is Cartier and linearly trivial). Because $X$ has only $A_1$ nodes (klt), $(Y, \Delta)$ is klt by the finite-morphism discrepancy formula, hence $Y$ is klt with Cartier $K_Y$, hence canonical, hence Du Val (ADE) everywhere in characteristic 0. Its minimal resolution $\widetilde{Y} \to Y$ is crepant ($K_{\widetilde{Y}} \sim 0$) with $q(\widetilde{Y}) = q(Y) = q(X)^H = 0$, proving $\widetilde{Y}$ is a genuine K3 surface.
   - As an independent local cross-check, our script audited `[1:1:1]` (matching line 40 case by case: only cells `6, 8` vanish), ALL $8t$ triple-centre nodes of $X_M$, and ALL smooth $\sigma$-fixed pairwise intersections $L_A = L_B = 0$ across all 8 survivors, confirming directly that every local quotient singularity is smooth, $A_1$, or $A_3$ (specifically $A_1/\langle \sigma \rangle \cong A_3$ when a flipped pair lies in a mirror triple centre at $C = -D$, smooth at $C = D$, and free action on the $-1$-eigenspace triple centres `048`/`147` where $z_a/z_b = \pm i$).

## 2. Minor Non-Blocking Note

- `V8-GEOMETRY.md` line 38 cites `Kollár–Mori, ch. 2, finite morphisms and discrepancies`. In Kollár–Mori (1998), the definitions of klt/canonical/Du Val singularities appear in ch. 2 §2.3, while the finite-morphism klt/discrepancy proposition is Proposition 5.20 in ch. 5 §5.2. Purely editorial; the proof is mathematically complete.

## 3. Clean-Room Artifacts (`neon/v8/`)

- `referee_v8_geometry.py`
- `referee_v8_geometry.out`
- `V8-GEOMETRY-REFEREE.md`
- `V8-GEOMETRY-REFEREE.sha256`
