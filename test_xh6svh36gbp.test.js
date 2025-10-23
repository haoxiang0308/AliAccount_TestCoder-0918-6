import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import ButtonComponent from './ButtonComponent';

describe('ButtonComponent', () => {
  test('renders children correctly', () => {
    render(<ButtonComponent>Click me</ButtonComponent>);
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick when clicked', () => {
    const mockOnClick = jest.fn();
    render(<ButtonComponent onClick={mockOnClick}>Click me</ButtonComponent>);
    
    fireEvent.click(screen.getByTestId('test-button'));
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<ButtonComponent disabled={true}>Click me</ButtonComponent>);
    const button = screen.getByTestId('test-button');
    expect(button).toBeDisabled();
  });

  test('is enabled when disabled prop is false', () => {
    render(<ButtonComponent disabled={false}>Click me</ButtonComponent>);
    const button = screen.getByTestId('test-button');
    expect(button).not.toBeDisabled();
  });
});