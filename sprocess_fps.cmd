line x location= 0.0      spacing= 1.0<nm>  tag= SiTop        
line x location= 50.0<nm> spacing= 10.0<nm>                    
line x location= 0.5<um>  spacing= 50.0<nm> tag= SiBottom  

line y location= 0.0      spacing= 50.0<nm> tag= Mid        
line y location= 0.40<um> spacing= 50.0<nm>  tag= Right      

region Silicon xlo= SiTop xhi= SiBottom ylo= Mid yhi= Right

init concentration= 1.0e+15<cm-3> field= Phosphorus !DelayFullD

AdvancedCalibration

# p-well, anti-punchthrough & Vt adjustment implants
# --------------------------------------------------
# Tune against Fig. 1 channel concentration profile (~3e17 -> ~2e18 cm^-3)

implant  Boron  dose= @Dose_Well@<cm-2>     energy= @Energy_Well@<keV>     tilt= 0 rotation= 0  
implant  Boron  dose= @Dose_APT@<cm-2>      energy= @Energy_APT@<keV>      tilt= 0 rotation= 0  
implant  Boron  dose= @Dose_Vt@<cm-2>       energy= @Energy_Vt@<keV>       tilt= 0 rotation= 0  


# p-well: RTA of channel implants
# -------------------------------

diffuse temperature= @Temp_WellAnneal@<C> time= @Time_WellAnneal@<s>  

struct tdr= n@node@_NMOS1  ; # p-Well


# Gate oxidation
# --------------
# Target gate oxide thickness: 3 nm

diffuse temperature= @Temp_GateOx@<C> time= @Time_GateOx@<min> O2

struct tdr= n@node@_NMOS2 ; # GateOx

# Poly gate deposition
# --------------------

deposit material= {PolySilicon} type= anisotropic time= 1 rate= {0.18}

# Poly gate pattern/etch
# ----------------------

mask name= gate_mask left=-1 right= 90<nm>
etch material= {PolySilicon} type= anisotropic time= 1 rate= {0.2}   mask= gate_mask
etch material= {Oxide}       type= anisotropic time= 1 rate= {0.1}
struct tdr= n@node@_NMOS3 ; # PolyGate

# Poly reoxidation
# ----------------

diffuse temperature= @Temp_PolyReox@<C> time= @Time_PolyReox@<min>  O2
struct tdr= n@node@_NMOS4 ; # Poly Reox

# LDD implantation
# ----------------
# Group targets: G1: 8e18-8e16 | G2: 9e18-9e16 | G3: 1e19-1e17 | G4: 2e19-2e17 cm^-3
# Process variation LDD junction depths: Case 1 = 30 nm, Case 2 = 45 nm, Case 3 = 60 nm

refinebox Silicon min= {0.0 0.05} max= {0.1 0.12} xrefine= {0.01 0.01 0.01} yrefine= {0.01 0.01 0.01} add
grid remesh

implant Arsenic dose= @Dose_LDD@<cm-2>     energy= @Energy_LDD@<keV>     tilt= 0 rotation= 0  
diffuse temperature= @Temp_LDDAnneal@<C> time= @Time_LDDAnneal@<s> ; # Quick activation
struct tdr= n@node@_NMOS5 ; # LDD Implant

# Halo implantation: Quad HALO implants
# -------------------------------------

implant Boron dose= @Dose_Halo@<cm-2>     energy= @Energy_Halo@<keV>     tilt= 30<degree> rotation= 0            
implant Boron dose= @Dose_Halo@<cm-2>     energy= @Energy_Halo@<keV>     tilt= 30<degree> rotation= 90<degree>  
implant Boron dose= @Dose_Halo@<cm-2>     energy= @Energy_Halo@<keV>     tilt= 30<degree> rotation= 180<degree>  
implant Boron dose= @Dose_Halo@<cm-2>     energy= @Energy_Halo@<keV>     tilt= 30<degree> rotation= 270<degree>  

# RTA of LDD/HALO implants
# ------------------------

diffuse temperature= @Temp_HaloAnneal@<C> time= @Time_HaloAnneal@<s>
struct tdr= n@node@_NMOS6 ; # Halo RTA

# Nitride spacer
# --------------

deposit material= {Nitride} type= isotropic  time= 1 rate= {0.06}
etch    material= {Nitride} type= anisotropic time=1 rate= {0.084} isotropic.overetch= 0.01
etch    material= {Oxide}   type= anisotropic time= 1 rate= {0.01}
struct tdr= n@node@_NMOS7 ; # Spacer

# N+ implantation
# ---------------
# Target HDD: 1e20 - 1e18 cm^-3, HDD depth: 120 nm

refinebox Silicon min= {0.04 0.12} max= {0.18 0.4} xrefine= {0.01 0.01 0.01} yrefine= {0.05 0.05 0.05} add
grid remesh
implant Arsenic dose= @Dose_HDD@<cm-2>     energy= @Energy_HDD@<keV>     tilt= 7<degree> rotation= -90<degree>  

# N+ implantation & final RTA
# ---------------------------

diffuse temperature= @Temp_HDDAnneal@<C> time= @Time_HDDAnneal@<s>
struct tdr= n@node@_NMOS8 ; # S/D implants

# Contacts
# --------

deposit material= {Aluminum} type= isotropic time= 1 rate= {0.03}

mask name= contacts_mask left= 0.2<um> right= 1.0<um>
etch material= {Aluminum} type= anisotropic time= 1 rate= {0.25} mask= contacts_mask
etch material= {Aluminum} type= isotropic   time= 1 rate= {0.02} mask= contacts_mask

# Reflect
# -------
etch material = all type =cmp coord = -0.178

transform reflect left
contact name= nsource box Aluminum  xlo=-0.028 xhi=0.028 ylo=0.4 yhi=0.22
contact name= ndrain box Aluminum  xlo=-0.028 xhi=0.028 ylo=-0.4 yhi=-0.22
contact name= ngate box Polysilicon  xlo=-0.178 xhi=-0.178 ylo=-0.085 yhi=0.085
contact name= nsubstrate bottom
struct tdr= n@node@_NMOS ; # Final

# save final structure:
#  - 1D cross sections

SetPlxList   {BTotal NetActive}
WritePlx n@node@_NMOS_channel.plx  y=0.0 Silicon

SetPlxList   {AsTotal NetActive}
WritePlx n@node@_NMOS_ldd.plx y=0.1 Silicon

SetPlxList   {AsTotal BTotal NetActive}
WritePlx n@node@_NMOS_sd.plx y=0.39 Silicon
