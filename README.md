# Lokesh Semwal — CFD & Chemical Engineering Research Portfolio

**B.Tech Chemical Engineering (2nd Year)** | National Institute of Technology Karnataka (NITK), Surathkal  
**Research Interests:** Computational Fluid Dynamics (CFD), EV Battery Thermal Management Systems (BTMS), Conjugate Heat Transfer, Internal Flow & Transport Phenomena, Process Modeling

[Email](mailto:lokeshsemwal.251ch027@nitk.edu.in) • [1-Page Research CV (PDF)](https://drive.google.com/file/d/1obZkPW3HzECiPBFJGE_Ckrr2fU-zJXy_/view?usp=drive_link)

---

## Technical Stack & Core Coursework

| Category | Tools & Subjects |
| :--- | :--- |
| **CFD & CAD** | ANSYS Fluent, ANSYS DesignModeler, ANSYS Meshing (Near-Wall Inflation Layers, Conjugate Heat Transfer) |
| **Modeling & Programming** | MATLAB, Simulink, Python (NumPy, Matplotlib), C++ (STL), DWSIM |
| **Core Coursework** | Transport Phenomena, Momentum Transfer, Chemical Engineering Thermodynamics, Particulate Technology, Numerical Methods |

---

## Featured Projects

### 1. Designing a Nature-Inspired Liquid Cooling System for EV Batteries *(Ongoing: Nov 2026 – Feb 2027)*
**Tools:** ANSYS DesignModeler, ANSYS Meshing, ANSYS Fluent  
**Team:** Lokesh Semwal, Diya Ameena | **Mentors:** Abhishek Mahato, Pranjali Vishwakarma (ISTE NITK – Catalyst SIG)

- **Problem:** Conventional straight and serpentine EV cold plates experience rising coolant temperatures along extended flow paths, leading to localized cell hot spots and high pumping-power penalties.
- **Objective:** Design and benchmark biomimetic liquid-cooling geometries inspired by **leaf venation** (branching micro/mini-channels) and **fish-gill structures** against a conventional serpentine cold-plate baseline to maintain uniform battery temperatures (ΔT < 5 °C) while minimizing pressure drop (ΔP).
- **Current Progress:** Completed literature review and vertical baseline cold-plate CAD modeling (`166 mm × 205 mm` plate, `4.2 mm` casing, `7.2 mm` cell thickness, 15-turn serpentine channel path) in ANSYS DesignModeler; currently progressing through baseline meshing, conjugate heat transfer setup, and biomimetic channel benchmarking.

| Design Case | Geometry Concept | Simulation Status |
| :--- | :--- | :---: |
| **Case 1 (Baseline)** | Conventional Vertical Serpentine Cold Plate | CAD Complete · Meshing & Fluent Setup |
| **Case 2 (Biomimetic)** | Leaf-Venation Branching Channel Plate | Scheduled |
| **Case 3 (Biomimetic)** | Fish-Gill-Inspired Channel Plate | Scheduled |

---

### 2. Laminar & Turbulent Internal Pipe/Channel Flow CFD *(Oct 2026)*
**Tools:** ANSYS DesignModeler, ANSYS Meshing, ANSYS Fluent

- **Objective:** Simulate steady-state internal laminar and turbulent flow in a 2D pipe/channel domain to compare velocity profile development, boundary-layer resolution, and turbulent kinetic energy (TKE) distribution.
- **Methodology:** Constructed the fluid domain in DesignModeler, generated structured near-wall **inflation layers** (6 boundary layers) in ANSYS Meshing to resolve steep near-wall velocity gradients, and solved steady-state governing equations in ANSYS Fluent.
- **Key Takeaways:** Captured the parabolic velocity profile in the laminar regime versus the fuller, flattened core velocity profile and near-wall turbulence generation in the turbulent regime.

| Laminar Velocity Contour | Turbulent Velocity Contour | Turbulent Kinetic Energy (TKE) |
| :---: | :---: | :---: |
| ![Laminar Velocity](images/laminar_flow_velocity.png) | ![Turbulent Velocity](images/turbulent_flow_velocity.png) | ![Turbulent TKE](images/turbulent_tke.png) |

---

### 3. Modular Heat Exchanger Sizing & Parametric Design Tool *(June 2026)*
**Tools:** MATLAB

- **Objective:** Build a modular thermal design and parametric analysis tool for shell-and-tube / double-pipe heat exchangers comparing **counter-current** and **co-current** flow configurations.
- **Methodology:** Implemented separate functional modules for Log Mean Temperature Difference (`calc_lmtd.m`), heat-transfer surface area sizing (`calc_area.m`), and hot/cold-side energy balance verification (`calc_Qbalance.m`), paired with parametric sweeps (`Area_Analysis.m`) across hot-fluid mass flow rates (`0.5–3.0 kg/s`) and overall heat transfer coefficients (U = 300–900 W/m²·K).
- **Sample Benchmark Output:** For T<sub>h,in</sub> = 120 °C → 70 °C, T<sub>c,in</sub> = 25 °C → 65 °C, and U = 600 W/m²·K, achieved LMTD = 49.83 °C, heat duty Q = 252 kW, required area A = 8.43 m², and energy balance closure within 0.48%.

| Required Area vs. Flow Rate (Counter vs. Co-current) | Required Area vs. Overall Heat Transfer Coefficient (U) |
| :---: | :---: |
| ![Area vs Flow Rate](images/area_vs_flowrate.png) | ![Area vs U](images/area_vs_U.png) |

- **Source Code:** [`heat_exchanger_main.m`](Heat-exchanger/heat_exchanger_main.m) • [`Area_Analysis.m`](Heat-exchanger/Area_Analysis.m) • [`calc_lmtd.m`](Heat-exchanger/calc_lmtd.m) • [`calc_area.m`](Heat-exchanger/calc_area.m) • [`calc_Qbalance.m`](Heat-exchanger/calc_Qbalance.m)

---

### 4. Unsteady-State CSTR Mass & Energy Balance Modeling *(June 2026)*
**Tools:** MATLAB, Simulink

- **Objective:** Model the transient dynamic behavior of a Continuous Stirred-Tank Reactor (CSTR) by solving coupled first-order ordinary differential equations for reactant concentration (dC<sub>A</sub>/dt) and reactor temperature (dT/dt).
- **Methodology:** Constructed block-diagram integrators in Simulink for both component mass balance with first-order reaction kinetics (V = 380, F = 200, C<sub>A,feed</sub> = 10, k = 3) and non-isothermal energy balance (T<sub>feed</sub> = 250, Q<sub>gen</sub> = 30, ρ = 600, C<sub>p</sub> = 2) over t ∈ [0, 10].

| Transient Concentration Response C<sub>A</sub>(t) | Transient Reactor Temperature Response T(t) |
| :---: | :---: |
| ![CSTR Kinetics Response](images/03_cstr_kinetics_response.png) | ![CSTR Temperature Response](images/03_cstr_temp_response.png) |

- **Simulink Models:** [`Temperature_251CH027.slx`](cstr-simulink/Temperature_251CH027.slx) • [`Kinetics.slx`](cstr-simulink/Kinetics.slx)

---

### 5. Chemical Engineering Numerical Methods Library *(Sep – Nov 2026)*
**Tools:** MATLAB (20 standalone scripts implemented from scratch without built-in solver wrappers)

| Category | Implemented Algorithms & Scripts |
| :--- | :--- |
| **Nonlinear Root Finding** | [`bisection.m`](numerical-methods/bisection.m) • [`newton.m`](numerical-methods/newton.m) • [`secent.m`](numerical-methods/secent.m) • [`regula.m`](numerical-methods/regula.m) • [`fixed_point.m`](numerical-methods/fixed_point.m) |
| **Linear Systems** | [`gauss_elim.m`](numerical-methods/gauss_elim.m) • [`gauss_jo.m`](numerical-methods/gauss_jo.m) • [`gauss_seid.m`](numerical-methods/gauss_seid.m) |
| **Numerical Differentiation & Extrapolation** | [`forward_diff.m`](numerical-methods/forward_diff.m) • [`backward_diff.m`](numerical-methods/backward_diff.m) • [`central_diff.m`](numerical-methods/central_diff.m) • [`richardSON_FDS.m`](numerical-methods/richardSON_FDS.m) • [`richardSON_bds.m`](numerical-methods/richardSON_bds.m) |
| **Numerical Integration** | [`trapezoidal.m`](numerical-methods/trapezoidal.m) • [`simmpson13.m`](numerical-methods/simmpson13.m) • [`simpson38.m`](numerical-methods/simpson38.m) |
| **ODE Solvers & Curve Fitting** | [`Euler_ode.m`](numerical-methods/Euler_ode.m) • [`RK4.m`](numerical-methods/RK4.m) • [`linear_regression.m`](numerical-methods/linear_regression.m) • [`polynomial_regression.m`](numerical-methods/polynomial_regression.m) |

---

## Academic Highlights & Certifications

- **CGPA:** 8.57 / 10.00 (through 3rd Semester, NITK Surathkal)
- **MathWorks Training Services:** Simulink Onramp Certification — [View Certificate](certificates/simulink_certificate.pdf)
- **Technical Society:** Member, Catalyst SIG — ISTE NITK Student Chapter

---

## Contact

Open to **Summer 2027 Research Internships (May–July 2027)** in CFD, thermal management, transport phenomena, and process modeling.  
Reach out at **lokeshsemwal.251ch027@nitk.edu.in**.
