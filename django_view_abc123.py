from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'My Django Page',
        'content': 'Welcome to my Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'my_template.html', context)

# Alternative view example with a different template
def another_view(request):
    """
    Another example of a Django view that renders a template
    """
    context = {
        'page_title': 'Another Page',
        'message': 'This is another example page'
    }
    return render(request, 'another_template.html', context)