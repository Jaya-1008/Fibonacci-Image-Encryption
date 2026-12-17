# Fibonacci Neural Network Based Image Encryption Using Six-Dimensional Chaotic Maps

##  Project Overview

This project implements an image encryption and decryption system using a six-dimensional chaotic system, Fibonacci-based permutation, and Fibonacci Q-matrix diffusion.

The system aims to improve image encryption by combining chaotic-map-based pixel permutation with Fibonacci-based diffusion techniques. A MATLAB graphical user interface (GUI) is also provided to demonstrate the encryption and decryption process.

##  Project Objectives

- To implement image encryption and decryption using six-dimensional chaotic maps.
- To apply Fibonacci-based permutation for pixel rearrangement.
- To use Fibonacci Q-matrix diffusion for modifying pixel values.
- To evaluate the encrypted images using statistical analysis.
- To develop a MATLAB GUI for demonstrating the system.

##  Technologies Used

- **Programming Language:** MATLAB
- **Numerical Methods:** MATLAB ODE45 solver
- **Image Processing:** MATLAB Image Processing functions
- **Algorithms and Concepts:**
  - Six-dimensional chaotic system
  - Fibonacci Q-matrix
  - Neural-network-based selection mechanism
  - Image permutation and diffusion
  - Histogram analysis
  - NPCR and UACI analysis

##  System Workflow

The project follows these major steps:

1. **Input Image:** Load the original grayscale image.
2. **Chaotic Sequence Generation:** Generate chaotic sequences using a six-dimensional chaotic system.
3. **Pixel Permutation:** Rearrange image pixels using the generated permutation.
4. **Fibonacci-Based Selection:** Use the Fibonacci-initialized neural-network selector to determine the Q-matrix index.
5. **Diffusion:** Apply Fibonacci Q-matrix-based diffusion to modify pixel values.
6. **Encrypted Image:** Generate the encrypted image.
7. **Decryption:** Reverse the encryption operations to reconstruct the original image.

##  Project Components

| File / Component | Description |
|---|---|
| `Encrypt.m` | Main image encryption implementation |
| `Decrypt.m` | Main image decryption implementation |
| `fibonacci_nn_qindex.m` | Fibonacci-initialized neural-network selector |
| `generate_key_permutation.m` | Separate key permutation implementation |
| `Fibonacci_Image_Encryption_Complete_UI.m` | Main graphical user interface |
| `Image_Encryption_Demo_UI.m` | Additional GUI demonstration |
| `experiment_Histogram.m` | Histogram analysis |
| `experiment_NPCR_UACI.m` | NPCR and UACI evaluation |
| `experiment_Qpower.m` | Q-matrix power analysis |
| `experiment_key_sensitivity.m` | Key sensitivity experiment |
| `compare_fibonacci_initialization.m` | Comparison of Fibonacci initialization approaches |
| `test_key_functions.m` | Key-function testing |

## 📊 Performance Evaluation

The encryption system is evaluated using the following measures:

- **Histogram Analysis:** Examines the distribution of pixel intensities.
- **Information Entropy:** Measures the randomness of the encrypted image.
- **NPCR:** Measures the number of pixel changes between encrypted images when the input changes.
- **UACI:** Measures the average intensity difference between encrypted images.
- **Key Sensitivity:** Examines how changes in key values affect the encrypted output.
- **MSE:** Measures the reconstruction error between the original and decrypted images.

### Experimental Observations

The following observations were obtained in the tested experiments:

| Evaluation Metric | Experimental Observation |
|---|---|
| MSE | 0 in tested reconstruction cases |
| Encrypted Image Entropy | Approximately 7.999 bits |
| Average NPCR | Approximately 99.615% across tested round configurations |

These values represent experimental observations from the project tests and should not be interpreted as proof of cryptographic security.

##  Graphical User Interface

The project includes a MATLAB GUI that allows users to interact with the image encryption and decryption system.

The interface supports image selection, encryption, decryption, and visualization of the corresponding outputs.

## 📁 Repository Structure

```text
Fibonacci-Image-Encryption/
│
├── docs/
│   ├── Project_Report.pdf
│   └── Project_Presentation.pptx
│
├── experiments/
│   ├── experiment_Histogram.m
│   ├── experiment_NPCR_UACI.m
│   ├── experiment_Qpower.m
│   ├── experiment_key_sensitivity.m
│   ├── compare_fibonacci_initialization.m
│   └── test_key_functions.m
│
├── gui/
│   └── Fibonacci_Image_Encryption_Complete_UI.m
│
├── images/
│   ├── lena_gray.png
│   ├── baboon.png
│   └── peppers.png
│
├── results/
│   └── Experimental results, graphs and output images
│
├── src/
│   ├── Encrypt.m
│   ├── Decrypt.m
│   ├── fibonacci_nn_qindex.m
│   └── generate_key_permutation.m
│
└── README.md
```

##  How to Run the Project

### Prerequisites

- MATLAB installed on your computer.
- Required MATLAB image-processing functions.
- All project source files and supporting image files.

### Steps

1. Clone the repository:

   ```bash
   git clone https://github.com/Jaya-1008/Fibonacci-Image-Encryption.git
   ```

2. Open the downloaded project folder in MATLAB.

3. Add the project folders and required files to the MATLAB path.

4. Navigate to the `gui` folder.

5. Run the main GUI:

   ```matlab
   Fibonacci_Image_Encryption_Complete_UI
   ```

6. Select an input image and perform encryption and decryption using the interface.

**Note:** The exact MATLAB path setup and required dependencies may vary depending on your MATLAB installation.

##  Experiments

The project includes experiments to evaluate:

- Original and encrypted image histograms.
- Information entropy.
- NPCR and UACI values.
- Q-matrix power analysis.
- Key sensitivity.
- Fibonacci initialization comparison.
- Key-function testing.

The experimental graphs and output images are available in the [`results`](results/) folder.

##  Limitations

- The main encryption implementation uses fixed neural-network weights rather than a trained neural network.
- The experimental results are limited to the tested images and configurations.
- Further analysis is required to evaluate the effective key space, resistance to different attacks, and practical cryptographic security.
- Additional testing is necessary before considering the system suitable for real-world security applications.

##  Future Enhancements

- Improve the neural-network-based selection mechanism.
- Evaluate the algorithm using a larger collection of images.
- Perform additional security and key-space analysis.
- Improve the graphical user interface.
- Optimize the encryption and decryption execution time.

##  Contributors

This project was collaboratively developed by:

- **Jayasree Narahari**
- **Mahalakshmi**

Both contributors worked collaboratively on the design and development of the image encryption and decryption system.

##  Project Documentation

- [Project Report](docs/)
- [Project Presentation](docs/)
- [Experimental Results](results/)

##  License

This project was developed for academic and educational purposes.

