#include <iostream>
#include <string>
#include <algorithm>
#include <bitset>
#include <iomanip>

int main() {
    std::string binaryInput;
    
    // 不断读取输入，直到遇到文件结束符 (EOF) 或强制停止
    while (std::cin >> binaryInput) {
        // 验证输入长度是否为24位
        if (binaryInput.length() != 24) {
            std::cerr << "Error" << std::endl;
            continue;
        }

        // 1. 将字符串左右顺序颠倒
        std::string reversedBinary = binaryInput;
        std::reverse(reversedBinary.begin(), reversedBinary.end());

        // 2. 将反转后的二进制转换为6位16进制输出
        try {
            unsigned long decimalValue = std::bitset<24>(reversedBinary).to_ulong();
            
            // 仅输出 6 位 16 进制数（大写，不足补0），不带任何多余文字
            std::cout << std::hex << std::uppercase << std::setfill('0') << std::setw(6) 
                      << decimalValue << std::endl;
                      
        } catch (const std::invalid_argument& e) {
            std::cerr << "Error" << std::endl;
        }
    }

    return 0;
}
