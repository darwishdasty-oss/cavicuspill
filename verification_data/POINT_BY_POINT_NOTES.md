# Point-by-point verification data - pairing notes

## What this folder contains

| Folder/file | Content | Rows |
|---|---|---|
| `input_conditions/inflow_hydrograph.csv` | 21 ordinates, 2 h, peak 1,828 m3/s @ 14 h (arithmetic-verified against the I1+I2 column of all three reference tables) | 21 |
| `input_conditions/reservoir_elevation_volume_thesis_as_printed.csv` | E-V table as printed, corrupted rows flagged | 51 |
| `input_conditions/benchmark_parameters.csv` | every benchmark scalar with its source | 18 |
| `routing/reference_working_table_L70/L75/L80.csv` | hand-computed Pulse working tables (thesis 4-7/4-8/4-9) | 21 each |
| `flow_profile/manual/` | thesis Table 4-18: geometry, hydraulic, solver parts | 47 each |
| `flow_profile/software/` | thesis Table 4-19: same three parts | 47 each |
| `flow_profile/manual_vs_software_Y_and_V.csv` | per-station pairing of depth and velocity | 47 |
| `cavitation/pressure_correction_table_4-20_4-21_shared.csv` | bed elevation, uncorrected pressure, curvature radii per station | 48 |
| `cavitation/flow_sigma_software_table_4-20.csv` / `_manual_table_4-21.csv` | corrected pressure, Pv, V, rho, sigma per station | 48 each |
| `cavitation/uniform_roughness_manual_table_4-22.csv` / `_software_table_4-23.csv` | f and sigma_i per station (incl. x = 0) | 49 each |
| `cavitation/isolated_roughness_worked_example.csv` | the full worked example chain (H, x, V, nu, Xb, Rx, delta, sigma_r) | 12 |
| `cavitation/em42_isolated_irregularity_coefficients.csv` | EM-42 fig 2-5 coefficients for all six irregularity types | 6 |
| `wes_design/benchmark_worked_example.csv` | WES design benchmark, inputs and outputs | 31 |
| `duplication_check.json` | programmatic identity checks behind ANOMALIES.md | - |

## How to pair the data

- **Routing**: for each length L, every row of the working tables is one
  comparison point (ordinate, I1+I2, 2S/dt-Q, 2S/dt+Q, Q_out). The first
  column of all three tables is identical, and the hydrograph in
  `input_conditions/` reconstructs it exactly.
- **Flow profile**: join `manual/partX` and `software/partX` on `station`.
  The four manuscript-verified quantities map to: water-surface elevation
  (bed elevation + y; bed elevations in the pressure-correction table),
  depth (`Y_m`, part 1), velocity (`V_ms`, part 2), Froude number (from A
  and top width, or exported from the software).
- **Cavitation**: join the sigma tables on `station`; join
  `pressure_correction_...` on `X_m`.

## What remains an author action item (full provenance)

1. **Full-precision software exports.** Re-run Examples 1 and 2 in
   Cavicuspill v1.2 on Windows and export the per-ordinate / per-station
   grids (User Manual section 10); drop them here as
   `software_export_*.csv`. This converts the reference tables above into a
   complete independent manual-vs-software point set with explicit
   provenance and completes the independent manual-versus-software record.
2. **Regenerate the aggregate error statistics** (mean 0.42-0.65 %, max
   1.20 %) with the reference used stated explicitly, or correct the
   deposited CSVs.
3. **Sensitivity/convergence runs** (numerical-robustness run kit): routing with
   dt = 0.5/1/2/4 h; profile with 1 m / 0.5 m spacing; a mass-balance table.
   The equations needed are in `Algorithm_Documentation.md` section 8.
4. **Water-property interpolation error** against IAPWS: quantify the linear
   interpolation error of the deposited property table; document the table's
   original source explicitly.
5. **Class-name mapping**: confirm the software's six roughness-class names
   against the EM-42 coefficient table
   (`em42_isolated_irregularity_coefficients.csv`).
