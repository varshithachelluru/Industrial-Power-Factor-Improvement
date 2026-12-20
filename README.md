# Industrial Power Factor Improvement Using MATLAB & Simulink

## Project Overview
This project demonstrates power factor improvement in an industrial electrical system using a shunt capacitor bank. MATLAB calculations and a Simulink model are used to study the effect of reactive power compensation on power factor and source current.

## Objectives
- Understand power factor in industrial electrical loads.
- Study the effect of inductive loads on reactive power.
- Implement capacitor-bank compensation.
- Compare power factor and reactive power before and after compensation.
- Analyse three-phase voltage and current waveforms.

## System Specifications

| Parameter | Value |
|---|---:|
| Supply voltage | 415 V |
| Supply frequency | 50 Hz |
| Active power | 10 kW |
| Initial reactive power | 7.5 kVAR |
| Capacitor compensation | 4.21 kVAR |
| Remaining reactive power | 3.29 kVAR |

## Methodology
1. Model a three-phase 415 V, 50 Hz supply.
2. Connect a three-phase inductive load.
3. Measure voltage and current using a three-phase sensor.
4. Connect a shunt capacitor bank in parallel with the inductive load.
5. Analyse the system before and after compensation.
6. Use MATLAB to calculate power factor, apparent power and current.

## Results

| Parameter | Before | After |
|---|---:|---:|
| Active power | 10 kW | 10 kW |
| Reactive power | 7.5 kVAR | 3.29 kVAR |
| Power factor | 0.80 | 0.95 approx. |

The analytical calculations show that capacitor compensation reduces reactive power demand and improves the power factor.

## Tools & Technologies
- MATLAB
- Simulink
- Simscape Electrical
- Three-phase electrical systems
- Power factor correction
- Reactive power compensation

## Project Files
- `Industrial_Power_Factor_Correction.slx` – Simulink model
- `PF_Calculations.m` – MATLAB calculation and plotting script
- `Power_Factor_Comparison.png`
- `Reactive_Power_Comparison.png`
- `Current_Comparison.png`
- `Three_Phase_Voltage.png`
- `Power_Factor_Results.csv`

## Conclusion
The project demonstrates how shunt capacitor compensation can improve the power factor of an inductive industrial load. The analytical results show an improvement from 0.80 to approximately 0.95, with a corresponding reduction in reactive power demand.

*Note: The before-and-after power factor values are analytical calculations based on the specified load and capacitor ratings. The plotted illustrative waveforms should not be interpreted as measured Simulink results.*
