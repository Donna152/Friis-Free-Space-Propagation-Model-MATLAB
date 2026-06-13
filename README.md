# Friis Free Space Propagation Model — WiFi & Zigbee

A MATLAB implementation of the **Friis transmission equation** to simulate and compare received power and path loss versus distance for two practical wireless systems: **WiFi** and **Zigbee (IEEE 802.15.4)**. The simulation covers multiple frequency bands and channel environments.

---

## Repository Structure

```
├── src/
│   ├── FriisModel.m                              # Friis propagation function
│   ├── Friis_Free_Space_Propagation_Model_WIFI.m # WiFi simulation script
│   └── Friis_Free_Space_Propagation_Model_Zigbee.m # Zigbee simulation script
├── Results/
│   └── ...                                       # Output plots
└── README.md
```

---

## The Friis Transmission Equation

The Friis model describes how much power is received over a wireless link given the transmitted power, antenna gains, system losses, and distance. The generalised form used in this simulation is:

$$P_r = P_t + G_t + G_r - PL$$

where the path loss in dB is:

$$PL = 20\log_{10}\!\left(\frac{4\pi d}{\lambda}\right) + 10(n-2)\log_{10}(d) + 10\log_{10}(L)$$

| Symbol | Description |
|---|---|
| $P_t$ | Transmitted power (dBm) |
| $G_t, G_r$ | Transmit / Receive antenna gain (dBi) |
| $\lambda = c/f$ | Wavelength (m) |
| $d$ | Distance between TX and RX (m) |
| $n$ | Path loss exponent |
| $L$ | System losses factor |

The path loss exponent $n$ controls how fast the signal attenuates with distance:

| Environment | $n$ |
|---|---|
| Free space | 2 |
| Obstructed (building) | 3 – 4 |
| Dense indoor / urban | 4 – 5 |

---

## Simulated Systems

### WiFi Simulation
Models a standard WiFi link operating at **2.4 GHz** and **5 GHz**, comparing how path loss and received power change with distance across both bands in free space.

| Parameter | Value |
|---|---|
| Transmitted Power | 0 dBm |
| Antenna Gain (Tx / Rx) | 1 dBi |
| System Losses (L) | 1 (no loss) |
| Path Loss Exponent | 2 (free space) |
| Frequency Bands | 2.4 GHz, 5 GHz |
| Distance Range | 1 – 32 m |

**Key observation:** The 5 GHz band suffers higher path loss than 2.4 GHz at the same distance due to its shorter wavelength, making 2.4 GHz the better choice for range.

---

### Zigbee Simulation (IEEE 802.15.4)
Models a low-power Zigbee sensor link at **2.4 GHz** and **915 MHz** across two channel environments: free space and building obstruction. The maximum usable range is determined by the receiver sensitivity threshold.

| Parameter | Value |
|---|---|
| Transmitted Power | 5 mW (6.99 dBm) |
| Antenna Gain (Tx / Rx) | 0 dBi (isotropic) |
| System Losses (L) | 1.4 |
| Free Space Exponent | 2 |
| Obstructed Exponent | 3.5 |
| Frequency Bands | 2.4 GHz, 915 MHz |
| Receiver Sensitivity | -92 dBm |
| Distance Range | 1 – 1000 m |

**Key observations:**
- **915 MHz** achieves significantly greater range than 2.4 GHz in both environments due to lower free-space path loss at lower frequencies.
- Building obstruction (n = 3.5) sharply reduces the maximum range compared to free space (n = 2).
- The receiver sensitivity of -92 dBm acts as the hard limit defining the maximum operational range.

---

## Maximum Range Results (Zigbee)

| Configuration | Max Range |
|---|---|
| 2.4 GHz — Free Space | ~ 398 m |
| 2.4 GHz — Obstructed | ~ 46 m |
| 915 MHz — Free Space | ~ 955 m |
| 915 MHz — Obstructed | ~ 110 m |

---

## Getting Started

### Requirements
- MATLAB R2018b or later
- No additional toolboxes required

### Running the Simulation

1. Clone the repository:
```bash
git clone https://github.com/your-username/Friis-Propagation-Model.git
cd Friis-Propagation-Model
```

2. Open MATLAB and navigate to `src/`:
```matlab
cd src
```

3. Run either simulation script:
```matlab
Friis_Free_Space_Propagation_Model_WIFI
Friis_Free_Space_Propagation_Model_Zigbee
```

Results are plotted automatically. The Zigbee script also prints the maximum range table to the MATLAB command window.

---

## FriisModel Function

The shared `FriisModel.m` function is used by both scripts:

```matlab
[Pr_dBm, PL_dB] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f, d, L, n)
```

| Argument | Type | Description |
|---|---|---|
| `Pt_dBm` | scalar | Transmitted power in dBm |
| `Gt_dBi` | scalar | Transmitter antenna gain in dBi |
| `Gr_dBi` | scalar | Receiver antenna gain in dBi |
| `f` | scalar | Carrier frequency in Hz |
| `d` | array | Distance array in meters |
| `L` | scalar | System loss factor |
| `n` | scalar | Path loss exponent |
| `Pr_dBm` | array | Received power in dBm |
| `PL_dB` | array | Path loss in dB |

---

## License

This project is released for academic and educational use. Feel free to use, modify, and share with attribution.
