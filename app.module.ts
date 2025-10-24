import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { DateFormatPipe } from './random_date_format_pipe_1761301517';
import { AppComponent } from './app.component';

@NgModule({
  declarations: [
    AppComponent,
    DateFormatPipe
  ],
  imports: [
    BrowserModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }