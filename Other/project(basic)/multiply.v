module unsigned_multiplier (
    input  [7:0] A,    // 第一个乘数
    input  [7:0] B,    // 第二个乘数
    output [15:0] Product // 输出乘积
);

    reg [15:0] result;
    reg [15:0] multiplicand;
    reg [7:0] multiplier;
    integer i;

    always @(*) begin
        result = 16'b0;
        multiplicand = {8'b0, A}; // 扩展 A 为 16 位
        multiplier = B;

        for (i = 0; i < 8; i = i + 1) begin
            if (multiplier[0] == 1'b1) begin
                result = result + multiplicand;
            end
            multiplicand = multiplicand << 1;
            multiplier = multiplier >> 1;
        end
    end

    assign Product = result;

endmodule
