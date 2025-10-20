import { Component, Input } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>{{ user.name }}</h2>
        <p class="username">@{{ user.username }}</p>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <strong>Email:</strong> {{ user.email }}
        </div>
        <div class="detail-item">
          <strong>Phone:</strong> {{ user.phone }}
        </div>
        <div class="detail-item">
          <strong>Website:</strong> {{ user.website }}
        </div>
        
        <div *ngIf="user.address" class="address-section">
          <h3>Address</h3>
          <div class="detail-item">
            <strong>Street:</strong> {{ user.address.street }}, {{ user.address.suite }}
          </div>
          <div class="detail-item">
            <strong>City:</strong> {{ user.address.city }}
          </div>
          <div class="detail-item">
            <strong>Zipcode:</strong> {{ user.address.zipcode }}
          </div>
        </div>
        
        <div *ngIf="user.company" class="company-section">
          <h3>Company</h3>
          <div class="detail-item">
            <strong>Name:</strong> {{ user.company.name }}
          </div>
          <div class="detail-item">
            <strong>Catch Phrase:</strong> {{ user.company.catchPhrase }}
          </div>
          <div class="detail-item">
            <strong>BS:</strong> {{ user.company.bs }}
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-header h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      margin: 0 0 15px 0;
    }
    
    .profile-details {
      margin-top: 15px;
    }
    
    .detail-item {
      margin-bottom: 10px;
      padding: 8px 0;
      border-bottom: 1px solid #eee;
    }
    
    .address-section, .company-section {
      margin-top: 20px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    h3 {
      margin: 0 0 10px 0;
      color: #444;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: User;
}