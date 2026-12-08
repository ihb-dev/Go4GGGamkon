<?php

namespace App\Models;

use App\Traits\ModelIdEncDec;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Coupon extends Model
{
    use HasFactory;
    use ModelIdEncDec;

    protected $fillable = [
        'code',
        'discount_type',
        'discount_value',
        'expires_at',
        'max_use_limit',
        'total_used',
        'seller_id',
        'admin_approval',
        'status',
    ];

    public function seller()
    {
        return $this->belongsTo(User::class, 'seller_id');
    }

    /**
     * Scope a query to only include approved
     *
     * @param  Builder  $query
     * @return Builder
     */
    protected function scopeApproved($query)
    {
        return $query->where('admin_approval', 1);
    }

    /**
     * Get the expires_at
     *
     * @param  string  $value
     * @return string
     */
    protected function expiresAt(): Attribute
    {
        return Attribute::make(get: function ($value) {
            return now()->parse($value)->endOfDay();
        });
    }

    protected function casts(): array
    {
        return [
            'expires_at' => 'datetime',
        ];
    }
}
