import { Component, OnInit } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-card">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
        </div>
        <div class="profile-details">
          <p><strong>ID:</strong> {{ user.id }}</p>
          <p><strong>Name:</strong> {{ user.name }}</p>
          <p><strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a></p>
          <p><strong>Phone:</strong> {{ user.phone }}</p>
          <p><strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a></p>
          <div *ngIf="user.address" class="address-section">
            <h4>Address</h4>
            <p>{{ user.address.street }}, {{ user.address.city }} {{ user.address.zipcode }}</p>
          </div>
          <div *ngIf="user.company" class="company-section">
            <h4>Company</h4>
            <p>{{ user.company.name }}</p>
          </div>
        </div>
      </div>
      <div *ngIf="!user" class="loading">
        <p>Loading user profile...</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
      border: 1px solid #ddd;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-card {
      background-color: #f9f9f9;
      padding: 20px;
      border-radius: 6px;
    }
    
    .profile-header h3 {
      margin-top: 0;
      color: #333;
    }
    
    .profile-details p {
      margin: 10px 0;
      padding: 5px 0;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 10px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4, .company-section h4 {
      margin-top: 0;
      color: #555;
    }
    
    a {
      color: #007bff;
      text-decoration: none;
    }
    
    a:hover {
      text-decoration: underline;
    }
    
    .loading {
      text-align: center;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit(): void {
    // In a real application, this would come from a service
    this.user = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      phone: '+1-234-567-8900',
      website: 'johndoe.example.com',
      address: {
        street: '123 Main St',
        city: 'New York',
        zipcode: '10001'
      },
      company: {
        name: 'Example Corp'
      }
    };
  }
}