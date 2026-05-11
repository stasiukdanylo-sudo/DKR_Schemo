module ALB_Stasiuk(
    input  [3:0] R,
    input  [3:0] S,
    input  [1:0] I,
    input        CI,

    output reg [3:0] F,
    output reg CO,
    output reg VO,
    output reg NO,
    output reg ZO
);

reg [4:0] temp;
reg [3:0] Fraw;

wire [3:0] Fnorm;


//
// Нормалізація
//
assign Fnorm = (VO) ? (Fraw >> 1) : Fraw;

always @(*) begin

    CO = 0;
    VO = 0;
    Fraw = 0;
    temp = 0;

    case(I)

        // 00 -> XOR
        2'b00:
        begin
            Fraw = R ^ S;
        end

        // 01 -> ADD
        2'b01:
        begin
            temp = R + S + CI;

            Fraw = temp[3:0];
            CO   = temp[4];

            VO = (R[3] == S[3]) &&
                 (Fraw[3] != R[3]);
        end

        // 10 -> SUB
        2'b10:
        begin
            temp = R - S - 1 + CI;

            Fraw = temp[3:0];
            CO   = temp[4];

            VO = (R[3] != S[3]) &&
                 (Fraw[3] != R[3]);
        end

        // 11 -> AND
        2'b11:
        begin
            Fraw = R & S;
        end

    endcase

    //
    // Нормалізований результат
    //
    F = Fnorm;

    //
    // Flags
    //
    NO = F[3];

    if(F == 4'b0000)
        ZO = 1;
    else
        ZO = 0;

end

endmodule