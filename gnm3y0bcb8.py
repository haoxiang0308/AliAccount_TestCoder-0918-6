from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view example with additional functionality
def another_view(request):
    """
    Another example view with more complex logic.
    """
    if request.method == 'POST':
        # Handle POST request
        data = request.POST.get('data', '')
        context = {'received_data': data}
        return render(request, 'post_result.html', context)
    else:
        # Handle GET request
        context = {
            'message': 'Welcome to our site!',
            'page_title': 'Home Page'
        }
        return render(request, 'home.html', context)