function [boundary] = extract_boundary(img)
    if ~islogical(img)
        img = im2bw(img); 
    end
    
    eroded_img = morphological_ops(img, 2);
    
    boundary = double(img) - double(eroded_img);
    
    boundary = logical(boundary);

    figure;
    subplot(1,2,1); imshow(img); title('Original Binary');
    subplot(1,2,2); imshow(boundary); title('Boundary Extracted');
end