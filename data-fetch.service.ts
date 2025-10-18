import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  
  constructor(private http: HttpClient) { }

  /**
   * Метод для получения данных по указанному URL
   * @param url - URL для запроса данных
   * @returns Observable с данными
   */
  getData(url: string): Observable<any> {
    return this.http.get(url);
  }

  /**
   * Метод для получения данных с указанными параметрами
   * @param url - URL для запроса данных
   * @param params - Параметры запроса
   * @returns Observable с данными
   */
  getDataWithParams(url: string, params: any): Observable<any> {
    return this.http.get(url, { params });
  }

  /**
   * Метод для отправки POST-запроса
   * @param url - URL для отправки данных
   * @param body - Тело запроса
   * @returns Observable с результатом
   */
  postData(url: string, body: any): Observable<any> {
    return this.http.post(url, body);
  }
}