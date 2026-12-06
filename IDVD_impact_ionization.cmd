File {
  Grid      = "n1_NMOS_fps_60nm.tdr"
  Parameter = "Silicon.par"
  Plot      = "IDVG.tdr"
  Current   = "IDVG.plt"
  Output    = "output.log"
}

Electrode {
  { Name="nsource"    Voltage=0.0 }
  { Name="ndrain"     Voltage=0.0 }
  # Explicitly set n+ polysilicon work function to fix gate potential & Vth
  { Name="ngate"      Voltage=0.0 WorkFunction=4.17 }
  { Name="nsubstrate" Voltage=0.0 }
}

Physics {Fermi}

Physics (Material= Silicon) {
  Mobility (
    HighFieldSaturation
  )
  Recombination(
    SRH
    Avalanche ( Okuto EParallel )
  )
  EffectiveIntrinsicDensity(OldSlotboom)
}

Plot {
  eDensity hDensity
  TotalCurrent/Vector eCurrent/Vector hCurrent/Vector
  eMobility hMobility
  eVelocity hVelocity
  ElectricField/Vector Potential SpaceCharge
  Doping DonorConcentration AcceptorConcentration
  ConductionBand ValenceBand
  # Added for impact ionization analysis
  AvalancheGeneration eAvalanche hAvalanche
}

Math {
  Derivatives
  RelErrControl
  Digits=5
  RHSmin=1e-10
  Notdamped=20
  Iterations=100
  ExitOnFailure
  RefDens_eEParallel_ElectricField_Aval = 1e14
  RefDens_hEParallel_ElectricField_Aval = 1e14
  # Keep commented so impact ionization couples into the solution
  # AvalPostProcessing
}

Solve {
  # 1. Thermal Equilibrium Solution (0V on all contacts)
  Coupled ( Iterations=100 LineSearchDamping=1e-8 ){ Poisson }
  Coupled ( Iterations=100 LineSearchDamping=1e-4 ){ Poisson Electron Hole }
  Save ( FilePrefix="n@node@_init" )

  # ------------------------------------------------------------------
  # SECTION A: Linear Region Transfer Curve (Vd = 0.05V)
  # ------------------------------------------------------------------
  # Step A1: Ramp drain to VdLin = 0.05V
  Quasistationary(
    InitialStep=1e-4 Increment=1.3
    MinStep=1e-9 MaxStep=0.005
    Goal { Name="ndrain" Voltage=0.05 }
  ){ Coupled ( Iterations=100 LineSearchDamping=1e-4 ){ Poisson Electron Hole } }
  Save ( FilePrefix="n@node@_VdLin" )

  # Step A2: Sweep gate voltage from 0V to 1.8V at Vd = 0.05V (True Linear Vth)
  NewCurrentPrefix="IdVd_Lin_"
  Quasistationary(
    DoZero
    InitialStep=1e-4 Increment=1.2
    MinStep=1e-9 MaxStep=0.005
    Goal { Name="ngate" Voltage=1.8 }
  ){ Coupled ( Iterations=100 LineSearchDamping=1e-4 ){ Poisson Electron Hole } }

  # ------------------------------------------------------------------
  # SECTION B: Output Curve at Vg = 1.8V (Vd = 0V to 1.8V)
  # ------------------------------------------------------------------
  # Step B1: Reset to equilibrium and ramp gate to Vg = 1.8V
  Load ( FilePrefix="n@node@_init" )
  Quasistationary(
    InitialStep=1e-4 Increment=1.3
    MinStep=1e-9 MaxStep=0.005
    Goal { Name="ngate" Voltage=1.8 }
  ){ Coupled ( Iterations=100 LineSearchDamping=1e-4 ){ Poisson Electron Hole } }
  Save ( FilePrefix="n@node@_Vg1p8" )

  # Step B2: Sweep drain voltage from 0V to 1.8V at Vg = 1.8V
  NewCurrentPrefix="IdVd_Vg1p8_"
  Quasistationary(
    DoZero
    InitialStep=1e-4 Increment=1.2
    MinStep=1e-9 MaxStep=0.005
    Goal { Name="ndrain" Voltage=1.8 }
  ){ Coupled ( Iterations=100 LineSearchDamping=1e-4 ){ Poisson Electron Hole } }
}
