module segment7( 
    bcd,
    seg
    );

    input [3:0] bcd;
    output [6:0] seg;
    reg [6:0] seg;
    
    always@(*) 
    begin
        case(bcd)
            4'b0000 : seg =  7'b1000000;
            4'b0001 : seg =  7'b1111001;
            4'b0010 : seg =  7'b0100100;
            4'b0011 : seg =  7'b0110000;
            4'b0100 : seg =  7'b0011001;
            4'b0101 : seg =  7'b0010010;
            4'b0110 : seg =  7'b0000010;
            4'b0111 : seg =  7'b1111000;
            4'b1000 : seg =  7'b0000000;
            4'b1001 : seg =  7'b0010000;
				
				/*7'b0000001;
				7'b1001111;
				7'b0010010;
				7'b0000110;
				7'b1001100;
				7'b0100100;
				7'b0100000;
				7'b0001111;
				7'b0000000;
				7'b0000100;*/
				
            //switch off 7 segment character when the bcd digit is not a decimal number.
            default : seg = 7'b1111111; 
        endcase
    end

endmodule

