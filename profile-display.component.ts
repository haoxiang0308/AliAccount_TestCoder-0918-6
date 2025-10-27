import { Component, Input, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  jobTitle?: string;
  department?: string;
  location?: string;
  startDate?: Date;
  bio?: string;
  profileImage?: string;
}

@Component({
  selector: 'app-profile-display',
  template: `
    <div class="profile-wrapper">
      <div class="profile-card">
        <header class="profile-header">
          <img 
            [src]="user.profileImage || 'https://via.placeholder.com/150/4a86e8/ffffff?text=' + getInitials()" 
            [alt]="'Profile image of ' + user.firstName + ' ' + user.lastName"
            class="profile-image"
          >
          <div class="profile-name">
            <h1>{{ user.firstName }} {{ user.lastName }}</h1>
            <p class="title" *ngIf="user.jobTitle">{{ user.jobTitle }}</p>
            <p class="department" *ngIf="user.department">{{ user.department }}</p>
          </div>
        </header>

        <section class="profile-body">
          <div class="contact-info">
            <h3>Contact Information</h3>
            <ul>
              <li *ngIf="user.email">
                <strong>Email:</strong> 
                <a [href]="'mailto:' + user.email">{{ user.email }}</a>
              </li>
              <li *ngIf="user.phone">
                <strong>Phone:</strong> {{ user.phone }}
              </li>
              <li *ngIf="user.location">
                <strong>Location:</strong> {{ user.location }}
              </li>
              <li *ngIf="user.startDate">
                <strong>Start Date:</strong> {{ user.startDate | date }}
              </li>
            </ul>
          </div>

          <div class="bio-section" *ngIf="user.bio">
            <h3>About</h3>
            <p>{{ user.bio }}</p>
          </div>
        </section>
      </div>
    </div>
  `,
  styles: [`
    .profile-wrapper {
      display: flex;
      justify-content: center;
      padding: 20px;
      background-color: #f5f7fa;
    }

    .profile-card {
      background: white;
      border-radius: 12px;
      box-shadow: 0 6px 16px rgba(0, 0, 0, 0.08);
      max-width: 600px;
      width: 100%;
      overflow: hidden;
    }

    .profile-header {
      display: flex;
      align-items: center;
      padding: 30px;
      background: linear-gradient(135deg, #4a86e8, #6d9eeb);
      color: white;
    }

    .profile-image {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      border: 3px solid white;
      margin-right: 20px;
    }

    .profile-name h1 {
      margin: 0 0 5px 0;
      font-size: 1.8rem;
    }

    .title {
      margin: 0 0 3px 0;
      font-weight: normal;
      opacity: 0.9;
    }

    .department {
      margin: 0;
      font-weight: normal;
      opacity: 0.8;
    }

    .profile-body {
      padding: 25px;
    }

    .contact-info h3,
    .bio-section h3 {
      color: #333;
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
      margin-top: 0;
    }

    .contact-info ul {
      list-style: none;
      padding: 0;
    }

    .contact-info li {
      padding: 8px 0;
      display: flex;
    }

    .contact-info strong {
      display: inline-block;
      width: 100px;
      color: #555;
    }

    .contact-info a {
      color: #4a86e8;
      text-decoration: none;
    }

    .contact-info a:hover {
      text-decoration: underline;
    }

    .bio-section p {
      line-height: 1.6;
      color: #666;
    }
  `]
})
export class ProfileDisplayComponent implements OnInit {
  @Input() user: UserProfile = {
    id: 1,
    firstName: 'Jane',
    lastName: 'Smith',
    email: 'jane.smith@example.com',
    phone: '+1 (555) 987-6543',
    jobTitle: 'Senior Developer',
    department: 'Engineering',
    location: 'San Francisco, CA',
    startDate: new Date('2020-03-15'),
    bio: 'Passionate software engineer with expertise in Angular and TypeScript. Committed to writing clean, maintainable code and mentoring junior developers.',
    profileImage: ''
  };

  constructor() { }

  ngOnInit(): void {
  }

  getInitials(): string {
    return `${this.user.firstName.charAt(0)}${this.user.lastName.charAt(0)}`;
  }
}