/////////////////////////////////////////////////////////////////////////////////
//
// Create Date: 11/2026
// Module Name: h3_hash
// Description: Carter and Wegman's H3 hash.
// 
// Dependencies: None.
// 
//////////////////////////////////////////////////////////////////////////////////

module h3_hash #(
    parameter integer ADDR_WIDTH  = 64,
    parameter integer HASH_NUMBER = 0
) (
    input  wire [ADDR_WIDTH-1:0] addr,
    output wire [29:0]           hash
);
    localparam integer W = (ADDR_WIDTH < 64) ? ADDR_WIDTH : 64;

    wire [29:0] rom [0:63];

    assign rom[0]  = 30'd33268410;   assign rom[1]  = 30'd628677802;
    assign rom[2]  = 30'd599747653;  assign rom[3]  = 30'd215495230;
    assign rom[4]  = 30'd93868534;   assign rom[5]  = 30'd1002047931;
    assign rom[6]  = 30'd278507126;  assign rom[7]  = 30'd219227366;
    assign rom[8]  = 30'd52837162;   assign rom[9]  = 30'd650860353;
    assign rom[10] = 30'd586637493;  assign rom[11] = 30'd102904663;
    assign rom[12] = 30'd683968868;  assign rom[13] = 30'd475612146;
    assign rom[14] = 30'd71277086;   assign rom[15] = 30'd401893602;
    assign rom[16] = 30'd267472014;  assign rom[17] = 30'd993077283;
    assign rom[18] = 30'd675919719;  assign rom[19] = 30'd943076868;
    assign rom[20] = 30'd688992674;  assign rom[21] = 30'd857265418;
    assign rom[22] = 30'd467105652;  assign rom[23] = 30'd1053491323;
    assign rom[24] = 30'd103033901;  assign rom[25] = 30'd566379913;
    assign rom[26] = 30'd585882743;  assign rom[27] = 30'd305310710;
    assign rom[28] = 30'd398146324;  assign rom[29] = 30'd69463153;
    assign rom[30] = 30'd584984279;  assign rom[31] = 30'd898051466;
    assign rom[32] = 30'd156038300;  assign rom[33] = 30'd184168473;
    assign rom[34] = 30'd73065106;   assign rom[35] = 30'd884775648;
    assign rom[36] = 30'd143850006;  assign rom[37] = 30'd950032043;
    assign rom[38] = 30'd552695074;  assign rom[39] = 30'd1034695843;
    assign rom[40] = 30'd129380164;  assign rom[41] = 30'd51850866;
    assign rom[42] = 30'd408185106;  assign rom[43] = 30'd443231195;
    assign rom[44] = 30'd430990623;  assign rom[45] = 30'd452042227;
    assign rom[46] = 30'd404750944;  assign rom[47] = 30'd974245177;
    assign rom[48] = 30'd719581124;  assign rom[49] = 30'd1032766252;
    assign rom[50] = 30'd174997730;  assign rom[51] = 30'd803856182;
    assign rom[52] = 30'd401650013;  assign rom[53] = 30'd487732740;
    assign rom[54] = 30'd41404232;   assign rom[55] = 30'd603906768;
    assign rom[56] = 30'd399767123;  assign rom[57] = 30'd851245024;
    assign rom[58] = 30'd853872755;  assign rom[59] = 30'd411151284;
    assign rom[60] = 30'd271430986;  assign rom[61] = 30'd368215982;
    assign rom[62] = 30'd1039172162; assign rom[63] = 30'd515190336;

    reg [29:0] result;
    integer i;
    always @(*) begin
        result = 30'b0;
        for (i = 0; i < W; i = i + 1) begin
            if (addr[i])
                result = result ^ rom[i];
        end
    end

    assign hash = result;

endmodule // h3_hash
