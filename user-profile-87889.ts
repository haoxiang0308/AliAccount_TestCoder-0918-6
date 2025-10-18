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
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="userProfile.avatar" alt="Profile Avatar" class="avatar">
          <div class="user-info">
            <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
            <p class="email">{{ userProfile.email }}</p>
          </div>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <label>Phone:</label>
            <span>{{ userProfile.phone }}</span>
          </div>
          
          <div class="detail-item">
            <label>Address:</label>
            <span>{{ userProfile.address }}</span>
          </div>
          
          <div class="detail-item">
            <label>Bio:</label>
            <span>{{ userProfile.bio }}</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 10px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 30px;
      width: 100%;
      max-width: 500px;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 25px;
      border-bottom: 1px solid #eee;
      padding-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
      color: #333;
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
    address: '123 Main Street, New York, NY',
    bio: 'Software developer with 5 years of experience in web development.',
    avatar: 'https://via.placeholder.com/150'
  };

  constructor() { }

  ngOnInit(): void {
  }
}