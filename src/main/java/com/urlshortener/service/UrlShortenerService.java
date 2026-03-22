package com.urlshortener.service;

import com.urlshortener.model.ShortUrl;
import com.urlshortener.repository.ShortUrlRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDateTime;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class UrlShortenerService {

    private final ShortUrlRepository shortUrlRepository;
    private static final String CHAR_SET = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";

    public ShortUrl createShortUrl(String originalUrl, String description) {
        String shortCode = generateUniqueShortCode();
        
        ShortUrl shortUrl = new ShortUrl();
        shortUrl.setShortCode(shortCode);
        shortUrl.setOriginalUrl(originalUrl);
        shortUrl.setDescription(description);
        shortUrl.setClickCount(0L);
        
        return shortUrlRepository.save(shortUrl);
    }

    public Optional<ShortUrl> getShortUrl(String shortCode) {
        return shortUrlRepository.findByShortCode(shortCode);
    }

    @Transactional
    public Optional<String> redirectToOriginalUrl(String shortCode) {
        Optional<ShortUrl> shortUrl = shortUrlRepository.findByShortCode(shortCode);
        
        if (shortUrl.isPresent()) {
            ShortUrl url = shortUrl.get();
            
            // Check if URL has expired
            if (url.getExpiresAt() != null && url.getExpiresAt().isBefore(LocalDateTime.now())) {
                return Optional.empty();
            }
            
            // Increment click count
            url.setClickCount(url.getClickCount() + 1);
            shortUrlRepository.save(url);
            
            return Optional.of(url.getOriginalUrl());
        }
        
        return Optional.empty();
    }

    public Optional<ShortUrl> updateDescription(String shortCode, String description) {
        Optional<ShortUrl> shortUrl = shortUrlRepository.findByShortCode(shortCode);
        
        if (shortUrl.isPresent()) {
            ShortUrl url = shortUrl.get();
            url.setDescription(description);
            return Optional.of(shortUrlRepository.save(url));
        }
        
        return Optional.empty();
    }

    public boolean deleteShortUrl(String shortCode) {
        Optional<ShortUrl> shortUrl = shortUrlRepository.findByShortCode(shortCode);
        
        if (shortUrl.isPresent()) {
            shortUrlRepository.delete(shortUrl.get());
            return true;
        }
        
        return false;
    }

    private String generateUniqueShortCode() {
        String shortCode;
        do {
            shortCode = generateRandomCode(6);
        } while (shortUrlRepository.existsByShortCode(shortCode));
        
        return shortCode;
    }

    private String generateRandomCode(int length) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < length; i++) {
            int index = (int) (Math.random() * CHAR_SET.length());
            sb.append(CHAR_SET.charAt(index));
        }
        return sb.toString();
    }
}
