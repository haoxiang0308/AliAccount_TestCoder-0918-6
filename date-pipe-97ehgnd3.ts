import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: any, format: string = 'YYYY-MM-DD'): any {
    if (!value) {
      return '';
    }

    // 创建日期对象
    const date = new Date(value);
    
    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据格式化字符串格式化日期
    switch (format) {
      case 'short':
        return date.toLocaleDateString();
      case 'long':
        return date.toLocaleDateString('en-US', { 
          year: 'numeric', 
          month: 'long', 
          day: 'numeric' 
        });
      case 'time':
        return date.toLocaleTimeString();
      case 'datetime':
        return date.toLocaleString();
      case 'MM/DD/YYYY':
        return ('0' + (date.getMonth() + 1)).slice(-2) + '/' + 
               ('0' + date.getDate()).slice(-2) + '/' + 
               date.getFullYear();
      case 'DD/MM/YYYY':
        return ('0' + date.getDate()).slice(-2) + '/' + 
               ('0' + (date.getMonth() + 1)).slice(-2) + '/' + 
               date.getFullYear();
      case 'YYYY-MM-DD':
      default:
        return date.getFullYear() + '-' + 
               ('0' + (date.getMonth() + 1)).slice(-2) + '-' + 
               ('0' + date.getDate()).slice(-2);
    }
  }
}