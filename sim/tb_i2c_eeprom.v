`timescale 1ns/1ns
module tb_i2c_eeprom();

wire        ds          ;
wire        oe          ;
wire        shcp        ;
wire        stcp        ;
wire        i2c_scl     ;
wire        i2c_sda     ;

reg         sys_clk     ;
reg         sys_rst_n   ;
reg         key_start   ;
reg         key_stop    ;


initial 
    begin
        sys_clk     =   1'b1;
        sys_rst_n   <=  1'b0;    
        key_start   <=  1'b1; 
        key_stop    <=  1'b1;
        #200
        sys_rst_n   <=  1'b1;
        #1000
        key_start   <=  1'b0; 
        key_stop    <=  1'b1;
        #400
        key_start   <=  1'b1; 
        key_stop    <=  1'b1;
        #200_000_000
        key_start   <=  1'b1; 
        key_stop    <=  1'b0;      
        #400
        key_start   <=  1'b1; 
        key_stop    <=  1'b1; 

    end

always #10 sys_clk = ~sys_clk;

defparam    i2c_eeprom_inst.CNT_MAX = 5;
defparam    i2c_eeprom_inst.i2c_rw_data_inst.CNT_WAIT_MAX = 1000;

i2c_eeprom i2c_eeprom_inst
(
    .sys_clk       (sys_clk),
    .sys_rst_n     (sys_rst_n),
    .key_start     (key_start),
    .key_stop      (key_stop),
    
    .ds            (ds     ),
    .oe            (oe     ),
    .shcp          (shcp   ),
    .stcp          (stcp   ),
    .i2c_scl       (i2c_scl),
    .i2c_sda       (i2c_sda)

);

M24LC64 M24LC64_inst
(
    .A0          (1'b1),    
    .A1          (1'b1),    
    .A2          (1'b0),    
    .WP          (1'b0),    
    .SDA         (i2c_sda),   
    .SCL         (i2c_scl),   
    .RESET       (~sys_rst_n)
);

endmodule

/*
    .A0          (1'b1),    
    .A1          (1'b1),    
    .A2          (1'b0),
*/