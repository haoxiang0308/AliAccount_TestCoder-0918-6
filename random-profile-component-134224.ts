import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    city: string;
  };
  company?: {
    name: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-card">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="user-id">ID: {{ user.id }}</p>
        </div>
        <div class="profile-details">
          <p><strong>Email:</strong> {{ user.email }}</p>
          <p><strong>Phone:</strong> {{ user.phone }}</p>
          <p><strong>Website:</strong> {{ user.website }}</p>
          <div *ngIf="user.address" class="address">
            <p><strong>Address:</strong> {{ user.address.street }}, {{ user.address.city }}</p>
          </div>
          <div *ngIf="user.company" class="company">
            <p><strong>Company:</strong> {{ user.company.name }}</p>
          </div>
        </div>
      </div>
      <div *ngIf="!user" class="no-user">
        <p>No user data available</p>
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
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      background-color: #f9f9f9;
      padding: 15px;
      border-radius: 5px;
    }
    
    .profile-header {
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
      margin-bottom: 15px;
    }
    
    .user-id {
      color: #666;
      font-size: 0.9em;
    }
    
    .profile-details p {
      margin: 8px 0;
    }
    
    .address, .company {
      margin-top: 10px;
      padding: 10px;
      background-color: #f0f0f0;
      border-radius: 3px;
    }
    
    .no-user {
      text-align: center;
      color: #999;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user?: User;
}