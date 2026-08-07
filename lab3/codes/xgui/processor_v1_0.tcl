# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "AD_LINES" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DATA_LINES" -parent ${Page_0}


}

proc update_PARAM_VALUE.AD_LINES { PARAM_VALUE.AD_LINES } {
	# Procedure called to update AD_LINES when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.AD_LINES { PARAM_VALUE.AD_LINES } {
	# Procedure called to validate AD_LINES
	return true
}

proc update_PARAM_VALUE.DATA_LINES { PARAM_VALUE.DATA_LINES } {
	# Procedure called to update DATA_LINES when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DATA_LINES { PARAM_VALUE.DATA_LINES } {
	# Procedure called to validate DATA_LINES
	return true
}


proc update_MODELPARAM_VALUE.AD_LINES { MODELPARAM_VALUE.AD_LINES PARAM_VALUE.AD_LINES } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.AD_LINES}] ${MODELPARAM_VALUE.AD_LINES}
}

proc update_MODELPARAM_VALUE.DATA_LINES { MODELPARAM_VALUE.DATA_LINES PARAM_VALUE.DATA_LINES } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DATA_LINES}] ${MODELPARAM_VALUE.DATA_LINES}
}

