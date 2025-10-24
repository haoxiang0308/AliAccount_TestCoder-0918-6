import { Component } from '@angular/core';
import { DateFormatPipe } from './random_date_format_pipe_1761301517';

@Component({
  selector: 'app-root',
  template: `
    <h1>Date Formatting Pipe Example</h1>
    <p>Current Date (default format): {{ currentDate | dateFormat }}</p>
    <p>Current Date (custom format): {{ currentDate | dateFormat:'DD/MM/YYYY' }}</p>
    <p>Current Date (with time): {{ currentDate | dateFormat:'YYYY-MM-DD HH:mm:ss' }}</p>
    <p>Current Date (with month name): {{ currentDate | dateFormat:'DD-MMM-YYYY' }}</p>
    <p>Custom Date: {{ customDate | dateFormat:'DD-MMM-YYYY' }}</p>
    <p>Invalid Date: {{ invalidDate | dateFormat }}</p>
  `,
  standalone: true,
  imports: [DateFormatPipe]
})
export class AppComponent {
  currentDate = new Date();
  customDate = '2023-12-25';
  invalidDate = 'not-a-date';
}