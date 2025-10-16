import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders title and children correctly', () => {
    const title = 'Test Title';
    const children = 'Test Children';

    render(<MyComponent title={title}>{children}</MyComponent>);

    expect(screen.getByText(title)).toBeInTheDocument();
    expect(screen.getByText(children)).toBeInTheDocument();
  });

  test('renders different content when props change', () => {
    const { rerender } = render(<MyComponent title="Initial Title">Initial Children</MyComponent>);

    expect(screen.getByText('Initial Title')).toBeInTheDocument();
    expect(screen.getByText('Initial Children')).toBeInTheDocument();

    rerender(<MyComponent title="New Title">New Children</MyComponent>);

    expect(screen.getByText('New Title')).toBeInTheDocument();
    expect(screen.getByText('New Children')).toBeInTheDocument();
  });
});