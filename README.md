# Simulink Models

This directory contains the MATLAB/Simulink models used in the project, along with datasets and helper scripts for model evaluation and FMU export.

## Directory Overview

- **`Build_simulink.slx`**  
  Simulink model intended for **direct simulation inside MATLAB**.

- **`Build_FMU_RDY.slx`**  
  Simulink model prepared for **export as an FMU** (co-simulation).  
  This model cannot be simulated directly in MATLAB, as several inputs must be provided externally.

- **`mse.m`**  
  MATLAB script for computing MSE / RMSE between simulated and measured temperatures.

- **`rooms.xlsx`**  
  Datasets used for **parameter estimation**.

- **`Validation.xlsx`**  
  Datasets used for **model validation**.

> The two Simulink models are functionally identical.  
> The only difference is that `Build_FMU_RDY.slx` exposes inputs explicitly to allow FMU export.

---

## Prerequisites

The following software is required to run or export the models:

- MATLAB **R2025b**
- Simulink **v25.2** or later
- Simulink Compiler **v25.2** or later
- Optimization Toolbox **v25.2** or later
- FMU Builder for Simulink **v25.2** or later
- Linux / WSL (or another Linux environment, depending on OS)

---

## Simulating Directly in MATLAB
### (`Build_simulink.slx`)

 >Use this model if you want to **run simulations directly in Simulink**.

### Setup Steps

1. **Open the model**
   
   Build_simulink.slx


2. **Connect input signals**

   * Click an input node
   * Select **Connect Inputs**

3. **Import input data**

   * Open **Root Inport Mapper** (Link section)
   * Click **From Spreadsheet**
   * Browse and select a dataset (e.g. from this directory)
   * Select the desired sheets and click **OK**
   * Press **Ctrl/Cmd + Shift + U** to map signals automatically

4. **Dataset format requirements**

   * Each column name **must match** the corresponding Simulink input signal name
   * You may use the provided spreadsheets or supply your own

Structure to directly input without change variable names:
<br> <br>
| datetime | CO2_level | ahu_status | atrium | cooling_setpoint | damper | heating_setpoint | heating_valve | outside_temp | pir | room_temp | solar_panel | temp_global_setpoint | wind_velocity | window_position |
|----------|-----------|------------|--------|------------------|--------|------------------|---------------|--------------|-----|-----------|-------------|----------------------|---------------|-----------------|
| 0 | 616 | 1 | 22.75 | 25 | 0 | 21 | 0 | 6.51 | 0 | 21.19 | 2.94 | 21 | 7.99 | 0 |
| 1 | 616 | 1 | 22.85 | 25 | 0 | 21 | 0 | 6.51 | 0 | 21.19 | 2.94 | 21 | 6.93 | 0 |
| 2 | 616 | 1 | 22.85 | 25 | 0 | 21 | 0 | 6.51 | 0 | 21.23 | 2.94 | 21 | 6.93 | 0 |
| 3 | 616 | 1 | 22.87 | 25 | 0 | 21 | 0 | 6.51 | 0 | 21.14 | 2.94 | 21 | 6.93 | 0 |


5. **Save the mapped dataset**

   * Save as `sheet1.mldatx`
   * Either via **File → Save As** or **Ctrl/Cmd + S**

6. **Set simulation length**

   * Go to the **Simulink → Simulation** tab
   * Set **Stop Time** equal to the number of rows in the dataset

7. **Run the simulation**

   * Click **Run** or press **Ctrl + T**

8. **Initial conditions**

   * Ensure the *initial temperature constant* is set correctly
   * Navigate to the temperature scope to inspect the room temperature evolution over time

---

## Exporting the Model as an FMU

### (`Build_FMU_RDY.slx`)

>  This model is **only for FMU export** and cannot be simulated directly in MATLAB.

### FMU Export Steps

1. **Open the model**

   ```text
   Build_FMU_RDY.slx
   ```

2. **Export the FMU**

   * Go to the **Simulation** tab
   * Click the dropdown next to **Save**
   * Select **Export Model To → Standalone FMU**

3. **FMU Settings**

   * **FMU Type:** Co-Simulation
   * **FMI Version:** 2.0
   * **Solver:** `ode3`

4. **FMU Packaging Options**

   * **Target platform:** Linux (x86-64)
   * **Contents:**
     `Standalone FMU and archived project with dependencies`

5. **Advanced Settings**

   * Enable:
      **Support multiple instantiation per process**

6. **Create FMU**

   * Click **Create**
   * The FMU will be exported to the current working directory

---

## Notes & Common Pitfalls

* The FMU model expects **all control inputs** (heater, ventilation, blinds) to be set externally.
* Dataset column names **must match input signal names exactly**.
* Stop time must match dataset length to avoid signal truncation.
* Linux target is required for UPPAAL co-simulation.

---

## Typical Workflow

1. Validate and tune the model using `Build_simulink.slx`
2. Estimate parameters using `rooms.xlsx`
3. Validate performance using `Validation.xlsx` and `mse.m`
4. Export `Build_FMU_RDY.slx` as an FMU
5. Use the FMU for co-simulation and controller learning in UPPAAL

---

