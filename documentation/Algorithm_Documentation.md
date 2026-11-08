# Algorithm Documentation (v12)

## Module 1: Flood Routing (Pulse Method)
Based on continuity equation: I(t) - Q(t) = dS/dt
Working equation: (2S2/dt) + Q2 = (I1+I2) + (2S1/dt) - Q1

## Module 2: Flow Profile (Standard Step Method)
Energy equation: Z2 + y2 + alpha2*V2^2/(2g) = Z1 + y1 + alpha1*V1^2/(2g) + hf + he
Friction: Manning's equation Sf = n^2*V^2/R^(4/3)
Pressure correction: p_corrected = p_hydrostatic +/- rho*v^2/r

## Module 3: WES Spillway Design
Profile: X^n = K * H_d^(n-1) * Y
For vertical upstream: K=2.0, n=1.85

## Module 4: Cavitation Index
sigma = (p0 - pv) / (0.5 * rho * v0^2)
IAPWS-IF97 water properties for T = 5 to 100 degrees Celsius
Six roughness classes per Falvey (1990)

## Module 5: Aerator Design
Jet trajectory: cos^2(theta_0)*(tan(theta_i) - tan(theta_0)) = g*Xi/(2*U0^2)
Air demand: dP = rho_a*(1+C1)*Qa^2 / (2*Av^2)
