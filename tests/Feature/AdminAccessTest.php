<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Carbon;
use Maatwebsite\Excel\Facades\Excel;
use Tests\TestCase;

class AdminAccessTest extends TestCase
{
    use RefreshDatabase;

    public function test_guest_export_diarahkan_ke_login(): void
    {
        $this->get(route('admin.orders.export'))
            ->assertRedirect(route('login'));
    }

    public function test_buyer_export_diarahkan_ke_beranda_dengan_pesan_khusus_admin(): void
    {
        $buyer = User::factory()->create(['role' => 'buyer']);

        $this->actingAs($buyer)
            ->get(route('admin.orders.export'))
            ->assertRedirect(route('home'))
            ->assertSessionHas('error', 'Halaman tersebut khusus admin.');
    }

    public function test_admin_bisa_mengunduh_export_pesanan(): void
    {
        Excel::fake();
        Carbon::setTestNow('2026-12-08 10:00:00');

        try {
            $admin = User::factory()->create(['role' => 'admin']);

            $this->actingAs($admin)
                ->get(route('admin.dashboard'))
                ->assertOk();

            $this->actingAs($admin)
                ->get(route('admin.orders.export'))
                ->assertOk();

            Excel::assertDownloaded('pesanan-20261208-100000.xlsx');
        } finally {
            Carbon::setTestNow();
        }
    }
}
