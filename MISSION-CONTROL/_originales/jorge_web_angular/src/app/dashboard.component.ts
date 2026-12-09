import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-dashboard',
  standalone: true,
  imports: [CommonModule],
  template: `
    <section>
      <h2 style="margin-bottom: 16px; color: #38bdf8;">Panel General de Misión</h2>
      <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px; margin-bottom: 24px;">
        <div style="background: #111827; border: 1px solid #1e293b; padding: 18px; border-radius: 8px;">
          <p style="color: #94a3b8; font-size: 13px;">Estado de la Nave</p>
          <h3 style="color: #22c55e; font-size: 24px; margin-top: 6px;">OPERATIVA</h3>
        </div>
        <div style="background: #111827; border: 1px solid #1e293b; padding: 18px; border-radius: 8px;">
          <p style="color: #94a3b8; font-size: 13px;">Combustible Principal</p>
          <h3 style="color: #38bdf8; font-size: 24px; margin-top: 6px;">{{ fuel }}%</h3>
        </div>
        <div style="background: #111827; border: 1px solid #1e293b; padding: 18px; border-radius: 8px;">
          <p style="color: #94a3b8; font-size: 13px;">Altitud Orbital</p>
          <h3 style="color: #f59e0b; font-size: 24px; margin-top: 6px;">{{ altitude }} km</h3>
        </div>
        <div style="background: #111827; border: 1px solid #1e293b; padding: 18px; border-radius: 8px;">
          <p style="color: #94a3b8; font-size: 13px;">Enlace Tierra</p>
          <h3 style="color: #a855f7; font-size: 24px; margin-top: 6px;">ESTABLE (99.8%)</h3>
        </div>
      </div>

      <div style="background: #111827; border: 1px solid #1e293b; padding: 20px; border-radius: 8px;">
        <h3 style="margin-bottom: 12px;">Controles Rápidos de Simulación</h3>
        <button (click)="boostOrbit()" style="background: #0284c7; color: white; border: none; padding: 10px 16px; border-radius: 6px; cursor: pointer; font-weight: bold; margin-right: 10px;">
          Impulso Orbital (+5 km)
        </button>
        <button (click)="refuel()" style="background: #16a34a; color: white; border: none; padding: 10px 16px; border-radius: 6px; cursor: pointer; font-weight: bold;">
          Recargar Reserva
        </button>
      </div>
    </section>
  `
})
export class DashboardComponent {
  fuel = 87;
  altitude = 408;

  boostOrbit() {
    if (this.fuel >= 3) {
      this.altitude += 5;
      this.fuel -= 3;
    }
  }

  refuel() {
    this.fuel = 100;
  }
}