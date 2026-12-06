# Cavicuspill v1.2 - Algorithm Documentation

This document states the equations implemented by each module, maps every
algorithm to the source file that carries it, and describes the numerical
limits. It replaces the 856-byte skeleton distributed with the v1.2 deposit.
Sources: USBR Engineering Monograph 42 (Falvey, 1990); the author's M.Sc.
thesis (Iran University of Science and Technology, Tehran, Iran, 2004) shipped with the deposit; the companion
manuscript.

---

## 1. Shared project data structure

All forms exchange data through the global types declared in `globals.bas`:

| Type | Fields | Carries |
|---|---|---|
| `ReservoiPopertiesType` | `e`, `v`, `n1`, `n2`, `gridInput`, `gridOutput` | crest elevation, initial volume, division grid, interpolated elevation-volume table |
| `SpillwayData` | `L_min`, `L_max`, `b`, `c`, `deltaT`, `gridOutput()` | candidate lengths, weir coefficient, time step, per-length reserve curves |
| `InFlowData` | `n`, `gridInput` | inflow hydrograph ordinates |
| `OutFlowdata` | `l`, `JX`, `MO` | routed working table per length |
| `statesType` | 13 booleans | workflow gating (which step is complete) |
| `GridItem` / `GridData` | `col1`, `col2` | generic two-column data pairs |

`globals.bas` also holds the menu check-management routines
(`uncheckedCrossSections`, `uncheckedAllMenus`) and the MSChart plotting
helper `plotAnArray`.

## 2. Algorithm-to-file map

| File | Role | Key routines / content |
|---|---|---|
| `Cavicuspill.frm` | MDI main frame: seven menus, toolbar, project I/O | `Openm_Click`, `Newm_Click`, menu handlers, `disableMenues` (gating) |
| `ReservoirProperties.frm` | reservoir elevation-volume input + interpolation | `fillDatas`, `isGridNumeric`, `isGridDataValid` |
| `ReservoirPropertiesGrid.frm` | displays the interpolated E-V table | `fillGrid`, `formatflexgrid` |
| `InFlowData.frm` | inflow hydrograph input + validation | `fillInputDatas`, `isGridNumeric`, `isGridDataValid` |
| `InFlowDataGrid.frm` | hydrograph grid view | `fillGrid` |
| `SpillWayData.frm` | **Module 1 core: reserve curves per candidate length** | `calc()` - `Qn = L C (hn - h0)^1.5`, `Gn = 2 Vn/(dt*3600) + Qn`; `fillDatas` validates L_min < L_max, b |
| `SpillWayDataGrid.frm` | reserve-curve grid view | `fillGrid`, `fillList` |
| `Outflow.frm` | **Module 1 core: Puls routing** | `calc_JXMO()` - `J = I1+I2`, `M = J + JX(prev)`, `O = calc_On(M)` (linear interpolation on the reserve curve), `JX = M - 2O`; `calc_On(Mn)` |
| `OutflowDiagram.frm` | inflow-outflow hydrograph diagram | `showDiagram`, `drawDiagram`, `ff`, `dd` |
| `SpillWayProperties.frm` | WES design inputs (Qd, L, levels) | `Command1_Click`, `fillDatas` |
| `SpillWayDataGrid.frm` / `ProfileData.frm` | design head and profile parameters | input + validation |
| `SpillWayProfile.frm` | displays the designed WES geometry | results presentation |
| nine cross-section forms (`Rectangular`, `Trapezoidal` (Tropizodal), `Circular`, `EggShape`, `HorseShoe`, `ModifiedHorseShoe`, `RectangularCorner`, `Trangular`, `TrangularCorner`) | geometry parameter entry per shape; 2-D section geometry (area, perimeter, top width, critical depth) used by Module 3 | `Command1_Click`, `Form_Load` per form |
| `SurfaceProfile.frm` | **Module 3 core: Standard Step march** | `Command1_Click` (energy-balance iteration per station) |
| `ProfileData.frm` | Manning n, y1, temperature input | `Command1_Click` |
| `CavitationNo.frm` | **Module 4 core: cavitation indices** | `Command1_Click` (flow sigma, isolated roughness, uniform roughness, damage classification) |
| `AirEntrainment.frm` | Module 5 utility (not verified) | jet trajectory + air demand |
| `OutflowDiagram.frm`, diagram forms | graphical output layer | MSChart via `plotAnArray` (globals.bas) |

## 3. Module 1 - flood routing (Puls method)

Working equation (per time step, per candidate length):

```
(2 S2 / dt) + Q2 = (I1 + I2) + (2 S1 / dt) - Q1
```

with the reserve curve `G = 2S/dt + Q` built from

```
Q(h) = C L (h - h0)^1.5            (standard weir equation)
S(h) = V(h)                        (interpolated reservoir volume)
G(h) = 2 V(h)/(dt * 3600) + Q(h)   (dt in hours -> seconds)
```

Routing steps per ordinate (as implemented in `Outflow.frm/calc_JXMO`):
`J_i = I_i + I_(i+1)`; `M_i = J_i + JX_(i-1)`; `Q_(i+1) = interp(M_i)` on the
reserve curve (linear interpolation, `calc_On`); `JX_i = M_i - 2 Q_(i+1)`.

Verified against the hand-computed working tables of the thesis
(`verification_data/routing/reference_working_table_L70/L75/L80.csv`,
21 ordinates x 3 lengths).

## 4. Module 2 - WES spillway-profile design

```
Qd = C L He^1.5                    (effective head He)
Va  = Qd / ((P + Hd) L)            (approach velocity)
Ha  = Va^2 / (2 g)
P   = Z - Hd                       (crest height above the apron)
checks:  P/Hd > 1.33   and   He/Hd ~ 1
upstream quadrant:  (X/Hd)^n = K (Y/Hd),  K = 0.5, n = 1.85
                    (for a 3:0 upstream face; y = -0.123 X^1.85 at Hd = 5.2 m)
slope-change point:  dy/dx = -1 / (downstream slope)  ->  (Xc, Yc)
toe velocity:       V1 = sqrt(2 g (Z - Hd/2))
toe-curve radius:   R = 0.305 * 10^((V1 + 6.4 Hd + 4.88)/(3.6 Hd + 19.52))
quadrant constants: a/Hd = 0.175, b/Hd = 0.282, r1/Hd = 0.50, r2/Hd = 0.20
```

Benchmark: `verification_data/wes_design/benchmark_worked_example.csv`
(Qd = 2000 m3/s, L = 75 m, Z = 36 m -> He = 5.237 m, P = 30.8 m,
V1 = 25.6 m/s, R = 14.18 m).

## 5. Module 3 - gradually varied flow (Standard Step Method)

Energy balance between successive stations:

```
Z2 + y2 + alpha2 V2^2/(2g) = Z1 + y1 + alpha1 V1^2/(2g) + hf + he
Sf = n^2 V^2 / R^(4/3)             (Manning friction slope, R = A/P)
```

Per station the section geometry (area `A`, perimeter `P`, top width) comes
from the selected shape; critical depth `Yc` classifies the branch (S2 on the
chute, S3 at the toe arc). Curvature pressure correction on the chute
(convex) and the toe arc (concave) adjusts the boundary pressure per thesis
equations 3-36..3-41; the correction columns are `Rb` (convex radius) and
`Cg` (concave radius) in
`verification_data/cavitation/pressure_correction_table_4-20_4-21_shared.csv`.

Benchmark: 47 stations (`verification_data/flow_profile/` - manual vs
software tables 4-18/4-19 with per-station Y and V pairing).

**Starting procedure (documented distinction).** The implemented computation
starts from a user-specified starting depth `y1` at the crest control section
(the thesis procedure used for the released benchmark tables). EM-42's own
cavitation analyses typically are not started exactly at the crest: streamline
curvature at the ogee crest is too great for the one-dimensional assumptions,
so the computation is started at a distance below the crest and the starting
depth is determined iteratively so that the energy-grade line at the first
station matches the reservoir surface elevation minus the estimated friction
losses from the crest to that station. Users reproducing EM-42 case studies
should apply the EM-42 procedure; no equivalence between the two starting
procedures is claimed beyond what the released tables demonstrate.

## 6. Module 4 - cavitation index

**Flow index per station**

```
sigma = (P_corrected - Pv) / (rho V^2 / 2)
```

`Pv` and `rho` are read from the water-property table (5-100 C, linear
interpolation between table rows; at 10 C: `Pv = 1.23 kPa`,
`rho = 999.726 kg/m3`, `nu = 1.307e-6 m2/s`). Validity: the local absolute
pressure must stay above `Pv` (liquid state); near the boiling limit the
index collapses for any velocity and the classification loses meaning.

**Isolated roughness (six classes, per EM-42 figure 2-5)**

```
sigma_r = C (H / delta)^a  (V delta / nu)^b
delta   = 0.38 Xb / Rx^0.2
Rx      = V Xb / nu
```

| Irregularity | Flow dims | Source | a | b | C |
|---|---|---|---|---|---|
| Triangles (into-flow) | 2-D | Holl, 1960 | 0.361 | 0.196 | 0.152 |
| Circular arcs (into-flow) | 2-D | Hall, 1960 | 0.344 | 0.267 | 0.041 |
| Hemispheres | 3-D | Benson, 1966 | 0.439 | 0.298 | 0.0108 |
| Cones | 3-D | Benson, 1966 | 0.632 | 0.450 | 0.00328 |
| Cylinders | 3-D | Benson, 1966 | 0.737 | 0.550 | 0.00117 |
| Slots (grooves) | 2-D | Bohn, 1972 | 0.041 | 0.510 | 0.000314 |

The software's class names (triangular into-flow, triangular away-flow,
rounded, sloped, rectangular groove, circular arc) follow the deposited
results table; the mapping of the away-flow, rounded, sloped and groove
classes onto the EM-42 sources above is documented per class in the
verification data. Away-from-the-flow offsets per EM-42 cavitate at indices
of order 1.0 and below (Johnson) - handled separately from into-flow
elements.

Worked benchmark (triangular into-flow, H = 2 mm at x = 10.0005 m,
V = 16.079 m/s, 10 C): `Xb = 13.258 m`, `Rx = 1.631e8`, `delta = 0.1148 m`,
`sigma_r = 0.565`.

**Uniform roughness (whole structure)**

```
sigma_i = 16 Cf = 32 R Sf g / V^2        (per station, R and Sf from Module 3)
```

Benchmark: `verification_data/cavitation/uniform_roughness_*.csv`
(f = 0.008547 at the crest to 0.013204 at the toe; sigma = 0.0342 to 0.0528).

**Criterion** (EM-42): significant damage observed when the flow index
< 0.20; minor damage possible above 0.20. The software classifies the
governing minimum index against 0.20 - a screening-level verdict (see the
User Manual section 8 for the limits).

## 7. Module 5 - aerator support (not verified)

Jet trajectory and air-demand relations (thesis equations; utility status).
Excluded from every verification and validation claim of the software.

## 8. Numerical notes

- Arithmetic: IEEE 754 double precision throughout (VB6 `Double`).
- Station count: limited in practice by memory (hundreds) - ample for chute
  lengths of typical structures.
- Routing time step: user input; the benchmark uses 2 h with a 21-ordinate
  hydrograph. A mass-balance check can be run by comparing routed volumes:
  sum of inflow ordinates x dt against sum of outflow ordinates x dt plus
  the storage change read from the reserve curve.
- Profile station spacing: benchmark uses ~1 m (47 stations over 47.46 m);
  convergence near critical flow is indicated by the printed
  `Df/Dy`-type solver columns of the thesis tables.
- Interpolation: linear on all user tables (E-V, reserve curve, water
  properties).

## 9. Verification data and known anomalies

All benchmark tables and input conditions are in `verification_data/`.
`verification_data/ANOMALIES.md` documents, transparently, the known
discrepancies of the printed thesis record (duplicated manual/software
routing tables, the corrupted E-V block rows, the station-32 slip, and
others) - read it before citing numerical comparisons.
