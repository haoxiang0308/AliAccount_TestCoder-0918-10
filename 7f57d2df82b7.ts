import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: Date | string | number, format: string = 'yyyy-MM-dd'): string {
    if (!value) {
      return '';
    }

    let date: Date;

    // 将输入值转换为Date对象
    if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      // 假设是时间戳
      date = new Date(value);
    } else {
      date = value as Date;
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据格式字符串格式化日期
    switch (format) {
      case 'short':
        return this.formatShortDate(date);
      case 'long':
        return this.formatLongDate(date);
      case 'time':
        return this.formatTime(date);
      case 'datetime':
        return this.formatDateTime(date);
      case 'dd/MM/yyyy':
        return this.formatDateWithSeparator(date, '/');
      case 'MM-dd-yyyy':
        return this.formatDateWithSeparator(date, '-');
      default:
        return this.formatDefault(date);
    }
  }

  private formatDefault(date: Date): string {
    return `${date.getFullYear()}-${this.pad(date.getMonth() + 1)}-${this.pad(date.getDate())}`;
  }

  private formatShortDate(date: Date): string {
    return `${date.getMonth() + 1}/${date.getDate()}/${date.getFullYear()}`;
  }

  private formatLongDate(date: Date): string {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return `${months[date.getMonth()]}, ${date.getDate()}, ${date.getFullYear()}`;
  }

  private formatTime(date: Date): string {
    return `${this.pad(date.getHours())}:${this.pad(date.getMinutes())}:${this.pad(date.getSeconds())}`;
  }

  private formatDateTime(date: Date): string {
    return `${this.formatDefault(date)} ${this.formatTime(date)}`;
  }

  private formatDateWithSeparator(date: Date, separator: string): string {
    return `${this.pad(date.getDate())}${separator}${this.pad(date.getMonth() + 1)}${separator}${date.getFullYear()}`;
  }

  private pad(num: number): string {
    return num < 10 ? `0${num}` : `${num}`;
  }
}