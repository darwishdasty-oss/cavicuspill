# Cavicuspill v1.2

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.22817893.svg)](https://doi.org/10.5281/zenodo.22817893)
[![License: CC-BY 4.0](https://img.shields.io/badge/License-CC--BY_4.0-blue.svg)](https://creativecommons.org/licenses/by/4.0/legalcode)

**Cavicuspill** is an integrated calculation software for **cavitation analysis, flood routing, and spillway design** in open-channel hydraulic structures. It bundles five computation modules in one desktop tool:

1. **Flood Routing** — Pulse (modified Puls) method
2. **Flow Profile** — Standard Step method with pressure-flow correction
3. **WES Spillway Design** — crest profiles for seven section shapes (circular, egg, horseshoe, modified horseshoe, triangular, rectangular, trapezoidal)
4. **Cavitation Index** — six roughness classes per Falvey (1990), IAPWS-IF97 water properties (T = 5–100 °C)
5. **Aerator Design** — jet trajectory and air-demand estimation

Companion software to the manuscript submitted to **SoftwareX** (Elsevier).

## Repository structure

| Folder | Contents |
| --- | --- |
| `source_code/` | Visual Basic 6.0 project (forms, modules, `.vbp` project file) |
| `executable/` | `Cavicuspill.exe` + OCX runtime components (`VSFLEX7L.OCX`, `cfx32.ocx`, `vsflex.zip`) |
| `benchmark_data/` | USBR benchmark verification results (CSV) |
| `sample_input/` | Example project file (`Example1_FloodRouting.cav`) |
| `sample_output/` | Example output file |
| `documentation/` | User manual, algorithm documentation, original Zenodo README |
| `thesis/` | Source MSc thesis (Hebah 2004, 199 pages) |

## Getting started

1. Download or clone this repository.
2. Run `executable/Cavicuspill.exe` (32-bit Windows application).
3. On 64-bit Windows, register the grid and chart OCX components once, using the 32-bit `regsvr32` (`C:\Windows\SysWOW64\regsvr32.exe`):
   ```bat
   C:\Windows\SysWOW64\regsvr32.exe executable\VSFLEX7L.OCX
   C:\Windows\SysWOW64\regsvr32.exe executable\cfx32.ocx
   ```
4. Select a module from the **Modules** menu, enter input parameters, and click **Compute**.

See [`documentation/User_Manual.md`](documentation/User_Manual.md) and [`documentation/Algorithm_Documentation.md`](documentation/Algorithm_Documentation.md) for details, and `benchmark_data/` for USBR benchmark verification.

## Requirements

- Windows (32-bit executable; runs on 64-bit Windows 10/11)
- Visual Basic 6.0 runtime + bundled OCX components (no internet required after download)
- To rebuild from source: Visual Basic 6.0 IDE (project file `source_code/Cavicuspill.vbp`)

## Citation

If you use Cavicuspill, please cite the Zenodo record:

```bibtex
@software{hebah_2026_cavicuspill,
  author  = {Hebah, Abbas Ahmed Mohammed},
  title   = {Cavicuspill: An Integrated Calculation Software for Cavitation
             Analysis, Flood Routing, and Spillway Design in Open-Channel
             Hydraulic Structures},
  year    = {2026},
  publisher = {Zenodo},
  version = {v1.2},
  doi     = {10.5281/zenodo.22817893},
  url     = {https://doi.org/10.5281/zenodo.22817893}
}
```

## Author

**Abbas Ahmed Mohammed Hebah**
University of Sana'a, Yemen
ORCID: [0009-0000-5689-2157](https://orcid.org/0009-0000-5689-2157)

## License

Released under [Creative Commons Attribution 4.0 International (CC-BY 4.0)](https://creativecommons.org/licenses/by/4.0/legalcode) — same license as the archived Zenodo record (see [`LICENSE`](LICENSE)).
