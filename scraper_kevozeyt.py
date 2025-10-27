#!/usr/bin/env python3
"""
Web Scraper for Extracting Page Titles
This script uses BeautifulSoup to scrape page titles from a given URL.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the HTTP request
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the page: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    results = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}")
        
        # Be respectful and don't make requests too quickly
        time.sleep(1)
    
    return results


def main():
    """
    Main function to demonstrate the scraper
    """
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs - you can modify these
    example_urls = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # Another test page
    ]
    
    print("Scraping example URLs...")
    results = scrape_multiple_pages(example_urls)
    
    print("\nSummary of Results:")
    print("-" * 40)
    for url, title in results.items():
        print(f"{url} -> {title}")
    
    # Allow user to input custom URLs
    print("\nYou can also enter your own URLs to scrape:")
    while True:
        user_url = input("Enter a URL to scrape (or 'quit' to exit): ").strip()
        if user_url.lower() in ['quit', 'q', 'exit']:
            break
        
        if user_url:
            # Validate URL format (basic check)
            if not user_url.startswith(('http://', 'https://')):
                user_url = 'https://' + user_url
            
            title = scrape_page_title(user_url)
            print(f"Title: {title}\n")


if __name__ == "__main__":
    main()