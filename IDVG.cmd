File {
  Grid      = "n1_NMOS_fps.tdr"
  Parameter = "Silicon.par"
  Plot      = "IDVG.tdr"
  Current   = "IDVG.plt"
  Output    = "output.log"
}

Electrode {
  { Name="nsource"    Voltage=0.0 }
  { Name="ndrain"     Voltage=0.0 }
  # CRITICAL FIX: Explicitly set n+ polysilicon work function to fix gate potential & Vth
  { Name="ngate"      Voltage=0.0 WorkFunction=4.17 }
  { Name="nsubstrate" Voltage=0.0 }
}

Physics {Fermi}

Physics (Material= Silicon) {
  Mobility (
    HighFieldSaturation
  )
  Recombination(SRH)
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
}

Math {
  Extrapolate
  Derivatives
  RelErrControl
  Digits=5
  RHSmin=1e-10
  Notdamped=100
  Iterations=50
  DirectCurrent
  ExitOnFailure
}

Solve {
  # 1. Thermal Equilibrium Solution (0V on all contacts)[cite: 4]
  Coupled ( Iterations=100 LineSearchDamping=1e-8 ){ Poisson }
  Coupled { Poisson Electron Hole }
  Save ( FilePrefix="n@node@_init" )

  # ------------------------------------------------------------------
  # SECTION A: Linear Region Transfer Curve (Vd = 0.05V)
  # ------------------------------------------------------------------
  # Step A1: Ramp drain to VdLin = 0.05V
  Quasistationary( 
    InitialStep=1e-3 Increment=1.5 
    MinStep=1e-6 MaxStep=0.01 
    Goal { Name="ndrain" Voltage=0.05 } 
  ){ Coupled { Poisson Electron Hole } }
  Save ( FilePrefix="n@node@_VdLin" )

  # Step A2: Sweep gate voltage from 0V to 1.8V at Vd = 0.05V (True Linear Vth)
  NewCurrentPrefix="IdVg_Lin_" 
  Quasistationary( 
    DoZero 
    InitialStep=1e-2 Increment=1.2 
    MinStep=1e-8 MaxStep=0.02 
    Goal { Name="ngate" Voltage=1.8 } 
  ){ Coupled { Poisson Electron Hole } }

  # ------------------------------------------------------------------
  # SECTION B: Saturation Region Transfer Curve (Vd = 1.8V)
  # ------------------------------------------------------------------
  # Step B1: Reset to equilibrium and ramp drain to VdSat = 1.8V
  Load ( FilePrefix="n@node@_init" )
  Quasistationary( 
    InitialStep=1e-3 Increment=1.5 
    MinStep=1e-6 MaxStep=0.1 
    Goal { Name="ndrain" Voltage=1.8 } 
  ){ Coupled { Poisson Electron Hole } }
  Save ( FilePrefix="n@node@_VdSat" )

  # Step B2: Sweep gate voltage from 0V to 1.8V at Vd = 1.8V
  NewCurrentPrefix="IdVg_Sat_" 
  Quasistationary( 
    DoZero 
    InitialStep=1e-2 Increment=1.2 
    MinStep=1e-8 MaxStep=0.02 
    Goal { Name="ngate" Voltage=1.8 } 
  ){ Coupled { Poisson Electron Hole } }
}
