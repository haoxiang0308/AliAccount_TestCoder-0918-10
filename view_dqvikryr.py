from django.shortcuts import render


def my_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'message': 'Hello, World!',
        'items': [1, 2, 3, 4, 5],
    }
    return render(request, 'my_template.html', context)
