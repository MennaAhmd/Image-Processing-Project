function [out] = pointDetection(img)

    if size(img,3) == 3
        img = rgb2gray(img);
    end

    [h, w] = size(img);
    img = double(img);
    out = zeros(h, w);

    imgPadded = padarray(img, [1 1], 'replicate', 'both');

    mask = [ 0 -1  0;
            -1  4 -1;
             0 -1  0 ];

    for i = 1:h
        for j = 1:w
            subImg = imgPadded(i:i+2, j:j+2);
            out(i,j) = sum(sum(subImg .* mask));
        end
    end
    out = uint8(255 * mat2gray(abs(out)));

    imshow(out);
end