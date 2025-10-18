import { ComponentFixture, TestBed } from '@angular/core/testing';
import { UserProfileComponent } from './user-profile.component';
import { By } from '@angular/platform-browser';

describe('UserProfileComponent', () => {
  let component: UserProfileComponent;
  let fixture: ComponentFixture<UserProfileComponent>;

  const mockUser = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1-234-567-8900',
    address: '123 Main St, City, State 12345',
    avatar: 'https://example.com/avatar.jpg',
    bio: 'Software developer with 5 years of experience.'
  };

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [UserProfileComponent]
    })
    .compileComponents();
  });

  beforeEach(() => {
    fixture = TestBed.createComponent(UserProfileComponent);
    component = fixture.componentInstance;
    component.user = mockUser;
    fixture.detectChanges();
  });

  it('should create the component', () => {
    expect(component).toBeTruthy();
  });

  it('should display user profile information correctly', () => {
    const compiled = fixture.nativeElement;
    
    // Check if the user's name is displayed
    expect(compiled.querySelector('h1').textContent).toContain('John Doe');
    
    // Check if the email is displayed
    expect(compiled.querySelector('.profile-email').textContent).toContain('john.doe@example.com');
    
    // Check if the phone number is displayed
    expect(compiled.querySelector('.profile-phone').textContent).toContain('+1-234-567-8900');
    
    // Check if the bio is displayed
    const bioElement = compiled.querySelector('.profile-details p');
    expect(bioElement.textContent).toContain('Software developer with 5 years of experience.');
    
    // Check if the address is displayed
    const addressElements = compiled.querySelectorAll('.profile-details p');
    expect(addressElements[1].textContent).toContain('123 Main St, City, State 12345');
  });

  it('should display default avatar when user avatar is not provided', () => {
    // Create a new fixture with user without avatar
    const fixtureWithoutAvatar = TestBed.createComponent(UserProfileComponent);
    const componentWithoutAvatar = fixtureWithoutAvatar.componentInstance;
    
    const mockUserWithoutAvatar = { ...mockUser };
    mockUserWithoutAvatar.avatar = null;
    
    componentWithoutAvatar.user = mockUserWithoutAvatar;
    fixtureWithoutAvatar.detectChanges();
    
    const imgElement = fixtureWithoutAvatar.nativeElement.querySelector('.profile-avatar');
    expect(imgElement.src).toContain('https://via.placeholder.com/150');
  });

  it('should have correct CSS classes', () => {
    const container = fixture.nativeElement.querySelector('.profile-container');
    expect(container).toBeTruthy();
    
    const header = fixture.nativeElement.querySelector('.profile-header');
    expect(header).toBeTruthy();
    
    const avatar = fixture.nativeElement.querySelector('.profile-avatar');
    expect(avatar).toBeTruthy();
  });
});