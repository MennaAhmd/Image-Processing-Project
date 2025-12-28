function [xOffset, yOffset] = myTemplateMatching(img, template, option)
   
    img = double(img);
    template = double(template);
    [H, W, L] = size(img);
    [h, w, ~] = size(template);
     
    diffMap = zeros(H - h + 1, W - w + 1);

    if option == 1 
        for i = 1:(H - h + 1)
            for j = 1:(W - w + 1)      
                subImage = img(i:i+h-1, j:j+w-1);
                diffMap(i,j) = sum(abs(subImage(:) - template(:)));
            end
        end

    elseif option == 2 
        for i = 1:(H - h + 1)
            for j = 1:(W - w + 1)               
                subImage = img(i:i+h-1, j:j+w-1, :);
                diffMap(i,j) = sum(abs(subImage(:) - template(:)));
            end
        end
    end

    [minVal, minIndex] = min(diffMap(:));
    [yOffset, xOffset] = ind2sub(size(diffMap), minIndex);

    figure;
    if option == 1
        imshow(uint8(img));
    else
        imshow(uint8(img));
    end
    hold on;
    rectangle('Position', [xOffset, yOffset, w, h], 'EdgeColor', 'r', 'LineWidth', 2);
    title(['Match Found at: ', num2str(xOffset), ', ', num2str(yOffset)]);
    hold off;
end