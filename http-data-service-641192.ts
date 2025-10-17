import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse {
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class HttpDataService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  /**
   * GET request to fetch data
   * @param endpoint API endpoint to fetch data from
   * @param options Optional request options
   * @returns Observable of the API response
   */
  getData<T = ApiResponse>(endpoint: string, options?: { params?: HttpParams, headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, options).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  /**
   * POST request to send data
   * @param endpoint API endpoint to send data to
   * @param data Data to send in the request body
   * @param options Optional request options
   * @returns Observable of the API response
   */
  postData<T = ApiResponse>(endpoint: string, data: any, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const defaultHeaders = new HttpHeaders({ 'Content-Type': 'application/json' });
    const headers = options?.headers || defaultHeaders;
    
    return this.http.post<T>(url, data, { headers, ...options }).pipe(
      catchError(this.handleError)
    );
  }

  /**
   * PUT request to update data
   * @param endpoint API endpoint to update data at
   * @param data Data to send in the request body
   * @param options Optional request options
   * @returns Observable of the API response
   */
  putData<T = ApiResponse>(endpoint: string, data: any, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const defaultHeaders = new HttpHeaders({ 'Content-Type': 'application/json' });
    const headers = options?.headers || defaultHeaders;
    
    return this.http.put<T>(url, data, { headers, ...options }).pipe(
      catchError(this.handleError)
    );
  }

  /**
   * DELETE request to remove data
   * @param endpoint API endpoint to delete data from
   * @param options Optional request options
   * @returns Observable of the API response
   */
  deleteData<T = ApiResponse>(endpoint: string, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url, options).pipe(
      catchError(this.handleError)
    );
  }

  /**
   * Error handler
   * @param error HTTP error
   * @returns Error message observable
   */
  private handleError(error: any) {
    let errorMessage = '';
    if (error.error instanceof ErrorEvent) {
      // Client-side error
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    console.error(errorMessage);
    return throwError(() => errorMessage);
  }
}