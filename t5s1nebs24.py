from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)


# Alternative view example with conditional logic
def conditional_view(request):
    """
    A Django view with conditional logic that renders different templates.
    """
    import random
    
    # Randomly choose a template to render
    templates = ['home.html', 'about.html', 'contact.html']
    selected_template = random.choice(templates)
    
    context = {
        'template_name': selected_template,
        'random_number': random.randint(1, 100)
    }
    
    return render(request, selected_template, context)