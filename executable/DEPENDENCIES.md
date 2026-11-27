# Cavicuspill v1.2 - Runtime dependencies and installation troubleshooting

## 1. Why installation can fail

Cavicuspill is a 32-bit Visual Basic 6.0 application. The compiled
`Cavicuspill.exe` needs the VB6 runtime plus five ActiveX (OCX) controls that
are referenced by the project file `Cavicuspill.vbp`. On a clean Windows
machine these controls may not be registered, and Windows reports exactly what
A recorded failure report states: *"could not register the
libraries. No modules were enabled."* The cure is to register the controls
once, as administrator, before starting the executable.

## 2. The exact dependency list (from `Cavicuspill.vbp`)

| Control | Role in Cavicuspill | Ships with |
|---|---|---|
| `MSCOMM32.OCX` | Microsoft Comm control (project reference) | VB6 SP6 runtime |
| `ComDlg32.OCX` | Common dialog (File Open/Save boxes) | VB6 SP6 runtime |
| `MSCOMCTL.OCX` | Windows common controls (toolbar, status bar) | VB6 SP6 runtime |
| `MSFLXGRD.OCX` | Microsoft FlexGrid (input data grids) | VB6 SP6 runtime |
| `MSCHRT20.OCX` | MS Chart (hydrograph and profile diagrams) | VB6 SP6 runtime |
| `VSFLEX7L.OCX` | VideoSoft VSFLEX 7 Lite grid (bundled in the deposit) | This deposit (`vsflex.zip`, `VSFLEX7L.OCX`) |

The VB6 runtime library (`MSVBVM60.DLL`) itself ships with every Windows
version since 2000 and needs no action.

## 3. Installation procedure

1. Copy the deposit files to any folder (a local disk, not a network share).
2. Right-click `INSTALL.bat` and choose **Run as administrator**. The script
   registers the five VB6 runtime OCXs from the 32-bit system directory
   (`SysWOW64` on 64-bit Windows) and the bundled `VSFLEX7L.OCX` if it sits
   next to the script.
3. Start `Cavicuspill.exe`.

On 64-bit Windows the 32-bit controls must be registered from
`%windir%\SysWOW64\regsvr32.exe`; `INSTALL.bat` selects it automatically.

## 4. Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `regsvr32` returns 0x8002801c / "class not registered" | not elevated | run `INSTALL.bat` as administrator |
| "The module ... failed to load" | 32-bit OCX registered with 64-bit regsvr32 | use `%windir%\SysWOW64\regsvr32.exe` (the script does) |
| `MSCOMM32.OCX` "not licensed" when opening the **VB6 IDE** | design-time licence absent (runtime use is unaffected) | ignore for running the exe; for rebuilding see §5 |
| Charts/diagrams blank or crash on `Show Diagrams` | `MSCHRT20.OCX` missing | install VB6 SP6 runtime, re-run `INSTALL.bat` |
| Grids fail to fill / error on data forms | `MSFLXGRD.OCX` or `VSFLEX7L.OCX` missing | same as above |
| `Cavicuspill.exe` starts but menus stay disabled | normal: menus unlock step by step, see User Manual §4 | follow the workflow order |

## 5. Rebuilding from source

Open `Cavicuspill.vbp` in the VB6 IDE (32-bit Windows or 32-bit VB6 on
64-bit), then *File > Make Cavicuspill.exe*. All OCX components referenced by
the project are either in the VB6 SP6 runtime or bundled in this deposit
(`vsflex.zip` contains the VideoSoft redistributable). The project metadata
in this kit is version-aligned: project name `Cavicuspill`, version 1.2,
company `Abbas Ahmed Mohammed Hebah`.
