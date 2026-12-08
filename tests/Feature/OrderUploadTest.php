<?php

namespace Tests\Feature;

use App\Jobs\KirimEmailPesanan;
use App\Models\Brand;
use App\Models\Car;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Notification;
use Illuminate\Support\Facades\Queue;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class OrderUploadTest extends TestCase
{
    use RefreshDatabase;

    public function test_buyer_bisa_mengirim_pesanan_beserta_file_ktp(): void
    {
        Queue::fake();
        Notification::fake();
        Storage::fake('local');

        $buyer = User::factory()->create(['role' => 'buyer']);
        $brand = Brand::create(['name' => 'Toyota']);
        $car = Car::create([
            'brand_id' => $brand->id,
            'name' => 'Avanza',
            'year' => 2026,
            'price' => 250000000,
            'mileage' => 10,
            'transmission' => 'Otomatis',
            'fuel' => 'Bensin',
            'status' => 'tersedia',
        ]);

        $ktp = UploadedFile::fake()->create('ktp.pdf', 100, 'application/pdf');

        $response = $this->actingAs($buyer)->post(route('buyer.orders.store', $car), [
            'phone' => '081234567890',
            'note' => 'Ingin survei',
            'document' => $ktp,
        ]);

        $response->assertRedirect(route('buyer.orders.index'));
        $this->assertDatabaseHas('orders', [
            'user_id' => $buyer->id,
            'car_id' => $car->id,
            'phone' => '081234567890',
            'status' => 'Pending',
        ]);

        $order = $buyer->orders()->first();
        Storage::disk('local')->assertExists($order->document);
        Queue::assertPushed(KirimEmailPesanan::class);
    }

    public function test_form_detail_mobil_menggunakan_multipart(): void
    {
        $brand = Brand::create(['name' => 'Honda']);
        $car = Car::create([
            'brand_id' => $brand->id,
            'name' => 'Brio',
            'year' => 2026,
            'price' => 180000000,
            'mileage' => 10,
            'transmission' => 'Manual',
            'fuel' => 'Bensin',
            'status' => 'tersedia',
        ]);
        $buyer = User::factory()->create(['role' => 'buyer']);

        $this->actingAs($buyer)
            ->get(route('cars.show', $car))
            ->assertOk()
            ->assertSee('enctype="multipart/form-data"', false);
    }
}
