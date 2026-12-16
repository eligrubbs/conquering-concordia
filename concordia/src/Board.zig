
pub const Province = enum {
    const total_provinces = 11;

    VENETIA,
    TRANSPADANA,
    LIGVRIA,
    AEMILIA,
    ETRVRIA,
    CORSICA,
    VMBRIA,
    CAMPANIA,
    APVLIA,
    LVCANIA,
    SICILIA,

    pub fn cities(self: Province) [3:0]City {
        return switch (self) {
            .VENETIA => [
                City.BAVZANVM, City.AQVILEIA, City.Verona, 0
            ],
            .TRANSPADANA => [],
            .LIGVRIA => [],
            .AEMILIA => [],
            .ETRVRIA => [],
            .CORSICA => [],
            .VMBRIA => [],
            .CAMPANIA => [],
            .APVLIA => [],
            .LVCANIA => [],
            .SICILIA => [],
        };
    }
};


pub const City = enum {
    const total_cities = 25;

    // VENETIA
    BAVZANVM,
    AQVILEIA,
    VERONA,
    // TRANSPADANA
    COMVM,
    SEGVSIO,
    // LIGVRIA
    GENVA,
    NICAEA,
    // AEMILIA
    MVTINA,
    RAVENNA,
    // ETRVRIA
    FLORENTIA,
    COSA,
    // CORSICA
    ALERIA,
    OLBIA,
    // VMBRIA
    ANCONA,
    HADRIA,
    SPOLETVM,
    // CAMPANIA
    CASINVM,
    NEAPOLIS,
    // APVLIA
    LVCERIA,
    BRVNDISIVM,
    // LVCANIA
    POTENTIA,
    CROTON,
    // SICILIA
    PANORMVS,
    MESSANA,
    SYRACVSAE,

    pub fn province(self: City) Province {
        return switch (self) {
            // VENETIA
            .BAVZANVM => Province.VENETIA,
            .AQVILEIA => Province.VENETIA,
            .VERONA => Province.VENETIA,
            // TRANSPADANA
            .COMVM => Province.TRANSPADANA,
            .SEGVSIO => Province.TRANSPADANA,
            // LIGVRIA
            .GENVA => Province.LIGVRIA,
            .NICAEA => Province.LIGVRIA,
            // AEMILIA
            .MVTINA => Province.AEMILIA,
            .RAVENNA => Province.AEMILIA,
            // ETRVRIA
            .FLORENTIA => Province.ETRVRIA,
            .COSA => Province.ETRVRIA,
            // CORSICA
            .ALERIA => Province.CORSICA,
            .OLBIA => Province.CORSICA,
            // VMBRIA
            .ANCONA => Province.VMBRIA,
            .HADRIA => Province.VMBRIA,
            .SPOLETVM => Province.VMBRIA,
            // CAMPANIA
            .CASINVM => Province.CAMPANIA,
            .NEAPOLIS => Province.CAMPANIA,
            // APVLIA
            .LVCERIA => Province.APVLIA,
            .BRVNDISIVM => Province.APVLIA,
            // LVCANIA
            .POTENTIA => Province.LVCANIA,
            .CROTON => Province.LVCANIA,
            // SICILIA
            .PANORMVS => Province.SICILIA,
            .MESSANA => Province.SICILIA,
            .SYRACVSAE => Province.SICILIA,
        };
    }
};
