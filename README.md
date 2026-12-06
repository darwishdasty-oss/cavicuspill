# Cavicuspill v1.2.4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.22817892.svg)](https://doi.org/10.5281/zenodo.22817892)
[![License: CC-BY 4.0](https://img.shields.io/badge/License-CC--BY_4.0-blue.svg)](https://creativecommons.org/licenses/by/4.0/legalcode)

**Cavicuspill** is an integrated desktop calculation tool for open-channel
hydraulic structures, implemented in Microsoft Visual Basic 6.0. It couples
four verified calculation modules in one interactive session:

1. **Flood routing** — level-pool routing by the *Puls method*;
2. **WES spillway-profile design** — standard Waterways Experiment Station
   crest geometry from the design discharge;
3. **Gradually varied flow analysis** — *Standard Step Method* with
   centrifugal pressure correction on curved surfaces;
4. **Cavitation index computation** — flow index per station, isolated
   roughness classes (per EM-42), and uniform roughness.

plus a preliminary aerator-support routine that is *not* verified and is
excluded from all verification claims. Water temperature is an explicit
input from 5 to 100 degrees Celsius through a documented property table.

## Status

This repository is the permanent source distribution of **version v1.2.4**
(tag [`v1.2.4`](https://github.com/darwishdasty-oss/cavicuspill/tree/v1.2.4),
released 2026-12-06). The calculation code is unchanged since v1.2; v1.2.4
is the metadata-and-provenance release documented and verified in the
companion manuscript and archived on Zenodo:

- Concept DOI (all versions): <https://doi.org/10.5281/zenodo.22817892>
- Version DOI (v1.2.4, current): <https://doi.org/10.5281/zenodo.24905417>
- Version DOI (v1.2, full source and executable release):
  <https://doi.org/10.5281/zenodo.22817893>

The tool reports hydraulic indicators (water-surface profiles, cavitation
indices, routing hydrographs, WES design geometry) and compares them with
published reference thresholds; the engineering safety judgement remains with
the design engineer.

## What is new in v1.2.4

- Metadata and provenance cure; **code unchanged**. Full details in
  [`CHANGES_v1.2.4.md`](CHANGES_v1.2.4.md).
- `CITATION.cff` aligned with the v1.2.4 release: version, release date,
  concept DOI, and the version-specific identifier
  10.5281/zenodo.24905417.
- Dead design-time `MSCOMM32.OCX` reference removed from
  `source_code/Cavicuspill.vbp` (no form or module uses the MSComm control;
  the reference could break project load where that OCX is absent).
- Thesis attribution corrected in `documentation/Algorithm_Documentation.md`:
  the source M.Sc. thesis is Iran University of Science and Technology
  (IUST), Tehran, Iran, 2004.
- Clean reservoir elevation-volume curve shipped as a machine-readable CSV
  (`verification_data/input_conditions/reservoir_elevation_volume_corrected.csv`);
  the thesis print block is retained unchanged for provenance.

## Repository structure

| Folder | Contents |
| --- | --- |
| `source_code/` | Visual Basic 6.0 project (forms, modules, `.vbp` project file) |
| `executable/` | `Cavicuspill.exe` + OCX runtime components (`VSFLEX7L.OCX`, `cfx32.ocx`, `vsflex.zip`), plus `INSTALL.bat` and `DEPENDENCIES.md` |
| `verification_data/` | Point-by-point benchmark tables and input conditions (current release) |
| `verification_scripts/` | Reproducibility gate script |
| `benchmark_data/` | v1.2 summary verification results (CSV, retained) |
| `sample_input/` | Example project file (`Example1_FloodRouting.cav`) |
| `sample_output/` | Example output file |
| `documentation/` | User manual, algorithm documentation, original Zenodo README |
| `thesis/` | Source MSc thesis (Hebah 2004, 199 pages) |

## Getting started (Windows)

1. Download or clone this repository.
2. Right-click `executable/INSTALL.bat` and choose **Run as administrator**
   (registers the OCX runtime dependencies once — see
   `executable/DEPENDENCIES.md`).
3. Run `executable/Cavicuspill.exe` and follow the seven-menu workflow
   described in [`documentation/User_Manual.md`](documentation/User_Manual.md).

If a control still fails to register, `executable/DEPENDENCIES.md` section 4
documents the manual fallback with the 32-bit `regsvr32`
(`C:\Windows\SysWOW64\regsvr32.exe`).

## Verification

Every numerical claim of the companion manuscript is tied to the
machine-readable benchmark tables in `verification_data/` (reference working
tables for three candidate routing lengths, 47-station flow-profile pairing,
flow and roughness cavitation tables, WES design-chain benchmark), together
with `verification_data/ANOMALIES.md` which documents known discrepancies in
the source thesis transparently. The v1.2 quick summaries are retained in
`benchmark_data/`; the current release record supersedes them for citation
purposes.
The clean elevation-volume curve actually consumed by the software is `verification_data/input_conditions/reservoir_elevation_volume_corrected.csv`; the thesis print block (`reservoir_elevation_volume_thesis_as_printed.csv`, retained for provenance) carries a decimal-shift misprint of it at 58.1-59.9 m.

## Citation

If you use Cavicuspill, please cite the Zenodo record (see also
[`CITATION.cff`](CITATION.cff)). The version documented and verified in the
companion manuscript is v1.2.4:

```bibtex
@software{hebah_2026_cavicuspill,
  author    = {Hebah, Abbas Ahmed Mohammed},
  title     = {Cavicuspill: An Integrated Calculation Software for Cavitation
               Analysis, Flood Routing, and Spillway Design in Open-Channel
               Hydraulic Structures},
  year      = {2026},
  publisher = {Zenodo},
  version   = {v1.2.4},
  doi       = {10.5281/zenodo.24905417},
  url       = {https://doi.org/10.5281/zenodo.24905417}
}
```

Concept DOI, resolving to the latest version: 10.5281/zenodo.22817892.

## Author

**Abbas Ahmed Mohammed Hebah**
Department of Civil Engineering, University of Sana'a, Yemen; Water and
Environment Center
ORCID: [0009-0000-5689-2157](https://orcid.org/0009-0000-5689-2157)

## License

Released under [Creative Commons Attribution 4.0 International (CC-BY 4.0)](https://creativecommons.org/licenses/by/4.0/legalcode) — same license as the archived Zenodo record (see [`LICENSE`](LICENSE)).
