from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template with context data.
    """
    # Prepare context data to pass to the template
    context = {
        'title': 'Welcome to My Site',
        'content': 'This content is rendered from a Django view.',
        'items': ['First item', 'Second item', 'Third item'],
        'user_name': request.user.username if request.user.is_authenticated else 'Guest',
    }
    
    # Render the template with the context
    return render(request, 'my_template.html', context)


def another_example_view(request):
    """
    Another example of a Django view rendering a template.
    """
    context = {
        'page_title': 'Example Page',
        'description': 'This demonstrates how to render templates in Django.',
        'show_sidebar': True,
    }
    
    return render(request, 'example_template.html', context)