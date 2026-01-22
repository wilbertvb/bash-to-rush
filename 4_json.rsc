#!/usr/bin/env rust-script

//! ```cargo
//! [dependencies]
//! ureq = "2.9"
//! serde_json = "1.0"
//! ```

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let info: serde_json::Value = serde_json::from_str(&ureq::get("https://ipapi.co/json/").call()?.into_string()?)?;

    let ip = info["ip"].as_str().ok_or("Campo 'ip' no encontrado")?;
    println!("Tu IP es: {ip}");
    Ok(())
}

