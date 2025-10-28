import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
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
      <div class="profile-card">
        <div class="profile-header">
          <img [src]="userProfile.avatar" alt="Profile Avatar" class="avatar" />
          <h1>{{ userProfile.name }}</h1>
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
            <strong>Member Since:</strong>
            <span>{{ userProfile.joinDate | date:'mediumDate' }}</span>
          </div>
          
          <div class="bio-section">
            <strong>About:</strong>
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
      background: #fff;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 30px;
      max-width: 500px;
      width: 100%;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 25px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
      border: 3px solid #e0e0e0;
    }
    
    .profile-header h1 {
      margin: 0;
      color: #333;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item strong {
      min-width: 100px;
      margin-right: 10px;
      color: #555;
    }
    
    .bio-section {
      margin-top: 15px;
    }
    
    .bio-section p {
      margin: 10px 0 0 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications.',
    avatar: 'https://via.placeholder.com/100x100/4285f4/ffffff?text=JD',
    joinDate: new Date('2022-01-15')
  };

  constructor() { }

  ngOnInit(): void {
    // Component initialization logic can go here
  }
}