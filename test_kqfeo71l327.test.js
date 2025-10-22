import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the name and age correctly', () => {
    render(<MyComponent name="John" age={25} />);
    
    expect(screen.getByText(/Hello, John!/i)).toBeInTheDocument();
    expect(screen.getByText(/You are 25 years old./i)).toBeInTheDocument();
  });

  test('renders different name and age correctly', () => {
    render(<MyComponent name="Jane" age={30} />);
    
    expect(screen.getByText(/Hello, Jane!/i)).toBeInTheDocument();
    expect(screen.getByText(/You are 30 years old./i)).toBeInTheDocument();
  });

  test('handles empty name prop', () => {
    render(<MyComponent name="" age={0} />);
    
    expect(screen.getByText(/Hello, !/i)).toBeInTheDocument();
    expect(screen.getByText(/You are 0 years old./i)).toBeInTheDocument();
  });
});