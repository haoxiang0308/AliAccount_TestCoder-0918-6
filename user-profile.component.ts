import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase?: string;
    bs?: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo?: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-card" *ngIf="user">
      <h2>{{ user.name }}</h2>
      <div class="profile-info">
        <p><strong>ID:</strong> {{ user.id }}</p>
        <p><strong>Username:</strong> {{ user.username }}</p>
        <p><strong>Email:</strong> <a href="mailto:{{ user.email }}">{{ user.email }}</a></p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> <a href="http://{{ user.website }}" target="_blank">{{ user.website }}</a></p>
        
        <div class="address-section" *ngIf="user.address">
          <h3>Address</h3>
          <p>{{ user.address.street }}, {{ user.address.suite }}</p>
          <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
          <div *ngIf="user.address.geo" class="coordinates">
            <p><strong>Coordinates:</strong> Lat: {{ user.address.geo.lat }}, Lng: {{ user.address.geo.lng }}</p>
          </div>
        </div>
        
        <div class="company-section" *ngIf="user.company">
          <h3>Company</h3>
          <p><strong>Name:</strong> {{ user.company.name }}</p>
          <p *ngIf="user.company.catchPhrase"><strong>Catch Phrase:</strong> {{ user.company.catchPhrase }}</p>
          <p *ngIf="user.company.bs"><strong>Business:</strong> {{ user.company.bs }}</p>
        </div>
      </div>
    </div>
    
    <div *ngIf="!user" class="no-user">
      <p>No user data available</p>
    </div>
  `,
  styles: [`
    .user-profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      margin: 20px 0;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      max-width: 600px;
      font-family: Arial, sans-serif;
    }
    
    .user-profile-card h2 {
      color: #333;
      margin-top: 0;
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
    }
    
    .profile-info p {
      margin: 8px 0;
      line-height: 1.5;
    }
    
    .profile-info a {
      color: #007bff;
      text-decoration: none;
    }
    
    .profile-info a:hover {
      text-decoration: underline;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h3, .company-section h3 {
      margin-top: 0;
      color: #555;
      font-size: 1.2em;
    }
    
    .coordinates {
      font-size: 0.9em;
      color: #666;
      margin-top: 5px;
    }
    
    .no-user {
      text-align: center;
      color: #666;
      font-style: italic;
      padding: 20px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}