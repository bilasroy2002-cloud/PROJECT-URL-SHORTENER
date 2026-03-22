package com.urlshortener.service;

import com.urlshortener.model.ShortUrl;
import com.urlshortener.repository.ShortUrlRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDateTime;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
public class UrlShortenerServiceTest {

    @Mock
    private ShortUrlRepository shortUrlRepository;

    @InjectMocks
    private UrlShortenerService urlShortenerService;

    private ShortUrl testUrl;

    @BeforeEach
    void setUp() {
        testUrl = new ShortUrl();
        testUrl.setId(1L);
        testUrl.setShortCode("abc123");
        testUrl.setOriginalUrl("https://www.example.com");
        testUrl.setCreatedAt(LocalDateTime.now());
        testUrl.setClickCount(0L);
    }

    @Test
    void testCreateShortUrl() {
        when(shortUrlRepository.existsByShortCode(any())).thenReturn(false);
        when(shortUrlRepository.save(any())).thenReturn(testUrl);

        ShortUrl result = urlShortenerService.createShortUrl("https://www.example.com", "Test URL");

        assertNotNull(result);
        assertEquals("https://www.example.com", result.getOriginalUrl());
        verify(shortUrlRepository, times(1)).save(any());
    }

    @Test
    void testGetShortUrl() {
        when(shortUrlRepository.findByShortCode("abc123")).thenReturn(Optional.of(testUrl));

        Optional<ShortUrl> result = urlShortenerService.getShortUrl("abc123");

        assertTrue(result.isPresent());
        assertEquals("abc123", result.get().getShortCode());
    }

    @Test
    void testRedirectToOriginalUrl() {
        when(shortUrlRepository.findByShortCode("abc123")).thenReturn(Optional.of(testUrl));
        when(shortUrlRepository.save(any())).thenReturn(testUrl);

        Optional<String> result = urlShortenerService.redirectToOriginalUrl("abc123");

        assertTrue(result.isPresent());
        assertEquals("https://www.example.com", result.get());
    }

    @Test
    void testDeleteShortUrl() {
        when(shortUrlRepository.findByShortCode("abc123")).thenReturn(Optional.of(testUrl));

        boolean result = urlShortenerService.deleteShortUrl("abc123");

        assertTrue(result);
        verify(shortUrlRepository, times(1)).delete(testUrl);
    }

    @Test
    void testDeleteNonExistentUrl() {
        when(shortUrlRepository.findByShortCode("nonexistent")).thenReturn(Optional.empty());

        boolean result = urlShortenerService.deleteShortUrl("nonexistent");

        assertFalse(result);
    }
}
