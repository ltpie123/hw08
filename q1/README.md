# Q1: Lyapunov Exponents via QR Factorization

This folder contains code and results for computing Lyapunov exponents using the QR factorization method (Benettin algorithm) for three different discrete maps.

## Folder Structure

```
q1/
├── main.m                           # Main script - run this to compute all Lyapunov exponents
├── README.md                        # This file
├── report.md                        # Report with results and interpretations
│
├── Core Functions/                  # Essential computation functions
│   ├── henon_map_q1.m               # Hénon map function (Q1 version)
│   ├── ikeda_map.m                  # Ikeda map function
│   ├── species_map.m                # 3-species symbiotic map function
│   ├── compute_lyapunov_QR_2D.m     # QR method for 2D maps
│   └── compute_lyapunov_QR_3D.m     # QR method for 3D maps
│
├── scripts/                         # Plotting and analysis scripts
│   ├── plot_attractor1.m            # Generate attractor 1 plot
│   ├── plot_attractor2.m            # Generate attractor 2 plot
│   ├── plot_attractor3.m            # Generate attractor 3 plot
│   ├── plot_all_attractors.m        # Plot all attractors together
│   ├── generate_all_attractors.m    # Generate all attractor plots
│   └── parameter_study_3species.m   # Parameter study for 3-species map
│
├── figures/                         # All output figures
│   ├── henon_lyapunov.png           # Hénon map Lyapunov convergence
│   ├── ikeda_lyapunov.png           # Ikeda map Lyapunov convergence
│   ├── 3species_attractor*.png      # 3-species attractor plots
│   ├── attractor*.pdf               # Attractor PDFs
│   ├── 3species_all_attractors.pdf  # Combined attractor plot
│   └── parameter_study_3species.pdf # Parameter study results
│
├── data/                            # Data files
│   └── parameter_study_data.mat     # Parameter study data
│
└── standalone/                      # Legacy standalone scripts (for reference)
    ├── README.md
    └── [old standalone scripts]
```

## Quick Start

### Run All Computations
```matlab
main.m
```
This will compute Lyapunov exponents for:
- Hénon map (Part a)
- Ikeda map (Part b)
- 3-species symbiotic map - all 3 attractors (Part c)

### Generate Attractor Plots
```matlab
cd scripts
plot_attractor1.m    % Generate attractor 1 PDF
plot_attractor2.m    % Generate attractor 2 PDF
plot_attractor3.m    % Generate attractor 3 PDF
generate_all_attractors.m  % Generate all attractor PDFs at once
```

### Run Parameter Study
```matlab
cd scripts
parameter_study_3species.m  % Study how attractors change with parameter 'a'
```

## Maps Studied

### 1. Hénon Map (2D)
- Definition: `x_{n+1} = a - x_n^2 + b*y_n`, `y_{n+1} = x_n`
- Parameters: a = 1.4, b = 0.3
- Result: Chaotic (λ₁ ≈ 0.4348, λ₂ ≈ -1.6388)

### 2. Ikeda Map (2D)
- Definition: Complex map with rotation and nonlinearity
- Parameters: R = 1, C1 = 0.4, C2 = 0.9, C3 = 6
- Result: Chaotic (λ₁ ≈ 0.5120, λ₂ ≈ -0.7228)

### 3. 3-Species Symbiotic Map (3D)
- Definition: `x_{n+1} = a(x_n + y_n + z_n + 1) x_n (1 - x_n)` (and similar for y, z)
- Parameter: a = 1.17
- Results: Three different attractors with mixed dynamics
  - Attractor 1: Hyperchaotic (two positive exponents)
  - Attractors 2 & 3: Chaotic (one positive exponent)

## Key Results

- **Hénon & Ikeda maps**: Both show chaotic dynamics with one positive Lyapunov exponent
- **3-species map**: Exhibits multistability with three coexisting attractors
- **Mixed volume dynamics**: Attractor 1 is volume-expanding, while Attractors 2 & 3 are volume-contracting

See `report.md` for detailed results, interpretations, and figures.

## Notes

- All 3D attractor plots show three colored trajectories (black, red, blue) representing three nearby initial conditions, each corresponding to one of the three Lyapunov exponent directions
- The `standalone/` folder contains legacy scripts that have been replaced by the organized function-based structure
- Output files are organized in `figures/` and `data/` subdirectories for easy access

