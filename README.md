\# Fibonacci Neural Network Based Image Encryption Using Six-Dimensional Chaotic Maps



A MATLAB-based image encryption and decryption project that combines a six-dimensional chaotic system, Fibonacci-initialized neural-network selector, and Fibonacci Q-matrix diffusion to transform grayscale images.



\##  Project Overview



This project explores an image encryption technique that combines chaotic maps and Fibonacci-based mathematical operations to improve image scrambling and diffusion.



The system encrypts grayscale images through a sequence of permutation and diffusion operations. The corresponding decryption process reverses these operations to reconstruct the original image.



A Fibonacci-initialized neural-network selector is incorporated into the encryption framework to support the selection process.



\##  Objectives



\- Implement image encryption and decryption using MATLAB.

\- Apply a six-dimensional chaotic system for generating chaotic sequences.

\- Use Fibonacci-based operations for image permutation and diffusion.

\- Incorporate a Fibonacci-initialized neural-network selector.

\- Evaluate encryption performance using image analysis metrics.

\- Develop a graphical user interface for demonstrating encryption and decryption.



\##  Technologies Used



\- \*\*MATLAB\*\* – Core implementation and simulation

\- \*\*Six-Dimensional Chaotic System\*\* – Chaotic sequence generation

\- \*\*Fibonacci Q-Matrix\*\* – Image diffusion

\- \*\*Neural Network Concepts\*\* – Fibonacci-initialized selector with fixed weights in the main encryption implementation

\- \*\*MATLAB GUI\*\* – Interactive encryption and decryption demonstration



\##  Encryption and Decryption Workflow



\### Encryption Process



1\. Load the input grayscale image.

2\. Generate chaotic sequences using the six-dimensional chaotic system.

3\. Generate permutation information for rearranging image pixels.

4\. Apply the Fibonacci-initialized neural-network selector.

5\. Perform diffusion using the Fibonacci Q-matrix.

6\. Generate the encrypted image.



\### Decryption Process



1\. Load the encrypted image.

2\. Reverse the diffusion operation.

3\. Apply the inverse permutation.

4\. Reconstruct the original grayscale image.

5\. Compare the decrypted image with the original image.



\##  Main Components



| Component | Description |

|---|---|

| Six-Dimensional Chaotic System | Generates chaotic sequences used in the encryption framework. |

| Fibonacci Q-Matrix | Supports the diffusion stage. |

| Neural-Network Selector | Uses Fibonacci initialization and fixed weights in the main implementation. |

| Pixel Permutation | Rearranges image pixel positions. |

| Encryption and Decryption | Performs the forward and reverse image transformations. |

| MATLAB GUI | Provides an interactive interface for demonstrating the system. |



\##  Performance Evaluation



The project evaluates encryption performance using the following metrics:



\- \*\*Histogram Analysis:\*\* Examines the pixel intensity distribution of encrypted images.

\- \*\*Information Entropy:\*\* Measures the randomness of encrypted image intensity values.

\- \*\*NPCR (Number of Pixels Change Rate):\*\* Measures changes in encrypted images when a small change is introduced in the input.

\- \*\*UACI (Unified Average Changing Intensity):\*\* Measures the average intensity difference between encrypted images.

\- \*\*Key Sensitivity Analysis:\*\* Studies how changes in encryption keys affect the encrypted output.

\- \*\*MSE (Mean Squared Error):\*\* Measures the difference between the original and decrypted images.



\### Experimental Observations



Based on the experiments conducted:



\- Exact reconstruction of the original image was achieved in the tested encryption-decryption cases (MSE = 0).

\- Encrypted image entropy was approximately 7.999 bits.

\- Average NPCR was approximately 99.615% across the tested round configurations.



\*Note: These values are experimental observations from the project report and are not a guarantee of cryptographic security.\*



\##  Project Interface



The project includes a MATLAB graphical user interface to demonstrate the image encryption and decryption process.



The interface supports:

\- Loading input images.

\- Performing image encryption.

\- Viewing encrypted images.

\- Performing decryption.

\- Comparing original and decrypted images.



\## 📁 Repository Structure



```text

Fibonacci-Image-Encryption/

│

├── src/                  # Core encryption and decryption code

├── gui/                  # MATLAB graphical interface

├── experiments/          # Performance evaluation scripts

├── images/               # Sample input images

├── results/              # Experimental outputs and graphs

├── docs/                 # Project report and presentation

│

└── README.md

```



\## ▶️ How to Run



\### Prerequisites



\- MATLAB

\- MATLAB image processing functions

\- Required project source files



\### Steps



1\. Clone the repository:



&#x20;  ```bash

&#x20;  git clone https://github.com/Jaya-1008/Fibonacci-Image-Encryption.git

&#x20;  ```



2\. Open MATLAB.



3\. Navigate to the downloaded project directory.



4\. Add the project folders and required subfolders to the MATLAB path.



5\. Open the main MATLAB GUI file:



&#x20;  ```matlab

&#x20;  Fibonacci\_Image\_Encryption\_Complete\_UI

&#x20;  ```



6\. Load a grayscale input image.



7\. Run the encryption process.



8\. View the encrypted image and perform decryption to reconstruct the original image.



\*The repository structure and main entry point should be checked against the final uploaded files before running.\*



\##  Experiments



The project includes experiments for:



\- Histogram analysis

\- NPCR and UACI evaluation

\- Q-matrix power analysis

\- Key sensitivity analysis

\- Fibonacci initialization comparison

\- Testing key generation functions



These experiments help examine the behavior and performance of the proposed encryption framework.



\##  Limitations



\- The main neural-network selector uses fixed weights and is not trained as part of the primary encryption process.

\- The experimental results do not establish resistance to all known cryptographic attacks.

\- The effective seed space and key-management approach require further improvement.

\- Additional security analysis and testing are necessary before considering practical deployment.



\##  Future Enhancements



\- Improve the encryption key generation and key space.

\- Explore trainable neural-network-based selection methods.

\- Perform additional cryptographic security analysis.

\- Extend the implementation to color images.

\- Optimize execution time for larger images.

\- Improve the graphical interface and usability.



\##  Contributors



\- \*\*Jayasree Narahari\*\*

\- \*\*J M Mahalakshmi\*\*



This project was collaboratively developed as part of our academic project.



\##  Documentation



The project report and presentation are available in the `docs/` directory.



\##  License



This project is intended for academic and educational purposes.

