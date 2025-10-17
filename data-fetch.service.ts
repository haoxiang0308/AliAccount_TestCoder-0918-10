import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  
  constructor(private http: HttpClient) { }

  /**
   * Method to fetch data from a given URL
   * @param url - The URL to fetch data from
   * @returns Observable with the fetched data
   */
  getData<T>(url: string): Observable<T> {
    return this.http.get<T>(url);
  }

  /**
   * Method to post data to a given URL
   * @param url - The URL to post data to
   * @param data - The data to post
   * @returns Observable with the response
   */
  postData<T>(url: string, data: any): Observable<T> {
    return this.http.post<T>(url, data);
  }

  /**
   * Method to put data to a given URL
   * @param url - The URL to put data to
   * @param data - The data to put
   * @returns Observable with the response
   */
  putData<T>(url: string, data: any): Observable<T> {
    return this.http.put<T>(url, data);
  }

  /**
   * Method to delete data from a given URL
   * @param url - The URL to delete from
   * @returns Observable with the response
   */
  deleteData<T>(url: string): Observable<T> {
    return this.http.delete<T>(url);
  }
}