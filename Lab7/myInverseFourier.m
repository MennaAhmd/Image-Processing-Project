function [reconstructedImg] = myInverseFourier(F_shift)
    F_ishift = ifftshift(F_shift);
    
    reconstructedImg = ifft2(F_ishift);
    
    reconstructedImg = real(reconstructedImg);
    
    reconstructedImg = uint8(reconstructedImg);
    
    figure;
    imshow(reconstructedImg); title('Reconstructed Image');
end