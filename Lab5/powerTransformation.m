function [img2] = powerTransformation(img, c, gamma, option)
    img = double(img);
    [H, W, L] = size(img);
    
   
    if option == 1 
        img2 = zeros(H, W); 
        for i = 1:H
            for j = 1:W
             
                r = img(i,j) / 255;
                img2(i,j) = c * (r ^ gamma);
            end
        end
        
    elseif option == 2 
        img2 = zeros(H, W, 3);
        for k = 1:3 
            for i = 1:H
                for j = 1:W
                    r = img(i,j,k) / 255;
                    img2(i,j,k) = c * (r ^ gamma);
                end
            end
        end
    end

    img2 = uint8(img2 * 255); 

    figure;
    subplot(1,2,1); imshow(uint8(img)); title('Original Image');
    subplot(1,2,2); imshow(img2); title(['Gamma = ', num2str(gamma)]);
end