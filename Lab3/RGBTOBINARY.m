function [ binary] = RGBTOBINARY(rgb,threshold)

gray= RGBTOGRAY(rgb,2);

binary=GrayToBinary(gray,threshold);

end

