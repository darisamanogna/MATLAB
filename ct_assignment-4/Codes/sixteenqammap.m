function symbol = sixteenqammap(bit1, bit2, bit3, bit4)
    real_part = 2 * bit1 - 1;
    imag_part = 2 * bit2 - 1;
    symbol = real_part * (2 * bit3 - 1) + 1i * imag_part * (2 * bit4 - 1);
end


