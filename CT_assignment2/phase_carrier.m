function phase_c=phase_carrier(fc,delf,delt,ac,t)
% phase_c=ac*cos(2*pi*(fc+delf)*t+delt);
phase_c=square(2*pi*(fc+delf)*t+delt);
end