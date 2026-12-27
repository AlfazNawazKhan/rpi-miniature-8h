# RPI Miniature: Rajshahi Polytechnic Institute Souvenir

A single-piece, FDM-printable desk miniature inspired by Rajshahi Polytechnic Institute, Bangladesh. It is a stylised design, not an accurate replica of the campus building.

![Front perspective render](RPI_Miniature_render.png)

## Features

- Symmetrical three-storey wings with a taller central block
- Four-column entrance with steps and pediment
- Raised **RPI** banner
- "RAJSHAHI POLYTECHNIC INSTITUTE" nameplate on the base
- Windows, floor bands, parapets, trees and shrubs

## Files

| File | Purpose |
|---|---|
| `RPI_Miniature.stl` | Printable model |
| `RPI_Miniature.scad` | Editable OpenSCAD source |
| `RPI_Miniature.blend` | Blender scene used for the render |
| `RPI_Miniature_render.png` | Front perspective render |

## Dimensions

| Part | Size |
|---|---|
| Overall (W × D × H) | 90 × 70 × 108 mm |
| Base height | 14 mm |
| Banner body | 40 mm wide, 6 mm thick |
| "RPI" lettering | about 30 × 13 mm, raised 1.6 mm |
| Nameplate lettering | 4.6 mm tall, raised 1.2 mm |

## Recommended print settings

| Setting | Value |
|---|---|
| Material | PLA, 1.75 mm |
| Nozzle / layer height | 0.4 mm / 0.2 mm |
| Walls | 3, Arachne |
| Top / bottom layers | 5 / 4 |
| Infill | 12% gyroid |
| Nozzle / bed temperature | 210 °C / 60 °C |
| Outer / inner wall speed | 30 / 40 mm/s |
| Infill speed | 80 mm/s |
| Supports | Off |
| Orientation | Upright, as exported |

**Estimate (PrusaSlicer):** about 8 h 40 min and 99 g of PLA (about 33 m). Results vary by printer and slicer.

## Printing notes

- PrusaSlicer warns about bridging and suggests supports. Try printing without them, since they would be hard to remove around the columns and letters. Check the entrance roof in the layer preview and use good cooling.
- Window bars (0.9 mm) and nameplate strokes (about 0.8 mm) are fine details and may look soft.
- For a two-colour look, paint the raised letters.

## Editing

Open `RPI_Miniature.scad` in OpenSCAD, make changes, press **F6** to render, then **F7** to export the STL. The source uses the DejaVu Sans Bold font; a different font will change the lettering.

## Validation status

- Watertight, manifold, single connected mesh with a flat bottom
- Test-sliced in PrusaSlicer
- Not yet test-printed
