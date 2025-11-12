# Standalone Scripts

This folder contains the original standalone scripts for computing Lyapunov exponents.

These scripts are **legacy versions** that have been replaced by the organized structure in the main folder:
- `main.m` - Main orchestration script
- `compute_lyapunov_QR_2D.m` - Function for 2D maps
- `compute_lyapunov_QR_3D.m` - Function for 3D maps
- Map functions: `henon_map_q1.m`, `ikeda_map.m`, `species_map.m`

## Files in this folder:

- `lyapunov_henon.m` - Standalone script for Hénon map
- `lyapunov_ikeda.m` - Standalone script for Ikeda map
- `lyapunov_3species.m` - Standalone script for 3-species map (Attractor 1)
- `lyapunov_3species_attractor2.m` - Standalone script for 3-species map (Attractor 2)
- `lyapunov_3species_attractor3.m` - Standalone script for 3-species map (Attractor 3)

These scripts are kept for reference but are no longer the primary way to run computations. Use `main.m` in the parent folder instead.

