function [out] = myAverageFilter(img, mh, mw)
    [h, w, c] = size(img);
    out = zeros(h, w, c);
    
    ph = floor(mh / 2);
    pw = floor(mw / 2);
    imgPadded = padarray(img, [ph, pw], 'replicate', 'both');
    
    imgPadded = double(imgPadded);
    out = double(out);
    
    mask = ones(mh, mw) / (mh * mw);

    for k = 1 : c
        for i = 1 : h
            for j = 1 : w
                subImg = imgPadded(i : i+mh-1, j : j+mw-1, k);
                
                out(i, j, k) = sum(subImg(:) .* mask(:));
            end
        end
    end

    out = uint8(out);
    figure;
    subplot(1,2,1); imshow(img); title('Original');
    subplot(1,2,2); imshow(out); title('Average Filter Result');
end