# project name
name nmos
# execution graph
job 1   -post {  extract_vars "$nodedir" n1_fps.out 1; catch {os_cp "n1_mdr.cmd" "n1_msh.cmd"}; catch {os_cp "n1_mdr.bnd" "n1_msh.bnd"} }  -o n1_fps "sprocess -u n1_fps.cmd"
check sprocess_fps.cmd 1796050979
check global_tooldb 1643313649
check gtree.dat 1796447537
# included files
