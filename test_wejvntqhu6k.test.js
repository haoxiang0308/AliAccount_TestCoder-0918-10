import React from 'react';
import { render, screen } from '@testing-library/react';
import ExampleComponent from './ExampleComponent';

describe('ExampleComponent', () => {
  test('renders title and children correctly', () => {
    const title = 'Test Title';
    const children = 'Test Children Content';
    
    render(<ExampleComponent title={title}>{children}</ExampleComponent>);
    
    // Check if the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check if the children content is rendered
    expect(screen.getByText(children)).toBeInTheDocument();
    
    // Check if the component has the correct class
    expect(screen.getByText(title).closest('.example-component')).toBeInTheDocument();
  });

  test('renders different content with different props', () => {
    const { rerender } = render(<ExampleComponent title="First Title">First Content</ExampleComponent>);
    
    expect(screen.getByText('First Title')).toBeInTheDocument();
    expect(screen.getByText('First Content')).toBeInTheDocument();
    
    rerender(<ExampleComponent title="Second Title">Second Content</ExampleComponent>);
    
    expect(screen.getByText('Second Title')).toBeInTheDocument();
    expect(screen.getByText('Second Content')).toBeInTheDocument();
  });

  test('handles empty children gracefully', () => {
    render(<ExampleComponent title="Empty Test"></ExampleComponent>);
    
    expect(screen.getByText('Empty Test')).toBeInTheDocument();
    // The p tag should be empty but present
    expect(screen.getByText('')).toBeInTheDocument();
  });
});