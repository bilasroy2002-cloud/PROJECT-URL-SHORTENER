package com.urlshortener.controller;

import com.urlshortener.dto.CreateUrlRequest;
import com.urlshortener.dto.UrlResponse;
import com.urlshortener.model.ShortUrl;
import com.urlshortener.service.UrlShortenerService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.view.RedirectView;

@RestController
@RequestMapping("/api")
@RequiredArgsConstructor
@CrossOrigin(origins = "*", maxAge = 3600)
public class UrlController {

    private final UrlShortenerService urlShortenerService;
    private static final String BASE_URL = "http://localhost:8080";

    @PostMapping("/shorten")
    public ResponseEntity<UrlResponse> createShortUrl(@Valid @RequestBody CreateUrlRequest request) {
        ShortUrl shortUrl = urlShortenerService.createShortUrl(request.getOriginalUrl(), request.getDescription());
        return ResponseEntity.status(HttpStatus.CREATED).body(convertToResponse(shortUrl));
    }

    @GetMapping("/info/{shortCode}")
    public ResponseEntity<UrlResponse> getUrlInfo(@PathVariable String shortCode) {
        return urlShortenerService.getShortUrl(shortCode)
                .map(this::convertToResponse)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PutMapping("/info/{shortCode}")
    public ResponseEntity<UrlResponse> updateUrlDescription(
            @PathVariable String shortCode,
            @RequestBody CreateUrlRequest request) {
        return urlShortenerService.updateDescription(shortCode, request.getDescription())
                .map(this::convertToResponse)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{shortCode}")
    public ResponseEntity<Void> deleteShortUrl(@PathVariable String shortCode) {
        if (urlShortenerService.deleteShortUrl(shortCode)) {
            return ResponseEntity.noContent().build();
        }
        return ResponseEntity.notFound().build();
    }

    @GetMapping("/{shortCode}")
    public RedirectView redirectToOriginalUrl(@PathVariable String shortCode) {
        return urlShortenerService.redirectToOriginalUrl(shortCode)
                .map(RedirectView::new)
                .orElse(new RedirectView("/api/error/not-found"));
    }

    @GetMapping("/error/not-found")
    public ResponseEntity<String> notFound() {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body("{\"error\": \"Short URL not found\"}");
    }

    private UrlResponse convertToResponse(ShortUrl shortUrl) {
        return UrlResponse.builder()
                .id(shortUrl.getId())
                .shortCode(shortUrl.getShortCode())
                .shortUrl(BASE_URL + "/" + shortUrl.getShortCode())
                .originalUrl(shortUrl.getOriginalUrl())
                .createdAt(shortUrl.getCreatedAt())
                .expiresAt(shortUrl.getExpiresAt())
                .clickCount(shortUrl.getClickCount())
                .description(shortUrl.getDescription())
                .build();
    }
}
