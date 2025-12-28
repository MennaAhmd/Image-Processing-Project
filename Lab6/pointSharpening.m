function [out] = pointSharpening(img)

    if size(img,3) == 3
        img = rgb2gray(img);
    end

    [h, w] = size(img);
    img = double(img);
    out = zeros(h, w);

    % Padding
    imgPadded = padarray(img, [1 1], 'replicate', 'both');

    % Mask (Laplacian)
    mask = [ 0 -1  0;
            -1  4 -1;
             0 -1  0 ];

    for i = 1:h
        for j = 1:w
            subImg = imgPadded(i:i+2, j:j+2);
            out(i,j) = img(i,j) + sum(sum(subImg .* mask));
        end
    end

    out = uint8(abs(out));
    imshow(out);
end