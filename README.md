# CMOS Temperature Sensor with SAR ADC

## Overview

This project presents the design, simulation, and layout of a CMOS-based temperature sensor integrated with an 8-bit Successive Approximation Register (SAR) Analog-to-Digital Converter (ADC). The sensor exploits the temperature dependence of the gate-to-source voltage of a diode-connected NMOS transistor biased with a constant current, resulting in an approximately linear voltage-to-temperature relationship.

The complete system was designed and verified at the transistor level, including schematic design, post-layout simulations, and performance evaluation.

---

## Principle of Operation

The sensing module operates by leveraging the temperature sensitivity of a diode-connected NMOS transistor. When biased with a constant current, the NMOS gate-to-source voltage decreases approximately linearly with increasing temperature. This voltage is then digitized using a custom-designed SAR ADC.

---

## System Architecture

The temperature sensor consists of two primary functional blocks:

* **Temperature Sensing Module**
* **8-bit SAR Analog-to-Digital Converter (ADC)**

The ADC itself is composed of the following submodules:

* Sample-and-Hold Circuit
* Double-Tail Latch Comparator
* SAR Logic
* R-2R Digital-to-Analog Converter (DAC)

---

## Temperature Sensing Module

* Architecture: Diode-connected NMOS biased with a constant current
* Bias Current: 217 µA
* Sensitivity: **0.008 V/°C**
* Output: Analog voltage proportional to temperature

The sensing module was fully simulated and laid out to verify linearity and robustness across temperature variations.

---

## SAR ADC Design

### ADC Specifications

* Resolution: 8 bits
* Conversion Architecture: SAR
* SAR Clock Frequency: **10 MHz**
* Sample-and-Hold Clock Frequency: **0.714 MHz**
* Input Signal Bandwidth: Up to **100 kHz**

### Sample-and-Hold Circuit

The sample-and-hold circuit ensures a stable input voltage during the conversion phase.

* Transmission gate maximum clock frequency: 0.714 MHz
* Sampling capacitor selected via parametric sweep:

  * Capacitance range evaluated: 1 fF – 1 pF
  * Final value: **50 pF**

---

### Comparator

A **double-tail latch comparator** was implemented due to its suitability for high-speed and low-power operation. The comparator consists of:

* Differential preamplifier
* Track-and-latch stage
* Output buffer

Correct functionality was verified for both input conditions (Vp > Vm and Vp < Vm).

---

### SAR Logic

The SAR block iteratively updates the digital output by comparing the sampled input voltage with the DAC output. Each rising edge of the SAR clock corresponds to one approximation step.

* Conversion speed: **10 MHz**
* One full conversion completes within approximately half a sample-and-hold clock cycle

---

### R-2R DAC

The DAC closes the ADC loop by generating an analog voltage corresponding to the SAR’s digital estimate.

* Resistor values:

  * R = 1 kΩ
  * 2R = 2 kΩ
* Fully simulated and laid out at the transistor level

---

## ADC Timing and Operation

The ADC operates using two clocks:

* **Sample-and-Hold Clock (0.714 MHz)**: Captures the input voltage
* **SAR Clock (10 MHz)**: Performs the binary search during the hold phase

The SAR operates approximately **14× faster** than the sample-and-hold clock, ensuring reliable conversion before the held voltage degrades.

---

## Results

### Temperature-to-Digital Mapping

| Temperature (°C) | Analog Voltage (V) | Digital Output |
| ---------------- | ------------------ | -------------- |
| 0                | 1.8746             | 00010001       |
| 50               | 1.9774             | 00100001       |
| 100              | 2.4938             | 01000001       |

These results demonstrate successful end-to-end operation of the temperature sensing and digitization pipeline.

---

## Power Consumption

* Maximum current consumption: **133.66 mA**

---

## Project Status

* All major submodules designed and simulated
* Layout completed for sensing module and ADC sub-blocks
* System-level simulations validated correct operation

---

## Future Work

* Power optimization
* Calibration for improved linearity
* Silicon fabrication and post-silicon validation
* Integration with digital processing or interface logic

---

## Author

**Albert Benson**
Graduate Researcher – CMOS Sensor Design

---

## License

This project is intended for academic and research use.
