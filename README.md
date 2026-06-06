# Operating Systems Coursework

![C](https://img.shields.io/badge/C-%2300599C.svg?style=for-the-badge&logo=c&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-%23FCC624.svg?style=for-the-badge&logo=linux&logoColor=black)
![Shell](https://img.shields.io/badge/Shell-%23121011.svg?style=for-the-badge&logo=gnu-bash&logoColor=white)
![AWK](https://img.shields.io/badge/AWK-%23000000.svg?style=for-the-badge&logo=gnu&logoColor=white)
![SED](https://img.shields.io/badge/SED-%23000000.svg?style=for-the-badge&logo=gnu&logoColor=white)

This repository contains a curated collection of programs and lab exercises developed during my **Operating Systems** course. It focuses on core OS concepts such as process creation, CPU scheduling, inter-process communication, threads, synchronization, deadlocks, page replacement, and basic Unix text processing.

## Repository Structure

| Module | Topic | Description |
| :--- | :--- | :--- |
| **01_process_management** | **Process Management** | Process creation, parent-child behavior, zombie processes, and orphan processes. |
| **02_scheduling_algorithms** | **CPU Scheduling** | FCFS, SJF, SRTF, Round Robin, and Priority scheduling implementations. |
| **03_ipc** | **Inter-Process Communication** | Pipe and FIFO based communication examples. |
| **04_threads** | **Threads** | Basic POSIX thread creation and thread behavior examples. |
| **05_synchronisation_deadlocks** | **Synchronization and Deadlocks** | Mutex, semaphore, deadlock, and deadlock prevention examples. |
| **06_page_replacement_policies** | **Page Replacement** | FIFO, LRU, and Optimal page replacement algorithms. |
| **07_text_processing** | **AWK and SED** | Runnable AWK, SED, `sort`, and `uniq` examples with sample input files. |

## Technologies Used

- **Language:** C
- **OS APIs:** POSIX process, pipe, FIFO, thread, mutex, and semaphore APIs
- **Tools:** GCC, Make, AWK, SED, Git

## Prerequisites

Before running the programs, ensure you have the following installed:

- **GCC** for compiling C programs
- **Make** for building all examples together
- **Linux or a POSIX-compatible environment** for process, FIFO, semaphore, and pthread examples
- **AWK and SED** for the text processing examples
- **Git** for version control

On Ubuntu/Debian based systems:

```bash
sudo apt update
sudo apt install build-essential
```

## Getting Started

Clone the repository and move into the project folder:

```bash
git clone https://github.com/shakthi-raja/os-coursework.git
cd os-coursework
```

Compile all C programs:

```bash
make
```

Run an individual program from the `build` folder:

```bash
./build/01_process_management/example1
./build/02_scheduling_algorithms/fcfs
./build/06_page_replacement_policies/demo_fifo
```

Compile a single C file manually:

```bash
gcc -Wall -Wextra -std=gnu11 -pthread 04_threads/demo_threads.c -o demo_threads
./demo_threads
```

Clean compiled files:

```bash
make clean
```

Run AWK and SED examples:

```bash
cd 07_text_processing/awk
bash run_examples.sh

cd ../sed
bash run_examples.sh
```

## Notes

- Each C file is an independent program and can be compiled separately.
- Some programs demonstrate OS-level behavior such as zombie processes, orphan processes, deadlocks, and FIFO communication. Run them in a terminal where you can observe process behavior safely.

## License

This repository is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
