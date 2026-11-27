# Cavicuspill v1.2 - User Manual

*Abbas Ahmed Mohammed Hebah - Department of Civil Engineering, University of
Sana'a, Yemen; Water and Environment Center - CC-BY 4.0*

This manual explains installation, input preparation, the operation of every
computational module, interpretation of the outputs, and troubleshooting. It
replaces the skeletal manual distributed with the v1.2 deposit and documents
every module, input, output, and failure mode in detail.

---

## 1. What Cavicuspill does

Cavicuspill performs, in one interactive Windows session, the calculation
chain that a spillway design office normally spreads over separate tools:

| Step | Module | Method | Verified? |
|---|---|---|---|
| 1 | Flood routing | level-pool **Puls method** | yes (thesis benchmark) |
| 2 | Spillway crest design | **WES standard profile** (upstream quadrant + downstream curves) | yes |
| 3 | Flow profile | **Standard Step Method** + curvature pressure correction | yes |
| 4 | Cavitation index | flow sigma per station; six isolated-roughness classes; uniform roughness | yes |
| 5 | Aerator support | jet-trajectory and air-demand relations | **no - utility only** |

The end product of the chain is the point-by-point set of cavitation indices
along the structure, reported against the published EM-42 thresholds
(sigma < 0.20 marks the range in which significant damage has been observed).
The engineering judgment on what the comparison means for a particular
structure - damage risk, tolerances, aeration provisions - remains with the
design engineer; the software reports, it does not judge.

## 2. System requirements

- Windows 7/8/10/11, 32-bit or 64-bit (the program is a 32-bit executable).
- The VB6 runtime OCX controls listed in `DEPENDENCIES.md` (registered once
  by `INSTALL.bat`).
- Roughly 10 MB of disk space. No network access, no administrator rights
  after installation.

## 3. Installing

1. Copy all deposit files to a local folder.
2. Right-click `INSTALL.bat` and choose **Run as administrator**. The script
   registers `MSCOMM32.OCX`, `ComDlg32.OCX`, `MSCOMCTL.OCX`, `MSFLXGRD.OCX`,
   `MSCHRT20.OCX` (from the 32-bit system directory) and the bundled
   `VSFLEX7L.OCX`. Every line should print `[OK]`.
3. Start `Cavicuspill.exe`.

If any line prints `[FAIL]` or `[MISSING]`, read `DEPENDENCIES.md` section 4.
If you previously saw *"could not register the libraries. No modules were
enabled"*, that message came from unregistered OCX controls - step 2 is its
cure.

## 4. The main window and the workflow order

The main window is an MDI frame with a seven-entry menu bar: **File, Flood
Routing, Spillway, Cross-Sections, Calculations, Show Diagrams, Help**, plus
a toolbar. The workflow is *gated*: each step unlocks the next one, so the
order of data entry cannot be violated.

1. `File > New` - start an empty project (the status flags in `globals.bas`
   are reset).
2. **Flood Routing menu**: enter the *Spillway Data*, then the *Inflow
   Hydrograph*, then the *Reservoir Properties*, then compute the *Outflow*.
3. **Spillway menu**: *Spillway Properties* and *Profile Data* (design head
   and WES geometry).
4. **Cross-Sections menu**: choose one of the nine supported shapes
   (rectangular, trapezoidal, circular, egg, horseshoe, modified horseshoe,
   rounded-corner rectangle, triangular, rounded-corner triangle).
5. **Calculations menu**: run the *Spillway Profile*, the *Surface Profile*,
   the *Cavitation Number*, the cavitation-damage classification, and the
   *Air Entrainment* utility.
6. **Show Diagrams menu**: inspect the outflow hydrograph, spillway profile,
   surface profile, cavitation distribution and air-entrainment charts.
7. `File > Save` stores the whole project as a `.cav` file; `File > Open`
   restores it.

## 5. Preparing input data

### 5.1 Reservoir properties
An elevation-volume table for the reservoir: `Height (m)` and `Volume (m3)`
pairs starting at the spillway crest. The program interpolates the stored
pair grid using the two division settings shown in the thesis benchmark
(`n1 = 5` elevation bands, `n2 = 10` sub-divisions each, i.e. 41 interpolated
elevations). Example 1 of the manual uses crest 55 m and 42,000,000 m3 with
0.1 m steps to 60 m.

### 5.2 Inflow hydrograph
Ordinates of inflow versus time at a constant interval. Example 1 uses 21
ordinates at 2-hour intervals peaking at 1,828 m3/s at t = 14 h (see
`verification_data/input_conditions/inflow_hydrograph.csv`).

### 5.3 Spillway data
Minimum and maximum crest length (`L_min`, `L_max`), the length step `b`
(candidate lengths `L_min .. L_max` step `b`), the weir coefficient `C`
(dimensionless, standard weir equation) and the routing time step in hours.
Example 1 uses 70..80 m step 5 m, `C = 2.225`, 2 h.

### 5.4 Spillway properties (WES design)
Design discharge `Qd`, crest length, upstream water level and downstream
apron level. Example 2 uses `Qd = 2000 m3/s`, `L = 75 m`, 1000.00 m /
964.00 m. The program returns the design head, crest height and the two
standard checks (see section 7.2).

### 5.5 Profile data (flow analysis)
Manning's `n`, the starting depth `y1` at the crest control, the water
temperature (one temperature per run), and the cross-section shape chosen in
step 4. Example 2 uses `n = 0.013`, `y1 = 4.15 m`, `T = 10 C`.

### 5.6 Cavitation inputs
Atmospheric pressure and, for isolated roughness, the element class (six
classes), its height `H` and its station `x`. For uniform roughness no extra
input is needed.

## 6. Module walkthroughs

### 6.1 Flood routing (Puls method)
1. The program builds, for every candidate length `L`, the reserve curve
   `G = 2S/dt + Q` from the weir equation `Q = C L (h - h0)^1.5` and the
   interpolated storage `S(h)`.
2. It then routes the inflow: `J = I1 + I2`, `M = J + (2S1/dt - Q1)`,
   `Q2 = interpolation of M on the reserve curve`,
   `2S2/dt - Q2 = M - 2 Q2`.
3. Outputs: the working table (per ordinate), the routed hydrograph per
   candidate length, and the inflow-outflow diagram.

### 6.2 WES spillway design
Enter `Qd`, `L`, upstream/downstream levels. The program solves
`Qd = C L He^1.5` for the effective head, computes the approach velocity and
head, the crest height `P = Z - Hd`, checks `P/Hd > 1.33`, checks
`He/Hd ~ 1`, generates the upstream quadrant `y = -0.5 (X/Hd)^1.85 Hd`, the
slope-change point, and the toe curve radius
`R = 0.305 10^((V1 + 6.4 Hd + 4.88)/(3.6 Hd + 19.52))` with
`V1 = sqrt(2g (Z - Hd/2))`.

### 6.3 Flow profile (Standard Step Method)
The program marches from the crest control to the apron junction, computing
per station: geometry (area, perimeter, critical depth), velocity, friction
slope `Sf = n^2 V^2 / R^(4/3)`, the flow classification (S2 on the chute,
S3 at the toe arc), and the curvature pressure correction (convex crests
reduce, concave toe arcs increase the boundary pressure). Example 2 produces
47 stations over 47.46 m of chute.

### 6.4 Cavitation index
- **Flow sigma** per station: `sigma = (P_corrected - Pv)/(rho V^2/2)` using
  the water property table for the chosen temperature.
- **Isolated roughness** per element: choose the class (triangular into-flow,
  triangular away-flow, rounded, sloped, rectangular groove, circular arc),
  enter `H` and `x`; the program returns `sigma_r = C (H/delta)^a
  (V delta/nu)^b` with the boundary-layer thickness `delta = 0.38 Xb/Rx^0.2`.
- **Uniform roughness** per station: friction factor `f` and
  `sigma_i = 32 R Sf g / V^2`.
- The classification compares the governing minimum index with 0.20.

### 6.5 Air entrainment (utility)
Jet trajectory and air-demand relations. **Not verified** - provided as a
supporting utility only.

## 7. Verification examples

### 7.1 Example 1 - flood routing benchmark
Inputs: section 5.1-5.3 above. Reference: hand-computed working tables of the
companion thesis (`verification_data/routing/`). Expected peak outflows:

| L (m) | peak outflow (m3/s) | time of peak |
|---|---|---|
| 70 | 1,475.42 | t = 16 h |
| 75 | 1,513.06 | t = 16 h |
| 80 | 1,547.38 | t = 16 h |

### 7.2 Example 2 - design + profile + cavitation benchmark
Inputs: `Qd = 2000 m3/s`, `L = 75 m`, levels 1000/964 m, then `n = 0.013`,
`y1 = 4.15 m`, `T = 10 C`. Expected results: `He = 5.237 m`,
`Hd = 5.2 m` (5.209 m at full precision), `P = 30.8 m`, `P/Hd = 5.92`,
`He/Hd = 1.007`, `V1 = 25.6 m/s`, `R = 14.18 m` (adopted 14 m); profile:
`y = 3.64 m` and `V = 7.33 m/s` at the first station, minimum sigma
`0.252` at x = 34.994 m, sigma at the toe `1.729`; classification **safe**
at 10 C.

*Note*: Example 1 and Example 2 are **separate benchmark problems** with
different reservoirs and boundary conditions; `Qd = 2000 m3/s` of Example 2
is not the routed peak of Example 1 (which is 1,828 m3/s inflow / 1,475-1,547
m3/s outflow).

## 8. Interpreting the outputs

The EM-42 criterion classifies the *minimum* flow cavitation index:
below 0.20 significant damage has been observed; minor damage can occur above
0.20. The software's classification is a **screening-level assessment** based
on 1-D mean-flow variables - it cannot resolve local pressure fluctuations,
separation, turbulence or air entrainment, and it does not replace physical
model studies or CFD for damage prediction. Water temperature strongly
affects the index near warm-climate extremes; one temperature applies per
run, and the liquid-state constraint (local absolute pressure above vapour
pressure) bounds the model.

## 9. Limitations

1. Level-pool routing of a single reservoir with a single discharge
   structure; no Muskingum reach routing, no lateral inflows.
2. Prismatic reaches with nine standard shapes; irregular sections and
   2-D flow are outside the formulation.
3. WES standard profiles only; piers, gates and site modifications are not
   modelled; the output is a hydraulic profile, not a structural design.
4. One water temperature per run; validity bounded by the liquid-state
   condition.
5. The aerator routine is not verified.
6. Cavitation outputs are screening-level (see section 8).

## 10. Saving, opening and exporting

`File > Save` writes a `.cav` project file containing all input tables and
the state flags. Intermediate tables on every form can be inspected and
exported from the grid. To regenerate the software-side point tables of the
benchmark (full precision), open the project, run the module, and export the
grid from each results form - the exported text can be dropped directly into
`verification_data/`.

## 11. Troubleshooting

See `DEPENDENCIES.md` section 4 for the complete matrix. The most common
cases: unregistered OCXs (run `INSTALL.bat` as administrator), charts blank
(`MSCHRT20.OCX`), grids failing (`MSFLXGRD.OCX` / `VSFLEX7L.OCX`), and menus
staying disabled (follow the gated order of section 4).

## 12. Citation and contact

Cite the software through the Zenodo record
[DOI 10.5281/zenodo.22817893](https://doi.org/10.5281/zenodo.22817893)
(see `CITATION.cff`). Questions: abbas74.hebah@gmail.com.
