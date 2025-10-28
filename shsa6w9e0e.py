from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    # Context data to pass to the template
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)


# Alternative view example with more functionality
def another_view(request):
    """
    Another example Django view with conditional logic.
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False,
    }
    
    return render(request, 'another_template.html', context)