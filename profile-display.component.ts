import { Component, Input } from '@angular/core';

export interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone?: string;
  website?: string;
  company?: {
    name: string;
    catchPhrase?: string;
    bs?: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo?: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-profile-display',
  template: `
    <div class="profile-card">
      <div class="profile-header">
        <div class="avatar">
          {{ user.name.charAt(0).toUpperCase() }}
        </div>
        <div class="user-basic-info">
          <h1>{{ user.name }}</h1>
          <h3>@{{ user.username }}</h3>
        </div>
      </div>
      
      <div class="profile-body">
        <div class="info-section">
          <h2>Contact Information</h2>
          <div class="info-item">
            <strong>Email:</strong>
            <a [href]="'mailto:' + user.email">{{ user.email }}</a>
          </div>
          <div class="info-item" *ngIf="user.phone">
            <strong>Phone:</strong> {{ user.phone }}
          </div>
          <div class="info-item" *ngIf="user.website">
            <strong>Website:</strong>
            <a [href]="'http://' + user.website" target="_blank">{{ user.website }}</a>
          </div>
        </div>
        
        <div class="info-section" *ngIf="user.address">
          <h2>Address</h2>
          <div class="info-item">
            <strong>Location:</strong> {{ user.address.street }}, {{ user.address.city }} {{ user.address.zipcode }}
          </div>
          <div class="info-item" *ngIf="user.address.suite">
            <strong>Suite:</strong> {{ user.address.suite }}
          </div>
        </div>
        
        <div class="info-section" *ngIf="user.company">
          <h2>Company</h2>
          <div class="info-item">
            <strong>Name:</strong> {{ user.company.name }}
          </div>
          <div class="info-item" *ngIf="user.company.catchPhrase">
            <strong>Catch Phrase:</strong> {{ user.company.catchPhrase }}
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-card {
      max-width: 500px;
      margin: 20px auto;
      border: 1px solid #e0e0e0;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      overflow: hidden;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    .profile-header {
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
      color: white;
      padding: 30px 20px;
      display: flex;
      align-items: center;
    }
    
    .avatar {
      width: 70px;
      height: 70px;
      border-radius: 50%;
      background-color: rgba(255, 255, 255, 0.2);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 28px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .user-basic-info h1 {
      margin: 0 0 5px 0;
      font-size: 24px;
    }
    
    .user-basic-info h3 {
      margin: 0;
      font-weight: normal;
      opacity: 0.8;
      font-size: 16px;
    }
    
    .profile-body {
      padding: 20px;
    }
    
    .info-section {
      margin-bottom: 25px;
    }
    
    .info-section h2 {
      margin: 0 0 15px 0;
      padding-bottom: 8px;
      border-bottom: 1px solid #eee;
      color: #333;
    }
    
    .info-item {
      margin-bottom: 10px;
      display: flex;
    }
    
    .info-item strong {
      display: inline-block;
      width: 100px;
      color: #555;
    }
    
    .info-item a {
      color: #2575fc;
      text-decoration: none;
    }
    
    .info-item a:hover {
      text-decoration: underline;
    }
  `]
})
export class ProfileDisplayComponent {
  @Input() user: User = {
    id: 0,
    name: '',
    email: '',
    username: '',
    phone: '',
    website: '',
    company: {
      name: '',
      catchPhrase: '',
      bs: ''
    },
    address: {
      street: '',
      suite: '',
      city: '',
      zipcode: ''
    }
  };
}