import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import Button from './Button';

describe('Button Component', () => {
  const mockClick = jest.fn();

  beforeEach(() => {
    mockClick.mockClear();
  });

  test('renders children correctly', () => {
    render(<Button>Click me</Button>);
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick when clicked', () => {
    render(<Button onClick={mockClick}>Test Button</Button>);
    fireEvent.click(screen.getByText('Test Button'));
    expect(mockClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<Button disabled={true}>Disabled Button</Button>);
    const button = screen.getByText('Disabled Button');
    expect(button).toBeDisabled();
  });

  test('is enabled when disabled prop is false', () => {
    render(<Button disabled={false} onClick={mockClick}>Enabled Button</Button>);
    const button = screen.getByText('Enabled Button');
    expect(button).not.toBeDisabled();
  });

  test('applies correct variant class', () => {
    render(<Button variant="secondary">Secondary Button</Button>);
    const button = screen.getByText('Secondary Button');
    expect(button).toHaveClass('btn-secondary');
  });

  test('defaults to primary variant when no variant is specified', () => {
    render(<Button>Default Button</Button>);
    const button = screen.getByText('Default Button');
    expect(button).toHaveClass('btn-primary');
  });
});