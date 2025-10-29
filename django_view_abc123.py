from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with more functionality
def another_view(request):
    """
    Another example Django view with conditional logic
    """
    if request.method == 'POST':
        # Handle POST request
        context = {'message': 'Received POST request'}
        return render(request, 'post_response.html', context)
    else:
        # Handle GET request
        context = {
            'title': 'Welcome',
            'greeting': 'Hello, welcome to our site!',
            'user_authenticated': request.user.is_authenticated
        }
        return render(request, 'welcome.html', context)