function symbol = fourpammap(bit1, bit2)
    if bit1 == 0 
        symbol = -1*(2 * (1-bit2)) - 1;
    else
        symbol = 2 * bit2 + 1;
    end
end
