import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with the correct name', () => {
    render(<MyComponent name="John" />);
    
    expect(screen.getByText(/Hello, John!/i)).toBeInTheDocument();
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick function when button is clicked', () => {
    const mockOnClick = jest.fn();
    render(<MyComponent name="Jane" onClick={mockOnClick} />);
    
    fireEvent.click(screen.getByText('Click me'));
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('displays different name based on props', () => {
    const { rerender } = render(<MyComponent name="Alice" />);
    
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
    
    rerender(<MyComponent name="Bob" />);
    expect(screen.getByText(/Hello, Bob!/i)).toBeInTheDocument();
  });
});