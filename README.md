# Electric field of a pair of electrodes

Compute the potential, the field and the capacitance of two parallel plate electrodes in a box.

![Output of the example](example.png)

## Background

The potential between conductors follows Laplace's equation. The tool solves it on a grid with sparse matrices, so no PDE toolbox is needed. The field between the plates is close to voltage divided by gap, while the ends produce the fringe field that matters for small electrodes, for example in electrotaxis or microfluidic chips.

## Requirements

Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

## Files

| File | Content |
|---|---|
| `electrode_field.m` | Potential and electric field of two parallel plate electrodes in a box. |
| `run_example.m` | Example that draws the figure above |
| `test_tool.m` | Checks; prints PASS |

## Functions: inputs and outputs

```text
s = electrode_field(p)
   Potential and electric field of two parallel plate electrodes in a box.
      All lengths share one unit. p.W, p.H box; p.t plate thickness, p.d gap between the
      plates, p.L plate length, p.V voltage between them (+-V/2), p.h grid step
      p.box 'grounded' (box at 0 V, default) or 'insulated'; p.eps relative permittivity (1)
      s.x, s.y grid; s.V potential; s.Ex, s.Ey, s.E field (volt per length unit), zero in metal
      s.C  capacitance per depth between the plates (F/m); s.Q charge of [plus minus] (C/m)
```

## Checks

`test_tool.m` checks: Exact potential and capacitance when the plates fill an insulated box, charge balance, symmetry, convergence with the grid, and the known field between close plates.

## Limits

Two dimensions, uniform material, electrostatics (no ion currents). Plate edges must lie on grid points for the best accuracy.

## Origin

- Author: G. Alagappan
- Original codes: 2025-06-20 to 2025-06-21
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2025-06-20 to 2025-06-21; rewritten or packaged in December 2026.

## Please cite

No publication of the author on this topic was found. If you use this code, please cite this repository: G. Alagappan, "Electric field of a pair of electrodes", with the year and the web address of the repository.

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
