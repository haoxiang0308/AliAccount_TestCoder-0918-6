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
    <div class="user-profile" *ngIf="user">
      <h2>User Profile</h2>
      <div class="profile-card">
        <h3>{{ user.name }}</h3>
        <p><strong>Username:</strong> {{ user.username }}</p>
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> {{ user.website }}</p>
        
        <div *ngIf="user.address" class="address-section">
          <h4>Address</h4>
          <p>{{ user.address.street }}, {{ user.address.suite }}</p>
          <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
        </div>
        
        <div *ngIf="user.company" class="company-section">
          <h4>Company</h4>
          <p>{{ user.company.name }}</p>
          <p>{{ user.company.catchPhrase }}</p>
          <p>{{ user.company.bs }}</p>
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
    }
    
    .profile-card {
      background-color: #f9f9f9;
      padding: 15px;
      border-radius: 5px;
    }
    
    h2 {
      color: #333;
      border-bottom: 2px solid #007bff;
      padding-bottom: 10px;
    }
    
    h3 {
      color: #007bff;
      margin-top: 0;
    }
    
    h4 {
      color: #555;
      margin-top: 15px;
      margin-bottom: 5px;
    }
    
    p {
      margin: 8px 0;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 10px;
      border-top: 1px solid #eee;
    }
  `]
})
export class UserProfileRandomComponent {
  @Input() user: User | null = null;
}