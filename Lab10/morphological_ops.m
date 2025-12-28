function [out] = morphological_ops(img, option)
    if ~islogical(img)
        if size(img, 3) == 3
            img = rgb2gray(img);
        end
        img = im2bw(img); 
    end

    [h, w] = size(img);
    out = zeros(h, w);
    
    SE = ones(3, 3);
    padded = padarray(img, [1, 1], 0, 'both');
    
    for i = 1 : h
        for j = 1 : w
            subImg = padded(i:i+2, j:j+2);
            
            if option == 1 % Dilation
                if any(subImg(SE == 1))
                    out(i, j) = 1;
                end
            elseif option == 2 % Erosion
                if all(subImg(SE == 1))
                    out(i, j) = 1;
                end
            end
        end
    end
    
    out = logical(out);
end