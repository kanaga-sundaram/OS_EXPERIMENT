# Source Notes

- Transcribed from the uploaded OS Lab PDF, pages 7-20.
- The first uploaded page begins in the middle of Experiment 4; therefore Experiment 4 cannot be reconstructed completely from this PDF alone.
- Experiment 12 LRU: the PDF code reads `time[0]` before guaranteed initialization. `lru_pdf_original.c` preserves it; `lru_fixed.c` fixes it.
- Experiment 12 Optimal: the PDF code always replaces `frames[0]` and does not correctly track the farthest future reference. `optimal_pdf_original.c` preserves it; `optimal_fixed.c` fixes it.
- Experiment 15 SCAN and C-SCAN programs in the PDF only print conceptual descriptions; they do not compute head movement.
- Outputs shown for interactive programs use clearly listed sample inputs. Thread/semaphore ordering may vary. System-analyzer outputs depend on the host Linux system.
