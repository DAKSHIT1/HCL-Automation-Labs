package org.example;

import io.github.bonigarcia.wdm.WebDriverManager;
import org.openqa.selenium.By;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.io.FileHandler;

import java.io.File;
import java.io.IOException;

public class InvalidLoginTask1
{
    public static void main(String[] args) throws InterruptedException, IOException
    {
        WebDriverManager.chromedriver().setup();
        WebDriver driver = new ChromeDriver();

        try
        {
            driver.get("https://github.com/login");
            driver.findElement(By.id("login_field")).sendKeys("wronguser123@gmail.com");
            driver.findElement(By.id("password")).sendKeys("WrongPass@123");
            driver.findElement(By.name("commit")).click();

            Thread.sleep(3000);

            // Handle & verify invalid credentials message
            String errorText = driver.findElement(By.className("js-flash-alert")).getText();
            System.out.println("Error Message: " + errorText);

            if (errorText.contains("Incorrect username or password"))
            {
                System.out.println("PASS: Invalid credentials handled properly!");
            }

            // Capture screenshot in Hcl-Database project folder
            File src = ((TakesScreenshot) driver).getScreenshotAs(OutputType.FILE);
            FileHandler.copy(src, new File("invalid_login_screenshot.png"));
            System.out.println("Screenshot saved!");

        }
        finally
        {
            driver.quit();
        }
    }
}