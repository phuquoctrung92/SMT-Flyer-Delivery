<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;

class HaifuResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return array
     */
    public function toArray($request)
    {
        return [
            'haifubutsu_id' => $this->haifubutsu_id,
            'serial' => $this->serial,
            'shiten_cd' => $this->shiten_cd,
            'shain_cd' => $this->shain_cd,
            'company_name' => $this->company_name,
            'haihu_at' => $this->haihu_at,
            'haihu_num' => $this->haihu_num,
            'gps_bf' => $this->gps_bf,
            'gps_af' => $this->gps_af,
        ];
    }
}
