from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered with Django template',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with more complex logic
def dynamic_view(request):
    """
    A Django view with more dynamic content
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'page_title': 'Dynamic Page',
        'description': 'This page shows dynamic content'
    }
    
    # You can add more complex logic here
    if request.method == 'POST':
        # Handle POST request
        pass
    
    return render(request, 'dynamic_template.html', context)