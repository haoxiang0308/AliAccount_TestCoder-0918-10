import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Default API endpoint

  private httpOptions = {
    headers: new HttpHeaders({
      'Content-Type': 'application/json'
    })
  };

  constructor(private http: HttpClient) { }

  /**
   * Generic GET request
   * @param endpoint API endpoint to fetch data from
   * @returns Observable of the response
   */
  getData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, this.httpOptions);
  }

  /**
   * Generic POST request
   * @param endpoint API endpoint to send data to
   * @param data Data to be sent in the request body
   * @returns Observable of the response
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, data, this.httpOptions);
  }

  /**
   * Generic PUT request
   * @param endpoint API endpoint to update data at
   * @param data Data to be sent in the request body
   * @returns Observable of the response
   */
  putData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, data, this.httpOptions);
  }

  /**
   * Generic DELETE request
   * @param endpoint API endpoint to delete data from
   * @returns Observable of the response
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url, this.httpOptions);
  }

  /**
   * Method to set a custom base URL
   * @param baseUrl New base URL to use for requests
   */
  setBaseUrl(baseUrl: string): void {
    this.baseUrl = baseUrl;
  }
}