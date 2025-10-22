from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!'
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with additional logic
def another_view(request):
    """
    Another example Django view with more complex logic
    """
    # You might fetch data from a model here
    # data = MyModel.objects.all()
    
    context = {
        'page_title': 'Another Page',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'another_template.html', context)