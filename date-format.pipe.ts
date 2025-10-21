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

    switch (format) {
      case 'short':
        return `${year}-${month}-${day}`;
      case 'long':
        return `${year}年${month}月${day}日 ${hours}:${minutes}:${minutes}`;
      case 'time':
        return `${hours}:${minutes}:${seconds}`;
      case 'datetime':
        return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
      case 'MM/dd/yyyy':
        return `${month}/${day}/${year}`;
      case 'dd-MM-yyyy':
        return `${day}-${month}-${year}`;
      default:
        return `${year}-${month}-${day}`;
    }
  }
}