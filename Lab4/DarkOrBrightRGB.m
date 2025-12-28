function [newRGB] = DarkOrBrightRGB(RGB, offset, option)
    [H, W, L] = size(RGB);
    newRGB = zeros(H, W, L);
    RGB = double(RGB); 

    for i = 1:H
        for j = 1:W
            if option == 1
                newRGB(i, j, 1) = RGB(i, j, 1) * offset; 
                newRGB(i, j, 2) = RGB(i, j, 2) * offset; 
                newRGB(i, j, 3) = RGB(i, j, 3) * offset; 
            elseif option == 2

                newRGB(i, j, 1) = RGB(i, j, 1) / offset;
                newRGB(i, j, 2) = RGB(i, j, 2) / offset;
                newRGB(i, j, 3) = RGB(i, j, 3) / offset;
            end
        end
    end

    newRGB = uint8(newRGB);
end
