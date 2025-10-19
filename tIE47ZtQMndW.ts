import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Пример интерфейса для типизации ответа
  id?: number;
  name?: string;
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/posts'; // Пример API

  constructor(private http: HttpClient) { }

  getData(): Observable<DataResponse[]> {
    return this.http.get<DataResponse[]>(this.apiUrl);
  }

  getDataById(id: number): Observable<DataResponse> {
    return this.http.get<DataResponse>(`${this.apiUrl}/${id}`);
  }

  postData(data: DataResponse): Observable<DataResponse> {
    return this.http.post<DataResponse>(this.apiUrl, data);
  }

  updateData(id: number, data: DataResponse): Observable<DataResponse> {
    return this.http.put<DataResponse>(`${this.apiUrl}/${id}`, data);
  }

  deleteData(id: number): Observable<any> {
    return this.http.delete(`${this.apiUrl}/${id}`);
  }
}