function [out] = edgeDetectionAll(img, type, option)
    if size(img, 3) == 3
        img = rgb2gray(img);
    end
    [h, w] = size(img);
    img = double(img);
    out = zeros(h, w);

    if type == 1 % Sobel
        imgPadded = padarray(img, [1, 1], 'replicate', 'both');
        if option == 1 % H
            mask = [-1 -2 -1; 0 0 0; 1 2 1];
        elseif option == 2 % V
            mask = [-1 0 1; -2 0 2; -1 0 1];
        elseif option == 3 % DL
            mask = [0 1 2; -1 0 1; -2 -1 0];
        elseif option == 4 % DR
            mask = [-2 -1 0; -1 0 1; 0 1 2];
        end
        sz = 2; % Window step
    elseif type == 2 % Roberts
        imgPadded = padarray(img, [1, 1], 'replicate', 'both');
        if option == 1 % H
            mask = [0 0; 1 -1];
        elseif option == 2 % V
            mask = [0 1; 0 -1];
        elseif option == 3 % DL (45 deg)
            mask = [1 0; 0 -1];
        elseif option == 4 % DR (135 deg)
            mask = [0 1; -1 0];
        end
        sz = 1; % Window step for 2x2
    end

    for i = 1 : h
        for j = 1 : w
            subImg = imgPadded(i : i+sz, j : j+sz);
            out(i, j) = sum(sum(subImg .* mask));
        end
    end
    out = uint8(abs(out));
    imshow(out);
end