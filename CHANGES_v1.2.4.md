# CHANGES v1.2.4 — Cavicuspill repository patch kit
Compiled 2026-12-06. Applies on top of the GitHub repository
`darwishdasty-oss/cavicuspill` (main branch) after v1.2.3.

## What changed and why

1. **`CITATION.cff`** (was stale since v1.2.1):
   - `version: v1.2.1` → **v1.2.4**; `date-released` → 2026-12-06.
   - `doi: 10.5281/zenodo.22817893` (v1.2 record) → **concept DOI 10.5281/zenodo.22817892**
     (always resolves to the newest version; after the GitHub release mints the
     version-specific DOI you may switch it to that).
   - Added `related-identifiers` documenting the v1.2.3 (24805348) and v1.2
     (22817893) releases so every DOI in the ASEJ paper is discoverable from
     the repository citation metadata.

2. **`source_code/Cavicuspill.vbp`**:
   - Removed the dead `Object=...; MSCOMM32.OCX` reference. No form or module
     uses the MSComm control (verified by full-source search), but the reference
     makes VB6 raise "Class not registered / file missing" at project load on
     machines where MSCOMM32 is absent — this is the most likely cause of the
     reviewer-reported failure "installed the exe but could not register the
     libraries; no modules were enabled".
   - `RevisionVer` 0 → **4** and `VersionFileDescription` → "Cavicuspill v1.2.4 - ..."
     so the compiled binary reports the released version truthfully.

3. **`verification_data/input_conditions/reservoir_elevation_volume_corrected.csv`** (new):
   - 51-row clean elevation–volume curve (55.0–60.0 m, 0.1 m steps), linear
     between the software's actual input anchors
     (55,42) (56,45) (57,50) (58,53) (59,57) (60,62) million m³.
   - Numeric proof (2026-12-06): with these clean anchors the deposited routing
     working tables L70/L75/L80 are reproduced to max 0.005 m3/s on all 63
     printed points; with the misprinted 570,000,000 anchor they are not
     (row 8 would give 813 instead of 1,187.3 m3/s). The thesis print block
     58.1-59.9 is a decimal-shift misprint of the clean curve.
   - The as-printed file (`..._thesis_as_printed.csv`) is kept unchanged for
     provenance.

4. **`documentation/Algorithm_Documentation.md`** (one factual correction):
   - The provenance line attributed the source M.Sc. thesis to
     "University of Sana'a, 2004". The thesis institution is
     **Iran University of Science and Technology (IUST), Tehran, Iran, 2004**
     (author-confirmed 2026-12-06, original-language thesis title
     "Barnāme-i mohāsebāti kāvitāsiyon dar sarrezhā-ye ābi" [A computational
     program for cavitation in spillways]; the thesis is written in Persian,
     author-confirmed same day). No other sentence touched; file otherwise
     byte-identical to the v1.2.3 deposit.
   - The ASEJ manuscript (reference [19]) and the supplementary appendices
     PDF were corrected with the same wording.

## Notes
- No benchmark values, no solver behaviour changed — this is a metadata +
  input-provenance + single-line documentation-fact release.
- After the GitHub release, update the CITATION.cff `doi` to the minted
  version DOI if you prefer version-specific citation (optional).
