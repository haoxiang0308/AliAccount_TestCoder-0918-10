import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: any, format: string = 'yyyy-MM-dd'): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hours = String(date.getHours()).padStart(2, '0');
    const minutes = String(date.getMinutes()).padStart(2, '0');
    const seconds = String(date.getSeconds()).padStart(2, '0');

    // 支持多种日期格式
    switch (format) {
      case 'dd/MM/yyyy':
        return `${day}/${month}/${year}`;
      case 'MM/dd/yyyy':
        return `${month}/${day}/${year}`;
      case 'yyyy-MM-dd':
        return `${year}-${month}-${day}`;
      case 'dd-MM-yyyy':
        return `${day}-${month}-${year}`;
      case 'MM-dd-yyyy':
        return `${month}-${day}-${year}`;
      case 'full':
        return `${year}年${month}月${day}日 ${hours}:${minutes}:${seconds}`;
      case 'short':
        return `${year}-${month}-${day} ${hours}:${minutes}`;
      case 'time':
        return `${hours}:${minutes}:${seconds}`;
      default:
        return `${year}-${month}-${day}`;
    }
  }
}