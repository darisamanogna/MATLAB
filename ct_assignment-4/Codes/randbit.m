function bit = randbit(n)
    % Generate n random bits with values in {0, 1}
    bit = randi([0, 1], 1, n);
end