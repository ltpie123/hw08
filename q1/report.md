# Lyapunov Exponents Report

## a) Hénon Map

### Map Definition
The Hénon map is defined as:
```
x_{n+1} = a - x_n^2 + b*y_n
y_{n+1} = x_n
```

### Parameters
- a = 1.4
- b = 0.3

### Initial Conditions
- x₀ = 0.1
- y₀ = 0.1

### Computational Parameters
- Transients: 1000 iterations
- Total iterations: 1000
- Method: QR factorization

### Results
**Lyapunov Exponents:**
```
λ₁ =  0.4348
λ₂ = -1.6388
```

### Interpretation
- **λ₁ ≈ 0.4348** (positive): Indicates exponential divergence of nearby trajectories, confirming chaotic behavior
- **λ₂ ≈ -1.6388** (negative): Indicates contraction in the second direction
- **Sum: λ₁ + λ₂ ≈ -1.204 < 0**: Confirms the system is dissipative (area-contracting)

The positive largest Lyapunov exponent confirms that the Hénon map exhibits **chaotic dynamics** at these parameter values.

### Figure
![Hénon Map Lyapunov Exponents](figures/henon_lyapunov.png)

---

## b) Ikeda Map

### Map Definition
The Ikeda map is defined as:
```
x_{n+1} = R + C2*(x_n*cos(τ) - y_n*sin(τ))
y_{n+1} = C2*(x_n*sin(τ) + y_n*cos(τ))

where: τ = C1 - C3/(1 + x_n^2 + y_n^2)
```

### Parameters
- R = 1
- C1 = 0.4
- C2 = 0.9
- C3 = 6

### Initial Conditions
- x₀ = 0.1
- y₀ = 0.1

### Computational Parameters
- Transients: 1000 iterations
- Total iterations: 1000
- Method: QR factorization

### Results
**Lyapunov Exponents:**
```
λ₁ =  0.5120
λ₂ = -0.7228
```

### Interpretation
- **λ₁ ≈ 0.5120** (positive): Indicates exponential divergence of nearby trajectories, confirming chaotic behavior
- **λ₂ ≈ -0.7228** (negative): Indicates contraction in the second direction
- **Sum: λ₁ + λ₂ ≈ -0.211 < 0**: Confirms the system is dissipative (area-contracting)

The positive largest Lyapunov exponent confirms that the Ikeda map exhibits **chaotic dynamics** at these parameter values. The Ikeda map shows slightly stronger chaotic behavior (larger positive Lyapunov exponent) compared to the Hénon map.

### Figure
![Ikeda Map Lyapunov Exponents](figures/ikeda_lyapunov.png)

---

## c) 3-Species Symbiotic Interaction Map

### Map Definition
The 3-species symbiotic interaction map is defined as:
```
x_{n+1} = a(x_n + y_n + z_n + 1) x_n (1 - x_n)
y_{n+1} = a(x_n + y_n + z_n + 1) y_n (1 - y_n)
z_{n+1} = a(x_n + y_n + z_n + 1) z_n (1 - z_n)
```

### Parameters
- a = 1.17

### Computational Parameters
- Transients: 1000 iterations
- Total iterations: 1000
- Method: QR factorization (extended to 3D)

### Multistability: Three Different Attractors

This system exhibits **multistability** - the coexistence of multiple attractors for the same parameter value. Different initial conditions lead to different attractors.

---

#### Attractor 1

**Initial Conditions:**
- x₀ = 0.1, y₀ = 0.1, z₀ = 0.1

**Lyapunov Exponents:**
```
λ₁ =  0.5173
λ₂ =  0.5172
λ₃ = -0.0259
```

**Interpretation:**
- **TWO positive Lyapunov exponents** (λ₁, λ₂ > 0): Indicates **HYPERCHAOS**
- This is a stronger form of chaos with exponential divergence in two directions
- λ₃ < 0: Contraction in the third direction
- **Sum: λ₁ + λ₂ + λ₃ ≈ 1.009 > 0**: This attractor is **expansive** (volume-expanding)

**Figure:**
![3-Species Attractor 1](figures/attractor1.pdf)

*Note: The 3D attractor plots show three colored trajectories (black, red, blue) representing three nearby initial conditions, each corresponding to one of the three Lyapunov exponent directions.*

---

#### Attractor 2

**Initial Conditions:**
- x₀ = 0.5, y₀ = 0.2, z₀ = 0.3

**Lyapunov Exponents:**
```
λ₁ =  0.1542
λ₂ = -0.0227
λ₃ = -0.1660
```

**Interpretation:**
- **ONE positive Lyapunov exponent** (λ₁ > 0): Indicates **CHAOS** (not hyperchaos)
- This attractor shows weaker chaotic behavior compared to Attractor 1
- λ₂, λ₃ < 0: Contraction in the second and third directions
- **Sum: λ₁ + λ₂ + λ₃ ≈ -0.035 < 0**: This attractor is **dissipative** (volume-contracting)

**Figure:**
![3-Species Attractor 2](figures/attractor2.pdf)

*Note: The 3D attractor plots show three colored trajectories (black, red, blue) representing three nearby initial conditions, each corresponding to one of the three Lyapunov exponent directions.*

---

#### Attractor 3

**Initial Conditions:**
- x₀ = 0.3, y₀ = 0.6, z₀ = 0.1

**Lyapunov Exponents:**
```
λ₁ =  0.1570
λ₂ = -0.0704
λ₃ = -0.1377
```

**Interpretation:**
- **ONE positive Lyapunov exponent** (λ₁ > 0): Indicates **CHAOS** (not hyperchaos)
- This attractor shows chaotic behavior similar to Attractor 2
- λ₂, λ₃ < 0: Contraction in the second and third directions
- **Sum: λ₁ + λ₂ + λ₃ ≈ -0.051 < 0**: This attractor is **dissipative** (volume-contracting)

**Figure:**
![3-Species Attractor 3](figures/attractor3.pdf)

*Note: The 3D attractor plots show three colored trajectories (black, red, blue) representing three nearby initial conditions, each corresponding to one of the three Lyapunov exponent directions.*

---

### Overall Interpretation for 3-Species Map

1. **Mixed Dynamics**: The system exhibits different types of chaotic behavior:
   - **Attractor 1**: Shows **hyperchaos** with two positive Lyapunov exponents (λ₁ ≈ 0.517, λ₂ ≈ 0.517), indicating exponential divergence in two directions
   - **Attractors 2 & 3**: Show **chaos** with one positive Lyapunov exponent (λ₁ > 0), indicating exponential divergence in one direction

2. **Multistability**: The system shows rich multistability - at least three distinct attractors coexist for the same parameter value a = 1.17. The attractor reached depends on the initial conditions.

3. **Volume Dynamics**: 
   - **Attractor 1**: Volume-expanding (sum ≈ 1.009 > 0)
   - **Attractors 2 & 3**: Volume-contracting/dissipative (sum < 0)
   - This mixed behavior is interesting - different attractors can have different volume-preservation properties

4. **Biological Significance**: In the context of species dynamics, this suggests complex competitive/cooperative interactions that can lead to wildly different population dynamics depending on starting populations. The hyperchaotic attractor (Attractor 1) represents the most complex and unpredictable dynamics.

---

### Parameter Study: Evolution of Attractors as 'a' Varies (0.5 to 1.5)

To understand how the dynamics change with the parameter 'a', we computed the Lyapunov exponents for all three initial conditions across the range a ∈ [0.5, 1.5].

**Methodology:**
- Parameter range: a = 0.5 to 1.5 (51 values with step size 0.02)
- For each value of 'a', computed Lyapunov exponents starting from all three ICs
- Same computational parameters: 1000 transient iterations, 1000 iterations for LE computation

**Key Observations:**

The parameter study reveals:

1. **Transitions in Dynamics**: As 'a' increases from 0.5 to 1.5, the system undergoes various transitions between regular, chaotic, and hyperchaotic behavior.

2. **Onset of Hyperchaos**: The value a = 1.17 is in a region where hyperchaotic behavior (two positive Lyapunov exponents) is prominent.

3. **Attractor Persistence**: Track how each of the three attractors persists, merges, or disappears as the parameter varies.

4. **Volume Expansion/Contraction**: The sum of Lyapunov exponents shows whether the system is volume-expanding or volume-contracting at different parameter values.

**Figure:**
![Parameter Study](figures/parameter_study_3species.pdf)

The figure shows three subplots, one for each initial condition, displaying how the three Lyapunov exponents (λ₁, λ₂, λ₃) evolve with parameter 'a'. The dashed green line marks a = 1.17, where we performed our detailed attractor analysis.

---

## Summary

This study demonstrates the rich variety of chaotic and hyperchaotic dynamics in 2D and 3D discrete maps:

- **Hénon map (2D)**: Classic chaotic attractor with one positive Lyapunov exponent, dissipative system
- **Ikeda map (2D)**: Chaotic attractor with stronger divergence, also dissipative
- **3-species symbiotic map (3D)**: Exhibits mixed dynamics - one hyperchaotic attractor (two positive exponents) and two chaotic attractors (one positive exponent), with multistability showing at least three coexisting attractors with different volume-preservation properties

The 3D system shows particularly complex behavior, with the parameter study revealing how these attractors emerge, evolve, and transition as the coupling parameter 'a' is varied.

---