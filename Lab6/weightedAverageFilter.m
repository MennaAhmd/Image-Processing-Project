function [out] = weightedAverageFilter(img)
    [h, w, c] = size(img);
    out = zeros(h, w, c);
    
    imgPadded = padarray(img, [1, 1], 'replicate', 'both');
    imgPadded = double(imgPadded);
    
    mask = [1 2 1; 2 4 2; 1 2 1] / 16;

    for k = 1 : c
        for i = 1 : h
            for j = 1 : w
                subImg = imgPadded(i : i+2, j : j+2, k);
                out(i, j, k) = sum(subImg(:) .* mask(:));
            end
        end
    end

    out = uint8(out);
    
    figure;
    subplot(1,2,1); imshow(img); title('Original Image');
    subplot(1,2,2); imshow(out); title('Weighted Average Result');
end