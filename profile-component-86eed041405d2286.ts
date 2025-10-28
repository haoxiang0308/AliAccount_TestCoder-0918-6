import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar || 'https://via.placeholder.com/150'" 
             alt="User Avatar" 
             class="avatar">
        <div class="user-info">
          <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
          <p class="join-date">Member since: {{ userProfile.joinDate | date:'longDate' }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ userProfile.email }}</span>
        </div>
        
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ userProfile.phone }}</span>
        </div>
        
        <div class="detail-item">
          <label>Address:</label>
          <span>{{ userProfile.address }}</span>
        </div>
        
        <div class="detail-item bio">
          <label>Bio:</label>
          <p>{{ userProfile.bio }}</p>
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
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .user-info h1 {
      margin: 0;
      color: #333;
    }
    
    .join-date {
      color: #777;
      font-style: italic;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #f0f0f0;
    }
    
    .detail-item label {
      font-weight: bold;
      width: 100px;
      color: #555;
    }
    
    .detail-item span, .detail-item p {
      flex: 1;
      margin: 0;
      color: #333;
    }
    
    .bio label {
      vertical-align: top;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main Street, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and learning new frameworks.',
    avatar: 'https://via.placeholder.com/150',
    joinDate: new Date('2022-01-15')
  };

  constructor() { }

  ngOnInit(): void {
    // Component initialization logic can go here
  }
}