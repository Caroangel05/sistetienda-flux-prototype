import { Component, EventEmitter, Input, Output } from '@angular/core';
import { CommonModule } from '@angular/common';

interface NavItem {
  id: string;
  label: string;
  icon: string;
}

interface AccordionSection {
  id: string;
  label: string;
  icon: string;
  isExpanded: boolean;
  children: NavItem[];
}

@Component({
  selector: 'app-sidebar-menu',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './sidebar-menu.component.html',
  styleUrls: ['./sidebar-menu.component.scss'],
})
export class SidebarMenuComponent {
  @Input() isOpen = false;
  @Output() closed = new EventEmitter<void>();
  @Output() itemSelected = new EventEmitter<string>();
  @Output() loggedOut = new EventEmitter<void>();

  activeItemId = 'productos';

  navItems: NavItem[] = [
    { id: 'productos', label: 'Productos', icon: 'grid_view' },
    { id: 'maestro-productos', label: 'Maestro de productos', icon: 'inventory_2' },
    { id: 'actualizar-inventario', label: 'Actualizar mi inventario', icon: 'sync' },
    { id: 'entrada-salida-inventario', label: 'Entrada y salida de inventario', icon: 'swap_vert' },
    { id: 'tiendas', label: 'Tiendas', icon: 'store' },
    { id: 'maestro-proveedores', label: 'Maestro de proveedores', icon: 'people_alt' },
  ];

  accordionSections: AccordionSection[] = [
    {
      id: 'abastecimiento',
      label: 'Abastecimiento',
      icon: 'local_shipping',
      isExpanded: false,
      children: [],
    },
    {
      id: 'reportes',
      label: 'Reportes',
      icon: 'bar_chart',
      isExpanded: false,
      children: [],
    },
  ];

  selectItem(itemId: string): void {
    this.activeItemId = itemId;
    this.itemSelected.emit(itemId);
  }

  toggleSection(section: AccordionSection): void {
    section.isExpanded = !section.isExpanded;
  }

  close(): void {
    this.closed.emit();
  }

  logout(): void {
    this.loggedOut.emit();
  }
}
