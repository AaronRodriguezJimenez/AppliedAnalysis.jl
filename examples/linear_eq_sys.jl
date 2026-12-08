"""
 Simple example: Solving a system of linear equations

 3x + 2y = 12
 x + 2y = 8

 we can represent this problem as a linear algebra problem
 Ax = b

 Important Julia concept: Use the operation in line 20 rather than inv(A) * b
 to solve linear systems. The former is generally more numerically
 efficient and stable.
"""

#Define the coefficient matrix
A = [3.0 2.0; 1.0 2.0]
#Define the right hand side
b = [12.0, 8.0]
#Solve the linear system
x = A \ b

# Display the solutions
println("Solution:")
println("x = ", x[1])
println("y = ", x[2])

# Verify the solution
println("Verification: ", A * x)