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
          <img [src]="userProfile.avatar || 'https://via.placeholder.com/150'" 
               alt="Profile Picture" 
               class="profile-avatar">
          <h2>{{ userProfile.firstName }} {{ userProfile.lastName }}</h2>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>Email:</strong>
            <span>{{ userProfile.email }}</span>
          </div>
          
          <div class="detail-item">
            <strong>Phone:</strong>
            <span>{{ userProfile.phone }}</span>
          </div>
          
          <div class="detail-item">
            <strong>Address:</strong>
            <span>{{ userProfile.address }}</span>
          </div>
          
          <div class="detail-item">
            <strong>Bio:</strong>
            <p>{{ userProfile.bio }}</p>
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
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 20px;
      max-width: 500px;
      width: 100%;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
      border: 4px solid #e0e0e0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
    }
    
    .detail-item strong {
      display: inline-block;
      width: 80px;
      color: #555;
    }
    
    .detail-item p {
      margin: 5px 0;
      color: #666;
      line-height: 1.5;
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
    bio: 'Software developer with 5+ years of experience in web technologies. Passionate about creating user-friendly applications.',
    avatar: 'https://via.placeholder.com/150'
  };

  constructor() { }

  ngOnInit(): void {
    // You can load user data from a service here
  }
}