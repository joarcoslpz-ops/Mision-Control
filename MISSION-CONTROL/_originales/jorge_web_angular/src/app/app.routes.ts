import { Routes } from '@angular/router';
import { DashboardComponent } from './dashboard.component';
import { TelemetryComponent } from './telemetry.component';
import { NavigationComponent } from './navigation.component';

export const routes: Routes = [
  { path: '', component: DashboardComponent },
  { path: 'telemetry', component: TelemetryComponent },
  { path: 'navigation', component: NavigationComponent },
  { path: '**', redirectTo: '' }
];