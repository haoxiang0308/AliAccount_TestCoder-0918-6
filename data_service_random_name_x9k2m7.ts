import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Default base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request
   * @param endpoint API endpoint to call
   * @param config Optional configuration
   */
  getData<T>(endpoint: string, config?: ApiServiceConfig): Observable<T> {
    const url = config?.baseUrl ? `${config.baseUrl}/${endpoint}` : `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * POST request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param config Optional configuration
   */
  postData<T>(endpoint: string, body: any, config?: ApiServiceConfig): Observable<T> {
    const url = config?.baseUrl ? `${config.baseUrl}/${endpoint}` : `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, body);
  }

  /**
   * PUT request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param config Optional configuration
   */
  putData<T>(endpoint: string, body: any, config?: ApiServiceConfig): Observable<T> {
    const url = config?.baseUrl ? `${config.baseUrl}/${endpoint}` : `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, body);
  }

  /**
   * DELETE request
   * @param endpoint API endpoint to call
   * @param config Optional configuration
   */
  deleteData<T>(endpoint: string, config?: ApiServiceConfig): Observable<T> {
    const url = config?.baseUrl ? `${config.baseUrl}/${endpoint}` : `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}