#!/usr/bin/env rust-script

//! ```cargo
//! [dependencies]
//! rand = "0.8"
//! chrono = "0.4"
//! ```

use std::fs::File;
use std::io::{BufWriter, Write};
use std::time::Instant;
use rand::seq::SliceRandom; // Necesitas la crate 'rand'

fn main() -> std::io::Result<()> {
    let path = "access_log.txt";
    let num_lines = 2_000_000;

    // Datos aleatorios
    let levels = ["INFO", "DEBUG", "WARNING", "ERROR", "CRITICAL"];
    let ips = ["192.168.1.10", "10.0.0.5", "172.16.0.20", "192.168.1.50"];
    let messages = [
        "User logged in successfully",
        "Failed login attempt",
        "Database connection established",
        "Timeout waiting for response",
        "Disk usage above 80%",
    ];

    let start = Instant::now();
    let file = File::create(path)?;
    let mut writer = BufWriter::new(file);

    let mut rng = rand::thread_rng();

    for _ in 0..num_lines {
        let level = levels.choose(&mut rng).unwrap();
        let ip = ips.choose(&mut rng).unwrap();
        let msg = messages.choose(&mut rng).unwrap();

        // Usamos writeln! para agregar el salto de línea automáticamente
        writeln!(
            writer,
            "[{:?}] [{}] {}: {}",
            chrono::Local::now().format("%Y-%m-%d %H:%M:%S"),
            level,
            ip,
            msg
        )?;
    }

    // Asegurar que todo se escriba al disco
    writer.flush()?;

    let duration = start.elapsed();
    println!("¡Listo! 100,000 líneas generadas en {:?}", duration);

    Ok(())
}
