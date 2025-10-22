import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  bio?: string;
  avatar?: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="'Avatar of ' + user.name"
          class="avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <div class="user-info">
          <h2>{{ user.name }}</h2>
          <p class="username">@{{ user.username }}</p>
          <p class="email">{{ user.email }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item" *ngIf="user.bio">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="detail-item">
          <label>Member since:</label>
          <p>{{ user.joinDate | date:'longDate' }}</p>
        </div>
        
        <div class="detail-item">
          <label>Status:</label>
          <span 
            [class]="user.isActive ? 'status-active' : 'status-inactive'"
          >
            {{ user.isActive ? 'Active' : 'Inactive' }}
          </span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 15px;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      font-weight: bold;
      margin-right: 15px;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      margin: 0 0 5px 0;
      color: #666;
      font-style: italic;
    }
    
    .email {
      margin: 0;
      color: #888;
    }
    
    .profile-details {
      border-top: 1px solid #eee;
      padding-top: 15px;
    }
    
    .detail-item {
      margin-bottom: 15px;
      display: flex;
      flex-direction: column;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
      margin-bottom: 3px;
    }
    
    .detail-item p {
      margin: 0;
      color: #333;
    }
    
    .status-active {
      color: green;
      font-weight: bold;
    }
    
    .status-inactive {
      color: red;
      font-weight: bold;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}