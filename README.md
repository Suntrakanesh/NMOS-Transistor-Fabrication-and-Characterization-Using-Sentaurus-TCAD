# 180 nm NMOS Transistor Fabrication & Characterization (Sentaurus TCAD)

## 📋 Overview

This repository provides a complete **Synopsys Sentaurus TCAD** workflow—including process simulation decks, device simulation scripts, mesh/structure files (`.tdr`), 1D doping profiles (`.plx`), and electrical characterization curves (`.plt`)—for a $180\text{ nm}$ **n-channel MOSFET**.

Designed as an open learning and reference resource, this project demonstrates end-to-end semiconductor process and device modeling. It specifically investigates how varying **Lightly Doped Drain (LDD)** junction depths ($30\text{ nm}$, $45\text{ nm}$, and $60\text{ nm}$) impacts DC electrical performance, short-channel effects, and high-field impact ionization.

<p align="center">
  <img src="images/nmos_structure_net_active.png" alt="2D NMOS Structure and Net Active Doping Contour" width="700"/>
  <br>
  <em>2D Sentaurus Process structure showing gate stack, spacers, LDD extensions, HDD source/drain junctions, and Net Active doping concentration.</em>
</p>

## 🔬 Process Simulation & Device Specifications

The $180\text{ nm}$ NMOS device is fabricated in **Sentaurus Process** (`sprocess_fps.cmd`) starting from a Phosphorus-doped substrate ($1.0 \times 10^{15}\text{ cm}^{-3}$):

* **Channel & Well Implantation (Boron):**
  * **Well Implant:** $1.08 \times 10^{14}\text{ cm}^{-2}$ @ $200\text{ keV}$
  * **Anti-Punchthrough (APT):** $5.3 \times 10^{13}\text{ cm}^{-2}$ @ $80\text{ keV}$
  * $V_t$ **Adjust Implant:** $4.0 \times 10^{13}\text{ cm}^{-2}$ @ $25\text{ keV}$
* **Gate Stack:** $3\text{ nm}$ gate oxide grown at $850^\circ\text{C}$ ($10\text{ mins}$), followed by poly-Si gate oxidation at $900^\circ\text{C}$ ($10\text{ mins}$).
* **LDD Implantation (Arsenic):** Fixed dose of $0.227 \times 10^{14}\text{ cm}^{-2}$ evaluated across three implant energies ($10\text{ keV}$, $32\text{ keV}$, and $50\text{ keV}$) to achieve target concentrations ($10^{17}\text{–}10^{19}\text{ cm}^{-3}$) and junction depths of $30\text{ nm}$, $45\text{ nm}$, and $60\text{ nm}$.
* **Source/Drain HDD Implantation (Arsenic):** $0.625 \times 10^{15}\text{ cm}^{-2}$ @ $55.71\text{ keV}$ ($7^\circ$ tilt, $-90^\circ$ rotation) for a $120\text{ nm}$ junction depth ($10^{18}\text{–}10^{20}\text{ cm}^{-3}$).
* **Thermal Budget:** Rapid Thermal Annealing (RTA) at $1050^\circ\text{C}$ ($10\text{ s}$ well, $0.1\text{ s}$ LDD activation, $5\text{ s}$ halo RTA, $10\text{ s}$ HDD RTA).

### 1D Doping Profiles (`.plx`)

| Channel & Source/Drain Profiles | LDD Junction Depth Splits ($30\text{ nm}$, $45\text{ nm}$, $60\text{ nm}$) |
| :---: | :---: |
| ![Boron Channel Profile](images/boron_channel_profile.png)<br>*Channel Boron Concentration Profile* | ![LDD 30nm Profile](images/ldd_profile_30nm.png)<br>*$30\text{ nm}$ LDD Depth ($10\text{ keV}$)* |
| ![LDD Doping Profile](images/ldd_doping_profile.png)<br>*Arsenic LDD Doping Profile* | ![LDD 45nm Profile](images/ldd_profile_45nm.png)<br>*$45\text{ nm}$ LDD Depth ($32\text{ keV}$)* |
| ![HDD Doping Profile](images/hdd_doping_profile.png)<br>*Source/Drain HDD Profile ($120\text{ nm}$ Depth)* | ![LDD 60nm Profile](images/ldd_profile_60nm.png)<br>*$60\text{ nm}$ LDD Depth ($50\text{ keV}$)* |

## 📊 Simulation Results & Device Physics

### DC Electrical & High-Field Impact Ionization Summary

| Parameter | $30\text{ nm}$ LDD ($10\text{ keV}$) | $45\text{ nm}$ LDD ($32\text{ keV}$) | $60\text{ nm}$ LDD ($50\text{ keV}$) | Physical Mechanism |
| :--- | :---: | :---: | :---: | :--- |
| **Threshold Voltage ($V_{th}$)** | $0.5500\text{ V}$ | $0.5099\text{ V}$ | $0.4643\text{ V}$ | Decreases due to charge sharing / short-channel effects |
| **On-Current ($I_{on}$)** | $0.3605\text{ mA}$ | $0.3388\text{ mA}$ | $0.2789\text{ mA}$ | Decreases due to dopant dilution & higher LDD series resistance |
| **Off-Current ($I_{off}$)** | $3.01 \times 10^{-11}\text{ A}$ | $4.39 \times 10^{-11}\text{ A}$ | $4.63 \times 10^{-11}\text{ A}$ | Increases due to lower $V_{th}$ and enhanced DIBL |
| **Transconductance ($G_m$)** | $0.2983\text{ mA/V}$ | $0.2914\text{ mA/V}$ | $0.2352\text{ mA/V}$ | Decreases with degraded effective mobility & series resistance |
| **Output Resistance ($R_{out}$)** | $100\text{ k}\Omega$ | $105\text{ k}\Omega$ | $120\text{ k}\Omega$ | Increases as graded junctions soften drain-edge electric fields |
| **Peak Electric Field** | $3.227 \times 10^6\text{ V/cm}$ | $3.127 \times 10^6\text{ V/cm}$ | $2.918 \times 10^6\text{ V/cm}$ | $\sim 9.6\%$ reduction in peak lateral field at deeper LDD |
| **Peak Impact Ionization** | $1.097 \times 10^{31}\text{ cm}^{-3}\text{s}^{-1}$ | $1.514 \times 10^{30}\text{ cm}^{-3}\text{s}^{-1}$ | $2.566 \times 10^{29}\text{ cm}^{-3}\text{s}^{-1}$ | Exponential suppression of hot-carrier generation |

### DC Transfer & Output Characteristics

| Linear $I_D\text{–}V_G$ Characteristics | Subthreshold $\log(I_D)\text{–}V_G$ Characteristics | Output $I_D\text{–}V_D$ ($V_G = 1.8\text{ V}$) |
| :---: | :---: | :---: |
| ![Id-Vg Linear Plot](images/id_vg_linear.png) | ![Log Id-Vg Subthreshold Swing](images/id_vg_log.png) | ![Id-Vd Output Plot](images/id_vd_output.png) |

### High-Field Electric Field & Impact Ionization Analysis

| LDD Depth | $I_D\text{–}V_D$ Impact Ionization Lift, Electric Field & Generation Contours |
| :---: | :---: |
| **$30\text{ nm}$ LDD** | ![30nm Impact Ionization Analysis](images/impact_ionization_30nm.png) |
| **$45\text{ nm}$ LDD** | ![45nm Impact Ionization Analysis](images/impact_ionization_45nm.png) |
| **$60\text{ nm}$ LDD** | ![60nm Impact Ionization Analysis](images/impact_ionization_60nm.png) |

### Key Takeaways for Learners

* **$V_{th}$ Roll-Off & Subthreshold Leakage:** Raising LDD implant energy at a fixed dose drives dopants deeper and further laterally under the gate edge, increasing bulk charge sharing and Drain-Induced Barrier Lowering (DIBL).
* **Drive Current ($I_{on}$) & Transconductance ($G_m$):** Spreading a constant implant dose across a deeper $60\text{ nm}$ junction dilutes local carrier concentration in the LDD extension, increasing parasitic series resistance and reducing peak drive current.
* **Impact Ionization & Reliability:** Deeper, graded LDD junctions distribute the drain depletion potential more gradually. Because impact ionization depends exponentially on the electric field, a $\sim 9.6\%$ reduction in peak electric field reduces peak carrier generation by nearly **two orders of magnitude**, mitigating hot-carrier degradation and parasitic BJT snapback risk.

## 📂 Repository File Inventory

The files in this repository correspond directly to the **Sentaurus Workbench (SWB)** project workspace:

### 1. Command Scripts & Parameter Files
* `sprocess_fps.cmd` / `n1_fps.cmd` / `pp1_fps.cmd` — Sentaurus Process command decks defining etching, deposition, implantation, and thermal annealing steps.
* `IDVG.cmd` — Sentaurus Device command deck for $I_D\text{–}V_G$ transfer characteristics (linear and saturation regimes).
* `IDVD.cmd` — Sentaurus Device command deck for $I_D\text{–}V_D$ output characteristics.
* `IDVG_impact_ionization.cmd` / `IDVD_impact_ionization.cmd` — Device simulation decks incorporating avalanche / impact ionization generation models.
* `Silicon.par` — Material parameter file for Silicon.

### 2. Device Structures & Step-by-Step Meshes (`.tdr`)
* `n1_NMOS1_fps.tdr` through `n1_NMOS8_fps.tdr` (and `n@node@_NMOS1_fps.tdr` – `n@node@_NMOS8_fps.tdr`) — Intermediate fabrication stage structure files.
* `n1_NMOS_fps_30nm.tdr`, `n1_NMOS_fps_45nm.tdr`, `n1_NMOS_fps_60nm.tdr` — Final fabricated NMOS device meshes for $30\text{ nm}$, $45\text{ nm}$, and $60\text{ nm}$ LDD depths.
* `n@node@_NMOS_fps.tdr`, `IDVG.tdr`, `IDVG_min_des.tdr` — Device simulation output structures containing internal electric field, carrier density, and impact ionization contours.

### 3. Doping Profiles (`.plx`) & Electrical Curves (`.plt`)
* **1D Doping Profiles:**
  * `n1_NMOS_channel.plx` / `n@node@_NMOS_channel.plx` (Channel Boron profile)
  * `n1_NMOS_ldd.plx` / `n@node@_NMOS_ldd.plx` (LDD Arsenic profile)
  * `n1_NMOS_sd.plx` / `n@node@_NMOS_sd.plx` (Source/Drain HDD profile)
* **$I_D\text{–}V_G$ Transfer Plots:**
  * `IDVG.plt`, `IdVg_IDVG.plt`, `IdVg_Lin_IDVG.plt`
  * `IdVg_Sat_IDVG_30nm.plt`, `IdVg_Sat_IDVG_45nm.plt`, `IdVg_Sat_IDVG_60nm.plt`
* **$I_D\text{–}V_D$ Output Plots:**
  * `IdVd_Lin_IDVG.plt`, `IdVd_Sat_IDVG.plt`, `IdVd_Vg1p8_IDVG.plt`
  * `IdVd_Vg1p8_IDVG_30nm.plt`, `IdVd_Vg1p8_IDVG_45nm.plt`, `IdVd_Vg1p8_IDVG_60nm.plt`

### 4. Sentaurus Workbench (SWB) Metadata, Logs & Saved States
* **SWB Project Files:** `gtree.dat`, `gtree.dat.backup`, `gscens.dat`, `gvars.dat`, `gcomments.dat`, `gexec.cmd`, `gbookmarks_mtech53.T-2022.03-SP2`, `SWB_layout2_mtech53.T-2022.03-SP2`
* **Simulation Logs & Status:** `glog.txt`, `gsummary.txt`, `gsub.err`, `n1_fps.job`, `n1_fps.out`, `n1_fps.sta`, `n1_fps.err`, `n1_local.err`, `sprocess_fps.log`, `sprocess_fps.prf`, `output.log_des.log`, `SVisualTcl.log`, `SVisualTcl.log.BAK`
* **Saved Bias States:** `n@node@_init_des.sav`, `n@node@_init_circuit_des.sav`, `n@node@_VdLin_des.sav`, `n@node@_VdLin_circuit_des.sav`, `n@node@_VdSat_des.sav`, `n@node@_VdSat_circuit_des.sav`, `n@node@_Vg1p8_des.sav`, `n@node@_Vg1p8_circuit_des.sav`

## 🛠️ How to Explore & Reproduce

1. **Open in Sentaurus Workbench (`swb`):** Load the directory directly in SWB to view the parameterized workflow (`gtree.dat`) and run new LDD energy/dose splits.
2. **Inspect 2D Structures in Sentaurus Visual (`svisual`):** Open any `.tdr` file (e.g., `n1_NMOS_fps_60nm.tdr` or `IDVG.tdr`) to visualize net active doping profiles, electric field contours, and impact ionization rates.
3. **Compare Electrical Curves:** Load `IdVg_Sat_IDVG_*.plt` and `IdVd_Vg1p8_IDVG_*.plt` in `svisual` to overlay $I_D\text{–}V_G$ and $I_D\text{–}V_D$ characteristics across the $30\text{ nm}$, $45\text{ nm}$, and $60\text{ nm}$ LDD splits.
