import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  avatar: string;
  bio: string;
}

@Component({
  selector: 'app-user-info-card',
  template: `
    <div class="user-profile-card">
      <div class="profile-picture">
        <img [src]="user.avatar" [alt]="user.firstName + ' ' + user.lastName" class="avatar">
      </div>
      
      <div class="profile-content">
        <h2 class="user-name">{{ user.firstName }} {{ user.lastName }}</h2>
        
        <div class="contact-info">
          <p><strong>Email:</strong> {{ user.email }}</p>
          <p><strong>Phone:</strong> {{ user.phone }}</p>
          <p><strong>Address:</strong> {{ user.address }}</p>
        </div>
        
        <div class="bio-section">
          <h3>About Me</h3>
          <p>{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      max-width: 500px;
      margin: 20px auto;
      border: 1px solid #e0e0e0;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      background-color: #fff;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    .profile-picture {
      text-align: center;
      padding: 25px 20px 10px;
      background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
    }
    
    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      border: 4px solid white;
      object-fit: cover;
    }
    
    .profile-content {
      padding: 25px;
    }
    
    .user-name {
      margin-top: 0;
      margin-bottom: 20px;
      color: #333;
      text-align: center;
      font-size: 1.8em;
    }
    
    .contact-info p {
      margin: 10px 0;
      padding: 5px 0;
      border-bottom: 1px dashed #eee;
    }
    
    .contact-info strong {
      display: inline-block;
      width: 80px;
      color: #555;
    }
    
    .bio-section h3 {
      color: #444;
      margin-top: 25px;
      margin-bottom: 15px;
      padding-bottom: 8px;
      border-bottom: 1px solid #eee;
    }
    
    .bio-section p {
      line-height: 1.6;
      color: #666;
    }
  `]
})
export class UserInfoCardComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'Alex',
    lastName: 'Johnson',
    email: 'alex.johnson@example.com',
    phone: '+1 (555) 456-7890',
    address: '456 Park Avenue, Los Angeles, CA 90001',
    avatar: 'https://via.placeholder.com/120',
    bio: 'Experienced software engineer with a passion for creating elegant solutions to complex problems. I enjoy working with modern web technologies and mentoring new developers.'
  };

  constructor() { }

  ngOnInit(): void {
    // Component initialization logic would go here
  }
}