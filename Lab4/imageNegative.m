function [img2] = imageNegative(img, option)

% 1 -> Grayscale
% 2 -> RGB
% 3 -> Binary

img = uint8(img);

if option == 1          
    [H, W] = size(img);
    img2 = zeros(H, W, 'uint8');

    for i = 1:H
        for j = 1:W
            img2(i,j) = 255 - img(i,j);
        end
    end

elseif option == 2     
    [H, W, C] = size(img);
    img2 = zeros(H, W, C, 'uint8');

    for k = 1:C
        for i = 1:H
            for j = 1:W
                img2(i,j,k) = 255 - img(i,j,k);
            end
        end
    end

elseif option == 3      
    img = logical(img);     
    [H, W] = size(img);
    img2 = zeros(H, W);

    for i = 1:H
        for j = 1:W
            img2(i,j) = ~img(i,j);   
        end
    end


end

figure;
subplot(1,2,1); imshow(img);  title('Original Image');
subplot(1,2,2); imshow(img2); title('Negative Image');

end
