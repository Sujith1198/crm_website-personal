import { Component, OnInit, signal, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router, ActivatedRoute, RouterLink } from '@angular/router';
import { UserService, ToastService } from '@crm/services';
import { User } from '@crm/models';

@Component({
  selector: 'app-user-details',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './user-details.component.html',
})
export class UserDetailsComponent implements OnInit {
  private userService = inject(UserService);
  private toast       = inject(ToastService);
  private router      = inject(Router);
  private route       = inject(ActivatedRoute);

  user = signal<User | null>(null);
  loading = signal(true);
  generatingKey = signal(false);
  generatedApiKey = signal<string | null>(null);

  ngOnInit(): void {
    const id = this.route.snapshot.paramMap.get('id');
    if (!id) {
      this.router.navigate(['/users']);
      return;
    }

    this.loadUser(+id);
  }

  loadUser(id: number): void {
    this.loading.set(true);
    this.userService.getById(id).subscribe({
      next: (res) => {
        this.user.set(res.data);
        this.loading.set(false);
      },
      error: () => {
        this.toast.error('Error', 'Unable to load user details.');
        this.router.navigate(['/users']);
      },
    });
  }

  generateApiKey(): void {
    const user = this.user();
    if (!user) {
      return;
    }

    this.generatingKey.set(true);
    this.userService.generateApiKey(user.id).subscribe({
      next: (res) => {
        this.generatedApiKey.set(res.data.api_key);
        this.user.update((current) => current ? { ...current, has_api_key: true } : current);
        this.toast.success('API Key generated', 'Copy the key now; it cannot be shown again.');
      },
      error: () => {
        this.toast.error('Error', 'Unable to generate API key.');
      },
      complete: () => {
        this.generatingKey.set(false);
      },
    });
  }
}
