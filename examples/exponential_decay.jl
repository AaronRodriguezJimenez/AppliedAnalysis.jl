"""
 This example introduces an important Julia scientific-computing workflow:
 1. Define a mathematical model.
 2. Specify initial conditions and parameters.
 3. Create a numerical problem.
 4. Choose a numerical solver.
 5. Analyze and visualize the results.

 A numerical simulation
 Solving an ordinary differential equation
 Consider the exponential decay:
 
 dy/dx = -ky

 with initial conditions

 y(0) = 10,  k = 0.5

 The analytical solution is:

 y(t) = 10 * exp(-0.5t)

 We can also solve this numerically using the 
 DifferentiaEquation.jl ecosystem
"""

using DifferentialEquations
using Plots

# Define the differential equation
function decay!(du, u, p, t)
    k = p
    du[1] = -k * u[1]
end

# Initial condition and parameters
u0 = [10.0]
tspan = (0.0, 10.0)
p = 0.50

# Solve the equation
prob = ODEProblem(decay!, u0, tspan, p)
sol = solve(prob)

# Plot the numerical solution
plot(sol,
     xlabel = "Time",
     ylabel = "Concentration",
     title = "Exponential decay",
     label = "Numerical Solution",
     linewidth = 2)

