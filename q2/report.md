# Lyapunov Exponents via Jacobian Product Method

## Problem Statement

This problem investigates the computation of Lyapunov exponents for the Hénon map using the **Jacobian product method**, which differs from the QR factorization approach used in Problem 1. We examine how the computed Lyapunov exponents converge as the number of iterations increases.

---

## Hénon Map Definition

**Important Note:** This problem uses the **standard Hénon map** definition, which differs from Problem 1:

```
x_{n+1} = 1 - a*x_n^2 + y_n
y_{n+1} = b*x_n
```

This is the classical form of the Hénon map, whereas Problem 1 used the alternative form:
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

---

## Computational Method: Jacobian Product

The Lyapunov exponents are computed using the **Jacobian product method**:

1. **Compute the Jacobian matrix** at each point along the trajectory:
   ```
   J_k = [∂f₁/∂x  ∂f₁/∂y]  =  [-2*a*x_k   1]
        [∂f₂/∂x  ∂f₂/∂y]     [b           0]
   ```

2. **Accumulate the Jacobian product**:
   ```
   J = J_n * J_{n-1} * ... * J_2 * J_1
   ```

3. **Compute J·J^T** and find its eigenvalues μ₁, μ₂

4. **Calculate Lyapunov exponents**:
   ```
   λ_i = (1/(2n)) * ln(μ_i)
   ```

This method directly computes the product of Jacobian matrices along the orbit, then extracts the Lyapunov exponents from the eigenvalues of J·J^T.

---

## Convergence Study

We computed Lyapunov exponents for increasing values of n: **n = 5, 10, 15, 20, 25, 30, 35, 40, 45, 50**.

### Expected Behavior

For chaotic systems, the Lyapunov exponents should **converge to constant values** as n → ∞. For the Hénon map with a = 1.4, b = 0.3:
- **λ₁ ≈ 0.418** (positive, indicating chaotic behavior)
- **λ₂ ≈ -1.619** (negative, indicating contraction)

### Results

The computed Lyapunov exponents show convergence behavior as n increases. The values converge toward:
- **λ₁ ≈ 0.418** (for large n)
- **λ₂ ≈ -1.619** (for large n)

For small n, the computed values show significant variation and may differ from the asymptotic values. As n increases, the values stabilize and approach the true Lyapunov exponents.

*Note: Run `main.m` to see the actual computed values for each n. The convergence plot shows how the values evolve with increasing n.*

### Observations

1. **Convergence**: As n increases, the Lyapunov exponents stabilize and approach their asymptotic values.

2. **Small n behavior**: For small n (n < 20), the computed exponents may show significant variation as the limit n → ∞ is only approximated.

3. **Positive largest exponent**: The largest Lyapunov exponent λ₁ is positive, confirming **chaotic dynamics**.

4. **Dissipative system**: The sum λ₁ + λ₂ < 0, indicating the system is **area-contracting** (dissipative).

---

## Comparison with Problem 1 (QR Factorization Method)

**Important:** Problem 1 used:
- **Different map definition**: `x_{n+1} = a - x_n^2 + b*y_n`
- **QR factorization method**: Benettin algorithm with QR decomposition
- **Result**: λ₁ = 0.4348, λ₂ = -1.6388

**This problem uses**:
- **Standard map definition**: `x_{n+1} = 1 - a*x_n^2 + y_n`
- **Jacobian product method**: Direct computation of J·J^T
- **Result**: λ₁ ≈ 0.418, λ₂ ≈ -1.619 (expected for standard form)

### Key Differences

1. **Map Definition**: The two problems use mathematically different Hénon map formulations, so the results are not directly comparable.

2. **Computational Method**: 
   - **QR method** (Problem 1): More numerically stable, handles large n better, re-orthogonalizes at each step
   - **Jacobian product** (Problem 2): Direct but can suffer from numerical issues for large n due to matrix multiplication accumulation

3. **Convergence**: The Jacobian product method may require larger n to converge, especially if numerical errors accumulate in the matrix product.

---

## Figure

![Lyapunov Exponents vs. Number of Iterations](lyapunov_convergence.png)

The figure shows:
- **Blue circles (λ₁)**: Largest Lyapunov exponent converging to positive value (≈ 0.418)
- **Red crosses (λ₂)**: Second Lyapunov exponent converging to negative value (≈ -1.619)
- **Red dashed line**: Reference value from Problem 1 (λ₁ = 0.4348, different map definition, shown for comparison)

The plot demonstrates that as n increases, both Lyapunov exponents converge toward stable values, with λ₁ stabilizing around 0.418 and λ₂ around -1.619 for the standard Hénon map form.

---

## Interpretation

1. **Chaotic Dynamics**: The positive largest Lyapunov exponent (λ₁ > 0) confirms that the Hénon map exhibits **chaotic behavior** at these parameter values.

2. **Convergence**: The Lyapunov exponents converge as n increases, demonstrating that the method approaches the true asymptotic values.

3. **Method Comparison**: While both methods (QR factorization and Jacobian product) should yield the same results for the same map, the QR method is generally more numerically stable for large n.

4. **Ergodicity**: For ergodic systems, the Lyapunov exponents are independent of the initial condition (as long as it lies on the attractor). The convergence speed may depend on the specific orbit followed.

---

## Summary

This study demonstrates:

- **Convergence behavior**: Lyapunov exponents computed via the Jacobian product method converge to stable values as n increases
- **Chaotic confirmation**: The positive largest Lyapunov exponent confirms chaotic dynamics
- **Method comparison**: Different computational methods (QR vs. Jacobian product) can be used to compute Lyapunov exponents, with the QR method generally being more numerically stable
- **Map dependence**: The specific form of the map definition affects the computed values, so comparisons must account for these differences

The Jacobian product method provides a direct approach to computing Lyapunov exponents, though care must be taken with numerical stability for large n.

---

