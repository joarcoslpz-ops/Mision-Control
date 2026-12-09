import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-navigation',
  standalone: true,
  imports: [CommonModule, FormsModule],
  template: `
    <section>
      <h2 style="margin-bottom: 16px; color: #38bdf8;">Navegación y Trayectoria Espacial</h2>

      <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 20px;">
        <div style="background: #111827; border: 1px solid #1e293b; padding: 20px; border-radius: 8px;">
          <h3 style="margin-bottom: 12px;">Coordenadas Actuales</h3>
          <p style="margin-bottom: 8px; color: #94a3b8;">Sector: <strong style="color: #fff;">{{ selectedSector }}</strong></p>
          <p style="margin-bottom: 8px; color: #94a3b8;">Velocidad Orbital: <strong style="color: #38bdf8;">27,600 km/h</strong></p>
          <p style="margin-bottom: 16px; color: #94a3b8;">Inclinación: <strong style="color: #22c55e;">51.6°</strong></p>

          <label style="display: block; margin-bottom: 6px; font-size: 14px;">Seleccionar Destino Orbital:</label>
          <select [(ngModel)]="selectedSector" style="width: 100%; padding: 10px; background: #0b0f19; color: white; border: 1px solid #334155; border-radius: 6px; margin-bottom: 12px;">
            <option value="Órbita Terrestre Baja (LEO)">Órbita Terrestre Baja (LEO)</option>
            <option value="Estación Espacial Lunar (Gateway)">Estación Espacial Lunar (Gateway)</option>
            <option value="Transferencia Orbital Marte">Transferencia Orbital Marte</option>
          </select>

          <button (click)="calculateRoute()" style="width: 100%; background: #0284c7; color: white; border: none; padding: 10px; border-radius: 6px; cursor: pointer; font-weight: bold;">
            Trazar Rumbo
          </button>
        </div>

        <div style="background: #111827; border: 1px solid #1e293b; padding: 20px; border-radius: 8px;">
          <h3 style="margin-bottom: 12px;">Bitácora de Maniobras</h3>
          <p style="color: #22c55e; margin-bottom: 12px;">{{ statusMessage }}</p>
          <ul style="list-style: none; color: #cbd5e1; line-height: 1.8;">
            <li>• Acoplamiento giroscópico calibrado</li>
            <li>• Propulsores RCS listos para ignición</li>
            <li>• Trayectoria libre de desechos orbitales</li>
          </ul>
        </div>
      </div>
    </section>
  `
})
export class NavigationComponent {
  selectedSector = 'Órbita Terrestre Baja (LEO)';
  statusMessage = 'Rumbo estable hacia Órbita Terrestre Baja (LEO).';

  calculateRoute() {
    this.statusMessage = `Trayectoria recalculada y fijada hacia: ${this.selectedSector}.`;
  }
}