import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="user.avatar" alt="{{user.firstName}} {{user.lastName}}" class="avatar">
        <div class="user-info">
          <h1>{{user.firstName}} {{user.lastName}}</h1>
          <p class="email">{{user.email}}</p>
          <p class="phone">{{user.phone}}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <h2>About</h2>
        <p>{{user.bio}}</p>
        
        <div class="info-grid">
          <div class="info-item">
            <label>Member Since:</label>
            <span>{{user.joinDate | date}}</span>
          </div>
          <div class="info-item">
            <label>Status:</label>
            <span [class.active]="user.isActive" [class.inactive]="!user.isActive">
              {{user.isActive ? 'Active' : 'Inactive'}}
            </span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email, .phone {
      margin: 5px 0;
      color: #666;
    }
    
    .profile-details h2 {
      margin-top: 0;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
      color: #444;
    }
    
    .info-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 15px;
      margin-top: 15px;
    }
    
    .info-item {
      display: flex;
      flex-direction: column;
    }
    
    .info-item label {
      font-weight: bold;
      margin-bottom: 5px;
      color: #555;
    }
    
    .active {
      color: green;
    }
    
    .inactive {
      color: red;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    avatar: 'https://via.placeholder.com/100',
    bio: 'Software developer with 5 years of experience in web technologies.',
    joinDate: new Date('2022-01-15'),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
  }
}