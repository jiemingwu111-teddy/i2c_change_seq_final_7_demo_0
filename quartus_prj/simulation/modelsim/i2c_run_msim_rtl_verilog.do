transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/temp_cal.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited/segment7.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited/move.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited/main_extend.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited/decoder.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited/cmp.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/show_limited/bin_to_bcd.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/bmp_ctrl.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/key_filter.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/i2c_eeprom.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/i2c_rw_data.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/rtl {C:/Users/User/Desktop/i2c_change_seq_final_7/rtl/i2c_ctrl.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/ip_core/fifo_data {C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/ip_core/fifo_data/fifo_data.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/ip_core/fifo_data_16bits {C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/ip_core/fifo_data_16bits/fifo_data_16bits.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/ip_core/sram_data {C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/ip_core/sram_data/sram_data.v}

vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/../sim {C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/../sim/tb_i2c_eeprom.v}
vlog -vlog01compat -work work +incdir+C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/../sim {C:/Users/User/Desktop/i2c_change_seq_final_7/quartus_prj/../sim/M24LC64.v}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cycloneiii_ver -L rtl_work -L work -voptargs="+acc"  tb_i2c_eeprom

add wave *
view structure
view signals
run 1 us
