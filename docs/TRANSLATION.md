# Translation Table — Japanese to English

This document contains the original Japanese (or mojibake/corrupted encoding) text found in CNS, CMD, DEF, and AIR files, with English translations. Source files have been updated to use English comments where applicable.

---

## Geese_AI.cns

| Location | Original (Encoding Issue) | English Translation |
|----------|---------------------------|---------------------|
| Line 23-24 | �n�C�W�����v���� | Crouch landing detection |
| Line 33 | �n�C�W�����v���� | Crouch landing detection |
| Line 40-41 | ���W�����v���� | Jump landing detection |
| Line 50 | ���W�����v���� | Jump landing detection |
| Line 75 | ���W�����v | Jump landing |
| Line 304 | ���~�b�^�[] | Level limit |
| Line 310 | �������x���� | Response upper limit |
| Line 315 | ���~�b�^�[] | Level limit |
| Line 320 | ���~�b�^�[] | Level limit |
| Line 428 | AI�ݒ��L�q | AI settings description |
| Line 489 | AI�N���w���p�[ | AI target state |
| Line 505 | �ԈႢ�Ŗ{�̂������痧���ֈڍs | Return to main body when not helper |
| Line 517 | �v���C���[���� | Player sync |
| Line 534 | ������������ | Destroy self |
| Line 550 | �t���OON | Flag ON |
| Line 619 | �s�������� | Anti-air recovery |

---

## geese.cmd

| Location | Original (Encoding Issue) | English Translation |
|----------|---------------------------|---------------------|
| Line 720-721 | �K�[�h�L�����Z���ً}����� | Guard Cancel Roll back |
| Line 731-732 | �ً}���O | Dodge back |
| Line 739-740 | �K�[�h�L�����Z���ً}���O | Guard Cancel Roll forward |

---

## geese.cns

| Location | Original (Encoding Issue) | English Translation |
|----------|---------------------------|---------------------|
| Line 2528 | ---------------------[�U��] | ---------------------[Common] |
| Line 2801 | ---------------------[�U��] | ---------------------[Common] |
| Line 3779 | ���� | Hit |
| Line 3850, 3856 | ���G�̏��Ԃ����� | Win pose timing |
| Line 3958, 3964 | ���G�̏��Ԃ����� | Win pose timing |
| Line 4782, 4810 | �q�b�g���` | Hit detection |
| Line 8329, 8335 | �ړ��I�� | Movement complete |
| Line 9072 | �����I�ȃL�����̕� | Special hit spark |
| Line 9077 | ���G | Win |
| Line 9082, 9088 | �p���[�Q�[�W���� | Power bar display |
| Line 9094 | �p���[MAX���� | Power MAX display |
| Line 9154 | �����炷 | Slow down |
| Line 9186 | �w���p�[���o�� | State machine exit |
| Line 9296 | �X�e�[�g�ύX | Stage change |
| Line 9315 | �J�����Œ� | Start of round |
| Line 9378 | (HELPER)���C�W���O�X�g�[���E�w���p�[ | (HELPER) Power bar display state machine |
| Line 9392 | �������� | Destroy self |
| Line 9395 | �e������ | Shadow off |
| Line 9407 | �q�b�g���` | Hit detection |
| Line 9495 | MAX�����Q�[�W | MAX power bar |
| Line 9518 | ���ǉ����`�[�����ŏo�Ă��鎞�ɃC���g��(��KOF��) | Counter when reversal move comes out (e.g. KOF style) |
| Line 9670 | �����ƌ����������Ă��Ȃ��ꍇ�A�K�[�h�������t�ɂȂ��Ȃ��悤���n���ɐU������ | When not blocking, return to idle so guard doesn't activate |
| Line 9707 | �A�� | Common |
| Line 9714, 9723 | �Q�[�W�����㏸ | Power bar decrease |
| Line 10046, 10062 | �Q�[�W�� | Power bar |
| Line 10122 | ���n�����炢���畜�A�������̓������G�̐ݒ� | Win pose settings for helper or character |
| Line 10135 | ���K�[�h���̓������G�̐ݒ� | Win pose settings for guard |
| Line 10146 | ���K�[�h���畜�A�������̓������G�̐ݒ� | Win pose settings for guard or helper |
| Line 10157 | �n���q�b�gor�K�[�h���畜�A���������̑����𓊂����Ȃ����鎞�Ԃ��ݒ� | Time when idle or guard or helper cannot be interrupted |
| Line 10204 | ���[�h�I�� | Mode init |
| Line 10211 | ���[�h�I���E�����_��1 | Mode init - common part 1 |
| Line 10219 | ���[�h�I���E�����_��2 | Mode init - common part 2 |
| Line 10227 | ���[�h�I���E�A�� | Mode init - common |
| Line 10270 | �ʏ펞 | Normal time |
| Line 10281 | �U���l�y�уp���[�~�ϒl�̒����p | Usage of velocity value and power bar value |
| Line 10283 | �U���l | Velocity value |
| Line 10288 | �p���[�~�ϒl | Power bar value |
| Line 10325 | �K�[�h�^���w�K�@ | Guard learning method |
| Line 10326 | ���i1 | Item 1 |
| Line 10341 | ���i2 | Item 2 |
| Line 10357 | ���i | Item |

---

## Helper.cns

| Location | Original (Encoding Issue) | English Translation |
|----------|---------------------------|---------------------|
| Line 731 | (HELPER)�j�n�������o�E�ʏ� | (HELPER) Large character display standard |
| Line 748 | ---------------------[�ړ��֌W] | ---------------------[Movement related] |
| Line 754 | ---------------------[���ʉ�] | ---------------------[Common part] |
| Line 731 (Statedef 7500) | �Q�[�W | Power bar |

---

## Config.cns

| Location | Original (Encoding Issue) | English Translation |
|----------|---------------------------|---------------------|
| Line 7 | AI�ݒ� | AI settings |

---

## Notes on Encoding

The original files appear to use **Shift-JIS** (Japanese) encoding for comments. When viewed or edited as UTF-8, the characters display as mojibake (garbled text). The translations above are inferred from:

1. Common M.U.G.E.N terminology
2. Context of surrounding code
3. Standard Japanese fighting game development terms

---

*This translation table is maintained for reference. Source file comments have been updated to English where possible.*
