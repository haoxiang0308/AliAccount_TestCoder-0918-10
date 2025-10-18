from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'My Page',
        'content': 'This is content passed to the template',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'my_template.html', context)

# Alternative example with a more specific template
def another_view(request):
    """
    Another example of a Django view rendering a template
    """
    context = {
        'page_title': 'Welcome',
        'message': 'Hello from Django view!'
    }
    return render(request, 'home.html', context)