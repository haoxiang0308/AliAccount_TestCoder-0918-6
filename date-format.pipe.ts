import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: any, format: string = 'YYYY-MM-DD'): string {
    if (!value) {
      return '';
    }

    // 尝试解析日期
    let date: Date;
    
    if (typeof value === 'string') {
      date = new Date(value);
    } else if (value instanceof Date) {
      date = value;
    } else {
      // 假设是时间戳
      date = new Date(value);
    }

    // 验证日期是否有效
    if (isNaN(date.getTime())) {
      console.error('Invalid date:', value);
      return '';
    }

    // 根据格式化字符串格式化日期
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hours = String(date.getHours()).padStart(2, '0');
    const minutes = String(date.getMinutes()).padStart(2, '0');
    const seconds = String(date.getSeconds()).padStart(2, '0');

    // 支持的格式化选项
    const formats: { [key: string]: string } = {
      'YYYY-MM-DD': `${year}-${month}-${day}`,
      'DD/MM/YYYY': `${day}/${month}/${year}`,
      'MM/DD/YYYY': `${month}/${day}/${year}`,
      'YYYY-MM-DD HH:mm': `${year}-${month}-${day} ${hours}:${minutes}`,
      'DD/MM/YYYY HH:mm': `${day}/${month}/${year} ${hours}:${minutes}`,
      'MM/DD/YYYY HH:mm': `${month}/${day}/${year} ${hours}:${minutes}`,
      'YYYY-MM-DD HH:mm:ss': `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`,
      'DD/MM/YYYY HH:mm:ss': `${day}/${month}/${year} ${hours}:${minutes}:${seconds}`,
      'MM/DD/YYYY HH:mm:ss': `${month}/${day}/${year} ${hours}:${minutes}:${seconds}`,
      'HH:mm:ss': `${hours}:${minutes}:${seconds}`,
      'HH:mm': `${hours}:${minutes}`,
    };

    return formats[format] || formats['YYYY-MM-DD'];
  }
}