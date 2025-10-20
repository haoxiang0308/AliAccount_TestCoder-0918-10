#!/usr/bin/env python3
"""
Web Scraper for Page Titles using BeautifulSoup
This script scrapes page titles from a given URL or list of URLs.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
    return results

def generate_random_filename():
    """
    Generate a random Python filename.
    
    Returns:
        str: Random filename with .py extension
    """
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraper_{random_chars}.py"

if __name__ == "__main__":
    # Example usage
    print("Page Title Scraper using BeautifulSoup")
    print("-" * 40)
    
    # Example with a single URL
    example_url = "https://httpbin.org/html"  # A test page that returns HTML
    title = scrape_page_title(example_url)
    print(f"Title of {example_url}: {title}")
    
    # Example with multiple URLs
    urls = [
        "https://example.com",
        "https://httpbin.org/html",
        "https://www.python.org"
    ]
    
    print("\nScraping multiple pages...")
    results = scrape_multiple_pages(urls)
    
    for url, title in results.items():
        print(f"{url} -> {title}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nRandom filename generated: {random_filename}")