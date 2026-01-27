import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <img *ngIf="imageUrl" [src]="imageUrl" alt="Profile Picture" class="profile-image" />
      <h2>{{ name }}</h2>
      <p class="email">{{ email }}</p>
      <p class="bio">{{ bio }}</p>
      <div class="stats">
        <span>Posts: {{ postsCount }}</span>
        <span>Followers: {{ followersCount }}</span>
        <span>Following: {{ followingCount }}</span>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 16px;
      max-width: 400px;
      margin: 16px;
      background-color: #f9f9f9;
    }
    
    .profile-image {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 12px;
    }
    
    h2 {
      margin: 8px 0;
      font-size: 20px;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 4px 0;
    }
    
    .bio {
      color: #444;
      margin: 8px 0;
      line-height: 1.5;
    }
    
    .stats {
      display: flex;
      justify-content: space-around;
      margin-top: 12px;
      padding-top: 12px;
      border-top: 1px solid #eee;
      font-size: 14px;
      color: #555;
    }
  `]
})
export class UserProfileComponent {
  @Input() name: string = '';
  @Input() email: string = '';
  @Input() bio: string = '';
  @Input() imageUrl: string = '';
  @Input() postsCount: number = 0;
  @Input() followersCount: number = 0;
  @Input() followingCount: number = 0;
}