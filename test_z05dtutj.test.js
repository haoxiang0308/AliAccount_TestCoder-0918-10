import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<MyComponent title={title} description={description} />);
    
    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders without crashing with empty props', () => {
    render(<MyComponent />);
    
    // Check that component renders without errors
    expect(screen.queryByRole('heading')).toBeInTheDocument();
  });

  test('applies correct class name to container', () => {
    render(<MyComponent title="Sample Title" description="Sample Description" />);
    
    const container = screen.getByRole('generic', { hidden: true }); // div element
    expect(container).toHaveClass('my-component');
  });
});