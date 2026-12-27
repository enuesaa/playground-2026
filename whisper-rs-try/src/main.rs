use whisper_rs::{FullParams, SamplingStrategy, WhisperContext, WhisperContextParameters};

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // sample data
    let samples: Vec<i16> = hound::WavReader::open("voice.wav")?
        .samples::<i16>()
        .collect::<Result<_, _>>()?;
    let mut audio = vec![0.0; samples.len()];

    // convert to [f32]
    whisper_rs::convert_integer_to_float_audio(&samples, &mut audio)?;

    // whisper
    let context = WhisperContext::new_with_params(
        "./ggml-large-v3-turbo.bin",
        WhisperContextParameters::default(),
    )?;
    let mut params = FullParams::new(SamplingStrategy::Greedy { best_of: 1 });
    params.set_language(Some("ja"));
    params.set_print_progress(false);
    params.set_print_timestamps(false);

    let mut state = context.create_state()?;
    state.full(params, &audio)?;

    for segment in state.as_iter() {
        println!("{segment}");
    }
    Ok(())
}
