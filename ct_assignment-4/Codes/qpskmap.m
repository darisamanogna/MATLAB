function symbol = qpskmap(bit1, bit2)
    real_part = 2 * bit1 - 1;
    imag_part = 2 * bit2 - 1;
    symbol = real_part + 1i * imag_part;
end

