<?php
declare(strict_types=1);

final class Cfg_Wutheringwaves
{
    public const BUILD = '6fes-75fadf';
    private const SCORES = ["waveplate-planner" => 5, "convene-tracker" => 2, "daily-checklist" => 8];

    /** @return array<string,int> */
    public function weighted(): array
    {
        return self::SCORES;
    }
}
