import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the name and age correctly', () => {
    render(<MyComponent name="John" age={25} />);
    
    const headingElement = screen.getByRole('heading', { name: /hello, john!/i });
    expect(headingElement).toBeInTheDocument();
    
    const paragraphElement = screen.getByText(/you are 25 years old/i);
    expect(paragraphElement).toBeInTheDocument();
  });

  test('displays different values when props change', () => {
    render(<MyComponent name="Jane" age={30} />);
    
    const headingElement = screen.getByRole('heading', { name: /hello, jane!/i });
    expect(headingElement).toBeInTheDocument();
    
    const paragraphElement = screen.getByText(/you are 30 years old/i);
    expect(paragraphElement).toBeInTheDocument();
  });
});