from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to the sample page!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with additional functionality
def another_view(request):
    """
    Another example Django view
    """
    # You can add logic here to process data
    data = {
        'page_title': 'My Django Page',
        'content': 'This is content from the view',
    }
    
    # Render the template with the context data
    return render(request, 'another_template.html', data)