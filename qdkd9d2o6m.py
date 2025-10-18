from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'message': 'Hello from the Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'my_template.html', context)

# Alternative example with a more complex template rendering
def another_template_view(request):
    """
    Another example of a Django view that renders a template with more complex data
    """
    context = {
        'title': 'My Django Page',
        'user_data': {
            'name': 'John Doe',
            'email': 'john@example.com',
            'is_active': True
        },
        'items': [
            {'name': 'Product 1', 'price': 19.99},
            {'name': 'Product 2', 'price': 29.99},
            {'name': 'Product 3', 'price': 39.99}
        ]
    }
    return render(request, 'another_template.html', context)