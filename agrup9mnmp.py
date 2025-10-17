from django.shortcuts import render
from django.http import HttpResponse

def sample_template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from the Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)

# Alternative view with additional error handling
def template_view_with_error_handling(request):
    """
    A Django view with error handling that renders a template.
    """
    try:
        # Prepare context data
        context = {
            'page_title': 'Welcome Page',
            'content': 'This is a sample template rendered by Django.',
            'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False
        }
        
        # Render the template
        return render(request, 'welcome_template.html', context)
    
    except Exception as e:
        # In case of error, return an error response
        return HttpResponse(f"Error rendering template: {str(e)}", status=500)