# TranslateGL Lite translation model — NOTICE

File: `Index-Translate-2B.IQ4_XS-e4-imat.gguf`
Size: 1,097,366,208 bytes
SHA-256: `5b2464fd5cf64bccc2063917cfe5ca328c2232f4732fa5c5db511db02e4af89e`

## Original work

Index-Translate-2B by IndexTeam (bilibili), licensed under the Apache License, Version 2.0.
Source: https://huggingface.co/IndexTeam/Index-Translate-2B-GGUF
(file `Index-Translate-2B.f16.gguf`, SHA-256 `f9ab1279d1169ad18655a7b8085a9111bef12a0e2eb733aaa2234186241e5ad7`).

## Modifications by CartoonCoderGL

This file is a re-quantized copy of the original f16 weights, made so that the model fits phones with less memory:

- quantization: IQ4_XS, with the token embedding / output head kept at q4_K;
- the rounding was weighted by an importance matrix computed with llama.cpp `llama-imatrix`;
- tool: llama.cpp release b13000 (`llama-quantize --imatrix ... --token-embedding-type q4_K ... IQ4_XS`).

No fine-tuning or other training was done; the model architecture, vocabulary and prompt format are unchanged.

## License

Distributed under the Apache License, Version 2.0 (see `LICENSE-Apache-2.0.txt` in this release),
on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
