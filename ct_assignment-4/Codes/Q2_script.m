bit = 0; 
bpsk_symbol = bpskmap(bit);
disp(['BPSK Symbol: ', num2str(bpsk_symbol)]);

bit = 1; 
bpsk_symbol = bpskmap(bit);
disp(['BPSK Symbol: ', num2str(bpsk_symbol)]);

bit1 = 0; 
bit2 = 0;
qpsk_symbol = qpskmap(bit1, bit2);
disp(['QPSK Symbol: ', num2str(qpsk_symbol)]);

bit1 = 0; 
bit2 = 1;
qpsk_symbol = qpskmap(bit1, bit2);
disp(['QPSK Symbol: ', num2str(qpsk_symbol)]);

bit1 = 1; 
bit2 = 0; 
qpsk_symbol = qpskmap(bit1, bit2);
disp(['QPSK Symbol: ', num2str(qpsk_symbol)]);

bit1 = 1;
bit2 = 1; 
qpsk_symbol = qpskmap(bit1, bit2);
disp(['QPSK Symbol: ', num2str(qpsk_symbol)]);


bit1 = 0; 
bit2 = 0; 
fourpam_symbol = fourpammap(bit1, bit2);
disp(['4-PAM Symbol: ', num2str(fourpam_symbol)]);

bit1 = 0; 
bit2 = 1;
fourpam_symbol = fourpammap(bit1, bit2);
disp(['4-PAM Symbol: ', num2str(fourpam_symbol)]);

bit1 = 1; 
bit2 = 0; 
fourpam_symbol = fourpammap(bit1, bit2);
disp(['4-PAM Symbol: ', num2str(fourpam_symbol)]);

bit1 = 1;
bit2 = 1;
fourpam_symbol = fourpammap(bit1, bit2);
disp(['4-PAM Symbol: ', num2str(fourpam_symbol)]);

bit1 = 1; 
bit2 = 1; 
bit3 = 1;
bit4 = 1; 
sixteenqam_symbol = sixteenqammap(bit1, bit2, bit3, bit4);
disp(['16-QAM Symbol: ', num2str(sixteenqam_symbol)]);

bit1 = 0; 
bit2 = 0; 
bit3 = 0;
eightpsk_symbol = eightpskmap(bit1, bit2, bit3);
disp(['8-PAM Symbol: ', num2str(eightpsk_symbol)]);

bit1 = 0;
bit2 = 0; 
bit3 = 1;
eightpsk_symbol = eightpskmap(bit1, bit2, bit3);
disp(['8-PAM Symbol: ', num2str(eightpsk_symbol)]);

bit1 = 0; 
bit2 = 1; 
bit3 = 0;
eightpsk_symbol = eightpskmap(bit1, bit2, bit3);
disp(['8-PAM Symbol: ', num2str(eightpsk_symbol)]);

bit1 = 0;
bit2 = 1;
bit3 = 1;
eightpsk_symbol = eightpskmap(bit1, bit2, bit3);
disp(['8-PAM Symbol: ', num2str(eightpsk_symbol)]);

bit1 = 1;
bit2 = 0;
bit3 = 0;
eightpsk_symbol = eightpskmap(bit1, bit2, bit3);
disp(['8-PAM Symbol: ', num2str(eightpsk_symbol)]);

bit1 = 1; 
bit2 = 0; 
bit3 = 1;
eightpsk_symbol = eightpskmap(bit1, bit2, bit3);
disp(['8-PAM Symbol: ', num2str(eightpsk_symbol)]);

bit1 = 1; 
bit2 = 1; 
bit3 = 0;
eightpsk_symbol = eightpskmap(bit1, bit2, bit3);
disp(['8-PAM Symbol: ', num2str(eightpsk_symbol)]);

bit1 = 1;
bit2 = 1;
bit3 = 1;
eightpsk_symbol = eightpskmap(bit1, bit2, bit3);
disp(['8-PAM Symbol: ', num2str(eightpsk_symbol)]);
