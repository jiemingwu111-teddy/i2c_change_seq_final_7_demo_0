module sign_segment( 
    sign,
    sign_seg
    );

    input sign;
    output [6:0] sign_seg;
    reg [6:0] sign_seg;
    
    always@(*) 
    begin
        case(sign)
            1'b1 : sign_seg =  7'b0111111;				
            //switch off 7 segment character when the bcd digit is not a decimal number.
            default : sign_seg = 7'b1111111; 
        endcase
    end

endmodule

