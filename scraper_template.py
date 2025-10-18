import requests
from bs4 import BeautifulSoup
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def scrape_page_titles(url):
    """Scrape page titles from a given URL"""
    try:
        # Send GET request to the URL
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find all title tags
        title_tags = soup.find_all('title')
        
        # Extract text from title tags
        titles = []
        for tag in title_tags:
            if tag.text.strip():
                titles.append(tag.text.strip())
        
        # Also look for h1, h2, h3 tags as they often contain important titles
        heading_tags = soup.find_all(['h1', 'h2', 'h3'])
        headings = []
        for tag in heading_tags:
            if tag.text.strip():
                headings.append(tag.text.strip())
        
        return titles, headings
    except requests.RequestException as e:
        print(f"Error fetching the webpage: {e}")
        return [], []
    except Exception as e:
        print(f"Error parsing the webpage: {e}")
        return [], []

def main():
    # Using a default URL for scraping
    url = "https://httpbin.org/html"  # Using a test page as default
    
    if not url.startswith(('http://', 'https://')):
        url = 'https://' + url
    
    print(f"Scraping titles from {url}...")
    
    titles, headings = scrape_page_titles(url)
    
    print("\nPage Titles Found:")
    for i, title in enumerate(titles, 1):
        print(f"{i}. {title}")
    
    print("\nHeadings Found:")
    for i, heading in enumerate(headings, 1):
        print(f"{i}. {heading}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the titles and headings to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(f"# Scraped titles from {url}\n\n")
        f.write("titles = [\n")
        for title in titles:
            f.write(f"    {repr(title)},\n")
        f.write("]\n\n")
        f.write("headings = [\n")
        for heading in headings:
            f.write(f"    {repr(heading)},\n")
        f.write("]\n")
    
    print(f"\nData saved to {random_filename}")

if __name__ == "__main__":
    main()