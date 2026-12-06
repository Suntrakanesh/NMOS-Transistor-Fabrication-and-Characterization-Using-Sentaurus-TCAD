line x location= 0.0      spacing= 1.0<nm>  tag= SiTop        
line x location= 50.0<nm> spacing= 10.0<nm>                    
line x location= 0.5<um>  spacing= 50.0<nm> tag= SiBottom  

line y location= 0.0      spacing= 50.0<nm> tag= Mid        
line y location= 0.40<um> spacing= 50.0<nm>  tag= Right      

region Silicon xlo= SiTop xhi= SiBottom ylo= Mid yhi= Right

init concentration= 1.0e+15<cm-3> field= Phosphorus !DelayFullD

AdvancedCalibration


implant  Boron  dose= 1.08e14<cm-2>     energy= 200<keV>     tilt= 0 rotation= 0  
implant  Boron  dose= 5.3e13<cm-2>      energy= 80<keV>      tilt= 0 rotation= 0  
implant  Boron  dose= 4e13<cm-2>       energy= 25<keV>       tilt= 0 rotation= 0  



diffuse temperature= 1050<C> time= 10<s>  

struct tdr= n1_NMOS1  ; # p-Well



diffuse temperature= 850<C> time= 10<min> O2

struct tdr= n1_NMOS2 ; # GateOx


deposit material= {PolySilicon} type= anisotropic time= 1 rate= {0.18}


mask name= gate_mask left=-1 right= 90<nm>
etch material= {PolySilicon} type= anisotropic time= 1 rate= {0.2}   mask= gate_mask
etch material= {Oxide}       type= anisotropic time= 1 rate= {0.1}
struct tdr= n1_NMOS3 ; # PolyGate


diffuse temperature= 900<C> time= 10<min>  O2
struct tdr= n1_NMOS4 ; # Poly Reox


refinebox Silicon min= {0.0 0.05} max= {0.1 0.12} xrefine= {0.01 0.01 0.01} yrefine= {0.01 0.01 0.01} add
grid remesh

implant Arsenic dose= 0.227e14<cm-2>     energy= 10<keV>     tilt= 0 rotation= 0  
diffuse temperature= 1050<C> time= 0.1<s> ; # Quick activation
struct tdr= n1_NMOS5 ; # LDD Implant


implant Boron dose= 0.25e13<cm-2>     energy= 20<keV>     tilt= 30<degree> rotation= 0            
implant Boron dose= 0.25e13<cm-2>     energy= 20<keV>     tilt= 30<degree> rotation= 90<degree>  
implant Boron dose= 0.25e13<cm-2>     energy= 20<keV>     tilt= 30<degree> rotation= 180<degree>  
implant Boron dose= 0.25e13<cm-2>     energy= 20<keV>     tilt= 30<degree> rotation= 270<degree>  


diffuse temperature= 1050<C> time= 5<s>
struct tdr= n1_NMOS6 ; # Halo RTA


deposit material= {Nitride} type= isotropic  time= 1 rate= {0.06}
etch    material= {Nitride} type= anisotropic time=1 rate= {0.084} isotropic.overetch= 0.01
etch    material= {Oxide}   type= anisotropic time= 1 rate= {0.01}
struct tdr= n1_NMOS7 ; # Spacer


refinebox Silicon min= {0.04 0.12} max= {0.18 0.4} xrefine= {0.01 0.01 0.01} yrefine= {0.05 0.05 0.05} add
grid remesh
implant Arsenic dose= 0.625e15<cm-2>     energy= 55.71<keV>     tilt= 7<degree> rotation= -90<degree>  


diffuse temperature= 1050<C> time= 10<s>
struct tdr= n1_NMOS8 ; # S/D implants


deposit material= {Aluminum} type= isotropic time= 1 rate= {0.03}

mask name= contacts_mask left= 0.2<um> right= 1.0<um>
etch material= {Aluminum} type= anisotropic time= 1 rate= {0.25} mask= contacts_mask
etch material= {Aluminum} type= isotropic   time= 1 rate= {0.02} mask= contacts_mask

etch material = all type =cmp coord = -0.178

transform reflect left
contact name= nsource box Aluminum  xlo=-0.028 xhi=0.028 ylo=0.4 yhi=0.22
contact name= ndrain box Aluminum  xlo=-0.028 xhi=0.028 ylo=-0.4 yhi=-0.22
contact name= ngate box Polysilicon  xlo=-0.178 xhi=-0.178 ylo=-0.085 yhi=0.085
contact name= nsubstrate bottom
struct tdr= n1_NMOS ; # Final


SetPlxList   {BTotal NetActive}
WritePlx n1_NMOS_channel.plx  y=0.0 Silicon

SetPlxList   {AsTotal NetActive}
WritePlx n1_NMOS_ldd.plx y=0.1 Silicon

SetPlxList   {AsTotal BTotal NetActive}
WritePlx n1_NMOS_sd.plx y=0.39 Silicon

