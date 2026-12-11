**Translation model for the TranslateGL Android app (Lite). This is not an app release.**

The Android app downloads this file by itself, once, when a phone with less memory uses the AI translator. After that it works offline. You do not need to download it by hand.

| File | Size | SHA-256 |
|---|---|---|
| `Index-Translate-2B.IQ4_XS-e4-imat.gguf` | 1,097,366,208 bytes | `5b2464fd5cf64bccc2063917cfe5ca328c2232f4732fa5c5db511db02e4af89e` |

**Original work:** Index-Translate-2B by IndexTeam (bilibili), Apache License 2.0: https://huggingface.co/IndexTeam/Index-Translate-2B-GGUF

**Modifications:** CartoonCoderGL re-quantized the official f16 file to IQ4_XS (token embedding q4_K), with importance-matrix weighting, using llama.cpp b13000. There was no fine-tuning or other training. See `NOTICE.md` and `LICENSE-Apache-2.0.txt`.

Provided "as is", without warranties of any kind, as stated in the Apache License 2.0.
