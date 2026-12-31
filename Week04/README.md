# 4주차 NAND, NOR, XOR 및 AOI

NAND, NOR, XOR 회로는 같은 종류의 2입력 게이트를 차례로 연결한다. NAND와 NOR는 각 단계에서 결과를 반전한다. AOI는 두 AND 게이트의 출력을 NOR 게이트에 연결한다.

| 모듈 | e | f | g |
| --- | --- | --- | --- |
| NAND | NAND(a, b) | NAND(e, c) | NAND(f, d) |
| NOR | NOR(a, b) | NOR(e, c) | NOR(f, d) |
| XOR | a ⊕ b | e ⊕ c | f ⊕ d |
| AOI | a ∧ b | c ∧ d | ¬(e ∨ f) |

## 시뮬레이션 결과

50 ns 간격으로 입력을 0000부터 1111까지 바꾸었다. 네 회로의 중간 출력 두 개와 최종 출력 한 개를 각각 비교한 결과 192개 값이 모두 일치하였다.

[설계 모듈](src/) · [테스트벤치](tb/test.v)

저장소 루트에서 실행한다.

```bash
bash test.sh Week04
```
