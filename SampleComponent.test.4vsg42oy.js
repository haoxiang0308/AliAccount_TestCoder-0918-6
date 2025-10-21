import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<SampleComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders with empty props without crashing', () => {
    render(<SampleComponent />);
    
    // Check that component renders without errors
    expect(screen.queryByRole('heading')).toBeInTheDocument();
  });

  test('displays correct heading level', () => {
    const title = 'Sample Title';
    render(<SampleComponent title={title} description="Sample Description" />);
    
    const headingElement = screen.getByText(title);
    expect(headingElement.tagName).toBe('H1');
  });
});