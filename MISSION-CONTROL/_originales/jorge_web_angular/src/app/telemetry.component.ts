import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-telemetry',
  standalone: true,
  imports: [CommonModule],
  template: `
    <section>
      <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;">
        <h2 style="color: #38bdf8;">Sensores y Telemetría en Tiempo Real</h2>
        <button (click)="refreshSensors()" style="background: #0284c7; color: white; border: none; padding: 8px 14px; border-radius: 6px; cursor: pointer; font-weight: bold;">
          Actualizar Lecturas
        </button>
      </div>

      <div style="background: #111827; border: 1px solid #1e293b; border-radius: 8px; overflow: hidden;">
        <table style="width: 100%; border-collapse: collapse; text-align: left;">
          <thead>
            <tr style="background: #1e293b; color: #38bdf8;">
              <th style="padding: 12px;">Subsistema</th>
              <th style="padding: 12px;">Lectura Actual</th>
              <th style="padding: 12px;">Rango Nominal</th>
              <th style="padding: 12px;">Estado</th>
            </tr>
          </thead>
          <tbody>
            <tr *ngFor="let item of sensors" style="border-top: 1px solid #1e293b;">
              <td style="padding: 12px;">{{ item.name }}</td>
              <td style="padding: 12px; font-weight: bold;">{{ item.value }}</td>
              <td style="padding: 12px; color: #94a3b8;">{{ item.range }}</td>
              <td style="padding: 12px; color: #22c55e; font-weight: bold;">{{ item.status }}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </section>
  `
})
export class TelemetryComponent {
  sensors = [
    { name: 'Temperatura Casco Exterior', value: '-42 °C', range: '-120 °C a +80 °C', status: 'NOMINAL' },
    { name: 'Presión Cabina Interna', value: '101.3 kPa', range: '98 - 103 kPa', status: 'NOMINAL' },
    { name: 'Nivel de Oxígeno (O2)', value: '21.0 %', range: '19.5 - 23.5 %', status: 'ÓPTIMO' },
    { name: 'Baterías Solares', value: '94 %', range: '20 - 100 %', status: 'CARGANDO' },
    { name: 'Radiación Cósmica', value: '0.42 mSv/h', range: '< 1.50 mSv/h', status: 'SEGURO' }
  ];

  refreshSensors() {
    const temp = (-45 + Math.floor(Math.random() * 10));
    const bat = (90 + Math.floor(Math.random() * 10));
    this.sensors[0].value = `${temp} °C`;
    this.sensors[3].value = `${bat} %`;
  }
}