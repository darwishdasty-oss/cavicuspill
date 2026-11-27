# Known anomalies in the Cavicuspill benchmark record (transparent documentation)

*Compiled 2026-11-22 during the Stage-1 asset-fortification pass. Every item
below is checkable against the files in this folder and against the thesis
PDF shipped with the Zenodo deposit.*

## A. Provenance of the point-by-point tables

| Check (programmatic) | Result |
|---|---|
| Routing: thesis "software" tables 4-14/4-15/4-16 vs manual tables 4-7/4-8/4-9 | **identical, all 21x3 points** (L70/L75/L80: {'L70': True, 'L75': True, 'L80': True}) |
| Flow profile: manual 4-18 vs software 4-19 | Y differs at all 47 stations (4th decimal), V identical at all 47 |
| Cavitation flow sigma: 4-20 vs 4-21 | **identical, 48 points** |
| Uniform roughness: 4-22 vs 4-23 | **identical, 49 points** |

Implication: the printed thesis does **not** contain an independent
manual-vs-software point set for routing and cavitation; the deposited
aggregate error statistics (mean 0.42-0.65 %, max up to 1.20 %) therefore
correspond to comparisons that are **not reproduced** by the printed tables
(plausibly against the USBR/EM-42 published example data cited in the
manuscript). Regenerating those statistics with explicit provenance is an
author action item (see POINT_BY_POINT_NOTES.md).

## B. Specific data anomalies

1. **Reservoir E-V corrupted block (thesis Tables 3-4 / 4-10).** The rows for
   elevations 58.1-59.9 m print volumes 104,700,000 ... 570,000,000 ...
   112,800,000 m3, physically impossible against the 55-58 m and 60 m rows
   (42,000,000 ... 53,000,000 ... 62,000,000 m3). Flagged per-row in
   `input_conditions/reservoir_elevation_volume_thesis_as_printed.csv`.
2. **Reserve-curve tables embed the same jump.** The Q-G tables (4-4..4-6,
   4-11..4-13) jump from G ~ 30,000 to ~ 59,000 and peak ~ 318,000
   (m3/s) then return - mirroring the corrupted E-V block. The *working*
   tables (4-7..4-9) are clean and self-consistent; they are the reference
   used in this kit.
3. **Reserve-curve tables time-step presentation.** The reserve-curve tables
   start at G = 23,333.33 (= 2 x 42e6/3600, i.e. dt = 1 h) while the routing
   working tables start at 11,666.67 (= 2 x 42e6/7200, dt = 2 h, the stated
   benchmark dt). Presentation inconsistency only; the working tables are
   consistent with dt = 2 h.
4. **Station 32 hand-table slip.** Manual Table 4-18 prints
   Y = 1.1880 m at x = 31.9904 m, identical to station 31 (x = 30.9978 m),
   while the software table gives Y = 1.1760 m there. The hand value is
   evidently a copying slip (visible in
   `flow_profile/manual_vs_software_Y_and_V.csv`).
5. **Design text vs Table 4-17.** The thesis design text prints `b/Hd =
   0.175` in the extraction step, while Table 4-17 gives `b/Hd = 0.282`;
   the computed `b = 1.47 m` matches 0.282 x 5.2 m, so 0.282 is the
   operative value.
6. **Final-station slope column.** Manual Table 4-18 part 1 prints
   `In = 1.0413` at x = 47.4593 m; the software table prints `In = 2.7209`
   (toe S3 transition). Retained as-is in both CSVs.
7. **Extra cavitation station.** The pressure-correction and sigma tables
   include x = 47.0093 m, which the profile tables (47 stations) do not -
   48 vs 47 rows; noted in the CSV headers of
   `cavitation/pressure_correction_table_4-20_4-21_shared.csv`.
8. **Deposit metadata (fixed by this kit).** The v1.2 deposit shipped
   `Cavicuspill.vbp` with `Name="Project1"`, version 1.0, company "Halaco"
   (contradicting the claimed v1.2); a README citing an earlier
   submission with a placeholder DOI; a 335-byte user manual; and an 856-byte
   algorithm document. All four are replaced in `repo_files/`.

## C. Honest implications

- Items A/1-7 do **not** invalidate the routing working tables, the
  47-station profile tables, or the cavitation tables as *reference data*;
  they do limit what the printed record can independently prove about
  manual-vs-software differences.
- The kit therefore ships (i) complete input conditions, (ii) the complete
  printed reference tables, (iii) the equations, and (iv) explicit author
  action items for the remaining provenance work.
