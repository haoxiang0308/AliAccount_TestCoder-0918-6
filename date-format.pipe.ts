import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: Date | string | number | null | undefined, format: string = 'yyyy-MM-dd'): string {
    if (value === null || value === undefined) {
      return '';
    }

    let date: Date;

    // 根据输入类型转换为Date对象
    if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      // 假设数字是时间戳
      date = new Date(value);
    } else if (value instanceof Date) {
      date = value;
    } else {
      return '';
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据指定格式格式化日期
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
        return this.formatCustomDate(date, 'dd/MM/yyyy');
      case 'MM/dd/yyyy':
        return this.formatCustomDate(date, 'MM/dd/yyyy');
      case 'yyyy-MM-dd HH:mm':
        return this.formatCustomDate(date, 'yyyy-MM-dd HH:mm');
      default:
        return this.formatCustomDate(date, format);
    }
  }

  private formatShortDate(date: Date): string {
    return date.toLocaleDateString();
  }

  private formatLongDate(date: Date): string {
    return date.toLocaleDateString('en-US', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
  }

  private formatTime(date: Date): string {
    return date.toLocaleTimeString();
  }

  private formatDateTime(date: Date): string {
    return date.toLocaleString();
  }

  private formatCustomDate(date: Date, format: string): string {
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();
    const hours = date.getHours();
    const minutes = date.getMinutes();
    const seconds = date.getSeconds();

    // 替换格式字符串中的占位符
    return format
      .replace(/yyyy/g, year.toString())
      .replace(/MM/g, month.toString().padStart(2, '0'))
      .replace(/dd/g, day.toString().padStart(2, '0'))
      .replace(/HH/g, hours.toString().padStart(2, '0'))
      .replace(/mm/g, minutes.toString().padStart(2, '0'))
      .replace(/ss/g, seconds.toString().padStart(2, '0'));
  }
}