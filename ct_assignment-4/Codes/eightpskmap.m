function symbol = eightpskmap(bit1, bit2, bit3)
    i = bit1 * 4 + bit2 * 2 + bit3;
    symbol = exp(1i * 2 * pi * i / 8);
end
