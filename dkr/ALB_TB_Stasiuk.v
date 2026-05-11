`timescale 1ns/1ps

module tb_ALB_Stasiuk;

reg  [3:0] R;
reg  [3:0] S;
reg  [1:0] I;
reg        CI;

wire [3:0] F;
wire CO;
wire VO;
wire NO;
wire ZO;

ALB_Stasiuk uut (
    .R(R),
    .S(S),
    .I(I),
    .CI(CI),
    .F(F),
    .CO(CO),
    .VO(VO),
    .NO(NO),
    .ZO(ZO)
);

initial begin

    R  = 4'b0101;
    S  = 4'b0011;
    I  = 2'b00;
    CI = 0;

    #10;

    R  = 4'b0101;
    S  = 4'b0011;
    I  = 2'b01;
    CI = 0;

    #10;

    R  = 4'b0110;
    S  = 4'b0011;
    I  = 2'b10;
    CI = 1;

    #10;

    R  = 4'b1100;
    S  = 4'b1010;
    I  = 2'b11;
    CI = 0;

    #10;

    $stop;

end

endmodule