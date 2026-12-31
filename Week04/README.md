# 4주차 NAND, NOR, XOR 및 AOI

NAND, NOR, XOR 회로에서는 앞 단계의 출력과 다음 입력을 차례로 연산한다. AOI 회로에서는 두 입력 쌍을 각각 AND로 연산한 뒤 두 결과를 NOR 게이트에 연결한다.

| 모듈 | e | f | g |
| --- | --- | --- | --- |
| NAND | NAND(a, b) | NAND(e, c) | NAND(f, d) |
| NOR | NOR(a, b) | NOR(e, c) | NOR(f, d) |
| XOR | a ⊕ b | e ⊕ c | f ⊕ d |
| AOI | a ∧ b | c ∧ d | ¬(e ∨ f) |

## 시뮬레이션 결과

입력 `abcd`를 50 ns마다 `0000`부터 `1111`까지 바꾸었다. 각 회로의 중간 출력 `e`, `f`와 최종 출력 `g`를 논리식과 대조한 결과, 192개 값이 모두 일치하였다.

[설계 모듈](src/) · [테스트벤치](tb/test.v) · [실행 방법](../README.md#시뮬레이션-실행)

`bash test.sh Week04`
