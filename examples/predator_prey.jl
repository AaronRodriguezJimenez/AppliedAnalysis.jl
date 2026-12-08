"""
 This example introduces several important mathematical and computational concepts:
 - Coupled nonlinear ordinary differential equations
 - Equilibrium points
 - Jacobian matrices
 - Eigenvalues and local stability
 - Phase-plane analysis
 - Numerical simulation and parameter sensitivity

 The Mathematical problem: Imagine an ecosystem containing two populations:
  Prey (Rabbits which reprodice and are eaten by predators) 
  Predators (Foxes, which depend on rabbits for food)

  We define:
  x(t): prey population
  y(t): predator population

  The classical Lotka-Volterra model is:
  dx/dt = αx - βx*y
  dy/dt = δx*y - γy

  The parameters are:
  α - Prey reproduction rate
  β - Predation rate
  δ - Predator reproduction efficiency
  γ - Predator mortality rate

  The interaction terms x*y make this a nonlinear system.
 
  Expected Behaviour:
  - Prey populations increase when predators are relatively scarse.
  - Predator populations subsequently increase as food becomes abundant.
  - Increased predation reduces the prey population
  - Predator populations then decline because food becoems scarse.
  - The cycle repeats.

 """

using DifferentialEquations
using Plots
using LinearAlgebra

# Model parameters
alpha = 1.1
beta = 0.4
delta = 0.1
gamma = 0.4

# Predator-prey differential equations
function predator_prey!(du, u, p, t)
    alpha, beta, delta, gamma = p
    x, y = u
    du[1] = alpha*x - beta*x*y
    du[2] = delta*x*y - gamma*y
end

# Initial population
u0 = [10.0, 5.0]

# Simulation interval
tspan = (0.0, 50.0)

# Model Parameters
p = (alpha, beta, delta, gamma)

# Define problem
problem = ODEProblem(
    predator_prey!,
    u0,
    tspan,
    p
)

# Solve the system
solution = solve(problem, Tsit5())
println("Simulation completed")


#- - - Visualization of the population dynamics - - -
# Extract time and population values
t = solution.t
prey = solution[1, :]
predator = solution[2, :]

# Population evolution:
# This plot shows how the populations change with time.
#
plot(
    t,
    prey,
    label="Prey",
    linewidth=2,
    xlabel="Time",
    ylabel="Population",
    title="Predator-Prey Dynamics"
)

plot!(
    t,
    predator,
    label="Predators",
    linewidth=2
)

savefig("population_dynamics.png")

# Phase-plane diagram
# This shows the relationship between the populations in phase space.
plot(
    prey,
    predator,
    xlabel="Prey population",
    ylabel="Predator population",
    title="Phase Plane",
    label="Trajectory",
    linewidth=2
)

scatter!(
    [gamma/delta],
    [alpha/beta],
    label="Equilibrium",
    markersize=5
)

savefig("phase_plane.png")

#
# Automate the stability analysis in Julia
# Rather than calculating eigenvalues manually 
# (The eigenvalues of the Jacobian matrix provide some stability analysis)
# We can do the following:

# Calculate coexistence equilibrium
x_eq = gamma / delta
y_eq = alpha / beta

# Jacobian matrix at equilibrium
J = [
    alpha - beta*y_eq    -beta*x_eq
    delta*y_eq        delta*x_eq - gamma
]

# Calculate eigenvalues
lambda = eigvals(J)

println("Equilibrium: ")
println("Prey = ", x_eq)
println("Predator = ", y_eq)

println("\nJacobian matrix: ")
display(J)

println("\nEigenvalues: ")
display(lambda)

# Stability interpretation
# Our program correctly wans us that purely imaginary eigenvalues
# require further investigation. This is a useful habit when developing Scientific
# software: don't automatically classify every equilibrium based on an incomplete
# stability test.
#
if all(real.(lambda) .<= 0)
    println("Locally asymptotically stable")

elseif any(real.(lambda) .> 0) &&
       any(real.(lambda) .< 0)
       println("Unstable saddle point")

elseif all(isaprox.(real.(lambda), 0.0; atol=1e-10))
    println("Purely imaginary or zero eigenvalues.")
    println("Further nonlinear analysis is required.")

else
    println("Further stability analysis required.")
end

# - Additional mathematical result: Conserved quantity
"""
The classical Lotka-volterra model has a particularly interesting property.
For positive populations, the following quantity is conserved:
H(x,y) = δx - γln(x) + βy - αln(y)

In other words:
dH/dt =0

Note that here we proceed numerically. The consercation error should be small,
although it will not be exactly zero because numerical integration introduces
rounding and discretization errors.
This is an example of a powerful technique in computational mathematics:
Using mathematical invariants to validate numerical simulations
"""
function energy_Volterra(x, y, alpha, beta, delta, gamma)
    return delta*x - gamma*log(x) +
           beta*y - alpha*log(y)
end

H = [
    energy_Volterra(
        u[1],
        u[2],
        alpha, beta, delta, gamma
    )
    for u in solution.u
]


# Numerical conservation error
conservation_error = maximum(abs.(H .- H[1]))

println("Initial H:", H[1])
println("Maximum conservation error: ", conservation_error)