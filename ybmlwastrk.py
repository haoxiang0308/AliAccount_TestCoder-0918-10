#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    titles = []
    
    for url in urls:
        try:
            print(f"Scraping: {url}")
            
            # Add headers to avoid being blocked by some websites
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            
            # Make the request
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML
            soup = BeautifulSoup(response.text, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            titles.append((url, title))
            print(f"Title: {title}\n")
            
            # Be respectful - add a small delay between requests
            time.sleep(1)
            
        except requests.exceptions.RequestException as e:
            print(f"Error fetching {url}: {str(e)}")
            titles.append((url, f"Error: {str(e)}"))
        except Exception as e:
            print(f"Error parsing {url}: {str(e)}")
            titles.append((url, f"Error: {str(e)}"))
    
    return titles

def main():
    # Example URLs to scrape - you can modify this list
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",       # Example domain
        "https://httpbin.org/json"   # Another test page
    ]
    
    print("Starting web scraping for page titles...\n")
    
    titles = scrape_page_titles(urls)
    
    print("\n" + "="*50)
    print("SCRAPING RESULTS:")
    print("="*50)
    
    for url, title in titles:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 30)
    
    # Optionally save results to a file
    with open("scraped_titles.txt", "w", encoding="utf-8") as f:
        f.write("Scraped Page Titles:\n\n")
        for url, title in titles:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 30 + "\n")

if __name__ == "__main__":
    main()