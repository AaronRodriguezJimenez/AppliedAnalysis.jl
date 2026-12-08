using DifferentialEquations
using Plots

# Here we solve for the Newton's law of cooling
# dT/dt = -k(T - T0)
# Our objective is to compare the analytical solution:
# T(t) = T_a + (T0 - T_a)exp(-kt)

# Model parameters
T0 = 150.0
Ta = 25.0
k = 0.1

# Define the differential equation
"""
 The exclamation mark in cooling! indicates that the function 
 modifies its first argument. This is a commong Julia convention
 for numerical algorithms.
"""
function cooling!(dT, T, p, t)
    k, Ta = p
    dT[1] = -k * (T[1] - Ta)
end

# Initial condition
T_initial = [T0]

# Time interval
tspan = (0.0, 60.0)

# parameters
p = (k, Ta)

# Define the ODE problem
problem = ODEProblem(
    cooling!,
    T_initial,
    tspan,
    p
)

# Solve numerically
solution = solve(problem, Tsit5(), reltol=1e-6) #reltol = tolerance

println("- - - Numerical Solution - - -")
println(solution)

# Now we calculate the analytical solution and plot both curves
analytical(t) = Ta + (T0 - Ta) * exp(-k * t)

# Generate Time values
times = range(0, 60, length=200)

# Analytical temperatures
T_exact = analytical.(times)

# Numerical temperatures
T_numeric = [solution(t)[1] for t in times]

# Plot both solutions
plot(
    times,
    T_exact,
    label = "Analytical",
    xlabel = "Time (minutes)",
    ylabel = "Temeprature (Celsius)",
    linewidth = 2
)

plot!(
    times,
    T_numeric,
    label = "Numerical",
    linestyle = :dash,
    linewidth = 2
)

savefig("cooling_comparison.png")

# Small Analysis effect of k
for k in [0.05, 0.1, 0.2]
    problem = ODEProblem(
        cooling!,
        [T0],
        tspan,
        (k,Ta)
    )
    solution = solve(problem, Tsit5(), reltol=1e-6)

    plot!(
        solution,
        idx = 1,
        label = "k = $k",
        linewidth = 2
    )
end

savefig("cooling_parameters.png")

# Quantitative validation
# A Scientific simulation should not only produce a graph.
# We should also quantify its numerical accuracy.
# Let's calculate the maximum absolute error
# E_max + max_t |T_numeric(t) - T_exact(t)|

#Calculate the numerical error:
errors = abs.(T_numeric .- T_exact)

max_error = maximum(errors)
mean_error = sum(errors) / length(errors)

println("Maximum absolute error: ", max_error, " Celsius")
println("Mean absolute error: ", mean_error, " Celsius")

# We can also compute when the object will reach 30 Celsius
# Analytically: 30 = 20 + 80 exp(-0.1 t)
# Therefore: t = ln(8)/0.1
target_temperature = 30.0

time_to_target = -log(
    (target_temperature - Ta) / (T0 - Ta)
)/ k

println("Time to reach $target_temperature Celsius: ", 
        time_to_target, " minutes")