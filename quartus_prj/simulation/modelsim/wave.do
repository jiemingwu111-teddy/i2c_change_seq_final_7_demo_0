onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/ds
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/oe
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/shcp
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/stcp
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/i2c_scl
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/i2c_sda
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/sys_clk
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/sys_rst_n
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/key_wr
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/Group1 -group {Region: sim:/tb_i2c_eeprom} /tb_i2c_eeprom/key_rd
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/sys_clk
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/sys_rst_n
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/write
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/read
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/rd_data
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/i2c_end
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/i2c_clk
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/i2c_start
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/wr_en
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/byte_addr
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/wr_data
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/rd_en
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/fifo_data
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/data_num
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/wr_valid
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/cnt_wr
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/rd_valid
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/cnt_rd
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/cnt_start
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/cnt_wr_num
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/cnt_rd_num
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/fifo_rd_valid
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/fifo_rd_en
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/cnt_wait
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_rw_data_inst/cnt_rd_fifo_num
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/sys_clk
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/sys_rst_n
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/i2c_start
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/wr_en
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/byte_addr
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/wr_data
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/rd_en
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/addr_num
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/i2c_scl
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/i2c_sda
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/rd_data
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/i2c_end
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/i2c_clk
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/sda_in
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/sda_en
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/cnt_clk
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/state
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/cnt_i2c_clk
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/cnt_i2c_clk_en
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/cnt_bit
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/sda_out
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/ack
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst} /tb_i2c_eeprom/i2c_eeprom_inst/i2c_ctrl_inst/rd_data_reg
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/M24LC64_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/M24LC64_inst} /tb_i2c_eeprom/M24LC64_inst/A0
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/M24LC64_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/M24LC64_inst} /tb_i2c_eeprom/M24LC64_inst/A1
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/M24LC64_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/M24LC64_inst} /tb_i2c_eeprom/M24LC64_inst/A2
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/M24LC64_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/M24LC64_inst} /tb_i2c_eeprom/M24LC64_inst/WP
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/M24LC64_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/M24LC64_inst} /tb_i2c_eeprom/M24LC64_inst/SDA
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/M24LC64_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/M24LC64_inst} /tb_i2c_eeprom/M24LC64_inst/SCL
add wave -noupdate -expand -label sim:/tb_i2c_eeprom/M24LC64_inst/Group1 -group {Region: sim:/tb_i2c_eeprom/M24LC64_inst} /tb_i2c_eeprom/M24LC64_inst/RESET
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {135262021583 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {14257308200 ps} {261649152200 ps}
