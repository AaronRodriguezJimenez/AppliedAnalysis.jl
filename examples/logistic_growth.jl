"""
 What happens when a population grows in a limited environment and humans
 constinuously harvest part of it?
 This model has important applications in:
 - Fisheries management.
 - Forestry.
 - Wildlife conservation.
 - Renewable biological resources.
 - Sustainable resource management.

 Imagine a fish population in a lake. 
 Initially, the fish population grows becayse of reproduction.
 However, the lake has limited food, oxygen and space.
 Eventually, environmental limitations slow population growth.
 This phenomenon is called logistic growth.

 This can be modeles with the equation:

 dN/dt = rN(1 - (N/K))

 N(t) - Population
 r  -  Intrinsic growth rate
 K  -  Carrying capacity
 t  -  Time

 The carrying capacity means that the environment can sustain approximately
 K population units in the absence of harvesting.

 Now suppose fishermen remove a constant number of fish per unit of time.
 Let h represent the harvesting rate.
 The modified model becomes:

 dN/dt = rN(1 - (N/K)) - h

 Harvesting can fundamentally change the equilibrium structure:
 - Small harvesting rates may allow a sustainable population.
 - Large harvesting rates may cause population collapse.
 - A critical harvesting rate separates these behaviours.

Computationally, we proceed as follows:
1. Define a mathematical model.
2. Implement the model as a Julia function.
3. Solve the ODE numerically.
4. Interpret the results mathematically.
5. Find equilibria and analyse their stability.
6. Explore how changing the harvesting rate changes the system.
7. Compare numerical accuracy using different solver tolerances.

"""