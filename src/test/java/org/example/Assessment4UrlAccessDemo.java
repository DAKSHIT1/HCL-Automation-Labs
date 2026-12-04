package org.example;

import io.github.bonigarcia.wdm.WebDriverManager;
import org.openqa.selenium.By;
import org.openqa.selenium.Cookie;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;
import java.util.List;
import java.util.Scanner;
import java.util.Set;

public class Assessment4UrlAccessDemo {

    public static void main(String[] args) {
        WebDriverManager.chromedriver().setup();
        WebDriver driver = new ChromeDriver();
        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(10));

        String targetUrl = "https://the-internet.herokuapp.com/cookie_consent";

        try {
            driver.manage().window().maximize();
            driver.get(targetUrl);

            // --- (a) Handling Cookies & Cookie Popups ---
            handleCookiesAndBanner(driver, wait);

            // --- (b) Handling CAPTCHA ---
            handleCaptchaIfPresent(driver);

            // --- Verify Page Loaded ---
            System.out.println("Current URL: " + driver.getCurrentUrl());
            System.out.println("Page Title: " + driver.getTitle());

        } finally {
            if (driver != null) {
                driver.quit();
            }
        }
    }

    private static void handleCookiesAndBanner(WebDriver driver, WebDriverWait wait) {
        // 1. Inspect existing cookies
        Set<Cookie> cookies = driver.manage().getCookies();
        System.out.println("Total cookies found: " + cookies.size());

        // Example: delete a specific stale/unwanted cookie if needed
        // driver.manage().deleteCookieNamed("unwanted_cookie");

        // Example: delete all cookies if starting fresh
        // driver.manage().deleteAllCookies();

        // Example: add a cookie (must match current domain)
        // driver.manage().addCookie(new Cookie("qa_test_mode", "true"));

        // 2. Dismiss a common cookie consent button if present
        List<WebElement> acceptButtons = driver.findElements(
                By.xpath("//button[contains(translate(., 'ACCEPT', 'accept'), 'accept') or contains(@id, 'cookie') and contains(@id, 'accept')]")
        );
        if (!acceptButtons.isEmpty()) {
            try {
                WebElement acceptBtn = wait.until(ExpectedConditions.elementToBeClickable(acceptButtons.get(0)));
                acceptBtn.click();
                System.out.println("Clicked cookie consent button.");
            } catch (Exception e) {
                System.out.println("Cookie banner found, but click skipped: " + e.getMessage());
            }
        }
    }

    private static void handleCaptchaIfPresent(WebDriver driver) {
        String pageSource = driver.getPageSource().toLowerCase();
        boolean hasCaptcha = pageSource.contains("captcha")
                || !driver.findElements(By.xpath("//iframe[contains(@src, 'captcha') or contains(@title, 'captcha')]")).isEmpty();

        if (!hasCaptcha) {
            System.out.println("No CAPTCHA detected.");
            return;
        }

        System.out.println("CAPTCHA detected on page!");
        System.out.println("Recommended test approach: Disable CAPTCHA in QA/staging or use a test bypass token.");

        // Optional local-only manual pause so you can solve it by hand during exploratory/local runs:
        System.out.println("Solve CAPTCHA manually in the browser if running locally, then press ENTER here...");
        new Scanner(System.in).nextLine();
    }
}