<?php

namespace App\Models;

use App\Traits\ModelIdEncDec;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Listing extends Model
{
    use HasFactory;
    use ModelIdEncDec;

    protected $fillable = [
        'seller_id',
        'category_id',
        'product_name',
        'description',
        'price',
        'discount_type',
        'discount_value',
        'quantity',
        'thumbnail',
        'delivery_method',
        'delivery_speed_unit',
        'delivery_speed',
        'status',
        'slug',
        'is_approved',
        'is_trending',
        'is_flash',
        'avg_rating',
        'subcategory_id',
        'custom_fields',
    ];

    protected $casts = [
        'custom_fields' => 'array',
    ];

    protected $appends = [
        'final_price',
        'statusBadge',
        'thumbnailUrl',
        'average_rating',
        'total_reviews',
    ];

    public function images()
    {
        return $this->hasMany(ListingGallery::class, 'listing_id');
    }

    public function seller()
    {
        return $this->belongsTo(User::class, 'seller_id');
    }

    public function category()
    {
        return $this->belongsTo(Category::class, 'category_id');
    }

    public function subcategory()
    {
        return $this->belongsTo(Category::class, 'subcategory_id');
    }

    /**
     * Scope a query to only include active
     *
     * @param  Builder  $query
     * @return Builder
     */
    protected function scopeActive($query)
    {
        return $query->where('status', 'active');
    }

    /**
     * Get the url
     *
     * @param  string  $value
     * @return string
     */
    protected function URL(): Attribute
    {
        return Attribute::make(get: function ($value) {
            return route('listing.details', [
                'slug' => $this->slug,
            ]);
        });
    }

    /**
     * Get the final_price
     *
     * @param  string  $value
     * @return string
     */
    protected function finalPrice(): Attribute
    {
        return Attribute::make(get: function ($value) {
            return $this->discount_type == 'percentage' ? $this->price - ($this->price * $this->discount_value / 100) : $this->price - $this->discount_value;
        });
    }

    protected function discountAmount(): Attribute
    {
        return Attribute::make(get: function ($value) {
            return $this->discount_type == 'percentage' ? $this->price * $this->discount_value / 100 : $this->discount_value;
        });
    }

    protected function thumbnailUrl(): Attribute
    {
        return Attribute::make(get: function ($value) {
            return asset($this->thumbnail);
        });
    }

    /**
     * Get the statusBadge
     *
     * @param  string  $value
     * @return string
     */
    protected function statusBadge(): Attribute
    {
        return Attribute::make(get: function ($value) {
            return match ($this->status) {
                'draft' => '<span class="badge rounded-pill bg-warning text-black">Draft</span>',
                'active' => '<span class="badge rounded-pill bg-success">Active</span>',
                'inactive' => '<span class="badge rounded-pill bg-danger">Inactive</span>',
                'pending' => '<span class="badge rounded-pill bg-primary">Pending</span>',
                'rejected' => '<span class="badge rounded-pill bg-danger">Rejected</span>',
                default => '<span class="badge rounded-pill bg-warning">Draft</span>',
            };
        });
    }

    public function analysis()
    {
        return $this->hasMany(ListingAnalysis::class, 'listing_id');
    }

    public static function findOwn($id, $columns = ['*'])
    {
        return self::where('id', $id)->where('seller_id', auth()->id())->firstOrFail($columns);
    }

    /**
     * Scope a query to only include search
     *
     * @param  Builder  $query
     * @return Builder
     */
    protected function scopeSearch($query, $q)
    {
        return $query->where('product_name', 'LIKE', '%' . $q . '%')
            ->orWhere('description', 'LIKE', '%' . $q . '%');
    }

    /**
     * Scope a query to only include status
     *
     * @param  Builder  $query
     * @return Builder
     */
    protected function scopeStatus($query, $status)
    {
        if ($status && $status !== 'all') {
            return $query->where('status', $status);
        }

        return $query;
    }

    /**
     * Scope a query to only include public
     *
     * @param  Builder  $query
     * @return Builder
     */
    protected function scopePublic($query)
    {
        return $query->where('status', 'active')->where('is_approved', 1)
            ->where(function (Builder $q) {
                $q->where('delivery_method', 'auto')->whereHas('deliveryItems', function (Builder $q) {
                    $q->deliveryAble()->whereNull('order_id');
                })->orWhere('delivery_method', 'manual');
            });
    }
    protected function scopePublicWithoutStock($query)
    {
        return $query->where('status', 'active')->where('is_approved', 1);
    }

    public function isOutOfStock(): Attribute
    {
        return Attribute::make(get: function () {
            return $this->delivery_method == 'auto' && $this->deliveryItems()->deliveryAble()->whereNull('order_id')->count() <= 0 || $this->quantity <= 0;
        });
    }

    public function deliveryItems()
    {
        return $this->hasMany(DeliveryItem::class, 'listing_id');
    }

    public function deliveryItemsNoData()
    {
        return $this->hasMany(DeliveryItem::class, 'listing_id')->whereNull('data');
    }

    public function reviews()
    {
        return $this->hasMany(ListingReview::class, 'listing_id');
    }

    public function approvedReviews()
    {
        return $this->hasMany(ListingReview::class, 'listing_id')->whereNull('parent_id')->where('status', 'approved');
    }

    /**
     * Get average rating attribute
     */
    protected function averageRating(): Attribute
    {
        return Attribute::make(get: function () {
            return $this->approvedReviews()->avg('rating') ?: 0;
        });
    }

    /**
     * Get total reviews attribute
     */
    protected function totalReviews(): Attribute
    {
        return Attribute::make(get: function () {
            return $this->approvedReviews()->count();
        });
    }

    /**
     * Scope a query to only include trending
     *
     * @param  Builder  $query
     * @return Builder
     */
    protected function scopeTrending($query)
    {
        return $query->where('is_trending', 1);
    }

    public function orders()
    {
        return $this->hasMany(Order::class, 'listing_id');
    }

    /**
     * Get the admin URL for the listing
     *
     * @return string
     */
    protected function adminUrl(): Attribute
    {
        return Attribute::make(get: function () {
            return route('listing.details', [
                'slug' => $this->slug,
                'encrypt' => $this->enc_id,
            ]);
        });
    }
}
