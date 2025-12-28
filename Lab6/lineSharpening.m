function [out] = lineSharpening(img, option)

% 1 -> Horizontal
% 2 -> Vertical
% 3 -> Diagonal Left 
% 4 -> Diagonal Right 

    if size(img, 3) == 3
        img = rgb2gray(img);
    end

    [h, w] = size(img);
    img = double(img);
    out = zeros(h, w);

    % Padding
    imgPadded = padarray(img, [1 1], 'replicate', 'both');

    % Line Sharpening Masks
    if option == 1        % Horizontal
        mask = [-1 -1 -1;  2  2  2; -1 -1 -1];
    elseif option == 2    % Vertical
        mask = [-1  2 -1; -1  2 -1; -1  2 -1];
    elseif option == 3    % Diagonal Left (\)
        mask = [ 2 -1 -1; -1  2 -1; -1 -1  2];
    elseif option == 4    % Diagonal Right (/)
        mask = [-1 -1  2; -1  2 -1;  2 -1 -1];
    end
    
    for i = 1:h
        for j = 1:w
            subImg = imgPadded(i:i+2, j:j+2);
            out(i,j) = img(i,j) + sum(sum(subImg .* mask));
        end
    end

    out = uint8(abs(out));
    imshow(out);
end