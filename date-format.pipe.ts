import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: Date | string | number | null | undefined, format: string = 'yyyy-MM-dd'): string {
    if (!value) {
      return '';
    }

    // 创建日期对象
    let date: Date;
    if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      date = new Date(value);
    } else {
      date = value as Date;
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据格式字符串格式化日期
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
      .replace(/ss/g, seconds.toString().padStart(2, '0'))
      .replace(/yy/g, year.toString().slice(-2))
      .replace(/M/g, month.toString())
      .replace(/d/g, day.toString())
      .replace(/H/g, hours.toString())
      .replace(/m/g, minutes.toString())
      .replace(/s/g, seconds.toString());
  }
}