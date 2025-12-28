function [img2] = logTransformation(img, c, option)
    
    img = double(img);
    [H, W, L] = size(img);
    
    if option == 1 
        img2 = zeros(H, W); 
        for i = 1:H
            for j = 1:W
                r = img(i,j) / 255;
                img2(i,j) = c * log(1 + r);
            end
        end
        
    elseif option == 2 
        img2 = zeros(H, W, 3); 
        for k = 1:3 
            for i = 1:H
                for j = 1:W
                    r = img(i,j,k) / 255;
                    img2(i,j,k) = c * log(1 + r);
                end
            end
        end
    end

    if max(img2(:)) > 0
        img2 = img2 / max(img2(:)); 
    end

    img2 = uint8(img2 * 255); 

    figure;
    subplot(1,2,1); imshow(uint8(img)); title('Original Image');
    subplot(1,2,2); imshow(img2); title(['Log Transf (c = ', num2str(c), ')']);
end