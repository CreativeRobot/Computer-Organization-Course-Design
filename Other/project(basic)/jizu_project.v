module array_multiplier (
    input A0, A1, A2, A3, A4, A5, A6, A7,  // 8 个输入 A
    input B0, B1, B2, B3, B4, B5, B6, B7,  // 8 个输入 B
    output C0, C1, C2, C3, C4, C5, C6, C7, // 8 个输出 C (低 8 位)
    output C8, C9, C10, C11, C12, C13, C14, C15 // 8 个输出 C (高 8 位)
);

    // 部分积的 8x8 矩阵
    wire P0, P1, P2, P3, P4, P5, P6, P7;  // A[0] 和 B[0-7] 乘积
    wire P8, P9, P10, P11, P12, P13, P14, P15;  // A[1] 和 B[0-7] 乘积
    wire P16, P17, P18, P19, P20, P21, P22, P23;  // A[2] 和 B[0-7] 乘积
    wire P24, P25, P26, P27, P28, P29, P30, P31;  // A[3] 和 B[0-7] 乘积
    wire P32, P33, P34, P35, P36, P37, P38, P39;  // A[4] 和 B[0-7] 乘积
    wire P40, P41, P42, P43, P44, P45, P46, P47;  // A[5] 和 B[0-7] 乘积
    wire P48, P49, P50, P51, P52, P53, P54, P55;  // A[6] 和 B[0-7] 乘积
    wire P56, P57, P58, P59, P60, P61, P62, P63;  // A[7] 和 B[0-7] 乘积

    // 生成部分积
    assign P0 = A0 & B0; assign P1 = A0 & B1; assign P2 = A0 & B2; assign P3 = A0 & B3;
    assign P4 = A0 & B4; assign P5 = A0 & B5; assign P6 = A0 & B6; assign P7 = A0 & B7;
    assign P8 = A1 & B0; assign P9 = A1 & B1; assign P10 = A1 & B2; assign P11 = A1 & B3;
    assign P12 = A1 & B4; assign P13 = A1 & B5; assign P14 = A1 & B6; assign P15 = A1 & B7;
    assign P16 = A2 & B0; assign P17 = A2 & B1; assign P18 = A2 & B2; assign P19 = A2 & B3;
    assign P20 = A2 & B4; assign P21 = A2 & B5; assign P22 = A2 & B6; assign P23 = A2 & B7;
    assign P24 = A3 & B0; assign P25 = A3 & B1; assign P26 = A3 & B2; assign P27 = A3 & B3;
    assign P28 = A3 & B4; assign P29 = A3 & B5; assign P30 = A3 & B6; assign P31 = A3 & B7;
    assign P32 = A4 & B0; assign P33 = A4 & B1; assign P34 = A4 & B2; assign P35 = A4 & B3;
    assign P36 = A4 & B4; assign P37 = A4 & B5; assign P38 = A4 & B6; assign P39 = A4 & B7;
    assign P40 = A5 & B0; assign P41 = A5 & B1; assign P42 = A5 & B2; assign P43 = A5 & B3;
    assign P44 = A5 & B4; assign P45 = A5 & B5; assign P46 = A5 & B6; assign P47 = A5 & B7;
    assign P48 = A6 & B0; assign P49 = A6 & B1; assign P50 = A6 & B2; assign P51 = A6 & B3;
    assign P52 = A6 & B4; assign P53 = A6 & B5; assign P54 = A6 & B6; assign P55 = A6 & B7;
    assign P56 = A7 & B0; assign P57 = A7 & B1; assign P58 = A7 & B2; assign P59 = A7 & B3;
    assign P60 = A7 & B4; assign P61 = A7 & B5; assign P62 = A7 & B6; assign P63 = A7 & B7;

    // 部分积求和，进行移位
    wire [15:0] sum[7:0];  // 生成中间的部分积加法

    assign sum[0] = {8'b0, P0, P1, P2, P3, P4, P5, P6}; 
    assign sum[1] = {7'b0, P8, P9, P10, P11, P12, P13, P14};  
    assign sum[2] = {6'b0, P16, P17, P18, P19, P20, P21, P22};  
    assign sum[3] = {5'b0, P24, P25, P26, P27, P28, P29, P30};  
    assign sum[4] = {4'b0, P32, P33, P34, P35, P36, P37, P38};  
    assign sum[5] = {3'b0, P40, P41, P42, P43, P44, P45, P46};  
    assign sum[6] = {2'b0, P48, P49, P50, P51, P52, P53, P54};  
    assign sum[7] = {1'b0, P56, P57, P58, P59, P60, P61, P62};

    // 部分积相加
    wire [15:0] temp_sum1, temp_sum2, temp_sum3, temp_sum4, temp_sum5, temp_sum6;

    assign temp_sum1 = sum[0] + sum[1];
    assign temp_sum2 = temp_sum1 + sum[2];
    assign temp_sum3 = temp_sum2 + sum[3];
    assign temp_sum4 = temp_sum3 + sum[4];
    assign temp_sum5 = temp_sum4 + sum[5];
    assign temp_sum6 = temp_sum5 + sum[6];
    assign {C15, C14, C13, C12, C11, C10, C9, C8} = temp_sum6 + sum[7]; // 乘积高 8 位
    assign {C7, C6, C5, C4, C3, C2, C1, C0} = temp_sum6[7:0]; // 乘积低 8 位

endmodule
