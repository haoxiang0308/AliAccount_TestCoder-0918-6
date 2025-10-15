from django.shortcuts import render

def my_template_view(request):
    """
    A simple Django view that renders a template.
    """
    context = {
        'title': 'My Page',
        'message': 'Hello from the view!',
    }
    return render(request, 'my_template.html', context)
