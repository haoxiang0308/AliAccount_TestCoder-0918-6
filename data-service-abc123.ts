import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataItem {
  id?: number;
  // Define your data structure here based on your API response
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Replace with your API endpoint

  constructor(private http: HttpClient) { }

  // GET request
  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(`${this.baseUrl}/data`);
  }

  // GET request by ID
  getDataById(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.baseUrl}/data/${id}`);
  }

  // POST request
  postData(data: DataItem): Observable<DataItem> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<DataItem>(`${this.baseUrl}/data`, data, { headers });
  }

  // PUT request
  updateData(id: number, data: DataItem): Observable<DataItem> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<DataItem>(`${this.baseUrl}/data/${id}`, data, { headers });
  }

  // DELETE request
  deleteData(id: number): Observable<any> {
    return this.http.delete(`${this.baseUrl}/data/${id}`);
  }
}